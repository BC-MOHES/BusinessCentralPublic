page 50048 "Diario de Devoluciones"
{
    // //>> ASB131117
    // MOEHS, controlar lote al registrar los consumos
    // MOEHS, Añadir nuevo control de lotes al registrar los consumos
    //        Añadir consulta al salir de la page

    AutoSplitKey = true;
    Caption = 'MOEHS Returns Journal';
    DataCaptionFields = "Journal Batch Name";
    DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Item Journal Line";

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
            repeater(general)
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
                    Caption = 'Lot No.';
                    Editable = true;
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Expiration Date"; "Expiration Date")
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
                    Visible = false;
                }
                field("Cantidad en OP"; "Cantidad en OP")
                {
                }
                field(Quantity; Quantity)
                {
                    StyleExpr = StyleTxt;

                    trigger OnValidate()
                    begin
                        IF Quantity >= 0 THEN
                            ERROR(MOEHS002);

                        ConsumTotal := 0;

                        TMovProd.RESET;
                        TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                        TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                        TMovProd.SETRANGE("Order No.", "Prod. Order No.");
                        TMovProd.SETRANGE("Order Line No.", "Prod. Order Line No.");
                        TMovProd.SETRANGE("Entry Type", TMovProd."Entry Type"::Consumption);
                        TMovProd.SETRANGE("Item No.", "Item No.");
                        IF TMovProd.FINDFIRST THEN
                            REPEAT
                                ConsumTotal += TMovProd.Quantity;
                            UNTIL TMovProd.NEXT = 0;
                        IF (ConsumTotal * (-1)) < (Quantity * (-1)) THEN
                            ERROR(MOEHS004);
                    end;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
            }
            group("Fixed")
            {
                fixed(DefinedFixed)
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
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(ItemTrackingLines)
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Shift+Ctrl+I';

                    trigger OnAction()
                    var
                        ReservEnginetMgt: Codeunit "Reservation Engine Mgt.";
                        ReservEntry: Record "Reservation Entry";
                        Text006: Label 'Cannot define tracking pt. on %1 %2';
                        Devolucion: Boolean;
                        Specifications: Record "Tracking Specification";
                        ItemTrackingForm: Page "Item Tracking Lines";
                    begin
                        // OpenItemTrackingLines(FALSE);
                        //ReserveItemJnlLine.CallReturnItemTracking(Rec, FALSE); --> CODEUNIT EXTENDIDA
                        //SE ESTÁ HACIENDO LA FUNCIONALIDAD QUE HAY EN NAVISION DE FORMA LOCAL SIN TENER QUE EXTENDER LA CODEUNIT
                        //HAY VECES QUE SE NECESITAN VARIABLES INICIALIZADAS EN LA PROPIA CODEUNIT Y ES IMPOSIBLE HACERLO DE MANERA LOCAL
                        Rec.TestField("Item No.");
                        if not Rec.ItemPosting then begin
                            ReservEnginetMgt.InitFilterAndSortingLookupFor(ReservEntry, false);
                            //LLAMAR A FUNCION FILERRESERVENTRY EL CUAL HACE UN FILTRO SOBRE UN RECORD QUE TENEMOS EN LOCAL
                            FilterReservFor(ReservEntry, Rec);
                            ReservEntry.SetRange("Serial No.");
                            ReservEntry.SetRange("Lot No.");
                            if ReservEntry.IsEmpty then
                                Error(Text006, Rec.FieldCaption("Operation No."), rec."Operation No.");
                        end;

                        Devolucion := true;
                        Specifications.InitFromItemJnlLine(Rec);

                        ItemTrackingForm.SetSourceSpec(Specifications, Rec."Posting Date");
                        ItemTrackingForm.SetInbound(rec.IsInbound);
                        //ItemTrackingForm.SetReturn(Devolucion,Rec); --> SE HA COMENTADO PORQUE QUIZÁ NO HACE FALTA
                        ItemTrackingForm.RunModal();
                    end;
                }
            }
        }
        area(processing)
        {
            group("Functions")
            {
                Caption = 'Functions';
                Image = "Action";
                action(Post)
                {
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        NumDoc := "Document No.";
                        //>> ASB131117

                        TDiarioDevol.COPYFILTERS(Rec);
                        IF TDiarioDevol.FINDFIRST THEN
                            REPEAT
                                IF TDiarioDevol.Quantity >= 0 THEN
                                    ERROR(MOEHS002);
                                TMovReser.SETRANGE("Source Type", DATABASE::"Item Journal Line");
                                TMovReser.SETRANGE("Source Subtype", TDiarioDevol."Entry Type");
                                TMovReser.SETRANGE("Source ID", TDiarioDevol."Journal Template Name");
                                TMovReser.SETRANGE("Source Batch Name", TDiarioDevol."Journal Batch Name");
                                TMovReser.SETRANGE("Source Prod. Order Line", 0);
                                TMovReser.SETRANGE("Source Ref. No.", TDiarioDevol."Line No.");
                                IF TMovReser.FINDFIRST THEN BEGIN
                                    REPEAT
                                        TMovProd.RESET;
                                        TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                                        TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                                        TMovProd.SETRANGE("Order No.", "Prod. Order No.");
                                        TMovProd.SETRANGE("Order Line No.", "Prod. Order Line No.");
                                        TMovProd.SETRANGE("Entry Type", TMovProd."Entry Type"::Consumption);
                                        TMovProd.SETFILTER("Lot No.", TMovReser."Lot No.");
                                        TMovProd.SETRANGE("Item No.", TMovReser."Item No.");
                                        TMovProd.SETFILTER(Quantity, '<%1', 0);
                                        IF NOT TMovProd.FINDFIRST THEN
                                            ERROR(MOEHS003, TMovReser."Item No.", TMovReser."Lot No.");
                                    UNTIL TMovReser.NEXT = 0;
                                END;

                            UNTIL TDiarioDevol.NEXT = 0;
                        //<< ASB131117

                        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", Rec);
                        CurrentJnlBatchName := GETRANGEMAX("Journal Batch Name");
                        SETRANGE("Document No.", NumDoc);
                        CurrPage.UPDATE(FALSE);
                        CurrPage.CLOSE;
                    end;
                }
            }
        }
        area(reporting)
        {
            group("F&unctions")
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

        If "Cantidad en OP" > Quantity then
            StyleTxt := 'StandardAccent'
        Else
            StyleTxt := 'Attention';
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
        SetUpNewLine(xRec);
        VALIDATE("Entry Type", "Entry Type"::Consumption);
        VALIDATE("Order No.", ProdOrder."No.");
        VALIDATE("Prod. Order No.", ProdOrder."No.");
        VALIDATE("Prod. Order Line No.", ProdOrderLineNo);
        Validate("Usuario RFID", VarUsuarioRFID);
        CLEAR(ShortcutDimCode);
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin

        ConfFabri.GET;
        SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
        SETRANGE("Journal Batch Name", ConfFabri."Sección diario Devolución");
        SETRANGE("Prod. Order No.", ProdOrder."No.");
        SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
        CurrentJnlBatchName := ConfFabri."Sección diario Devolución";
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Text001: Label 'Process cancelled';
    begin
        //>> ASB131117
        IF NumDoc = '' THEN
            IF CONFIRM(MOEHS001) THEN
                DeleteJnlLines("Journal Template Name", "Journal Batch Name", ProdOrder."No.", ProdOrderLineNo)
            ELSE
                ERROR(Text001);
        //<< ASB131117
    end;

    var
        ItemJnlMgt: Codeunit 240;
        ReportPrint: Codeunit 228;
        ItemAvailFormsMgt: Codeunit 353;
        CalcWhseAdjmt: Report 7315;
        CurrentJnlBatchName: Code[10];
        ProdOrderDescription: Text[50];
        ShortcutDimCode: array[8] of Code[20];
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
        MOEHS001: Label 'Do you want to leave the Return Journal?';
        ReserveItemJnlLine: Codeunit 99000835;
        TDiarioDevol: Record 83;
        MOEHS002: Label 'The amounts in the return journal must be negative.';
        MOEHS003: Label 'The selected Product %1 and batch %2 do not correspond to this PO.';
        ConsumTotal: Decimal;
        MOEHS004: Label 'The quantity must be less than or equal to the quantity consumed.';
        VarUsuarioRFID: Code[50];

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

    procedure Setup(TemplateName: Code[10]; BatchName: Code[10]; ProductionOrder: Record 5405; ProdLineNo: Integer; PostDate: Date; UsuarioRFID: Code[50])
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        ProdOrder := ProductionOrder;
        ProdOrderLineNo := ProdLineNo;
        PostingDate := PostDate;
        xPostingDate := PostingDate;

        FlushingFilter := FlushingFilter::Manual;
        VarUsuarioRFID := UsuarioRFID;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer)
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
    begin
        //>> ASB131117
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", ProdOrderNo);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist_extra(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //<< ASB131117
    end;

    procedure ReservEntryExist_extra(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
    begin
        //>> ASB131117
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
        //<< ASB131117
    end;

    procedure FilterReservFor(var FilterReservEntry: Record "Reservation Entry"; ItemJnlLine: Record "Item Journal Line")
    begin
        FilterReservEntry.SETRANGE("Source Type", DATABASE::"Item Journal Line");
        FilterReservEntry.SETRANGE("Source Subtype", ItemJnlLine."Entry Type");
        FilterReservEntry.SETRANGE("Source ID", ItemJnlLine."Journal Template Name");
        FilterReservEntry.SETRANGE("Source Batch Name", ItemJnlLine."Journal Batch Name");
        FilterReservEntry.SETRANGE("Source Prod. Order Line", 0);
        FilterReservEntry.SETRANGE("Source Ref. No.", ItemJnlLine."Line No.");

        FilterReservEntry.SETRANGE("Serial No.", ItemJnlLine."Serial No.");
        FilterReservEntry.SETRANGE("Lot No.", ItemJnlLine."Lot No.");
    end;
}

