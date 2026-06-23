page 50312 "Salas Modulos"
{

    PageType = List;
    SourceTable = SalasModulos;
    Editable = true;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Modulo; Modulo)
                {
                    ApplicationArea = All;
                }
                field(Sala; Sala)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}