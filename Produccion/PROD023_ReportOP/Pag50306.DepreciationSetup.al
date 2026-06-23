page 50306 "Depreciation Setup"
{
    ApplicationArea = All;
    Caption = 'Depreciation Setup';
    PageType = List;
    SourceTable = "Depreciation setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Months field.', Comment = '%';
                }

                field(Months; Rec.Months)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Months field.', Comment = '%';
                }

                field(Depreciation; Rec.Depreciation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Depreciation field.', Comment = '%';
                }
            }
        }
    }
}
