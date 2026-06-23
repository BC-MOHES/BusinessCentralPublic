page 50126 "Type Of Finish"
{

    Caption = 'Type Of Finish';
    PageType = List;
    SourceTable = "Type Of Finish";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}