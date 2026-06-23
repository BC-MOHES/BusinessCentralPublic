pageextension 50029 "ExtPostedSalesShipments" extends "Posted Sales Shipments"
{
    layout
    {
        addlast(Control1)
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
            //Q15944 -
            action(PrintRelatedDoc)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Print Related Documents';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Print all related documents, such as; Sales Order, Packing list; Posted Sales Shipment, Posted Sales Invoice.';
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    MoehsMgt: Codeunit "Moehs Mgt.";

                begin
                    MoehsMgt.SalesPrintRelatedDocuments(Rec.RecordId);
                end;
            }
            //Q15944 +
        }
    }
}