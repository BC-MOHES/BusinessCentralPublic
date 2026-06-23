pageextension 50030 "ExtPostedSalesInvoice" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        //+Q17181 FIN005
        addlast(General)
        {
            field("Amount Com. Salesperson"; Rec."Amount Com. Salesperson")
            {
                ApplicationArea = All;
            }
            field("Amount Com. 2nd Salesperson"; Rec."Amount Com. 2nd Salesperson")
            {
                ApplicationArea = All;
            }
            field("Amount Com. 3rt Salesperson"; Rec."Amount Com. 3rt Salesperson")
            {
                ApplicationArea = All;
            }
            field("Flete - Precio/Kg (Divisa)"; "Flete - Precio/Kg (Divisa)")
            {
                ApplicationArea = All;
            }
            field("Flete - Precio/Kg (Euros)"; "Flete - Precio/Kg (Euros)")
            {
                ApplicationArea = All;
            }
            field("Importe Flete"; "Importe Flete")
            {
                ApplicationArea = All;
            }
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
            }
            field("Importe Seguro (Divisa)"; "Importe Seguro (Divisa)")
            {
                ApplicationArea = All;
            }
        }
        //-Q17181 FIN005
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
                PromotedCategory = Category6;

                trigger OnAction()
                var
                    MoehsMgt: Codeunit "Moehs Mgt.";

                begin
                    MoehsMgt.SalesPrintRelatedDocuments(Rec.RecordId);
                end;
            }
            action("Imprimir Factura Aduana")
            {
                ApplicationArea = All;
                Image = Print;

                trigger OnAction()
                var
                    Fact: Record "Sales Invoice Header";
                    RpFacturaAduana: Report 50002;
                begin
                    CLEAR(RpFacturaAduana);
                    Fact.RESET;
                    Fact.SETRANGE("No.", "No.");
                    RpFacturaAduana.SETTABLEVIEW(Fact);
                    RpFacturaAduana.RUNMODAL;
                end;
            }
        }
    }
}