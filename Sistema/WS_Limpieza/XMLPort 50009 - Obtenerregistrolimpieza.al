xmlport 50009 "Obtener registro limpieza"
{
    // 232 17.12.20 VCC: Creación.
    //     09.04.21 VCC: Aplicar campos Bool.

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(LimpiezaList)
        {
            MaxOccurs = Once;
            tableelement("Registro limpieza"; "Registro limpieza")
            {
                MinOccurs = Zero;
                XmlName = 'Limpieza';
                UseTemporary = true;
                fieldelement(UserID; "Registro limpieza".UserID)
                {
                }
                fieldelement(Fecha; "Registro limpieza".Fecha)
                {
                }
                fieldelement(Hora; "Registro limpieza".Hora)
                {
                }
                fieldelement(Producto; "Registro limpieza".Producto)
                {
                }
                fieldelement(Observaciones; "Registro limpieza".Observaciones)
                {
                }
                fieldelement(Sala; "Registro limpieza".Sala)
                {
                }
                fieldelement(Estado; "Registro limpieza".Estado)
                {
                }
                fieldelement(Empresa; "Registro limpieza".Empresa)
                {
                }
                // fieldelement(Suelo; "Registro limpieza".Suelo)
                // {
                // }
                // fieldelement(SupHoriz; "Registro limpieza"."Superficies Horizontales")
                // {
                // }
                // fieldelement(TuboExtrac; "Registro limpieza"."Tubo Extracción")
                // {
                // }
                // fieldelement(FiltroExtrac; "Registro limpieza"."Filtro Extracción")
                // {
                // }
                // fieldelement(ParedesTechos; "Registro limpieza"."Paredes y Techos")
                // {
                // }
                // fieldelement(Cristales; "Registro limpieza".Cristales)
                // {
                // }
                // fieldelement(ZonaPesaje; "Registro limpieza"."Zona pesajes")
                // {
                // }
                // fieldelement(MesaUtensilios; "Registro limpieza"."Mesa de utensilios")
                // {
                // }

                trigger OnBeforeInsertRecord()
                var
                    Limpieza: Record 50074;
                    intMov: Integer;
                begin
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
        g_txtEmpresa: Text[30];
        g_codSala: Code[20];

    procedure InsertTemporaryRecords(var TemporaryLimpieza: Record 50074)
    begin
        IF TemporaryLimpieza.FINDFIRST THEN BEGIN
            REPEAT
                "Registro limpieza".INIT;
                "Registro limpieza" := TemporaryLimpieza;
                "Registro limpieza".INSERT;
            UNTIL TemporaryLimpieza.NEXT = 0;
        END;
    end;

}

