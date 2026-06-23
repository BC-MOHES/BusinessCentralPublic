xmlport 50011 "Historico consumos"
{

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(HistoricoConsumosList)
        {
            MaxOccurs = Once;
            tableelement("Historico registro consumos"; "Historico registro consumos")
            {
                MinOccurs = Zero;
                XmlName = 'HistoricoConsumos';


                fieldelement(POStatus; "Historico registro consumos".Status)
                {
                }
                fieldelement(PO; "Historico registro consumos"."Prod. Order No.")
                {
                }
                fieldelement(POLineNo; "Historico registro consumos"."Prod. Order Line No.")
                {
                }
                fieldelement(LineNo; "Historico registro consumos"."Line No.")
                {
                }
                fieldelement(Producto; "Historico registro consumos"."Item No.")
                {
                }
                fieldelement(Descripcion; "Historico registro consumos".Description)
                {
                }
                fieldelement(UM; "Historico registro consumos"."Unit of Measure Code")
                {
                }
                fieldelement(Quantity; "Historico registro consumos".Quantity)
                {
                }
                fieldelement(Pos; "Historico registro consumos".Position)
                {
                }
                fieldelement(VariantCode; "Historico registro consumos"."Variant Code")
                {
                }
                fieldelement(LocationCode; "Historico registro consumos"."Location Code")
                {
                }
                fieldelement(Lote; "Historico registro consumos"."Lot No.")
                {
                }
                fieldelement(NEntrada; "Historico registro consumos"."Nº entrada")
                {
                }
                fieldelement(Pos2; "Historico registro consumos".Position2)
                {
                }
                fieldelement(Preconsumo; "Historico registro consumos".Preconsumo)
                {
                }

                fieldelement(NumPos; "Historico registro consumos".NumPos)
                {
                }
                fieldelement(NumPos2; "Historico registro consumos".NumPos2)
                {
                }
                fieldelement(Fecha; "Historico registro consumos".Fecha)
                {

                }
                fieldelement(Hora; "Historico registro consumos".Hora)
                {

                }
                fieldelement(Usuario; "Historico registro consumos".Usuario)
                {
                }
                fieldelement(Verificado; "Historico registro consumos".Verificado)
                {
                }

                trigger OnPreXmlItem()
                begin
                    "Historico registro consumos".SETRANGE("Prod. Order No.", g_codOP);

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

