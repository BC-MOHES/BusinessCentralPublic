/// <summary>
/// Page Tarifas seguro (ID 50151).
/// </summary>
page 50151 "Tarifas seguro"
{

    ApplicationArea = All;
    Caption = 'Insurance rates';
    PageType = List;
    SourceTable = "Tarifas seguro";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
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
            }
        }
    }

}
