pageextension 50055 "ExtPostedPurchaseReceipt" extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action("Albaranes Ptes. Facturar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Archive;
                Caption = 'Delivery notes pending Billing';

                RunObject = report "Ledger Purchase Orders MOEHS";
            }
            action("Devoluciones Ptes. Facturar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = New;
                Caption = 'Returns Pending Billing';

                RunObject = report "Purchase Return Orders MOEHS";
            }
        }
    }
}