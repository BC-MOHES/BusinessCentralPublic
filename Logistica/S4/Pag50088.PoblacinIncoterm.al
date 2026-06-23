page 50088 "Población Incoterm"
{

    ApplicationArea = All;
    Caption = 'Incoterm Population';
    PageType = List;
    SourceTable = "Población Incoterm";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("City Code"; Rec."City Code")
                {
                    ToolTip = 'Specifies the value of the City Code field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
            }
        }
    }

}
