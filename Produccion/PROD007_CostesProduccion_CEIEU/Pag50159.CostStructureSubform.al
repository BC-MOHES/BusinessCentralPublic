page 50159 "Cost Structure Subform"
{

    Caption = 'Cost Structure Subform';
    PageType = ListPart;
    SourceTable = "Cost Structure Line";
    DelayedInsert = true;
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Quantity per field.';
                    ApplicationArea = All;
                }
                field("Production Structure Version"; "Production Structure Version")
                {
                    ApplicationArea = All;
                    Caption = 'Versión';
                    Visible = false;
                }
            }
        }
    }


}