page 50058 "Shipment Specifications Card"
{
    PageType = Card;
    //ApplicationArea = All;
    //UsageCategory = Administration;
    SourceTable = "Shipments Specifications";
    Caption = 'Shipment Specifications Card';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Specifications No."; Rec."Specifications No.")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;

                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                }
                field("Logistic Request"; Rec."Logistic Request")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Location Request"; Rec."Location Request")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Laboratory Request"; Rec."Laboratory Request")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Client Remarks"; Rec."Client Remarks")
                {
                    ApplicationArea = All;
                    Multiline = true;
                }
            }
        }
    }


    var
        myInt: Integer;
}