pageextension 50025 "ExtPostedSalesInvoices" extends "Posted Sales Invoices"
{
    layout
    {
        addlast(Control1)
        {
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
            }
            field("Importe Flete"; "Importe Flete")
            {
                ApplicationArea = All;
            }
            field("Importe Seguro (Divisa)"; "Importe Seguro (Divisa)")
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
                PromotedCategory = Category7;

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