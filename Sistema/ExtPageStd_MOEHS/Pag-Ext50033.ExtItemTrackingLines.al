pageextension 50033 "ExtItemTrackingLines" extends "Item Tracking Lines"
{
    layout
    {

        addafter("Lot No.")
        {
            field("External Lot No."; "External Lot No.")
            {
                ApplicationArea = All;
            }

        }
        addlast(Control1)
        {

            field("No. of units"; "No. of units")
            {
                ApplicationArea = All;
            }
        }

        modify("Quantity (Base)")
        {
            trigger OnAfterValidate()
            var
                TMovProd: Record "Item Ledger Entry";
                MOEHS004: Label 'The quantity must be less than or equal to the quantity consumed';
            begin

                IF "Quantity (Base)" > 0 THEN BEGIN
                    ConsumTotal := 0;
                    TMovProd.RESET;
                    TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                    TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                    TMovProd.SETRANGE("Order No.", g_ItemJournalLine."Prod. Order No.");
                    TMovProd.SETRANGE("Order Line No.", g_ItemJournalLine."Prod. Order Line No.");
                    TMovProd.SETRANGE("Entry Type", TMovProd."Entry Type"::Consumption);
                    TMovProd.SETRANGE("Item No.", "Item No.");
                    TMovProd.SETRANGE("Lot No.", "Lot No.");
                    IF TMovProd.FINDFIRST THEN
                        REPEAT
                            ConsumTotal += TMovProd.Quantity;
                        UNTIL TMovProd.NEXT = 0;
                    IF (ConsumTotal * (-1)) < ("Quantity (Base)" * (-1)) THEN
                        ERROR(MOEHS004);
                END;
                QuantityBaseOnValidate;
                QuantityBaseOnAfterValidate;
            end;
        }

    }

    var
        Devolucion: Boolean;
        g_ItemJournalLine: Record "Item Journal Line";
        ConsumTotal: Decimal;

    procedure setReturn(var LotReturn: Boolean; var ItemJournalLine: Record "Item Journal Line")
    begin
        Devolucion := LotReturn;
        g_ItemJournalLine := ItemJournalLine;
    end;
}