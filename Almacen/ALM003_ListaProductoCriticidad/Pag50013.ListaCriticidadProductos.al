/// <summary>
/// Page Lista Criticidad Productos (ID 50013).
/// </summary>
page 50013 "Lista Criticidad Productos"
{
    ApplicationArea = All;
    Caption = 'Lista Criticidad Productos';
    PageType = List;
    SourceTable = Item;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the item.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies what you are selling.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Tradename; Rec.Tradename)
                {
                    ToolTip = 'Specifies the value of the Tradename field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Gestionar con LIMS"; Rec."Gestionar con LIMS")
                {
                    ToolTip = 'Specifies the value of the Gestionar con LIMS field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("NO Muestreable"; Rec."NO Muestreable")
                {
                    ToolTip = 'Specifies the value of the NO Muestreable field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Use Only Approved Manufact"; Rec."Use Only Approved Manufact")
                {
                    ToolTip = 'Specifies the value of the Use Only Approved Manufacturers field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Criticidad; Rec.Criticidad)
                {
                    ToolTip = 'Specifies the value of the ADR field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }
}
