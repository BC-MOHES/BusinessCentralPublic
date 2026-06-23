page 50148 "Consumo cubas"
{
    // //>> ASB220616
    // MOEHS, controlar lote al registrar los consumos
    // 
    // //>> ASB271016
    // MOEHS, Añadir nuevo control de lotes al registrar los consumos
    //        Añadir consulta al salir de la page
    // 261 VCC 26.02.21 Mostrar columna Posición.
    // 262 VCC 26.02.21 Quitar código al cerrar.  Campo para marcar las líenas que quieren consumir y al aceptar solo cosume estas.

    Caption = 'MOEHS Consumption Journal';
    DataCaptionFields = "Journal Batch Name";
    PageType = Worksheet;
    SourceTable = 83;

    layout
    {
        area(content)
        {
            field(CurrentJnlBatchName; CurrentJnlBatchName)
            {
                Caption = 'Batch Name';
                Editable = false;
                Lookup = true;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SAVERECORD;
                    ItemJnlMgt.LookupName(CurrentJnlBatchName, Rec);
                    CurrPage.UPDATE(FALSE);
                end;

                trigger OnValidate()
                begin
                    ItemJnlMgt.CheckName(CurrentJnlBatchName, Rec);
                    CurrentJnlBatchNameOnAfterVali;
                end;
            }
            group(" ")
            {
                fixed("  ")
                {
                    group("Item Description")
                    {
                        Caption = 'Item Description';
                        field(ProdOrderDescription; ProdOrderDescription)
                        {
                            Editable = false;
                        }
                    }
                }
            }
            repeater(General)
            {
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ItemJnlMgt.GetConsump(Rec, ProdOrderDescription);
                    end;
                }
                field("Document Date"; "Document Date")
                {
                    Visible = false;
                }
                field("Entry Type"; "Entry Type")
                {
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.';
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("External Document No."; "External Document No.")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                    end;
                }
                field(Description; Description)
                {
                }
                field("Num Lote"; "Num Lote")
                {
                    Caption = 'Nº Lote';
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Expiration Date"; "Expiration Date")
                {
                }
                field("Retest Date"; "Retest Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;

                    trigger OnValidate()
                    var
                        WMSManagement: Codeunit 7302;
                    begin
                        WMSManagement.CheckItemJnlLineLocation(Rec, xRec);
                    end;
                }
                field("Bin Code"; "Bin Code")
                {
                    Visible = true;
                }
                field("Cantidad en OP"; "Cantidad en OP")
                {
                }
                field(Quantity; Quantity)
                {
                    StyleExpr = StyleTxt;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field(Position; Position)
                {
                }
                field(Consumir; Consumir)
                {
                }
            }

            part(Subpage; 38)
            {
                Caption = 'Bulk Historic Consumption';
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type"),
                              Bulk = const(true);
                // SubPageView = SORTING("Document Type", "Document No.", "Line No.");
            }
        }
        area(factboxes)
        {
            part(Part1; 9090)
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = false;
            }
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {

        area(processing)
        {

            action(Aceptar)
            {
                Caption = 'Accept';
                Image = NextSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ProductionOrder: Record 5405;
                    CalcConsumption: Report 50081;
                    ProdOrderLine: Record 5406;
                    ProductionJrnlMgt: Codeunit 5510;
                    ProductionOrderPage: Record 5405;
                    PreparacionPartidas3: Page "NEW Preparación Partidas 3";
                    PostConsumption: Report 50083;
                    ConsumosDisponibles: Record 50055;
                    ManufacturingSetup: Record 99000765;
                    ItemJournalLine: Record 83;
                    Text001: Label 'There is no marked line for consumption.';
                begin
                    ConfFabri.GET;
                    ItemJournalLine.RESET;
                    ItemJournalLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
                    ItemJournalLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
                    ItemJournalLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
                    ItemJournalLine.SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
                    //-262
                    ItemJournalLine.SETRANGE(Consumir, TRUE);
                    //+262
                    IF ItemJournalLine.FINDSET THEN BEGIN
                        IF NOT CONFIRM(MOEHS002) THEN
                            DeleteJnlLines("Journal Template Name", "Journal Batch Name", ProdOrder."No.", ProdOrderLineNo)
                        ELSE BEGIN
                            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
                            COMMIT;
                            //-262
                            DeleteJnlLines("Journal Template Name", "Journal Batch Name", ProdOrder."No.", ProdOrderLineNo);
                            CurrPage.CLOSE;
                            //+262
                        END;
                        //-262
                    END ELSE
                        MESSAGE(Text001);
                    //262
                    //-262
                    //CurrPage.CLOSE;
                    //+262
                end;
            }
            action(ItemTrackingLines)
            {
                Caption = 'Item &Tracking Lines';
                Image = ItemTrackingLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ShortCutKey = 'Shift+Ctrl+I';

                trigger OnAction()
                begin
                    OpenItemTrackingLines(FALSE);
                end;
            }
            action(Post)
            {
                Caption = 'P&ost';
                Image = PostOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ShortCutKey = 'F9';
                Visible = false;

                trigger OnAction()
                var
                    RegistroconsumosOPtablets: Record 50056;
                    ConsumosdisponiblesOP: Record 50055;
                begin
                    NumDoc := "Document No.";
                    //>> ASB220616
                    TMovReser.RESET;
                    TMovReser.SETRANGE("Source ID", "Prod. Order No.");
                    TMovReser.SETRANGE("Source Prod. Order Line", "Prod. Order Line No.");
                    TMovReser.SETRANGE("Source Type", 5406);
                    TMovReser.SETRANGE("Source Subtype", 3);
                    TMovReser.SETFILTER("Lot No.", '<>%1', '');
                    IF NOT TMovReser.FINDFIRST THEN
                        //>> ASB271016
                        BEGIN
                        TMovProd.RESET;
                        TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                        TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                        TMovProd.SETRANGE("Order No.", "Prod. Order No.");
                        TMovProd.SETRANGE("Order Line No.", "Prod. Order Line No.");
                        TMovProd.SETFILTER("Lot No.", '<>%1', '');
                        IF NOT TMovProd.FINDFIRST THEN
                            //<< ASB271016

                            ERROR(MOEHS);

                        //>> ASB271016
                    END;
                    //<< ASB271016

                    //<< ASB220616
                    CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", Rec);
                    CurrentJnlBatchName := GETRANGEMAX("Journal Batch Name");
                    SETRANGE("Document No.", NumDoc);
                    //ACTUALIZAR CONSUMOS DISPONIBLES
                    RegistroconsumosOPtablets.RESET;
                    RegistroconsumosOPtablets.SETRANGE(Status, ProdOrder.Status);
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProdOrder."No.");
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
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

                    //eliminar registros escaneados
                    RegistroconsumosOPtablets.RESET;
                    RegistroconsumosOPtablets.SETRANGE(Status, ProdOrder.Status);
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProdOrder."No.");
                    RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
                    RegistroconsumosOPtablets.DELETEALL;
                    //ELIMINAR CONSUMOS DISPONIBLES
                    /*ConsumosdisponiblesOP.RESET;
                    ConsumosdisponiblesOP.SETRANGE(Status,ProdOrder.Status);
                    ConsumosdisponiblesOP.SETRANGE("Prod. Order No.",ProdOrder."No.");
                    ConsumosdisponiblesOP.SETRANGE("Prod. Order Line No.",ProdOrderLineNo);
                    ConsumosdisponiblesOP.DELETEALL;*/

                    CurrPage.UPDATE(FALSE);
                    //-058
                    CurrPage.CLOSE;
                    //+058

                end;

            }
        }
        area(reporting)
        {
            group("F&unctions2")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("&Print")
                {
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ItemJournalBatch.SETRANGE("Journal Template Name", "Journal Template Name");
                        ItemJournalBatch.SETRANGE(Name, "Journal Batch Name");
                        PhysInventoryList.SETTABLEVIEW(ItemJournalBatch);
                        PhysInventoryList.GetDocument("Document No.");
                        PhysInventoryList.RUNMODAL;
                        CLEAR(PhysInventoryList);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ItemJnlMgt.GetConsump(Rec, ProdOrderDescription);
    end;

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode);
        // StyleTxt := SetStyle;
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ReserveItemJnlLine: Codeunit 99000835;
    begin
        COMMIT;
        IF NOT ReserveItemJnlLine.DeleteLineConfirm(Rec) THEN
            EXIT(FALSE);
        ReserveItemJnlLine.DeleteLine(Rec);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //SetUpNewLine(xRec);
        //VALIDATE("Entry Type","Entry Type"::Consumption);
        //CLEAR(ShortcutDimCode);
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin

        ConfFabri.GET;
        SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
        SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
        SETRANGE("Prod. Order No.", ProdOrder."No.");
        SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
        CurrentJnlBatchName := ConfFabri."Sección diario Consumos Cubas";
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ItemJournalLine: Record 83;
    begin
        //-262 quitar código al cerrar
        //>> ASB271016
        //ConfFabri.GET;
        //ItemJournalLine.RESET;
        //ItemJournalLine.SETRANGE("Journal Template Name",ConfFabri."Libro diario Consumos Cubas");
        //ItemJournalLine.SETRANGE("Journal Batch Name",ConfFabri."Sección diario Consumos Cubas");
        //ItemJournalLine.SETRANGE("Prod. Order No.",ProdOrder."No.");
        //ItemJournalLine.SETRANGE("Prod. Order Line No.",ProdOrderLineNo);
        //IF ItemJournalLine.FINDSET THEN BEGIN
        //  IF NOT CONFIRM(MOEHS002) THEN
        //   DeleteJnlLines("Journal Template Name","Journal Batch Name",ProdOrder."No.",ProdOrderLineNo)
        //  ELSE BEGIN
        //    CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch",ItemJournalLine);
        //    COMMIT;
        //  END;
        //END;
        //<< ASB271016
        ConfFabri.GET;
        ItemJournalLine.RESET;
        ItemJournalLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        ItemJournalLine.SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
        IF ItemJournalLine.FINDSET THEN
            DeleteJnlLines("Journal Template Name", "Journal Batch Name", ProdOrder."No.", ProdOrderLineNo);
        //+262
    end;

    var
        Text000: Label 'You cannot use entry type %1 in this journal.';
        ItemJnlMgt: Codeunit 240;
        ReportPrint: Codeunit 228;
        ItemAvailFormsMgt: Codeunit 353;
        CalcWhseAdjmt: Report 7315;
        CurrentJnlBatchName: Code[10];
        ProdOrderDescription: Text[50];
        ShortcutDimCode: array[8] of Code[20];
        Text001: Label 'Item Journal lines have been successfully inserted from Standard Item Journal %1.';
        Text002: Label 'Standard Item Journal %1 has been successfully created.';
        OpenedFromBatch: Boolean;
        ConfFabri: Record 99000765;
        CalcConsumption: Report 5405;
        CantTotal: Decimal;
        ProdAnt: Code[20];
        ProdOrder: Record 5405;
        StyleTxt: Text[30];
        Var_ProdOrderNo: Code[20];
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        PostingDate: Date;
        xPostingDate: Date;
        ProdOrderLineNo: Integer;
        FlushingFilter: Option Manual,Forward,Backward,"Pick + Forward","Pick + Backward","All Methods";
        ItemJournalBatch: Record 233;
        PhysInventoryList: Report 50012;
        NumDoc: Code[20];
        TMovReser: Record 337;
        MOEHS: Label 'You must specify Lot on the finished product line of the PO.';
        TMovProd: Record 32;
        MOEHS001: Label 'Do you want to post the Comsuption Journal?';
        MOEHS002: Label 'Do you want to leave the Comsuption Journal?';

    local procedure CurrentJnlBatchNameOnAfterVali()
    begin
        CurrPage.SAVERECORD;
        ItemJnlMgt.SetName(CurrentJnlBatchName, Rec);
        CurrPage.UPDATE(FALSE);
    end;

    procedure NumeroOrdenProduccion(ProdOrderNo: Code[20])
    begin
        Var_ProdOrderNo := ProdOrderNo;
    end;

    procedure Setup(TemplateName: Code[10]; BatchName: Code[10]; ProductionOrder: Record 5405; ProdLineNo: Integer; PostDate: Date)
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        ProdOrder := ProductionOrder;
        ProdOrderLineNo := ProdLineNo;
        PostingDate := PostDate;
        xPostingDate := PostingDate;

        FlushingFilter := FlushingFilter::Manual;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer)
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
    begin
        //>> ASB271016
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", ProdOrderNo);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist2(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //<< ASB271016
    end;

    procedure ReservEntryExist2(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
    begin
        //>> ASB271016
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
        //<< ASB271016
    end;
}

