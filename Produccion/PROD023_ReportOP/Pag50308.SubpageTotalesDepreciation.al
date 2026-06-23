page 50308 SubpageTotalesDepreciation
{
    Caption = 'SubpageTotalesDepreciation';
    PageType = ListPart;
    SourceTable = "Depreciation totales";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Depreciation field.', Comment = '%';
                }
                field(Months; Rec.Months)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Months field.', Comment = '%';
                }
                field(Dec1; Rec.Dec1)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dec1 field.', Comment = '%';
                }
                field(Dec2; Rec.Dec2)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dec2 field.', Comment = '%';
                }
                field(Dec3; Rec.Dec3)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dec3 field.', Comment = '%';
                }
            }
        }
    }
}
