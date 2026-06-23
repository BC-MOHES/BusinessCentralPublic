pageextension 50013 "Ext_Country/Regions" extends "Countries/Regions"
{
    layout
    {
        addafter("VAT Scheme")
        {
            field("Receivable bank"; "Receivable bank")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Invoice Mention"; "Invoice Mention")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        addlast(navigation)
        {
            //Q18249 LOG0023
            action(DocumentText)
            {
                Caption = 'Documents texts';
                ApplicationArea = All;
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Document Texts";
                RunPageLink = Type = const(Country), Code = field(Code);
            }
        }

    }

}
