page 50194 "Corregir recepción 2"
{
    // 233 21.12.20 VCC: Creación page.

    Caption = 'Warehouse receipt line';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = 121;

    layout
    {
        area(content)
        {
            group(" ")
            {
                field("Document No."; "Document No.")
                {
                    Caption = 'Order No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Producto; "No." + '  ' + Description + ' ' + "Variant Code")
                {
                    Editable = false;

                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    Caption = 'Vendor';
                    Editable = false;
                }
            }
            group("")
            {
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field(decNuevaCantidad; decNuevaCantidad)
                {
                    Caption = 'Container';

                    trigger OnValidate()
                    begin
                        decDiferencia := decNuevaCantidad - Quantity;
                        CurrPage.UPDATE;
                    end;
                }
                field(decDiferencia; decDiferencia)
                {
                    Caption = 'Difference';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

            action("Ver recepción")
            {
                Image = "Order";
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page 136;
                RunPageLink = "No." = FIELD("Document No.");
                RunPageMode = View;
                Caption = 'See reception';
            }
            action("Registrar diferencia")
            {
                Image = PostApplication;
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                Caption = 'Register difference';

                trigger OnAction()
                var
                    PurchaseHeader: Record 38;
                    PurchaseLine: Record 39;
                    ReleasePurchaseDocument: Codeunit 415;
                    PurchaseLineUltima: Record 39;
                    NextLineNo: Integer;
                    PurchPost: Codeunit 90;
                    Events: Codeunit 50000;
                    ItemTrackingMgt: Codeunit 6500;
                    ItemLedgerEntry: Record 32;
                    blnMissingExCostRevLink: Boolean;
                    ProductionStructureCod: Codeunit 50001;

                    Text001: Label 'Do you confirm that you want to record the quantity difference?';
                    Text002: Label 'Ended process';
                begin
                    IF CONFIRM(Text001, TRUE) THEN BEGIN
                        //posicionarme en el pedido
                        PurchaseHeader.GET(PurchaseHeader."Document Type"::Order, "Order No.");
                        //posicionare en la linea
                        PurchaseLine.GET(PurchaseHeader."Document Type"::Order, "Order No.", "Order Line No.");

                        IF decDiferencia <> 0 THEN BEGIN
                            //abrir el pedido
                            IF PurchaseHeader.Status = PurchaseHeader.Status::Released THEN
                                ReleasePurchaseDocument.Reopen(PurchaseHeader);
                            //buscar la últim línea
                            PurchaseLineUltima.RESET;
                            PurchaseLineUltima.SETRANGE("Document Type", PurchaseLineUltima."Document Type"::Order);
                            PurchaseLineUltima.SETRANGE("Document No.", "Order No.");
                            IF PurchaseLineUltima.FINDLAST THEN
                                NextLineNo := PurchaseLineUltima."Line No." + 10000
                            ELSE
                                NextLineNo := 10000;
                            //insertar línea nueva
                            PurchaseLineUltima.INIT;
                            PurchaseLineUltima."Document Type" := PurchaseLineUltima."Document Type"::Order;
                            PurchaseLineUltima."Document No." := PurchaseHeader."No.";
                            PurchaseLineUltima."Line No." := NextLineNo;
                            PurchaseLineUltima.INSERT(TRUE);

                            PurchaseLineUltima.Type := PurchaseLine.Type::Item;
                            PurchaseLineUltima.VALIDATE("No.", "No.");
                            PurchaseLineUltima.VALIDATE("Variant Code", "Variant Code");
                            PurchaseLineUltima.VALIDATE("Location Code", "Location Code");
                            PurchaseLineUltima.VALIDATE("Manufacturer Code", PurchaseLine."Manufacturer Code");
                            PurchaseLineUltima.VALIDATE(Quantity, decDiferencia);
                            PurchaseLineUltima.VALIDATE("Qty. to Receive", decDiferencia);
                            PurchaseLineUltima.MODIFY;
                            //copiar seguimiento de línea origen a nueva
                            //ItemTrackingMgt.CopyHandledItemTrkgToPurchLineWithLineQty(PurchaseLine,PurchaseLineUltima);
                            ItemLedgerEntry.RESET;
                            ItemLedgerEntry.SETRANGE("Document No.", "Document No.");
                            ProductionStructureCod.CopyItemLedgEntryTrkgToPurchLnMOEHS(ItemLedgerEntry, PurchaseLineUltima, FALSE, blnMissingExCostRevLink, FALSE, FALSE, FALSE);
                            //registrar la recepción
                            PurchaseHeader.Receive := TRUE;
                            PurchaseHeader.Invoice := FALSE;
                            PurchaseHeader.MODIFY;
                            PurchPost.RUN(PurchaseHeader);
                        END;

                        MESSAGE(Text002);
                    END;

                    CurrPage.CLOSE;
                end;
            }

        }
    }

    trigger OnAfterGetRecord()
    var
        Variante: Record 5401;
    begin
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        recAuditoriaMuestras: Record 50048;
        intNoMov: Integer;
    begin
    end;

    var
        decNuevaCantidad: Decimal;
        decDiferencia: Decimal;
}

