/// <summary>
/// Page Selec Estructura Producción (ID 50282).
/// </summary>
page 50282 "Selec Estructura Producción"
{
    Caption = 'Source Documents';
    //DataCaptionFields = Type, "Location Code";
    Editable = false;
    PageType = List;
    SourceTable = "Production Structure Header M";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Production Structure Type"; "Production Structure Type")
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    procedure GetResult(var ProdStructure: Record "Production Structure Header M")
    begin
        CurrPage.SetSelectionFilter(ProdStructure);
    end;
}