page 50210 "Receivable Bank Customer"
{

    Caption = 'Receivable Bank Customer';
    PageType = List;
    SourceTable = "Receivable Bank Account";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Option Type"; "Option Type")
                {
                    ApplicationArea = All;
                }
                field("Country/Customer Code"; "Country/Customer Code")
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                }
                field("Receivable bank"; "Receivable bank")
                {
                    ApplicationArea = All;
                }
                field("Bank Name"; "Bank Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}