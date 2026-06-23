page 50091 "Configuración Cat. SEVESO"
{
    Caption = 'SEVESO setup category';
    PageType = List;
    SourceTable = "Seveso Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Lower Th"; "Lower Th")
                {
                    ApplicationArea = All;
                }
                field("Upper Th"; "Upper Th")
                {
                    ApplicationArea = All;
                }
                field(Groups; Groups)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

