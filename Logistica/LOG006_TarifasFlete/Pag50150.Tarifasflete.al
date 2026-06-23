/// <summary>
/// Page Tarifas flete (ID 50150).
/// </summary>
page 50150 "Tarifas flete"
{

    ApplicationArea = All;
    Caption = 'Freight rates';
    PageType = List;
    SourceTable = "Tarifas flete";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Destino; Rec.Destino)
                {
                    ToolTip = 'Specifies the value of the Destino field';
                    ApplicationArea = All;
                }
                field("Filtro código"; Rec."Filtro código")
                {
                    ToolTip = 'Specifies the value of the Filtro código field';
                    ApplicationArea = All;
                }
                field(Transporte; Rec.Transporte)
                {
                    ToolTip = 'Specifies the value of the Transporte field';
                    ApplicationArea = All;
                }
                field(KG; Rec.KG)
                {
                    ToolTip = 'Specifies the value of the KG field';
                    ApplicationArea = All;
                }
                field(Precio; Rec.Precio)
                {
                    ToolTip = 'Specifies the value of the Precio field';
                    ApplicationArea = All;
                }
                field("% Peaje"; Rec."% Peaje")
                {
                    ToolTip = 'Specifies the value of the % Peaje field';
                    ApplicationArea = All;
                }
                field("% Fuel"; "% Fuel")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
