page 50333 "FB Impresión Etiquetas"
{
    PageType = CardPart;
    SourceTable = "Impresion etiquetas";
    Caption = 'Detalle etiqueta';

    layout
    {
        area(content)
        {
            group(Header)
            {
                Caption = 'Formato';
                field(Formato; Rec.Formato)
                {
                    ApplicationArea = All;
                    Style = StrongAccent;
                    ShowCaption = false;
                }
            }
            group(Etiqueta)
            {
                Caption = 'Nº etiqueta';
                field("No. etiqueta"; Rec."No. etiqueta")
                {
                    ApplicationArea = All;
                    Style = StrongAccent;
                    StyleExpr = true;
                    ShowCaption = false;
                }

            }
            group(TotalEtiquetas)
            {
                Caption = 'Total etiquetas';
                field("Total etiquetas"; Rec."Total etiquetas")
                {
                    ApplicationArea = All;
                    Style = StrongAccent;
                    StyleExpr = true;
                    ShowCaption = false;
                }
            }

            group(Producto)
            {
                Caption = 'Producto';

                field("No. producto"; Rec."No. producto")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }

                field(Descripcion; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }

                field(Lote; Rec.Lote)
                {
                    ApplicationArea = All;
                }
            }

            group(FechaImpresion)
            {
                Caption = 'Fecha';

                field(Fecha; Rec.Fecha)
                {
                    ApplicationArea = All;
                }
            }

            group(Sistema)
            {
                Caption = 'Sistema';

                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }

                field(Printer; Rec.Printer)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}