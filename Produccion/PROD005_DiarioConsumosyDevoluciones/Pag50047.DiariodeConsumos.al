page 50047 "Diario de Consumos"
{
    // //>> ASB220616
    // MOEHS, controlar lote al registrar los consumos
    // 
    // //>> ASB271016
    // MOEHS, Añadir nuevo control de lotes al registrar los consumos
    //        Añadir consulta al salir de la page

    AutoSplitKey = true;
    Caption = 'MOEHS Consumption Journal';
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
                ApplicationArea = All;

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
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Num Lote"; "Num Lote")
                {
                    Caption = 'Nº Lote';
                    //Editable = false;
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; "Expiration Date")
                {
                    ApplicationArea = All;
                }
                //AÑADIR CAMPO ESPECIAL DE RETEST DATE
                field("Retest Date"; "Retest Date")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                    ApplicationArea = All;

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
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    StyleExpr = StyleTxt;
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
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
                            ApplicationArea = All;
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
                    begin
                        OpenItemTrackingLines(FALSE);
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
                action("Calcular Consumo")
                {
                    Caption = 'Calculate Consumption';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ManufacturingSetup: record "Manufacturing Setup";
                    begin
                        CLEAR(CalcConsumption);
                        CalcConsumption.SetTemplateAndBatchNameComsuption("Journal Template Name", "Journal Batch Name", ProdOrderLineNo, ProdOrder."No.", VarUsuarioRFID);
                        CalcConsumption.SETTABLEVIEW(ProdOrder);
                        CalcConsumption.RUNMODAL;
                        //calcular los consumos
                        // ManufacturingSetup.GET;
                        // CLEAR(CalcConsumption);
                        // CalcConsumption.InitializeRequestTABLETS(WORKDATE, 1, ManufacturingSetup."Components at Location", ProdOrder."No.", TRUE);
                        // CalcConsumption.SetTemplateAndBatchNameComsuption("Journal Template Name", "Journal Batch Name", ProdOrderLineNo, ProdOrder."No.");
                        // CalcConsumption.USEREQUESTPAGE(FALSE);
                        // CalcConsumption.RUNMODAL;
                        // COMMIT;
                    end;
                }
                action(Post)
                {
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        Lot: Record "Lot No. Information";
                        Text001: Label 'Can''t post because batch %1 of item %2 is not available';
                        Text002: Label 'Can''t post due to Retest date of batch %1 of item %2';
                        Text003: Label 'Can''t post because batch %1 of item %2 is not available';
                        Text004: Label 'Can''t post because product %1 of line %2 cannot be consumed in a re-bottling order';
                        ItemJnlLine: Record "Item Journal Line";
                        Estado: Record "Lot-/ Serial No. Status";
                        Item: Record Item;
                        VarText: Text;
                        Location: Record Location;
                        VarText2: Text;
                        OrdProd: Record "Production Order";
                        Text005: Label 'There is no status';
                        Text006: Label 'Lot %1 of product %2 and variant %3 not found on line %4';
                    begin
                        //COMPROBACIÓN DE QUE TODAS LAS LÍNEAS QUE SE ESTÁN INTENTANDO REGISTRAR TIENE EL LOTE EN DISPONIBLE
                        ItemJnlLine.Reset();
                        ItemJnlLine.SetRange("Journal Template Name", 'CONSUMO');
                        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Consumption);
                        ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                        if ItemJnlLine.FindSet() then begin
                            repeat
                                //--> INC0000190
                                OrdProd.get(OrdProd.Status::Released, Rec."Document No.");
                                OrdProd.CalcFields("Order Structure Type");
                                if OrdProd."Order Structure Type" = OrdProd."Order Structure Type"::"Re-Bottling Structure" then begin
                                    VarText2 := (ItemJnlLine."Item No.");

                                    if VarText2.StartsWith('MT') then
                                        Error(Text004, ItemJnlLine."Item No.", ItemJnlLine."Line No.");
                                end;
                                //<-- INC0000190
                                Location.Reset();
                                Location.get(ItemJnlLine."Location Code");
                                if Location."Control consumo" then
                                    Error(Text003, Location.Code);
                                if Item.get(ItemJnlLine."Item No.") then begin
                                    if Item."Item Tracking Code" <> 'SIN LOTE' then begin
                                        Lot.Reset();
                                        Lot.SetRange("Lot No.", ItemJnlLine."Num Lote");
                                        Lot.SetRange("Variant Code", ItemJnlLine."Variant Code");
                                        Lot.SetRange("Item No.", ItemJnlLine."Item No.");
                                        if Lot.FindFirst() then begin
                                            Estado.Reset();
                                            Estado.SetRange(Code, Lot.Status);
                                            if Estado.FindFirst() then begin
                                                if not Estado."Consumo Manufacturing" then
                                                    Error(Text001, Lot."Lot No.", ItemJnlLine."Item No.")
                                            end
                                            else
                                                Error(Text005);
                                            if Item."Gestionar con LIMS" then begin
                                                if Item."Clasificación" <> Item."Clasificación"::PI then begin
                                                    VarText := Lot."Lot No.";
                                                    if not VarText.StartsWith('RT') then begin
                                                        if Lot."Retest Date" <> 0D then begin
                                                            if Lot."Retest Date" < WorkDate() then
                                                                Error(Text002, Lot."Lot No.", ItemJnlLine."Item No.");
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end
                                        else
                                            Error(Text006, ItemJnlLine."Num Lote", ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ItemJnlLine."Line No.");
                                    end;
                                end;
                            until ItemJnlLine.Next() = 0;
                        end;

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
                        CurrPage.UPDATE(FALSE);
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
                    ApplicationArea = All;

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
    var
        AuxRec: Record "Item Journal Line";
    begin
        ShowShortcutDimCode(ShortcutDimCode);

        //FUNCIÓN HECHA "INLINE"
        if "Cantidad en OP" > Quantity then
            StyleTxt := 'StandardAccent'
        else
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
        CLEAR(ShortcutDimCode);
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin

        ConfFabri.Get();
        SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
        SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos");
        SETRANGE("Prod. Order No.", ProdOrder."No.");
        SETRANGE("Prod. Order Line No.", ProdOrderLineNo);
        CurrentJnlBatchName := ConfFabri."Sección diario Consumos";
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Text001: Label 'Process cancelled';
    begin
        //>> ASB271016
        IF CONFIRM(MOEHS001) THEN
            DeleteJnlLines("Journal Template Name", "Journal Batch Name", ProdOrder."No.", ProdOrderLineNo)
        ELSE
            ERROR(Text001);
        //<< ASB271016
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
        CalcConsumption: Report 50100;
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
        MOEHS001: Label 'Do you want to leave the Comsuption Journal?';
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
                IF ReservEntryExist_extra(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //<< ASB271016
    end;

    procedure ReservEntryExist_extra(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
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

