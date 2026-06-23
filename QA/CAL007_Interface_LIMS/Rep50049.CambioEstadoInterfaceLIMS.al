report 50049 "Cambio Estado Interface LIMS"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nuevo report de proceso INT022
    // [02] XGG 050219
    //   Se añaden las variantes de producto a las tablas 50020,50021,50022 y Report 50050
    // 259 24.02.21 VCC: Actualizar campo Actualizando de Inventory Overview cuando se pasa a disponible.

    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000; 2000000026)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = CONST(1));

            trigger OnAfterGetRecord()
            var
                InventoryOverview: Record 50010;
                Estados: Record 50020;
                NumEstado: Code[20];
                RegistroMovimientoCalidadRec: Record 50024;
                VarItem: Record Item;
                LotNoInfo2: Record "Lot No. Information";
                EstadoInicialRT: Code[20];
                ImpresionEtiquetas: Record "Impresion etiquetas";
                intcontador: Integer;
                intEnvasesEnteros: Integer;
                intEnvasesResto: Integer;
                DecPeso: Decimal;
                decPesoResto: Decimal;
                decPesoTotal: Decimal;
                Text50012: TextConst ENU = '', ESP = 'No se han informado los campos Peso Neto Envase y Peso Neto Resto. Se imprimirá una etiqueta con el peso total';
                recItem: Record Item;
                intBucle: Integer;
                intBucleInterno: Integer;
                RecLote: Record "Lot No. Information";
                BoolCantabria: Integer;
                CompanyInfo: Record "Company Information";
                intcontadorextra: Integer;
                intextra: Integer;
                LabelFormat: Record "Label Format";

            begin
                Database.SelectLatestVersion();
                lc_CambioEstado.LOCKTABLE;
                lc_Company.GET;
                // GetRecords;
                CompanyInfo.Reset();
                CompanyInfo.get();

                lc_CambioEstado.RESET;
                lc_CambioEstado.SETRANGE(lc_CambioEstado.PLANT, lc_Company."Alias LIMS");
                lc_CambioEstado.SETRANGE(lc_CambioEstado."Estado Registro", lc_CambioEstado."Estado Registro"::Pendiente);
                IF lc_CambioEstado.FINDSET THEN begin
                    REPEAT
                        lc_CambioEstado.COMMENTS := '';
                        RecVARLote.RESET;
                        RecVARLote.SETRANGE(RecVARLote.BATCHNO, lc_CambioEstado.BATCHNO);
                        RecVARLote.SETRANGE(RecVARLote.MATCODE, lc_CambioEstado.MATCODE);
                        IF RecVARLote.FINDSET THEN
                            WVariant := RecVARLote.VARIANT;

                        IF NOT lc_Item.GET(lc_CambioEstado.MATCODE) THEN
                            lc_CambioEstado.COMMENTS := 'No existe producto ' + FORMAT(lc_CambioEstado.MATCODE) + '. ';
                        IF NOT lc_Item."Gestionar con LIMS" THEN
                            lc_CambioEstado.COMMENTS += 'El producto no se gestiona por LIMS. ';
                        IF NOT lc_Lote.GET(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO) THEN
                            lc_CambioEstado.COMMENTS += 'No existe lote ' + FORMAT(lc_CambioEstado.BATCHNO) + '.'
                        ELSE
                            VarLotes := VarLotes + FORMAT(lc_Lote."Lot No.") + '|';

                        IF lc_CambioEstado.COMMENTS <> '' THEN BEGIN
                            lc_CambioEstado."Estado Registro" := lc_CambioEstado."Estado Registro"::Error;
                            lc_CambioEstado.MODIFY;
                        END ELSE BEGIN
                            IF lc_Lote.GET(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO) THEN begin
                                IF UPPERCASE(lc_Lote."Status Description") <> UPPERCASE(lc_CambioEstado.STATUS) THEN BEGIN
                                    RegistroMovimientoCalidadRec.Init();
                                    RegistroMovimientoCalidadRec."Código Prod" := lc_CambioEstado.MATCODE;
                                    //RegistroMovimientoCalidadRec."Descripción Lote" := lc_CambioEstado.sa
                                    RegistroMovimientoCalidadRec.Variante := WVariant;
                                    RegistroMovimientoCalidadRec."No. Lote" := lc_CambioEstado.BATCHNO;
                                    RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::Estado;
                                    RegistroMovimientoCalidadRec."Valor Original" := lc_Lote."Status Description";
                                    RegistroMovimientoCalidadRec."Valor Final" := lc_CambioEstado.STATUS;
                                    RegistroMovimientoCalidadRec.Usuario := UserId;
                                    //-->INTERNA003
                                    RegistroMovimientoCalidadRec."Motivo del cambio" := 'Cambio estado Interface LIMS';
                                    //<--INTERNA003
                                    RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;
                                    RegistroMovimientoCalidadRec.Insert();
                                    Clear(RegistroMovimientoCalidadRec);

                                    IF LoteAdmin.GET(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO, '') THEN BEGIN
                                        LoteAdmin.CALCFIELDS("Lot Inventory");
                                        //RegistroMovimientoCalidadRec.Quantity:=LoteAdmin."Lot Inventory";
                                        LoteAdmin.Quantity := LoteAdmin."Lot Inventory";
                                    END;

                                    //BÚSQUEDA DE ESTADO
                                    Estados.Reset();
                                    Estados.SetRange(Description, UPPERCASE(lc_CambioEstado.STATUS));
                                    if Estados.FindSet() then
                                        EstadoNuevo := Estados.Code;

                                    //INFO LOTE
                                    If InfoLote.get(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO) then begin
                                        InfoLote.Status := EstadoNuevo;
                                        InfoLote."Retest Date" := lc_CambioEstado.EXPDATE;
                                        InfoLote.MODIFY;

                                        //ACTUALIZAR LOTES DE MISMO LOTE Y PRODUCTO PERO DIFERENTE VARIANTE
                                        InfoLote2.Reset();
                                        InfoLote2.SetRange("Lot No.", InfoLote."Lot No.");
                                        InfoLote2.SetRange("Item No.", InfoLote."Item No.");
                                        InfoLote2.SetFilter("Variant Code", '<>%1', InfoLote."Variant Code");
                                        if InfoLote2.FindSet() then begin
                                            repeat
                                                InfoLote2.Status := EstadoNuevo;
                                                InfoLote2.Modify();
                                            until InfoLote2.Next() = 0;
                                        end;

                                        //LOTE RT RELACIONADO
                                        if CopyStr(lc_CambioEstado.BATCHNO, 1, 2) <> 'RT' then begin
                                            LotNoInfo2.Reset();
                                            LotNoInfo2.SetRange("Lot No.", 'RT' + lc_CambioEstado.BATCHNO);
                                            LotNoInfo2.SetRange("Item No.", lc_CambioEstado.MATCODE);
                                            if LotNoInfo2.FindSet() then begin
                                                repeat
                                                    EstadoInicialRT := LotNoInfo2.Status;
                                                    LotNoInfo2.Status := EstadoNuevo;
                                                    LotNoInfo2."Retest Date" := lc_CambioEstado.EXPDATE;
                                                    LotNoInfo2.Modify();
                                                    //-->INTERNA009
                                                    //COMPROBAR QUE EL CAMBIO SEA DE CUARENTENA --> DISPONIBLE || CUARENTENA --> REPROCESO
                                                    if (EstadoInicialRT = '1') and (EstadoNuevo = '2') or (EstadoInicialRT = '1') and (EstadoNuevo = '5') then begin
                                                        ImpresionEtiquetas.Reset();
                                                        if ImpresionEtiquetas.FindLast() then
                                                            intcontador := ImpresionEtiquetas."No. impresion" + 1
                                                        else
                                                            intcontador := 1;

                                                        if LotNoInfo2."Net Weight Container" + LotNoInfo2."Net Weight Rest" <> 0 then begin
                                                            LotNoInfo2.CalcFields(Inventory);
                                                            intEnvasesEnteros := ROUND(LotNoInfo2.Inventory / LotNoInfo2."Net Weight Container", 1, '<');
                                                            if intEnvasesEnteros = 0 then
                                                                intEnvasesEnteros := 1;
                                                            DecPeso := LotNoInfo2."Net Weight Container";
                                                            IF LotNoInfo2."Net Weight Rest" <> 0 THEN BEGIN
                                                                intEnvasesResto := 1;
                                                                decPesoResto := LotNoInfo2."Net Weight Rest";
                                                            END;
                                                        end
                                                        else begin
                                                            MESSAGE(Text50012);
                                                            intEnvasesEnteros := 1;
                                                            RecLote.CalcFields(Inventory);
                                                            DecPeso := LotNoInfo2.Inventory;
                                                        end;
                                                        //CONTROL PARA QUE EN CÁNTABRA SE IMRPIMA 2 POR ENVASE
                                                        if CompanyName = 'Moehs Cántabra, S.L.' then
                                                            BoolCantabria := 2
                                                        else
                                                            BoolCantabria := 1;

                                                        decPesoTotal := (DecPeso * intEnvasesEnteros) + decPesoResto;
                                                        //+307
                                                        //copia 0
                                                        ImpresionEtiquetas.INIT;
                                                        ImpresionEtiquetas."No. impresion" := intcontador;
                                                        ImpresionEtiquetas."No. producto" := LotNoInfo2."Item No.";
                                                        ImpresionEtiquetas.Fecha := LotNoInfo2."Fecha de creación";
                                                        ImpresionEtiquetas.Lote := LotNoInfo2."Lot No.";
                                                        ImpresionEtiquetas.Status := LotNoInfo2.Status;
                                                        ImpresionEtiquetas."No. etiqueta" := '0';
                                                        IF recItem.GET(LotNoInfo2."Item No.") THEN
                                                            ImpresionEtiquetas.Descripcion := recItem.Description;
                                                        ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                                                        //NUEVO FORMATO BARTENDER
                                                        CompanyInfo.Reset();
                                                        CompanyInfo.get();
                                                        if CompanyInfo."Nuevo Formato Bartender" then begin
                                                            LabelFormat.Reset();
                                                            if LabelFormat.Get('RECHACES') then begin
                                                                Impresionetiquetas.Formato := 'RECHACES';
                                                                Impresionetiquetas.Printer := LabelFormat.Printer;
                                                            end;
                                                        end
                                                        else begin
                                                            Impresionetiquetas.Formato := '6';
                                                        end;
                                                        ImpresionEtiquetas."User ID" := USERID;
                                                        ImpresionEtiquetas.TextEtiqueta := 'COPIA';
                                                        ImpresionEtiquetas.TextMuestra := 'M0';
                                                        ImpresionEtiquetas.Variante := LotNoInfo2."Variant Code";
                                                        ImpresionEtiquetas.Peso := decPesoTotal;
                                                        ImpresionEtiquetas."Mov Date" := LotNoInfo2."Entry Date";
                                                        ImpresionEtiquetas.INSERT;
                                                        intcontador += 1;


                                                        intcontadorextra := 1;
                                                        FOR intBucle := 1 TO intEnvasesEnteros DO BEGIN
                                                            for intBucleInterno := 1 to BoolCantabria do begin
                                                                ImpresionEtiquetas.INIT;
                                                                ImpresionEtiquetas."No. impresion" := intcontador;
                                                                ImpresionEtiquetas."No. producto" := LotNoInfo2."Item No.";
                                                                ImpresionEtiquetas.Fecha := LotNoInfo2."Fecha de creación";
                                                                ImpresionEtiquetas.Lote := LotNoInfo2."Lot No.";
                                                                ImpresionEtiquetas.Status := LotNoInfo2.Status;
                                                                ImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
                                                                IF recItem.GET(LotNoInfo2."Item No.") THEN
                                                                    ImpresionEtiquetas.Descripcion := recItem.Description;
                                                                ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                                                                //NUEVO FORMATO BARTENDER
                                                                CompanyInfo.Reset();
                                                                CompanyInfo.get();
                                                                if CompanyInfo."Nuevo Formato Bartender" then begin
                                                                    LabelFormat.Reset();
                                                                    if LabelFormat.Get('RECHACES') then begin
                                                                        Impresionetiquetas.Formato := 'RECHACES';
                                                                        Impresionetiquetas.Printer := LabelFormat.Printer;
                                                                    end;
                                                                end
                                                                else begin
                                                                    Impresionetiquetas.Formato := '6';
                                                                end;
                                                                ImpresionEtiquetas."User ID" := USERID;
                                                                ImpresionEtiquetas.TextEtiqueta := '';
                                                                ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
                                                                ImpresionEtiquetas.Variante := LotNoInfo2."Variant Code";
                                                                ImpresionEtiquetas.Peso := DecPeso;
                                                                ImpresionEtiquetas."Mov Date" := LotNoInfo2."Entry Date";
                                                                ImpresionEtiquetas.INSERT;
                                                                intcontador += 1;
                                                                intcontadorextra += 1;
                                                            end;
                                                        END;

                                                        IF intEnvasesResto <> 0 THEN BEGIN

                                                            for intBucleInterno := 1 to BoolCantabria do begin
                                                                ImpresionEtiquetas.INIT;
                                                                ImpresionEtiquetas."No. impresion" := intcontador;
                                                                ImpresionEtiquetas."No. producto" := LotNoInfo2."Item No.";
                                                                ImpresionEtiquetas.Fecha := LotNoInfo2."Fecha de creación";
                                                                ImpresionEtiquetas.Lote := LotNoInfo2."Lot No.";
                                                                ImpresionEtiquetas.Status := LotNoInfo2.Status;
                                                                ImpresionEtiquetas."No. etiqueta" := FORMAT(intEnvasesEnteros + intEnvasesResto);
                                                                IF recItem.GET(LotNoInfo2."Item No.") THEN
                                                                    ImpresionEtiquetas.Descripcion := recItem.Description;
                                                                ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                                                                //NUEVO FORMATO BARTENDER
                                                                CompanyInfo.Reset();
                                                                CompanyInfo.get();
                                                                if CompanyInfo."Nuevo Formato Bartender" then begin
                                                                    LabelFormat.Reset();
                                                                    if LabelFormat.Get('RECHACES') then begin
                                                                        Impresionetiquetas.Formato := 'RECHACES';
                                                                        Impresionetiquetas.Printer := LabelFormat.Printer;
                                                                    end;
                                                                end
                                                                else begin
                                                                    Impresionetiquetas.Formato := '6';
                                                                end;
                                                                ImpresionEtiquetas."User ID" := USERID;
                                                                ImpresionEtiquetas.TextEtiqueta := '';
                                                                ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intEnvasesEnteros + intEnvasesResto);
                                                                ImpresionEtiquetas.Variante := LotNoInfo2."Variant Code";
                                                                ImpresionEtiquetas.Peso := decPesoResto;
                                                                ImpresionEtiquetas."Mov Date" := LotNoInfo2."Entry Date";
                                                                ImpresionEtiquetas.INSERT;
                                                                intcontador += 1;

                                                            end;
                                                        END;
                                                    end;
                                                //<--INTERNA009
                                                until LotNoInfo2.Next() = 0;
                                            end;
                                        end;
                                    END;

                                    //INVENTORY OVERVIEW
                                    InventoryOverview.RESET;
                                    InventoryOverview.SETRANGE("Item No.", lc_CambioEstado.MATCODE);
                                    InventoryOverview.SETRANGE("Variant Code", WVariant);
                                    InventoryOverview.SETRANGE("Lot No.", lc_CambioEstado.BATCHNO);
                                    IF InventoryOverview.FINDLAST THEN BEGIN
                                        // InventoryOverview.Status := EstadoNuevo;
                                        if EstadoNuevo = '2' then
                                            InventoryOverview.Analizando := FALSE;
                                        InventoryOverview.MODIFY;
                                    END;

                                    //CALIDADES
                                    //>> Añadir-Quitar Calidades
                                    IF lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME" <> '' THEN BEGIN
                                        IF lc_CambioEstado.STATUS_CALIDAD = TRUE THEN BEGIN
                                            //IF NOT lc_Calidades.GET(lc_CambioEstado.MATCODE,'',lc_CambioEstado.BATCHNO,lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME") THEN
                                            IF NOT lc_Calidades.GET(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO, lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME") THEN BEGIN
                                                lc_Calidades.INIT;
                                                lc_Calidades."Item No." := lc_CambioEstado.MATCODE;
                                                //[02]>> XGG 050119
                                                lc_Calidades."Variant Code" := WVariant;
                                                //[02]<< XGG 050219
                                                lc_Calidades."Lot No." := lc_CambioEstado.BATCHNO;
                                                lc_Calidades.Calidad := lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME";
                                                if VarItem.get(lc_CambioEstado.MATCODE) then
                                                    lc_Calidades."Descripción New" := VarItem.Description;
                                                lc_Calidades.INSERT;
                                            END;
                                        END;
                                        IF lc_CambioEstado.STATUS_CALIDAD = FALSE THEN BEGIN
                                            // IF lc_Calidades.GET(lc_CambioEstado.MATCODE,'',lc_CambioEstado.BATCHNO,lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME") THEN
                                            IF lc_Calidades.GET(lc_CambioEstado.MATCODE, WVariant, lc_CambioEstado.BATCHNO, lc_CambioEstado."SAMPLE_PROGRAMS.PROGNAME") THEN
                                                lc_Calidades.DELETE;
                                        END;
                                    END;
                                    lc_CambioEstado.NAV_DATE := WORKDATE;
                                    lc_CambioEstado."Estado Registro" := lc_CambioEstado."Estado Registro"::Procesado;
                                    lc_CambioEstado.MODIFY;

                                END;
                            END;
                        END;
                    UNTIL lc_CambioEstado.NEXT = 0;
                end;

                // GetRecords;
                // COMMIT;
                // BEGIN
                //   LoteAdmin.SETFILTER("New Status",'<>%1','');
                //   //
                //   IF VarLotes<>'' THEN
                //     VarLotes:=COPYSTR(VarLotes,1,STRLEN(VarLotes)-1);
                //   LoteAdmin.SETFILTER("Lot No.",VarLotes);
                //   //
                //   TempLastRec := LoteAdmin;
                //   TempLotSerialNoInformation.RESET;
                //   TempLotSerialNoInformation.DELETEALL;
                //   IF LoteAdmin.FINDSET THEN
                //     REPEAT
                //       TempLotSerialNoInformation.COPY(LoteAdmin);
                //       TempLotSerialNoInformation.INSERT;
                //     UNTIL LoteAdmin.NEXT = 0;
                //   LoteAdmin.RESET;
                //   LotStatusMgt.CheckQualityRating(TempLotSerialNoInformation);
                //   LotStatusMgt.PostBatch(TempLotSerialNoInformation);
                //   GetRecords;
                //   LoteAdmin := TempLastRec;
                // END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        lc_CambioEstado: Record 50016;
        lc_Item: Record 27;
        lc_Lote: Record 6505;
        lc_Company: Record 79;


        TempLastRec: Record 50016 temporary;
        // TempLotSerialNoInformation: Record 5034622 temporary;
        // LotStatusMgt: Codeunit 5034605;
        lc_Calidades: Record 50022;
        "/////////////////////////////////////////////////////////////////": Integer;
        LoteAdmin: Record 50021 temporary;
        FiltroVacio: Code[10];
        FiltroBooVacio: Boolean;
        Text001: Label 'Post Changes?';
        VarLotes: Text;
        RecVARLote: Record 50015;
        WVariant: Code[10];
        EstadoDisponible: Record "Lot-/ Serial No. Status";
        EstadoNuevo: Code[20];
        InfoLote: Record 6505;
        InfoLote2: Record 6505;

    // procedure GetRecords()
    // var
    //     LotSerialNoFilters: Record 5034696;
    //     LotStatusMgt: Codeunit 5034605;
    // begin
    //     FiltroBooVacio:=FALSE;
    //     LotStatusMgt.GetLotSNInfos(FiltroVacio,FiltroVacio,FiltroVacio,FiltroVacio,FiltroVacio,FiltroVacio,
    //                  FiltroVacio,FiltroBooVacio,LoteAdmin);
    //     IF LotSerialNoFilters.GET(USERID) THEN
    //      LotSerialNoFilters.DELETE;
    // end;
}

