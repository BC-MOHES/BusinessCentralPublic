pageextension 50036 "ExtPostedSalesInvoiceSubform" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            //+Q17181 FIN005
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
            field("Amount Com. Salesperson"; "Amount Com. Salesperson")
            {
                ApplicationArea = All;
            }
            field("Amount Com. 2nd Salesperson"; "Amount Com. 2nd Salesperson")
            {
                ApplicationArea = All;
            }
            field("Amount Com. 3rt Salesperson"; "Amount Com. 3rt Salesperson")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
    }
}
