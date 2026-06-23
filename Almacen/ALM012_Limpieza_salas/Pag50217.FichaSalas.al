page 50217 "Ficha Salas"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Salas;
    Caption = 'Ficha de Salas';

    layout
    {
        area(Content)
        {
            group("Datos de Sala")
            {
                field(IdSala; Rec.Sala)
                {
                    ApplicationArea = All;
                    Caption = 'Id de Sala';
                }

                field(Empresa; Rec.Empresa)
                {
                    ApplicationArea = All;
                    Caption = 'Empresa ERP';
                }

                field(Descripcion; Rec."Descripción")
                {
                    ApplicationArea = All;
                    Caption = 'Descripción de la sala';
                }
            }

            group("Producto y Lote")
            {
                field("Último Producto"; Rec."Último producto")
                {
                    ApplicationArea = All;
                    Caption = 'Último producto de la sala';
                }

                field("Último Lote"; Rec."Último Lote")
                {
                    ApplicationArea = All;
                    Caption = 'Último lote de producto de la sala';
                }

                field("Descripcion Producto"; Rec."Último producto descripción")
                {
                    ApplicationArea = All;
                    Caption = 'Descripción del último producto de la sala';
                }
            }

            /* group("Acciones en la Sala")
            {
                field("Suelo"; Rec.Suelo)
                {
                    ApplicationArea = All;
                    Caption = 'Realizar tareas de limpieza en el suelo de la sala.';
                }

                field("Superficies Horizontales"; Rec."Superficies Horizontales")
                {
                    ApplicationArea = All;
                    Caption = 'Realizar tareas de limpieza sobre superficies horizontales, tales como mesas, etc.';
                }

                field("Tubo Extracción"; Rec."Tubo Extracción")
                {
                    ApplicationArea = All;
                    Caption = 'Realizar tareas de limpieza en el tubo de extracción de la sala.';
                }

                field("Paredes y Techos"; Rec."Paredes y Techos")
                {
                    ApplicationArea = All;
                    Caption = 'Realizar tareas de limpieza en paredes y techos de la sala.';
                }

            } */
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