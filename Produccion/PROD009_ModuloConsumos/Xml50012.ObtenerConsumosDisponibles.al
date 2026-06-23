xmlport 50012 "Obtener Consumos Disponibles"
{

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(CosumosDisponiblesList)
        {
            MaxOccurs = Once;
            tableelement("Consumos disponibles O.P"; "Consumos disponibles O.P")
            {
                MinOccurs = Zero;
                XmlName = 'ConsumosDisponibles';

                fieldelement(Producto; "Consumos disponibles O.P"."Item No.")
                {
                }
                fieldelement(Descripcion; "Consumos disponibles O.P".Description)
                {
                }
                fieldelement(Pos; "Consumos disponibles O.P".Position)
                {
                }
                fieldelement(Pos2; "Consumos disponibles O.P".Position2)
                {
                }
                fieldelement(Lote; "Consumos disponibles O.P"."Lot No.")
                {
                }
                fieldelement(Quantity; "Consumos disponibles O.P".Quantity)
                {
                }
                fieldelement(CdadPendiente; "Consumos disponibles O.P"."Cantidad pendiente")
                {
                }
                fieldelement(CdadDevuelta; "Consumos disponibles O.P"."Cantidad devuleta")
                {
                }
                fieldelement(CdadOP; "Consumos disponibles O.P"."Cantidad OP")
                {
                }
                fieldelement(Leido; "Consumos disponibles O.P"."Leído")
                {
                }
                fieldelement(LineNo; "Consumos disponibles O.P"."Line No.")
                {
                }
                fieldelement(LocationCode; "Consumos disponibles O.P"."Location Code")
                {
                }
                fieldelement(NumPos; "Consumos disponibles O.P".NumPos)
                {
                }
                fieldelement(NumPos2; "Consumos disponibles O.P".NumPos2)
                {
                }
                fieldelement(PartidaOrigen; "Consumos disponibles O.P"."Partida origen")
                {
                }
                fieldelement(POLineNo; "Consumos disponibles O.P"."Prod. Order Line No.")
                {
                }
                fieldelement(PO; "Consumos disponibles O.P"."Prod. Order No.")
                {
                }
                fieldelement(POStatus; "Consumos disponibles O.P".Status)
                {
                }
                fieldelement(UM; "Consumos disponibles O.P"."Unit of Measure Code")
                {
                }
                fieldelement(VariantCode; "Consumos disponibles O.P"."Variant Code")
                {
                }
                fieldelement(CdadEsperada; "Consumos disponibles O.P"."Cantidad esperada")
                {
                }


                trigger OnPreXmlItem()
                begin
                    "Consumos disponibles O.P".SETRANGE("Prod. Order No.", g_codOP);
                    //"Consumos disponibles O.P".CalcFields("Cantidad esperada OP");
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

