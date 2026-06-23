page 50059 "Shipment Specifications List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Shipments Specifications";
    CardPageId = "Shipment Specifications Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Specifications No."; "Specifications No.")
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

                }
                field("Location Request"; Rec."Location Request")
                {
                    ApplicationArea = All;

                }
                field("Laboratory Request"; Rec."Laboratory Request")
                {
                    ApplicationArea = All;

                }
                field("Client Remarks"; Rec."Client Remarks")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction();
                begin

                end;
            }
        }
    }
}