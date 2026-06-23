page 50069 "Lista Incidencias Cerradas"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Incidencias;
    CardPageId = "Ficha incidencia";
    SourceTableView = where(Estado = filter(= 'Cerrado'));

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(Titulo; Titulo)
                {
                    ApplicationArea = All;
                }
                field("Usuario Alta"; "Usuario Alta")
                {
                    ApplicationArea = All;
                }
                field(Departamento; Departamento)
                {
                    ApplicationArea = All;
                }
                field("Fecha y hora entrada"; "Fecha y hora entrada")
                {
                    ApplicationArea = All;
                }
                field(Estado; Estado)
                {
                    ApplicationArea = All;
                }
                field("Usuario asignado"; "Usuario asignado")
                {
                    ApplicationArea = All;
                }
                field("Categoría"; "Categoría")
                {
                    ApplicationArea = All;
                }
                field("Subcategoría"; "Subcategoría")
                {
                    ApplicationArea = All;
                }
                field(Prioridad; Prioridad)
                {
                    ApplicationArea = All;
                }
            }
        }
    }



}