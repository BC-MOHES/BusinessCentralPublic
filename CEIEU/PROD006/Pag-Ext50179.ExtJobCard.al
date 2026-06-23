pageextension 50179 ExtJobCard extends "Job Card"
{


    layout
    {
        addafter("Sell-to Customer Name")
        {
            field(ItemNo; ItemNo)
            {
                ApplicationArea = All;
            }
            field("Item Description New"; "Item Description New")
            {
                ApplicationArea = All;
            }
            field(Global; Global)
            {
                ApplicationArea = All;
            }
            field(Unico; Unico)
            {
                ApplicationArea = All;
            }
        }
    }
}