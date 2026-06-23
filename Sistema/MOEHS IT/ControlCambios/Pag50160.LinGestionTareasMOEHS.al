/// <summary>
/// Page Lin. Gestion Tareas MOEHS (ID 50160).
/// </summary>
page 50160 "Lin. Gestion Tareas MOEHS"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Lin. Gestion Tareas MOEHS";
    AutoSplitKey = true;
    Caption = 'Objetos Afectados';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Nº Tarea"; "Nº Tarea")
                {
                    ApplicationArea = All;
                    Visible = false;
                }

                field("Nº Linea"; "Nº Linea")
                {
                    ApplicationArea = All;
                    Visible = false;
                }

                field("Object Type"; "Object Type")
                {
                    ApplicationArea = All;
                }

                field("Object ID"; "Object ID")
                {
                    ApplicationArea = All;
                }

                field("Object Name"; "Object Name")
                {
                    ApplicationArea = All;
                }

                field("Id."; "Id.")
                {
                    ApplicationArea = All;
                }

                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                }

                field(Development; Development)
                {
                    ApplicationArea = All;
                }

                field(Test; Test)
                {
                    ApplicationArea = All;
                }

                field(Production; Production)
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

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}