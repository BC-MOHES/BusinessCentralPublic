page 50015 "Pallets per shipment"
{
    //Q17187 LOG007
    ApplicationArea = All;
    Caption = 'Pallets por envío';
    PageType = List;
    SourceTable = "Pallets per shipment";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Pallet Code"; Rec."Pallet Code")
                {
                    ApplicationArea = All;
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                }
                field("Min. Num. of Packages"; Rec."Min. Num. of Packages")
                {
                    ApplicationArea = All;
                }
                field("Max. Num. of Packages"; Rec."Max. Num. of Packages")
                {
                    ApplicationArea = All;
                }
                field("Small Pallet"; Rec."Small Pallet")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
