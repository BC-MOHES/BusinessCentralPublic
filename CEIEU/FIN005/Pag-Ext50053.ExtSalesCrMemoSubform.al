pageextension 50053 ExtSalesCrMemoSubform extends "Sales Cr. Memo Subform"
{
    layout
    {

        //-NORRIQ BENECHIM
        modify("Gen. Prod. Posting Group")
        {
            Visible = true;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }

        //+NORRIQ BENECHIM

        addlast(Control1)
        {
            //FIN005_001 -
            field("Salesperson Code"; Rec."Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("% Commission Salesperson"; Rec."% Commission Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 2nd Salesperson"; Rec."% Commission 2nd Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 3rt Salesperson"; Rec."% Commission 3rt Salesperson")
            {
                ApplicationArea = All;
            }
            //FIN005_001 +
        }
    }
}