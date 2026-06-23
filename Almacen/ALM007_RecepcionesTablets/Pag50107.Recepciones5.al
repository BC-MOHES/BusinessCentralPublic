page 50107 "Recepciones 5"
{
    // 006 18.01.19 VCC Añadir campo "Nº Etiquetas LIMS".
    // 224 20.11.20 VCC: Corrección Recepciones Tablets, solucionar recepciones con más de una línea y parciales. Añadir filtro en la page.
    // 297 09.06.21 VCC: Traspaso de información a Info lote.

    Caption = 'Data validation';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = 7317;
    SourceTableView = WHERE("Qty. to Receive (Base)" = FILTER(<> 0));

    layout
    {
        area(content)
        {
            field(PedidoNo; "Source No.")
            {
                Caption = 'Order No.';
                Style = Strong;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            repeater(Group)
            {
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Qty. to Receive"; "Qty. to Receive")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Qty. Received"; "Qty. Received")
                {
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                }
                field("No. de Unidades"; "No. de Unidades")
                {
                    Caption = 'No. of units';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("No. Etiquetas LIMS"; "No. Etiquetas LIMS")
                {
                    Caption = 'No. LIMS Labels';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Envases; Envases)
                {
                    Caption = 'Container to receive';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Pallets; Pallets)
                {
                    Caption = 'Pallets to receive';
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            part(SubPage; 50108)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        ReservationEntry: Record 337;
    begin
        ReservationEntry.SETRANGE("Source Type", "Source Type");
        ReservationEntry.SETRANGE("Source Subtype", "Source Subtype");
        ReservationEntry.SETRANGE("Source ID", "Source No.");
        CurrPage.SubPage.Page.SetValores(Envases, Pallets);
        CurrPage.SubPage.PAGE.SetRec(ReservationEntry);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        EnvasesRE: Integer;
        TempReservationEntryLotes: Record 337 temporary;
        i: Integer;
        EtiquetasRE: Integer;
        intMov: Integer;
        intRegistros: Integer;
        ItemVariant: Record 5401;
        intSetImpresiones: Integer;
        LotNoInformation: Record 6505;
        InventoryOverview: Record "Inventory Overview";
        RpEtiquet: Report "Impresión Bartender";
        recImpresionEtiquetas: Record "Impresion etiquetas";
        Correcto: Boolean;
        Pallets: Boolean;
        ItemLedgEntry: Record "Item Ledger Entry";
        Alb: Record "Purch. Rcpt. Header";
        NoPedido: Code[20];
        lc_EntradaLote: Record "Entrada Lote Interface LIMS";
        ItemVendor: Record "Item Vendor Moehs";
        lc_Raiz: Decimal;
        lc_RaizInteger: Integer;
        Text001: Label 'At least one of the two checks must be checked';
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
        PurchLine: Record "Purchase Line";
        Item: Record Item;
        g_samplingRule: Code[20];
        g_intMuestras: Integer;

    begin
        Database.SelectLatestVersion();
        IF CloseAction = ACTION::LookupOK THEN BEGIN
            CurrPage.SubPage.PAGE.GetRec(TempReservationEntryLotes);
            //-270522
            //"Nº Etiquetas LIMS" := TempReservationEntryLotes."LIMS Labels Number";
            //MODIFY;
            //+270522
            CurrPage.SubPage.Page.GetCheck(Correcto);

            if Correcto = false then
                Error(Text001);

            NoPedido := Rec."Source No.";
            CODEUNIT.RUN(CODEUNIT::"Whse.-Post Receipt", Rec);
            COMMIT;




            IF recImpresionEtiquetas.FINDLAST THEN
                intMov := recImpresionEtiquetas."No. impresion" + 1
            ELSE
                intMov := 1;

            //CurrPage.SubPage.PAGE.GetRec(TempReservationEntryLotes);
            intRegistros := TempReservationEntryLotes.NLotesFabricante;
            IF TempReservationEntryLotes.FINDSET THEN
                REPEAT
                    IF TempReservationEntryLotes."Etiquetas envases" THEN BEGIN
                        InventoryOverview.RESET;
                        InventoryOverview.SETRANGE("Item No.", TempReservationEntryLotes."Item No.");
                        InventoryOverview.SETRANGE("Variant Code", TempReservationEntryLotes."Variant Code");
                        InventoryOverview.SETRANGE("Lot No.", TempReservationEntryLotes."Lot No.");
                        //-039
                        //CLEAR(rpt50102);
                        //rpt50102.SetNoEtiquetas(TempReservationEntryLotes."No. envases");
                        //rpt50102.SETTABLEVIEW(InventoryOverview);
                        //rpt50102.USEREQUESTPAGE(FALSE);
                        //rpt50102.RUNMODAL;
                        CLEAR(RpEtiquet);
                        RpEtiquet.SETTABLEVIEW(InventoryOverview);
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('WAREHOUSE') then begin
                                RpEtiquet.SetFormato('WAREHOUSE');
                                RpEtiquet.SetPrinter(LabelFormat.Printer);
                            end;
                        end
                        else begin
                            RpEtiquet.SetFormato('3');
                        end;
                        //-->INC0000167
                        intSetImpresiones := TempReservationEntryLotes."No. envases";
                        ItemVariant.RESET;
                        IF ItemVariant.GET(TempReservationEntryLotes."Item No.", TempReservationEntryLotes."Variant Code") THEN BEGIN
                            IF ItemVariant."Etiquetas por envase" <> 0 THEN BEGIN
                                intSetImpresiones := ItemVariant."Etiquetas por envase" * TempReservationEntryLotes."No. envases";
                            END;
                        END;
                        //<--INC0000167
                        RpEtiquet.SetImpresiones(intSetImpresiones);
                        //-->INC0000178
                        RpEtiquet.SetFechaRegistro(WorkDate());
                        //<--INC0000178
                        RpEtiquet.USEREQUESTPAGE(FALSE);
                        RpEtiquet.RUNMODAL;
                        //+039
                    END;
                    IF TempReservationEntryLotes."Etiquetas pallets" THEN BEGIN
                        InventoryOverview.RESET;
                        InventoryOverview.SETRANGE("Item No.", TempReservationEntryLotes."Item No.");
                        InventoryOverview.SETRANGE("Variant Code", TempReservationEntryLotes."Variant Code");
                        InventoryOverview.SETRANGE("Lot No.", TempReservationEntryLotes."Lot No.");
                        //-039
                        //CLEAR(rpt50103);
                        //rpt50103.SetNoEtiquetas(TempReservationEntryLotes."No. pallets");
                        //rpt50103.SETTABLEVIEW(InventoryOverview);
                        //rpt50103.USEREQUESTPAGE(FALSE);
                        //rpt50103.RUNMODAL;
                        CLEAR(RpEtiquet);
                        RpEtiquet.SETTABLEVIEW(InventoryOverview);
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('WAREHOUSE') then begin
                                RpEtiquet.SetFormato('WAREHOUSE');
                                RpEtiquet.SetPrinter(LabelFormat.Printer);
                            end;
                        end
                        else begin
                            RpEtiquet.SetFormato('4');
                        end;
                        //calcular etiquetas pallet
                        //-238
                        intSetImpresiones := TempReservationEntryLotes."No. pallets";
                        ItemVariant.RESET;
                        IF ItemVariant.GET(TempReservationEntryLotes."Item No.", TempReservationEntryLotes."Variant Code") THEN BEGIN
                            IF ItemVariant."Etiquetas por embalaje" <> 0 THEN BEGIN
                                intSetImpresiones := ItemVariant."Etiquetas por embalaje" * TempReservationEntryLotes."No. pallets";
                            END;
                        END
                        else begin
                            intSetImpresiones := TempReservationEntryLotes."No. pallets" * 4;
                        end;
                        //+238
                        //-238
                        //RpEtiquet.SetImpresiones(TempReservationEntryLotes."No. pallets");
                        RpEtiquet.SetImpresiones(intSetImpresiones);
                        //-->INC0000178
                        RpEtiquet.SetFechaRegistro(WorkDate());
                        //<--INC0000178
                        //+238
                        RpEtiquet.USEREQUESTPAGE(FALSE);
                        RpEtiquet.RUNMODAL;
                        //+039
                    END;
                    //-297
                    IF LotNoInformation.GET(TempReservationEntryLotes."Item No.", TempReservationEntryLotes."Variant Code", TempReservationEntryLotes."Lot No.") THEN BEGIN
                        LotNoInformation."Inspección envases" := InspeccionEnvases;
                        LotNoInformation."Certificado limpieza" := CerificadoEnvases;
                        LotNoInformation."Conforme especificaciones" := ConformeSpecs;
                        LotNoInformation."Observaciones recepción" := Comentarios;
                        if TempReservationEntryLotes."Envases LIMS por" = TempReservationEntryLotes."Envases LIMS por"::Pallets then begin
                            LotNoInformation."No. of Units" := intSetImpresiones;
                            LotNoInformation."Nº Envases almacén" := intSetImpresiones;
                            //CÁLCULO DE Nº ENVASES MUESTRA
                            //CALCULO BASADO EN LA SAMPLING RULE
                            PurchLine.Reset();
                            PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                            PurchLine.SetRange("Document No.", Rec."Source No.");
                            PurchLine.SetRange(Type, PurchLine.Type::Item);
                            //PurchLine.SetRange("Line No.", 10000);
                            if PurchLine.FindFirst() then begin
                                ItemVendor.get(PurchLine."Buy-from Vendor No.", rec."Item No.", '', PurchLine."Manufacturer Code");
                                if Item.GET(rec."Item No.") then begin
                                    if not Item."NO Muestreable" then begin
                                        ItemVendor.TestField("Sampling Rules");
                                        g_samplingRule := ItemVendor."Sampling Rules";
                                    end
                                    else begin
                                        g_samplingRule := 'NIVEL 0';
                                    end;
                                end;
                            end;

                            //LLAMADA A LA FUNCION
                            CalculateSampling(g_samplingRule, intSetImpresiones, g_intMuestras, intRegistros);
                            LotNoInformation."Nº Envases muestra" := g_intMuestras;

                        end
                        else begin
                            LotNoInformation."No. of Units" := TempReservationEntryLotes."No. envases";
                            LotNoInformation."Nº Envases almacén" := TempReservationEntryLotes."No. envases";
                            //CÁLCULO DE Nº ENVASES MUESTRA
                            //CÁLCULO DE Nº ENVASES MUESTRA
                            //CALCULO BASADO EN LA SAMPLING RULE
                            PurchLine.Reset();
                            PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                            PurchLine.SetRange("Document No.", Rec."Source No.");
                            PurchLine.SetRange(Type, PurchLine.Type::Item);
                            //PurchLine.SetRange("Line No.", 10000);
                            if PurchLine.FindFirst() then begin
                                ItemVendor.get(PurchLine."Buy-from Vendor No.", rec."Item No.", '', PurchLine."Manufacturer Code");
                                if Item.GET(rec."Item No.") then begin
                                    if not Item."NO Muestreable" then begin
                                        ItemVendor.TestField("Sampling Rules");
                                        g_samplingRule := ItemVendor."Sampling Rules";
                                    end
                                    else begin
                                        g_samplingRule := 'NIVEL 0';
                                    end;
                                end;
                            end;

                            //LLAMADA A LA FUNCION
                            CalculateSampling(g_samplingRule, TempReservationEntryLotes."No. envases", g_intMuestras, intRegistros);
                            LotNoInformation."Nº Envases muestra" := g_intMuestras;
                        end;
                        LotNoInformation.MODIFY;


                    END;
                    Alb.Reset();
                    Alb.SetRange("Order No.", NoPedido);
                    Alb.FindLast();
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Receipt");
                    ItemLedgEntry.SetRange("Document No.", alb."No.");
                    ItemLedgEntry.SetRange("Lot No.", TempReservationEntryLotes."Lot No.");
                    if ItemLedgEntry.FindLast() then begin
                        if ItemLedgEntry."No mov LIMS" <> 0 then begin
                            lc_EntradaLote.Get(ItemLedgEntry."No mov LIMS");

                            //MULTIPLICAR SIEMPRE EL NÚMERO DE ETIQUETAS POR EL CAMPO DE LA VARIANTE ETIQUETAS POR ENVASE
                            ItemVariant.RESET;
                            IF ItemVariant.GET(TempReservationEntryLotes."Item No.", TempReservationEntryLotes."Variant Code") THEN BEGIN
                                if TempReservationEntryLotes."Envases LIMS por" = TempReservationEntryLotes."Envases LIMS por"::Pallets then begin
                                    IF ItemVariant."Etiquetas por embalaje" <> 0 THEN BEGIN
                                        lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por embalaje" * LotNoInformation."No. of Units");
                                    END
                                    else begin
                                        lc_EntradaLote.NUM_LABELS := format(LotNoInformation."No. of Units");
                                    end;
                                end
                                else begin
                                    IF ItemVariant."Etiquetas por envase" <> 0 THEN BEGIN
                                        lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por envase" * LotNoInformation."No. of Units");
                                    END
                                    ELSE begin
                                        lc_EntradaLote.NUM_LABELS := format(LotNoInformation."No. of Units");
                                    end;
                                end;
                            END;


                            lc_EntradaLote.X_ENVASEALMACEN := format(LotNoInformation."No. of Units");
                            lc_EntradaLote.Modify();
                        end;
                    end;

                //+297
                UNTIL TempReservationEntryLotes.NEXT = 0;
        END;
    end;

    var
        Envases: Integer;
        Text001: Label 'The number of containers does not match the value indicated above.';
        Text002: Label 'The number of units of the lots does not match the total of the line.';
        Pallets: Integer;
        InspeccionEnvases: Boolean;
        CerificadoEnvases: Boolean;
        ConformeSpecs: Boolean;
        Comentarios: Text;

    procedure SetEnvases(LocEnvases: Integer)
    begin
        Envases := LocEnvases;
    end;

    procedure SetPallets(LocPallets: Integer)
    begin
        Pallets := LocPallets;
    end;

    procedure SetInspeccionEnvases(LocInsepccionEnvases: Boolean)
    begin
        //-297
        InspeccionEnvases := LocInsepccionEnvases;
        //+297
    end;

    procedure SetCertificadoEnvases(LocCertificadoEnvases: Boolean)
    begin
        //-297
        CerificadoEnvases := LocCertificadoEnvases;
        //+297
    end;

    procedure SetConformeSpecs(LocConformeSpecs: Boolean)
    begin
        //-297
        ConformeSpecs := LocConformeSpecs;
        //+297
    end;

    procedure SetComentarios(LocComentarios: Text)
    begin
        //-297
        Comentarios := LocComentarios;
        //+297
    end;

    procedure CalculateSampling(Sampling: Code[20]; Envases: Integer; var Etiquetas: integer; N4: Integer)
    var
        SamplingRules: Record "Sampling Rules";
        WarehouseSetup: Record "Warehouse Setup";
    begin
        SamplingRules.Get(Sampling);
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
        if SamplingRules.SamplingRule = SamplingRules.SamplingRule::x then
            Etiquetas := N4;
    end;
}

