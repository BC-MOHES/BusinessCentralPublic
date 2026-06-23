page 50334 "FB Etiquetas QR"
{
    PageType = CardPart;
    SourceTable = "Etiquetas QR";
    Caption = 'Detalle Etiqueta QR';
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(Producto)
            {
                Caption = 'Producto';
                ShowCaption = true;

                field("No. producto"; Rec."No. producto")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = true;
                }

                field(Descripcion; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }
            }

            group(Identificacion)
            {
                Caption = 'Identificación';

                field(DrumNumber_QR; Rec.DrumNumber_QR)
                {
                    ApplicationArea = All;
                    Caption = 'Drum Number';
                    Style = Attention;
                }

                field(Lote; Rec.Lote)
                {
                    ApplicationArea = All;
                }
            }

            group(Documento)
            {
                Caption = 'Documento';

                field(Fecha; Rec.Fecha)
                {
                    ApplicationArea = All;
                }

                field(NPedido; Rec.NPedido)
                {
                    ApplicationArea = All;
                    Caption = 'Nº Pedido';
                }
            }
        }
    }
}