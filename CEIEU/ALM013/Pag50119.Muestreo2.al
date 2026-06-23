page 50119 "Muestreo 2"
{

    Caption = 'Sampling 2';
    DataCaptionFields = "Lot No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Inventory Overview";
    SourceTableView = SORTING("Item No.", "Variant Code", "Serial No.", "Lot No.", "Location Code", "Bin Code");

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Editable = false;
                field("Item No."; "Item No.")
                {
                    StyleExpr = LineStyle;
                }
                field("Item Description"; "Item Description")
                {
                    StyleExpr = LineStyle;
                }
                field("Location Code"; "Location Code")
                {
                    StyleExpr = LineStyle;
                }
                field("Bin Code"; "Bin Code")
                {
                    StyleExpr = LineStyle;
                }
                field("Lot No."; "Lot No.")
                {
                    StyleExpr = LineStyle;
                }
                field("Lot No. Trading Unit"; "Lot No. Trading Unit")
                {
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field("Trading Unit No."; "Trading Unit No.")
                {
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field(Quantity; ItemQuantity)
                {
                    StyleExpr = LineStyle;
                }
                // field("Quantity (Base)"; "Quantity (Base)")
                // {
                //     StyleExpr = LineStyle;
                //     Visible = false;
                // }
                // field("Qty. Picked";"Qty. Picked")
                // {
                //     StyleExpr = LineStyle;
                // }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field("Status New"; "Status New")
                {
                    StyleExpr = LineStyle;
                }
                field("Entry Date"; "Entry Date")
                {
                    StyleExpr = LineStyle;
                }
                field("Expiration Date"; "Expiration Date")
                {
                    StyleExpr = LineStyle;
                }
                field("Variant Code"; "Variant Code")
                {
                    StyleExpr = LineStyle;
                }
                field("External Lot No. New"; "External Lot No. New")
                {
                    StyleExpr = LineStyle;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    StyleExpr = LineStyle;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    StyleExpr = LineStyle;
                }
                field("Serial No."; "Serial No.")
                {
                    StyleExpr = LineStyle;
                }
                field("Warranty Date"; "Warranty Date")
                {
                    StyleExpr = LineStyle;
                }
                field("Fecha retest New"; "Fecha retest New")
                {
                    StyleExpr = LineStyle;
                }
                field("Quarantine Date"; "Quarantine Date")
                {
                    StyleExpr = LineStyle;
                }
                field("Availability Date"; "Availability Date")
                {
                    StyleExpr = LineStyle;
                }
            }
            grid("1")
            {
                field(g_blnCoA; g_blnCoA)
                {
                    Caption = 'CoA';
                    Editable = NoMuestreable;
                }
                field(g_blnSobrepressio; g_blnSobrepressio)
                {
                    Caption = 'Sampling room overpressure';
                    Editable = NoMuestreable;
                }
            }
            grid("2")
            {
                field(g_txtObservaciones; g_txtObservaciones)
                {
                    Caption = 'Observations';
                    MultiLine = true;
                    Editable = NoMuestreable;
                }
            }
            grid("3")
            {
                field("Número de muestras"; g_intMuestras)
                {
                    Caption = 'Number of samples';
                    Editable = NoMuestreable;

                    trigger OnValidate()
                    var
                        recConfigMuestras: Record 50033;
                    begin
                        //BUSCAR TEXTO IMPRESIÓN MUESTRAS
                        recConfigMuestras.RESET;
                        IF recConfigMuestras.GET(g_intMuestras) THEN
                            g_txtImpresion := '1';
                    end;
                }
                field("Impresion muestras"; g_txtImpresion)
                {
                    Editable = NoMuestreable;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        recConfigMuestras: Record 50033;
        ItemVariant: Record 5401;
        Item: Record 27;
        ItemVendor: Record "Item Vendor Moehs";
        SamplingRules: Record "Sampling Rules";
        WarehouseSetup: Record "Warehouse Setup";
        LotNoInformation: Record "Lot No. Information";
        ItemUOM: Record "Item Unit of Measure";
        QtyExtra: Decimal;
        ILE: record "Item Ledger Entry";
        ILE2: record "Item Ledger Entry";
        PurchReceiptLine: record "Purch. Rcpt. Line";
        ReglaMuestreo: Record "Sampling Rules";
        DocumentNo: Code[20];
        VarX: Integer;



    begin
        // >> #QMW17.10.00.02:T100
        UpdateLineColor;
        // >> #QMW17.10.00.02:T100

        g_intEnvases := 1;
        g_intMuestras := 1;
        g_intEnvasesQC := 1;

        if Item.GET("Item No.") then begin
            IF Item."Inventory Posting Group" = 'PI' THEN
                g_intMuestras := 1;
        end;



        //calcular muestras
        VarX := 0;


        // VarInfoLote.get(rec."Item No.", rec."Variant Code", rec."Lot No.");
        g_intEnvases := VarInfoLote."Nº Envases almacén";

        if not Item."NO Muestreable" then begin
            ILE.reset;
            ile.SetRange(ile."Document Type", ile."Document Type"::"Purchase Receipt");
            ile.setrange("Item No.", rec."Item No.");
            ile.setrange("Variant Code", rec."Variant Code");
            ile.SetRange("Lot No.", rec."Lot No.");
            ile.SetRange("Location Code", "Location Code");
            if ile.FindLast() then begin
                DocumentNo := ILE."Document No.";

                PurchReceiptLine.get(ile."Document No.", ile."Document Line No.");



                ItemVendor.get(PurchReceiptLine."Buy-from Vendor No.", rec."Item No.", '', ile."Manufacturer Code");
                ItemVendor.TestField("Sampling Rules");
                g_samplingRule := ItemVendor."Sampling Rules";

                //SI ES NIVEL 4 HACER CÁCLULO INTERMEDIO
                ReglaMuestreo.Reset();
                if ReglaMuestreo.Get(g_samplingRule) then begin
                    if ReglaMuestreo.SamplingRule = ReglaMuestreo.SamplingRule::x then begin
                        // ILE2.reset;
                        // ILE2.SetRange(ILE2."Document Type", ILE2."Document Type"::"Purchase Receipt");
                        // ILE2.setrange("Item No.", rec."Item No.");
                        // ILE2.setrange("Variant Code", rec."Variant Code");
                        // ILE2.SetRange("Location Code", "Location Code");
                        // ILE2.SetRange("Document No.", DocumentNo);
                        // VarX := ILE2.Count;
                        //CÁLCULO DE X DEPENDIENDO DE LO QUE HAY EN EL CAMPO Nº ENVASES MUESTRA QUE A SU VEZ SE HA CALCULADO EN LA RECEPCIÓN
                        IF LotNoInformation.GET("Item No.", "Variant Code", "Lot No.") then begin
                            VarX := LotNoInformation."Nº Envases muestra";
                        end;
                    end;
                end;
            end
            else begin
                g_samplingRule := 'NIVEL 1';
            end;
            NoMuestreable := true;

            CalculateSampling(g_samplingRule, g_intEnvases, g_intMuestras, g_intEnvasesQC, VarX);
        end
        else begin
            //g_samplingRule := 'NIVEL 1';
            NoMuestreable := false;
            g_blnCoA := true;
            g_blnSobrepressio := true;
            g_txtObservaciones := 'NO MUESTREABLE';
            // g_intEnvases := 1; //Nº DE ENVASES EN NO MUESTREABLE SON LOS QUE ENTRAN EN RECEPCIÓN
            g_intMuestras := 1;
            g_intEnvasesQC := 1;
        end;

        //CalculateSampling(g_samplingRule, g_intEnvases, g_intMuestras, g_intEnvasesQC, VarX);
        g_txtImpresion := format(g_intEnvasesQC);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        recItem: Record 27;
        //recDMSEntry: Record 5306017;
        url_1: Text;
        url_2: Text;
        recAuditoriaMuestras: Record 50048;
        intNoMov: Integer;
        LotNoInformation: Record 6505;
        InventorySetup: Record "Inventory Setup";
        CDCDoc: Record "CDC Document";
        DocumentName: Code[30];
        CDCSetup: Record "CDC Document Capture Setup";
        CDCFile: Record "CDC Temp File";
        Company: Record "Company Information";
        Text001: Label 'Have you read the manual?';
    begin




        //prueba concreta
        IF CloseAction = ACTION::LookupOK THEN BEGIN
            //validaciones
            IF NOT g_blnCoA OR NOT g_blnSobrepressio THEN begin
                ERROR(Text003);
            end;

            if not g_blnSobrepressio then begin
                Company.SetRange(Name, CompanyName);
                if Company.FindFirst() then begin
                    if not Company."Muestreo Check Cantabria" then
                        Error(Text004);
                end;
            end;

            //guardar observaciones en info lote
            IF g_txtObservaciones <> '' THEN BEGIN
                IF LotNoInformation.GET("Item No.", "Variant Code", "Lot No.") THEN BEGIN
                    LotNoInformation.Observaciones := g_txtObservaciones;
                    LotNoInformation.MODIFY;
                END;
            END;
            //-297
            IF LotNoInformation.GET("Item No.", "Variant Code", "Lot No.") THEN BEGIN
                LotNoInformation.CoA := g_blnCoA;
                LotNoInformation."Sobrepresión sala muestreo" := g_blnSobrepressio;
                LotNoInformation.Muestra := TRUE;
                LotNoInformation.MODIFY;
            END;
            //+297     

            //testear muestras
            // IF g_intMuestras = 0 THEN
            //     ERROR(Text002);

            //Insertar LIMS
            InsertarLIMS();
            UpdateInfoLote();


            //Buscar documento DMS para el producto
            recItem.SETRANGE("No.", "Item No.");
            recItem.FINDFIRST;

            //ABRIR MANUAL DE DOCUMENT CAPTURE
            recItem.SETRANGE("No.", "Item No.");
            recItem.FINDFIRST;

            CDCDoc.Reset();
            InventorySetup.Get();
            CDCDoc.SetRange("Document Category Code", InventorySetup."Categoría Manuales");
            CDCDoc.SetRange("Source Record No.", "Item No.");
            if CDCDoc.FindFirst() then begin
                CDCDoc.OpenPdfFile();
                //preguntar si ha léido el manual
                IF CONFIRM(Text001, TRUE) THEN BEGIN
                    //guardar registro en la tabla de auditoría
                    recAuditoriaMuestras.RESET;
                    IF recAuditoriaMuestras.FINDLAST THEN
                        intNoMov := recAuditoriaMuestras."Nº mov." + 1
                    ELSE
                        intNoMov := 1;
                    recAuditoriaMuestras.INIT;
                    recAuditoriaMuestras."Nº mov." := intNoMov;
                    recAuditoriaMuestras."User ID" := g_codUsario;
                    recAuditoriaMuestras."Fecha/Hora registro" := CURRENTDATETIME;
                    recAuditoriaMuestras.Producto := "Item No.";
                    recAuditoriaMuestras.Variante := "Variant Code";
                    recAuditoriaMuestras."Ha leído manual" := TRUE;
                    recAuditoriaMuestras."Nº lote" := "Lot No.";
                    recAuditoriaMuestras."Nº muestras" := g_intMuestras;
                    recAuditoriaMuestras."Etiquetas imprimidas" := TRUE;
                    recAuditoriaMuestras.INSERT;
                    if NoMuestreable then begin
                        //Lanzar impresión de etiquetas
                        COMMIT;
                        ImpresionEtiquetas2;
                    end;
                END ELSE BEGIN
                    //guardar registro en la tabla de auditoría
                    recAuditoriaMuestras.RESET;
                    IF recAuditoriaMuestras.FINDLAST THEN
                        intNoMov := recAuditoriaMuestras."Nº mov." + 1
                    ELSE
                        intNoMov := 1;
                    recAuditoriaMuestras.INIT;
                    recAuditoriaMuestras."Nº mov." := intNoMov;
                    recAuditoriaMuestras."User ID" := g_codUsario;
                    recAuditoriaMuestras."Fecha/Hora registro" := CURRENTDATETIME;
                    recAuditoriaMuestras.Producto := "Item No.";
                    recAuditoriaMuestras.Variante := "Variant Code";
                    recAuditoriaMuestras."Ha leído manual" := FALSE;
                    recAuditoriaMuestras."Nº lote" := "Lot No.";
                    recAuditoriaMuestras."Nº muestras" := 0;
                    recAuditoriaMuestras."Etiquetas imprimidas" := FALSE;
                    recAuditoriaMuestras.INSERT;

                    //se vuelve a poner a false lo de muestra en caso de no haber leído el manual
                    g_intMuestras := 0;
                    LotNoInformation.Muestra := false;
                    LotNoInformation.MODIFY;

                END;
            end
            else begin
                Message(Text001);
                //guardar registro en la tabla de auditoría
                recAuditoriaMuestras.RESET;
                IF recAuditoriaMuestras.FINDLAST THEN
                    intNoMov := recAuditoriaMuestras."Nº mov." + 1
                ELSE
                    intNoMov := 1;
                recAuditoriaMuestras.INIT;
                recAuditoriaMuestras."Nº mov." := intNoMov;
                recAuditoriaMuestras."User ID" := g_codUsario;
                recAuditoriaMuestras."Fecha/Hora registro" := CURRENTDATETIME;
                recAuditoriaMuestras.Producto := "Item No.";
                recAuditoriaMuestras.Variante := "Variant Code";
                recAuditoriaMuestras."Ha leído manual" := FALSE;
                recAuditoriaMuestras."Nº lote" := "Lot No.";
                recAuditoriaMuestras."Nº muestras" := 0;
                recAuditoriaMuestras."Etiquetas imprimidas" := TRUE;
                recAuditoriaMuestras.INSERT;

                if NoMuestreable then begin
                    //Lanzar impresión de etiquetas
                    COMMIT;
                    ImpresionEtiquetas2;
                end;

            end;


        END;
        //+001

    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        IntroducirRFID: Page "Introducir RFID";
        UsuarioRFID: Record "Usuarios RFID";
        Text003_RFID: Label 'You are not authorized to receive';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        Text003: Label 'Canceled process';
        Text004: Label 'You must validate yourself as a user';
    begin
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        g_codUsario := ScannerPage.GetUsuario();
                    end;
                    if g_codUsario = '' then begin
                        Error(Text003);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);

                            g_codUsario := UsuarioRFID."User Name";
                        end
                        else
                            Error(Text004);
                    end
                    else begin
                        if g_codUsario = '' then
                            Error(Text004);
                    end;
                end;
            end
            else begin
                g_codUsario := UserId;
            end;
        end;
    end;

    var
        LineStyle: Text;
        g_intMuestras: Integer;
        Text001: Label 'Do you confirm that you have read the manual?';
        Text002: Label 'You must report the number of samples.';
        g_txtImpresion: Text;
        g_MuestrasTotales: Integer;
        g_blnCoA: Boolean;
        g_blnSobrepressio: Boolean;
        g_txtObservaciones: Text[250];
        Text003: Label 'You must confirm checks';
        Text004: Label 'You must confirm the sampling room overpressure check.';
        g_codUsario: Text;
        g_intEnvasesQC: integer;
        g_intEnvases: integer;
        g_samplingRule: Code[50];
        NoMuestreable: Boolean;
        VarInfoLote: Record "Lot No. Information";

    procedure UpdateLineColor()
    var
        LotSerialNoStatus: Record "Lot-/ Serial No. Status";
        ColorCode: Record "Color Code";
    begin
        // >> #QMW17.10.00.02:T100
        IF NOT LotSerialNoStatus.GET("Status New") THEN BEGIN
            CLEAR(LotSerialNoStatus);
        END;

        IF NOT ColorCode.GET(LotSerialNoStatus."Color Code") THEN BEGIN
            CLEAR(ColorCode);
        END;

        LineStyle := FindLineStyle(ColorCode);
        // << #QMW17.10.00.02:T100
    end;

    procedure FindLineStyle(ColorCode: Record "Color Code") Style: Text
    begin
        // >> #QMW17.10.00.02:T100
        WITH ColorCode DO BEGIN
            CASE "Color Name" OF
                "Color Name"::black:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Strong';
                        END ELSE BEGIN
                            Style := 'Standard';
                        END;
                    END;
                "Color Name"::blue:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'StrongAccent';
                        END ELSE BEGIN
                            Style := 'StandardAccent';
                        END;
                    END;
                "Color Name"::red:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Unfavorable';
                        END ELSE BEGIN
                            Style := 'Attention';
                        END;
                    END;
                "Color Name"::green:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Favorable';
                        END ELSE BEGIN
                            Style := 'Favorable';
                        END;
                    END;
                "Color Name"::yellow:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Ambiguous';
                        END ELSE BEGIN
                            Style := 'Ambiguous';
                        END;
                    END;
            END;
        END;
        // << #QMW17.10.00.02:T100
    end;

    procedure GetMuestras(): Integer
    begin
        EXIT(g_intMuestras);
    end;

    procedure GetRegistro(): Integer
    begin
        EXIT("Entry No.");
    end;

    local procedure ImpresionEtiquetas()
    var
        txtImpresion: Text;
        intPos: Integer;
        intEtiquetas: Integer;
        intMuestras: Integer;
        intPos2: Integer;
        intLlamada: Integer;
        contadorMuestras: Integer;
        intNoM: Integer;
        intNumber: Integer;
        MuestraInicial: Integer;
        MuestraFinal: Integer;
        TotalMuestras: Integer;
        intBucle: Integer;
        g_recImpresionEtiquetas: Record 50009;
        contador: Integer;
        WItem: Record 27;
        InfoLote: Record "Lot No. Information";
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
    begin
        //TestImpresionEtiquetas;

        Database.SelectLatestVersion();

        g_recImpresionEtiquetas.RESET;
        IF g_recImpresionEtiquetas.FINDLAST THEN
            contador := g_recImpresionEtiquetas."No. impresion" + 1
        ELSE
            contador := 1;

        intNoM := 1;
        contadorMuestras := 1;
        intNumber := 1;


        REPEAT
            intPos := STRPOS(g_txtImpresion, ';');
            IF intPos <> 0 THEN
                txtImpresion := COPYSTR(g_txtImpresion, 1, intPos - 1)
            ELSE
                txtImpresion := g_txtImpresion;

            intPos2 := STRPOS(txtImpresion, '/');
            EVALUATE(intEtiquetas, COPYSTR(txtImpresion, 1, intPos2 - 1));
            EVALUATE(intMuestras, COPYSTR(txtImpresion, intPos2 + 1));
            intLlamada := 0;

            REPEAT
                MuestraInicial := contadorMuestras;
                MuestraFinal := contadorMuestras + intMuestras - 1;
                TotalMuestras := g_intMuestras;
                FOR intBucle := MuestraInicial TO MuestraFinal DO BEGIN

                    g_recImpresionEtiquetas.INIT;
                    g_recImpresionEtiquetas."No. impresion" := contador;
                    g_recImpresionEtiquetas."No. producto" := "Item No.";
                    g_recImpresionEtiquetas.Fecha := WORKDATE;
                    g_recImpresionEtiquetas.Lote := "Lot No.";
                    g_recImpresionEtiquetas.Status := "Status New";
                    g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intNumber);
                    IF WItem.GET("Item No.") THEN
                        g_recImpresionEtiquetas.Descripcion := WItem.Description;
                    g_recImpresionEtiquetas."Total etiquetas" := g_intMuestras;
                    //NUEVO FORMATO BARTENDER
                    CompanyInfo.Reset();
                    CompanyInfo.get();
                    if CompanyInfo."Nuevo Formato Bartender" then begin
                        LabelFormat.Reset();
                        if LabelFormat.Get('MUESTRA_ENVASE') then begin
                            g_recImpresionEtiquetas.Formato := 'MUESTRA_ENVASE';
                            g_recImpresionEtiquetas.Printer := LabelFormat.Printer;
                        end;
                    end
                    else begin
                        g_recImpresionEtiquetas.Formato := '2';
                    end;

                    g_recImpresionEtiquetas."User ID" := g_codUsario;
                    g_recImpresionEtiquetas.TextEtiqueta := STRSUBSTNO('%1/%2', intBucle, TotalMuestras);
                    //TEXTMUESTRA DEPENDIENDO DEL SAMPLING RULE
                    if g_intEnvasesQC = 1 then begin
                        if CompanyInfo."Country/Region Code" = 'BE' then
                            g_recImpresionEtiquetas.TextMuestra := 'EM'
                        else
                            g_recImpresionEtiquetas.TextMuestra := 'MC';
                    end
                    else
                        g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intNumber);
                    g_recImpresionEtiquetas.Variante := "Variant Code";
                    InfoLote.Reset();
                    if InfoLote.Get("Item No.", "Variant Code", "Lot No.") then begin
                        if InfoLote."En Homologación" then
                            g_recImpresionEtiquetas.Homologacion := true;
                    end;
                    g_recImpresionEtiquetas.INSERT;
                    intNumber += 1;
                    contador += 1;
                END;
                contadorMuestras := contadorMuestras + intMuestras;
                intLlamada += 1;
                intNoM += 1;
            UNTIL intLlamada = intEtiquetas;
            g_txtImpresion := COPYSTR(g_txtImpresion, intPos + 1);
        UNTIL intPos = 0;

        FOR intBucle := 1 TO g_intEnvasesQC DO BEGIN
            g_recImpresionEtiquetas.INIT;
            g_recImpresionEtiquetas."No. impresion" := contador;
            g_recImpresionEtiquetas."No. producto" := "Item No.";
            g_recImpresionEtiquetas.Fecha := WORKDATE;
            g_recImpresionEtiquetas.Lote := "Lot No.";
            g_recImpresionEtiquetas.Status := "Status New";
            g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
            IF WItem.GET("Item No.") THEN
                g_recImpresionEtiquetas.Descripcion := WItem.Description;
            g_recImpresionEtiquetas."Total etiquetas" := g_intEnvasesQC;
            //NUEVO FORMATO BARTENDER
            CompanyInfo.Reset();
            CompanyInfo.get();
            if CompanyInfo."Nuevo Formato Bartender" then begin
                LabelFormat.Reset();
                if LabelFormat.Get('MUESTRA_LABORATORIO') then begin
                    g_recImpresionEtiquetas.Formato := 'MUESTRA_LABORATORIO';
                    g_recImpresionEtiquetas.Printer := LabelFormat.Printer;
                end;
            end
            else begin
                g_recImpresionEtiquetas.Formato := '5';
            end;
            g_recImpresionEtiquetas."User ID" := g_codUsario;
            g_recImpresionEtiquetas.TextEtiqueta := '';

            //TEXTMUESTRA DEPENDIENDO DEL SAMPLING RULE
            if g_intEnvasesQC = 1 then begin
                if CompanyInfo."Country/Region Code" = 'BE' then
                    g_recImpresionEtiquetas.TextMuestra := 'EM'
                else
                    g_recImpresionEtiquetas.TextMuestra := 'MC';
            end
            else
                g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intNumber);
            g_recImpresionEtiquetas.Variante := "Variant Code";
            InfoLote.Reset();
            if InfoLote.Get("Item No.", "Variant Code", "Lot No.") then begin
                if InfoLote."En Homologación" then
                    g_recImpresionEtiquetas.Homologacion := true;
            end;
            g_recImpresionEtiquetas.INSERT;
            contador += 1;
        END;

    end;


    local procedure ImpresionEtiquetas2()
    var
        txtImpresion: Text;
        intPos: Integer;
        intEtiquetas: Integer;
        intMuestras: Integer;
        intPos2: Integer;
        intLlamada: Integer;
        contadorMuestras: Integer;
        intNoM: Integer;
        intNumber: Integer;
        MuestraInicial: Integer;
        MuestraFinal: Integer;
        TotalMuestras: Integer;
        intBucle: Integer;
        g_recImpresionEtiquetas: Record 50009;
        contador: Integer;
        WItem: Record 27;
        InfoLote: Record "Lot No. Information";
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
    begin
        //CÁLCULO NÚMERO DE ETIQUETAS BASADO EN EL CÁLCULO DE REGLAS DE MUESTREO NUEVO
        Database.SelectLatestVersion();
        g_recImpresionEtiquetas.RESET;
        IF g_recImpresionEtiquetas.FINDLAST THEN
            contador := g_recImpresionEtiquetas."No. impresion" + 1
        ELSE
            contador := 1;

        intNoM := 1;
        contadorMuestras := 1;
        intNumber := 1;

        //ETIQUETAS ENVASES (GRANDES) BASADAS EN EL CAMPO g_intEnvases
        MuestraInicial := contadorMuestras;
        MuestraFinal := contadorMuestras + intMuestras - 1;
        TotalMuestras := g_intMuestras;
        FOR intBucle := 1 TO g_intMuestras DO BEGIN

            g_recImpresionEtiquetas.INIT;
            g_recImpresionEtiquetas."No. impresion" := contador;
            g_recImpresionEtiquetas."No. producto" := "Item No.";
            g_recImpresionEtiquetas.Fecha := WORKDATE;
            g_recImpresionEtiquetas.Lote := "Lot No.";
            g_recImpresionEtiquetas.Status := "Status New";
            g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
            IF WItem.GET("Item No.") THEN
                g_recImpresionEtiquetas.Descripcion := WItem.Description;
            g_recImpresionEtiquetas."Total etiquetas" := g_intMuestras;
            //NUEVO FORMATO BARTENDER
            CompanyInfo.Reset();
            CompanyInfo.get();
            if CompanyInfo."Nuevo Formato Bartender" then begin
                LabelFormat.Reset();
                if LabelFormat.Get('MUESTRA_ENVASE') then begin
                    g_recImpresionEtiquetas.Formato := 'MUESTRA_ENVASE';
                    g_recImpresionEtiquetas.Printer := LabelFormat.Printer;
                end;
            end
            else begin
                g_recImpresionEtiquetas.Formato := '2';
            end;

            g_recImpresionEtiquetas."User ID" := g_codUsario;
            g_recImpresionEtiquetas.TextEtiqueta := STRSUBSTNO('%1/%2', intBucle, TotalMuestras);
            //TEXTMUESTRA DEPENDIENDO DEL SAMPLING RULE
            if g_intEnvasesQC = 1 then begin
                if CompanyInfo."Country/Region Code" = 'BE' then
                    g_recImpresionEtiquetas.TextMuestra := 'EM'
                else
                    g_recImpresionEtiquetas.TextMuestra := 'MC';
            end
            else
                g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
            g_recImpresionEtiquetas.Variante := "Variant Code";

            if VarInfoLote."En Homologación" then
                g_recImpresionEtiquetas.Homologacion := true;

            g_recImpresionEtiquetas.INSERT;
            contador += 1;
        END;

        //ETIQUETAS LABORATORIO (PEQUEÑAS) BASADAS EN EL CAMPO g_intEnvasesQC
        FOR intBucle := 1 TO g_intEnvasesQC DO BEGIN
            g_recImpresionEtiquetas.INIT;
            g_recImpresionEtiquetas."No. impresion" := contador;
            g_recImpresionEtiquetas."No. producto" := "Item No.";
            g_recImpresionEtiquetas.Fecha := WORKDATE;
            g_recImpresionEtiquetas.Lote := "Lot No.";
            g_recImpresionEtiquetas.Status := "Status New";
            g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
            IF WItem.GET("Item No.") THEN
                g_recImpresionEtiquetas.Descripcion := WItem.Description;
            g_recImpresionEtiquetas."Total etiquetas" := g_intEnvasesQC;
            //NUEVO FORMATO BARTENDER
            CompanyInfo.Reset();
            CompanyInfo.get();
            if CompanyInfo."Nuevo Formato Bartender" then begin
                LabelFormat.Reset();
                if LabelFormat.Get('MUESTRA_LABORATORIO') then begin
                    g_recImpresionEtiquetas.Formato := 'MUESTRA_LABORATORIO';
                    g_recImpresionEtiquetas.Printer := LabelFormat.Printer;
                end;
            end
            else begin
                g_recImpresionEtiquetas.Formato := '5';
            end;
            g_recImpresionEtiquetas."User ID" := g_codUsario;
            g_recImpresionEtiquetas.TextEtiqueta := '';

            //TEXTMUESTRA DEPENDIENDO DEL SAMPLING RULE
            if g_intEnvasesQC = 1 then begin
                if CompanyInfo."Country/Region Code" = 'BE' then
                    g_recImpresionEtiquetas.TextMuestra := 'EM'
                else
                    g_recImpresionEtiquetas.TextMuestra := 'MC';
            end
            else
                g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intNumber);
            g_recImpresionEtiquetas.Variante := "Variant Code";
            if VarInfoLote."En Homologación" then
                g_recImpresionEtiquetas.Homologacion := true;

            g_recImpresionEtiquetas.INSERT;
            contador += 1;
        END;
    end;

    local procedure TestImpresionEtiquetas()
    var
        txtImpresion: Text;
        intPos: Integer;
        intEtiquetas: Integer;
        intMuestras: Integer;
        intPos2: Integer;
        txtImpresionTest: Text;
        intTotal: Integer;
        Text001: Label 'Number of impressions %1 does not match number of samples %2';
    begin
        txtImpresionTest := g_txtImpresion;

        REPEAT
            intPos := STRPOS(txtImpresionTest, ';');
            IF intPos <> 0 THEN
                txtImpresion := COPYSTR(txtImpresionTest, 1, intPos - 1)
            ELSE
                txtImpresion := txtImpresionTest;

            intPos2 := STRPOS(txtImpresion, '/');
            EVALUATE(intEtiquetas, COPYSTR(txtImpresion, 1, intPos2 - 1));
            EVALUATE(intMuestras, COPYSTR(txtImpresion, intPos2 + 1));
            txtImpresionTest := COPYSTR(txtImpresionTest, intPos + 1);
            intTotal := intTotal + (intEtiquetas * intMuestras);
            g_MuestrasTotales += intEtiquetas;
        UNTIL intPos = 0;

        IF intTotal <> g_intMuestras THEN
            ERROR(Text001, intTotal, g_intMuestras);
    end;

    procedure CalculateSampling(Sampling: Code[20]; Envases: Integer; var Etiquetas: integer; var EnvasesQC: integer; Var_X: Integer)
    var
        SamplingRules: Record "Sampling Rules";
        WarehouseSetup: Record "Warehouse Setup";
    begin
        SamplingRules.Get(Sampling);
        //SamplingRules.TestField(PackagesQC);
        if SamplingRules.PackagesQC = SamplingRules.PackagesQC::" " then
            EnvasesQC := 0;
        if SamplingRules.PackagesQC = SamplingRules.PackagesQC::"1" then
            EnvasesQC := 1;
        if SamplingRules.PackagesQC = SamplingRules.PackagesQC::n then
            EnvasesQC := Envases;
        if SamplingRules.PackagesQC = SamplingRules.PackagesQC::"n+1" then begin
            if Envases = 1 then
                EnvasesQC := 1
            else
                EnvasesQC := ROUND(POWER(Envases, 1 / 2), 1, '=') + 1;
        end;
        if SamplingRules.PackagesQC = SamplingRules.PackagesQC::x then
            EnvasesQC := Var_X;

        //SamplingRules.TestField(SamplingRule);
        if SamplingRules.SamplingRule = SamplingRules.SamplingRule::" " then
            Etiquetas := 0;
        if SamplingRules.SamplingRule = SamplingRules.SamplingRule::n then
            Etiquetas := Envases;
        if SamplingRules.SamplingRule = SamplingRules.SamplingRule::"n+1" then begin
            if Envases = 1 then
                Etiquetas := 1
            else
                Etiquetas := ROUND(POWER(Envases, 1 / 2), 1, '=') + 1;
        end;
        if SamplingRules.SamplingRule = SamplingRules.SamplingRule::x then begin
            //CÁLCULO SEGÚN LOTES PROVEEDOR
            Etiquetas := Var_X;
        end;
    end;

    procedure InsertarLIMS()
    var
        LotNoInfo: Record "Lot No. Information";
        lc_Raiz: Decimal;
        lc_RaizRedondeo: Decimal;
        lc_RaizInteger: Integer;
        lc_EntradaLote: Record "Entrada Lote Interface LIMS";
        lc_NumMov: Integer;
        lc_CompanyInf: Record "Company Information";
        lc_Item: Record Item;
        PurchRcptHeader: Record 120;
        RecordURL: Record "Purchase Header";
        URLText: Text;
        ItemVariant: record "Item Variant";
        intPallets: integer;
        lc_Location: record Location;
        Tiposdeenvase: record "Tipos de envase";
        ILE: record "Item Ledger Entry";
        PurchReceiptLine: record "Purch. Rcpt. Line";
        CodProd: Text;
        RetestDate: Date;
    begin

        lc_CompanyInf.GET;
        lc_Item.GET("Item No.");
        lc_Location.GET("Location Code");



        //LotNoInfo.get(rec."Item No.", rec."Variant Code", rec."Lot No.");


        //Entrada datos tabla Starlims
        IF (ItemQuantity >= 0) AND
           (lc_CompanyInf."Alias LIMS" <> '') AND
           (lc_Item."Gestionar con LIMS") AND
           (lc_Location."Gestionar con LIMS")
        THEN BEGIN

            IF lc_EntradaLote.FINDLAST THEN
                lc_NumMov += lc_EntradaLote."Nº mov" + 1
            ELSE
                lc_NumMov := 1;

            lc_EntradaLote.INIT;
            lc_EntradaLote."Nº mov" := lc_NumMov;
            lc_EntradaLote.PLANT := lc_CompanyInf."Alias LIMS";
            lc_EntradaLote.TYPE := FORMAT(lc_Item.Clasificación);
            lc_EntradaLote.MATCODE := "Item No.";
            lc_EntradaLote.SAMPLEGROUPNAME := lc_Item.Description;
            lc_EntradaLote.BATCHNO := "Lot No.";
            lc_EntradaLote.OPENDATE := VarInfoLote."Fecha de creación";
            lc_EntradaLote.ESTIMATED_VOL := ItemQuantity;
            lc_EntradaLote.ESTIMATEDVOL_UNITS := FORMAT("Unit of Measure Code");
            lc_EntradaLote.VARIANT := "Variant Code";
            if g_intEnvasesQC = 0 then
                lc_EntradaLote.NUM_CONTAINERS := 1
            else
                lc_EntradaLote.NUM_CONTAINERS := g_intEnvasesQC;

            // IF (g_intEnvases = 1) OR (lc_Item."Inventory Posting Group" = 'PI') THEN
            //     lc_RaizInteger := 1
            // ELSE BEGIN
            //     lc_Raiz := POWER(g_intEnvases, 1 / 2);
            //     lc_RaizRedondeo := ROUND(lc_Raiz, 0.01, '=');
            //     IF (lc_RaizRedondeo MOD 1) <= 0.44 THEN
            //         lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '<')) + 1
            //     ELSE
            //         lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '>')) + 1;
            // END;
            lc_EntradaLote.X_ENVASEALMACEN := format(g_intEnvases);

            //-328 QUITAR DESARROLLO 2358. 28.09.22 se vuelve a activar para pruebas.(estaba funcionando mal)
            //-238
            //Si hay variante, el cálculo de etiquetas se hace con parámetroc onfigurado en la tabla de variantes.

            IF "Variant Code" <> '' THEN BEGIN
                ItemVariant.GET("Item No.", "Variant Code");
                if ItemVariant."Num. Env Pallet" <> 0 then
                    intPallets := ROUND(g_intEnvases / ItemVariant."Num. Env Pallet", 1, '>')
                else
                    intPallets := 1;
                lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por embalaje" * intPallets);
                if lc_EntradaLote.NUM_LABELS = '0' then
                    lc_EntradaLote.NUM_LABELS := '1';
            END
            else begin
                lc_EntradaLote.NUM_LABELS := '1';
            end;



            lc_EntradaLote.SUPPBATCHNO := VarInfoLote."External Lot No.";
            //EN EL CASO DE MMPP HAY QUE AÑADIR EL NÚMERO DE PROVEEDOR
            ILE.reset;
            ILE.SetRange(ILE."Document Type", ILE."Document Type"::"Purchase Receipt");
            ILE.setrange("Item No.", rec."Item No.");
            ILE.setrange("Variant Code", rec."Variant Code");
            ILE.SetRange("Lot No.", rec."Lot No.");
            ILE.SetRange("Location Code", "Location Code");
            if ILE.FindFirst() then begin
                lc_EntradaLote.SUPPCODE := ILE."Source No.";
            end;


            lc_EntradaLote.XMANUFACTURAR_SUPP := VarInfoLote."Manufacturer Code";
            lc_EntradaLote.X_FAB_HOMO := VarInfoLote."En Homologación";
            lc_EntradaLote.NAV_DATE := WORKDATE;
            lc_EntradaLote."Estado Registro" := lc_EntradaLote."Estado Registro"::Pendiente;
            lc_EntradaLote."Tipo registro" := lc_EntradaLote."Tipo registro"::"Recep. Compra";

            //COMPROBAR SI ES UN REANALISIS
            if lc_CompanyInf.EtiquetasMuestra then begin
                RetestDate := VarInfoLote."Retest Date";
                CodProd := lc_Item."No.";
                if CodProd.StartsWith('M') or CodProd.StartsWith('S') then begin
                    ReMuestreoMP(CodProd, "Lot No.", RetestDate);
                    lc_EntradaLote.EXPDATE := RetestDate;
                end
                else
                    lc_EntradaLote.EXPDATE := VarInfoLote."Retest Date";
            end
            else begin
                lc_EntradaLote.EXPDATE := VarInfoLote."Retest Date";
            end;

            lc_EntradaLote.VARIANT := "Variant Code";

            IF PurchRcptHeader.GET(ile."Document No.") THEN BEGIN
                IF RecordURL.GET(RecordURL."Document Type"::Order, PurchRcptHeader."Order No.") THEN BEGIN
                    URLText := GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50, RecordURL);
                    lc_EntradaLote.COMMENTS := URLText;
                END;
            END;



            IF "Variant Code" <> '' THEN BEGIN
                IF ItemVariant.GET("Item No.", "Variant Code") THEN BEGIN

                    //pesos netos
                    lc_EntradaLote.X_NET_WEIGHT := ItemVariant."Cdad. por envase";
                    IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                        lc_EntradaLote.X_GROSS_WEIGHT := lc_EntradaLote.X_NET_WEIGHT + Tiposdeenvase."Tara (Kg)";
                    //pesos brutos
                    IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= ItemQuantity) THEN BEGIN
                        lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemQuantity MOD ItemVariant."Cdad. por envase";
                        IF lc_EntradaLote.X_REMAINDER_NET_WEIGHT <> 0 THEN BEGIN
                            IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                                lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT + (Tiposdeenvase."Tara (Kg)")
                            ELSE
                                lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT;
                        END;
                    end;

                eND;
            END;

            lc_EntradaLote.INSERT;


        end;


    end;

    procedure UpdateInfoLote()
    var
        LotNoInformation: Record "Lot No. Information";
    begin
        LotNoInformation.get(rec."Item No.", rec."Variant Code", rec."Lot No.");
        LotNoInformation."Nº Envases almacén" := g_intEnvases;
        LotNoInformation."Nº Envases muestra" := g_intMuestras;
        LotNoInformation.ContainersQC := g_intEnvasesQC;
        LotNoInformation.modify;
    end;

    procedure SetDatosLote(RecInfoLote: Record "Lot No. Information")
    begin
        VarInfoLote.TransferFields(RecInfoLote);
    end;

    procedure ReMuestreoMP(RecItemNo: Code[20]; RecLote: Code[20]; var RecFecha: Date)
    var
        RegMovCal: Record "Registro Movimientos Calidad";
    begin
        RegMovCal.Reset();
        RegMovCal.SetRange("Código Prod", RecItemNo);
        RegMovCal.SetRange("No. Lote", RecLote);
        RegMovCal.SetFilter("Motivo del cambio", '*Fecha de retest vencida*');
        if RegMovCal.FindFirst() then begin
            RecFecha := CalcDate('<+30D>', Today);
        end
    end;
}