pageextension 50000 "ExtConfVentas" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {
            field("PrePacking Nos."; "PrePacking Nos.")
            {
                ApplicationArea = Basic, Suite;
            }
            //ALM019 -
            field("Specification Nos."; "Specification Nos.")
            {
                ApplicationArea = Basic, Suite;
            }
            //ALM019 +

        }
        addlast(Content)
        {
            group(Flete)
            {
                field(FSCH; FSCH)
                {

                }
                field(ADR; ADR)
                {

                }

                //+Q15942 FR
                field("Shipping Document Category"; "Shipping Document Category")
                {
                    ApplicationArea = All;
                }
                //-Q15942 FR
            }

        }



    }
}