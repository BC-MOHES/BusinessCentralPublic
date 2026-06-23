pageextension 50035 "ExtGeneralLedgerSetup" extends "General Ledger Setup"
{
    layout
    {
        addlast(General)
        {
            //+Q17181 FIN005
            field("Journal Template Name"; Rec."Journal Template Name")
            {
                ApplicationArea = All;
            }
            field("Journal Batch Name"; Rec."Journal Batch Name")
            {
                ApplicationArea = All;
            }
            field("Commissions Nos."; Rec."Commissions Nos.")
            {
                ApplicationArea = All;
            }
            field("Incidencias Nos."; "Incidencias Nos.")
            {
                ApplicationArea = All;
            }
            field("Contact Person Nos."; "Contact Person Nos.")
            {
                ApplicationArea = All;
            }
            field("Contact Purchase Nos."; "Contact Purchase Nos.")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
    }

}
