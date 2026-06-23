xmlport 50014 "Obtener Cubas"
{

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(CubasList)
        {
            MaxOccurs = Once;
            tableelement("Item Journal Line"; "Item Journal Line")
            {
                MinOccurs = Zero;
                XmlName = 'CubasDisponibles';

                fieldelement(LineNo; "Item Journal Line"."Line No.")
                {
                }
                fieldelement(Producto; "Item Journal Line"."Item No.")
                {
                }
                fieldelement(Descripcion; "Item Journal Line".Description)
                {
                }
                fieldelement(Lote; "Item Journal Line"."Num Lote")
                {
                }
                fieldelement(Variante; "Item Journal Line"."Variant Code")
                {
                }
                fieldelement(Almacen; "Item Journal Line"."Location Code")
                {
                }
                fieldelement(CantidadEnOP; "Item Journal Line"."Cantidad en OP")
                {
                }
                fieldelement(Cantidad; "Item Journal Line".Quantity)
                {
                }
                fieldelement(UM; "Item Journal Line"."Unit of Measure Code")
                {
                }
                fieldelement(Posicion; "Item Journal Line".Position)
                {
                }
                fieldelement(Consumir; "Item Journal Line".Consumir)
                {
                }



                trigger OnPreXmlItem()
                var
                    ConfFabri: record "Manufacturing Setup";
                begin
                    ConfFabri.GET;
                    "Item Journal Line".SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
                    "Item Journal Line".SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
                    "Item Journal Line".SETRANGE("Prod. Order No.", g_codOP);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    var
        g_codOP: Code[20];

    procedure SetOP(codOP: code[20])

    begin

        g_codOP := codOP;
    end;
}

