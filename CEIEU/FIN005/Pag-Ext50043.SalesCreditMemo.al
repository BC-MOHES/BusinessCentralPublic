pageextension 50043 ExtSalesCreditMemo extends "Sales Credit Memo"
{
    layout
    {
        addafter("Salesperson Code")
        {
            //FIN005_001 -
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //FIN005_001 +
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}