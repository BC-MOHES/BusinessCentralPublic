/// <summary>
/// Page Lista Gestion Tareas MOEHS (ID 50162).
/// </summary>
page 50162 "Lista Gestion Tareas MOEHS"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cab. Gestion Tareas MOEHS";
    CardPageId = "Gestion Tareas MOEHS";
    Caption = 'BC Developments';


    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Nº Tarea"; "Nº Tarea")
                {
                    ApplicationArea = All;
                }

                field(Descripcion; Descripcion)
                {
                    ApplicationArea = All;
                }

                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }

                field("Solicitado/Usuario"; "Solicitado/Usuario")
                {
                    ApplicationArea = All;
                }

                field(Departamento; Departamento)
                {
                    ApplicationArea = All;
                }

                field(Mejora; Mejora)
                {
                    ApplicationArea = All;
                }

                field("Fecha Fin"; "Fecha Fin")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;
                Visible = false;
                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}