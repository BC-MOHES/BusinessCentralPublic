page 50203 "Lista Muestreo lotes"
{
    DelayedInsert = false;
    DeleteAllowed = false;
    Description = '251';
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "Impresion etiquetas";
    SourceTableView = SORTING("No. impresion")
                      ORDER(Ascending)
                      WHERE(Formato = FILTER('MUESTRA_ENVASE | 2'));
    Caption = 'List of lot sampling';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Fecha; Fecha)
                {
                    ApplicationArea = all;
                }
                field("No. producto"; "No. producto")
                {
                    ApplicationArea = all;
                }
                field(Descripcion; Descripcion)
                {
                    ApplicationArea = all;
                }
                field(Lote; Lote)
                {
                    ApplicationArea = all;
                }
                field("No. etiqueta"; "No. etiqueta")
                {
                    ApplicationArea = all;
                }
                field("Total etiquetas"; "Total etiquetas")
                {
                    ApplicationArea = all;
                    Caption = 'Envases muestreados';
                }
                field(TextMuestra; TextMuestra)
                {
                    ApplicationArea = all;
                    Caption = 'Texto muestra';
                }
                field(Impresa; Impresa)
                {
                    ApplicationArea = all;
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

