xmlport 50013 "Consumos Disponibles Tablets"
{

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(CosumosDisponiblesTabletsList)
        {
            MaxOccurs = Once;
            tableelement("Registro consumos O.P tablets"; "Registro consumos O.P tablets")
            {
                MinOccurs = Zero;
                XmlName = 'ConsumosDisponiblesTablets';

                fieldelement(POStatus; "Registro consumos O.P tablets".Status)
                {
                }
                fieldelement(PO; "Registro consumos O.P tablets"."Prod. Order No.")
                {
                }
                fieldelement(POLineNo; "Registro consumos O.P tablets"."Prod. Order Line No.")
                {
                }
                fieldelement(LineNo; "Registro consumos O.P tablets"."Line No.")
                {
                }
                fieldelement(Producto; "Registro consumos O.P tablets"."Item No.")
                {
                }
                fieldelement(Descripcion; "Registro consumos O.P tablets".Description)
                {
                }
                fieldelement(UM; "Registro consumos O.P tablets"."Unit of Measure Code")
                {
                }
                fieldelement(Quantity; "Registro consumos O.P tablets".Quantity)
                {
                }
                fieldelement(Pos; "Registro consumos O.P tablets".Position)
                {
                }
                fieldelement(VariantCode; "Registro consumos O.P tablets"."Variant Code")
                {
                }
                fieldelement(LocationCode; "Registro consumos O.P tablets"."Location Code")
                {
                }
                fieldelement(Lote; "Registro consumos O.P tablets"."Lot No.")
                {
                }
                fieldelement(NEntrada; "Registro consumos O.P tablets"."Nº entrada")
                {
                }
                fieldelement(Pos2; "Registro consumos O.P tablets".Position2)
                {
                }
                fieldelement(Preconsumo; "Registro consumos O.P tablets".Preconsumo)
                {
                }

                fieldelement(NumPos; "Registro consumos O.P tablets".NumPos)
                {
                }
                fieldelement(NumPos2; "Registro consumos O.P tablets".NumPos2)
                {
                }

                trigger OnPreXmlItem()
                begin
                    "Registro consumos O.P tablets".SETRANGE("Prod. Order No.", g_codOP);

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

