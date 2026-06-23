/// <summary>
/// Page Production Structure Subform (ID 50121).
/// </summary>
page 50121 "Production Structure Subform"
{

    Caption = 'Production Structure Subform';
    PageType = ListPart;
    SourceTable = "Production Structure Line M";
    DelayedInsert = true;
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    ToolTip = 'Specifies the value of the Position field.';
                    ApplicationArea = All;
                }
                field("Position 2"; "Position 2")
                {
                    ApplicationArea = All;
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ToolTip = 'Specifies the value of the Quantity per field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Quantity per field.';
                    ApplicationArea = All;
                }
            }
        }
    }


}
