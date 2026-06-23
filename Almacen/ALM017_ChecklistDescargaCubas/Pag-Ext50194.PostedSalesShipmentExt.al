pageextension 50194 "PostedSalesShipmentExt" extends "Posted Sales Shipment"
{
    layout
    {
        addafter("Work Description")
        {
            field("OCR Image"; "OCR Image")
            {
                ApplicationArea = All;
                Description = 'Imagen del OCR';
            }
            field("Texto OCR"; "Texto OCR")
            {
                ApplicationArea = All;
            }
        }
        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
                editable = false;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
            //-Q17181 FIN005
        }
    }

    actions
    {
        addafter("&Navigate")
        {
            action("Take Photo")
            {
                ApplicationArea = All;
                Caption = 'Take Photo';

                trigger OnAction()
                var
                    OCR: page "OCR";
                begin
                    Clear(OCR);
                    OCR.SetPostedShipmentNo("No.");
                    OCR.RunModal();
                end;
            }
        }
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