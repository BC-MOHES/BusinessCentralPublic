page 50027 "Color Code"
{

    ApplicationArea = All;
    Caption = 'Color Code';
    PageType = List;
    SourceTable = "Color Code";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Code';
                    ApplicationArea = All;
                }
                field("Bold"; Rec.Bold)
                {
                    ToolTip = 'Bold';
                    ApplicationArea = All;
                }
                field("Color Name"; Rec."Color Name")
                {
                    ToolTip = 'Color Name';
                    ApplicationArea = All;
                }
                field("Description"; Rec.Description)
                {
                    ToolTip = 'Description';
                    ApplicationArea = All;
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ToolTip = 'RGB Value';
                    ApplicationArea = All;
                }
            }
        }
    }
}