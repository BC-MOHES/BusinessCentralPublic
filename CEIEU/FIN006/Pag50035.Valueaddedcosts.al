page 50035 "Value added costs"
{
    //Q17729 --> Q15932 FIN006 
    ApplicationArea = All;
    Caption = 'Value added costs';
    PageType = List;
    SourceTable = "Value added costs";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Period; Rec.Period)
                {
                    ApplicationArea = All;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                }
                field("Amount MOI accounts"; Rec."Amount MOI accounts")
                {
                    ApplicationArea = All;
                }
                field("Amount MOD accounts"; Rec."Amount MOD accounts")
                {
                    ApplicationArea = All;
                }
                field("Amount CGF accounts"; Rec."Amount GGF accounts")
                {
                    ApplicationArea = All;
                }
                field("Amount AMT accounts"; Rec."Amount AMT accounts")
                {
                    ApplicationArea = All;
                }
                field("Amount DQO accounts"; Rec."Amount DQO accounts")
                {
                    ApplicationArea = All;
                }
                field("Total qty Capacity Ledg. Entry"; Rec."Total qty Capacity Ledg. Entry")
                {
                    ApplicationArea = All;
                }
                field("Total qty DQO"; Rec."Total qty DQO")
                {
                    ApplicationArea = All;
                }
                field("Hour Price"; Rec."Hour Price")
                {
                    ApplicationArea = All;
                }
                field("DQO Price"; Rec."DQO Price")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
