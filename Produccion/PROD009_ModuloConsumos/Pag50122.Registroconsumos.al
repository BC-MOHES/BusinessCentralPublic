page 50122 "Registro consumos"
{
    // 265 03.03.21 VCC Añadir subpage histórico regsitro preconsumos. Añadir campos posición 2 y preconsumo. Registro de preconsumo.
    // 285 19.04.21 VCC Borrar posibles líneas del diario antes de crear (por si hay colgadas).

    Caption = 'Consumption record';
    DelayedInsert = true;
    PageType = Document;
    SourceTable = 50056;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Prod. Order No."; "Prod. Order No.")
                {
                }
                field(LotProdNo; LotProdNo)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        IF NOT Item.GET("Item No.") THEN
                            Item.INIT;
                    end;
                }
                field(Description; Item.Description)
                {
                    Caption = 'Description';
                }
                field(Position; Position)
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field(Quantity; Quantity)
                {
                    Editable = true;
                }
                field(Position2; Position2)
                {
                    Editable = false;
                }
                field(Preconsumo; Preconsumo)
                {
                    Editable = false;
                }
            }
            part("1"; 50129)
            {
                SubPageLink = "Prod. Order No." = FIELD("Prod. Order No.");
            }
            part("2"; 50142)
            {
                SubPageLink = "Prod. Order No." = FIELD("Prod. Order No.");
            }
            part("3"; 50141)
            {
                SubPageLink = "Prod. Order No." = FIELD("Prod. Order No.");
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    var
        OP: Record "Production Order";
    begin
        IF NOT Item.GET("Item No.") THEN
            Item.INIT;

        OP.Reset();
        if OP.get(OP.Status::Released, Rec."Prod. Order No.") then begin
            LotProdNo := OP."Lot No.";
        end;
    end;

    trigger OnAfterGetRecord()
    var
        OP: Record "Production Order";
    begin
        IF NOT Item.GET("Item No.") THEN
            Item.INIT;

        OP.Reset();
        if OP.get(OP.Status::Released, Rec."Prod. Order No.") then begin
            LotProdNo := OP."Lot No.";
        end;
    end;


    trigger OnClosePage()
    var
        PreparacionPartidas1: Page "NEW Preparación Partidas 1";
        ProductionOrder: Record 5405;
        CalcConsumption: Report 50081;
        ProdOrderLine: Record 5406;
        ProductionJrnlMgt: Codeunit 5510;
        ProductionOrderPage: Record 5405;
        PreparacionPartidas3: Page 50122;
        PostConsumption: Report 50083;
        ConsumosDisponibles: Record 50055;
        ItemJnlLine: Record 83;
        ConfFabri: Record 99000765;
        TMovReser: Record 337;
        TMovProd: Record 32;
        RegistroconsumosOPtablets: Record 50056;
        ConsumosdisponiblesOP: Record 50055;
        "Históricoregistroconsumos": Record 50060;
        recitem: Record 27;
    begin
        IF "Prod. Order No." <> '' THEN BEGIN
            IF CONFIRM(MOEHS001) THEN BEGIN
                ProductionOrder.GET(ProductionOrder.Status::Released, "Prod. Order No.");
                ProdOrderLine.GET(ProductionOrder.Status::Released, "Prod. Order No.", 10000);
                ConfFabri.GET;
                //-285
                //borrar las posibles líneas
                DeleteJnlLines(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProductionOrder."No.", ProdOrderLine."Line No.");
                COMMIT;
                //+285
                //calcular los consumos
                CLEAR(PostConsumption);
                PostConsumption.InitializeRequestTABLETS(WORKDATE, 1, ConfFabri."Components at Location", ProductionOrder."No.", g_codUsuario);
                PostConsumption.SetTemplateAndBatchNameComsuption(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProdOrderLine."Line No.", ProductionOrder."No.");
                PostConsumption.USEREQUESTPAGE(FALSE);
                PostConsumption.RUNMODAL;
                COMMIT;

                ConfFabri.GET;
                ItemJnlLine.RESET;
                ItemJnlLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
                ItemJnlLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos");
                ItemJnlLine.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                ItemJnlLine.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
                IF ItemJnlLine.FINDSET THEN BEGIN
                    TMovReser.RESET;
                    TMovReser.SETRANGE("Source ID", ProductionOrder."No.");
                    TMovReser.SETRANGE("Source Prod. Order Line", ProdOrderLine."Line No.");
                    TMovReser.SETRANGE("Source Type", 5406);
                    TMovReser.SETRANGE("Source Subtype", 3);
                    TMovReser.SETFILTER("Lot No.", '<>%1', '');
                    IF NOT TMovReser.FINDFIRST THEN BEGIN
                        TMovProd.RESET;
                        TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                        TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                        TMovProd.SETRANGE("Order No.", ProductionOrder."No.");
                        TMovProd.SETRANGE("Order Line No.", ProdOrderLine."Line No.");
                        TMovProd.SETFILTER("Lot No.", '<>%1', '');
                        IF NOT TMovProd.FINDFIRST THEN
                            ERROR(MOEHS);
                    END;

                    CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
                    COMMIT;

                    //ACTUALIZAR CONSUMOS DISPONIBLES
                    RegistroconsumosOPtablets.RESET;
                    RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
                    IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
                        REPEAT
                            ConsumosdisponiblesOP.RESET;
                            ConsumosdisponiblesOP.SETRANGE(Status, RegistroconsumosOPtablets.Status);
                            ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", RegistroconsumosOPtablets."Prod. Order No.");
                            ConsumosdisponiblesOP.SETRANGE("Prod. Order Line No.", RegistroconsumosOPtablets."Prod. Order Line No.");
                            ConsumosdisponiblesOP.SETRANGE("Line No.", RegistroconsumosOPtablets."Line No.");
                            ConsumosdisponiblesOP.SETRANGE("Lot No.", RegistroconsumosOPtablets."Lot No.");
                            IF ConsumosdisponiblesOP.FINDFIRST THEN BEGIN
                                ConsumosdisponiblesOP."Cantidad pendiente" -= RegistroconsumosOPtablets.Quantity;
                                IF ConsumosdisponiblesOP."Cantidad pendiente" = 0 THEN
                                    ConsumosdisponiblesOP.DELETE
                                ELSE
                                    ConsumosdisponiblesOP.MODIFY;
                            END;
                        UNTIL RegistroconsumosOPtablets.NEXT = 0;
                    END;
                    //traspasar registros a histórico
                    RegistroconsumosOPtablets.RESET;
                    RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
                    IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
                        REPEAT
                            Históricoregistroconsumos.INIT;
                            Históricoregistroconsumos.TRANSFERFIELDS(RegistroconsumosOPtablets);
                            recitem.GET(RegistroconsumosOPtablets."Item No.");
                            Históricoregistroconsumos.Description := recitem.Description;
                            //Históricoregistroconsumos.Fecha := WorkDate();
                            //"Históricoregistroconsumos".Hora := Time;
                            "Históricoregistroconsumos"."Fecha/hora" := CurrentDateTime;

                            //CAMBIAR PARA QUE SEA RFID
                            Históricoregistroconsumos.Usuario := g_codUsuario;
                            IF RegistroconsumosOPtablets.Preconsumo THEN
                                Históricoregistroconsumos.Verificado := FALSE
                            ELSE
                                Históricoregistroconsumos.Verificado := TRUE;
                            Históricoregistroconsumos.INSERT;
                        UNTIL RegistroconsumosOPtablets.NEXT = 0;
                    END;

                    //eliminar registros escaneados
                    RegistroconsumosOPtablets.RESET;
                    RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
                    RegistroconsumosOPtablets.DELETEALL;
                    CurrPage.UPDATE(FALSE);
                    CurrPage.CLOSE;
                END;
            END;
        END;
    end;

    trigger OnOpenPage()
    var
        OP: Record "Production Order";
        TextLotes: Text;
        Text001: Label 'Lots prepared in QUARANTINE: \';
    begin
        SETRANGE("Prod. Order No.", Var_ProdOrderNo);
        CurrPage."3".Page.SetUsuario(g_codUsuario);
        TextLotes := Text001 + CurrPage."3".Page.CheckStatus(Var_ProdOrderNo);
        if CurrPage."3".Page.CheckStatus(Var_ProdOrderNo) <> '' then
            Message(TextLotes);
        OP.Reset();
        if OP.get(OP.Status::Released, Rec."Prod. Order No.") then begin
            LotProdNo := OP."Lot No.";
        end;


    end;

    var
        MOEHS001: Label 'Do you want to record the consumption of the lines?';
        MOEHS: Label 'You must specify Lot on the finished product line of the PO.';
        Var_ProdOrderNo: Code[20];
        Item: Record 27;
        g_codUsuario: code[50];
        LotProdNo: Code[20];

    procedure NumeroOrdenProduccion(ProdOrderNo: Code[20])
    begin
        Var_ProdOrderNo := ProdOrderNo;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer)
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
    begin
        //-285
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", ProdOrderNo);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //+285
    end;

    procedure ReservEntryExist(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
    begin
        //-285
        WITH ItemJnlLine2 DO BEGIN
            ReservEntry.RESET;
            ReservEntry.SETCURRENTKEY(
              "Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line");
            ReservEntry.SETRANGE("Source ID", "Journal Template Name");
            ReservEntry.SETRANGE("Source Ref. No.", "Line No.");
            ReservEntry.SETRANGE("Source Type", DATABASE::"Item Journal Line");
            ReservEntry.SETRANGE("Source Subtype", "Entry Type");
            ReservEntry.SETRANGE("Source Batch Name", "Journal Batch Name");
            ReservEntry.SETRANGE("Source Prod. Order Line", 0);
            IF NOT ReservEntry.ISEMPTY THEN
                EXIT(TRUE);

            EXIT(FALSE);
        END;
        //+285
    end;


    procedure SetUsuario(codPrmUsuario: code[50])
    begin
        g_codUsuario := codPrmUsuario;
    end;
}

