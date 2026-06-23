page 50183 "Lista Preparación Partidas"
{
    // 167 12.05.20 VCC Creación page.
    // 253 10.02.21 VCC Añadir campo Completada.
    // 254 15.02.21 VCC Al pasar a siguiente pantalla agrupar información en tablas diferente (modificación variantes).

    PageType = list;
    SourceTable = 50063;
    Caption = 'Picking List';
    SourceTableView = sorting("Nº Partida") order(descending);

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Nº Partida"; "Nº Partida")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Completada; Completada)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part("Líneas"; 50184)
            {
                Editable = false;
                SubPageLink = "Nº Partida" = FIELD("Nº Partida");
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.FindFirst();
    end;


}

