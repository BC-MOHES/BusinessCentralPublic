dotnet
{
    assembly(mscorlib)
    {
        type(System.DateTime; MyDateTime) { }
        type(System.Array; BCArray) { }
        type(System.Convert; BCConvert) { }
        type(System.IO.MemoryStream; BCMemoryStream) { }
    }
}
xmlport 50004 "Insertar registro limpieza"
{
    // 232 17.12.20 VCC: Creación.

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
                textelement(FirmaLimpiador)
                {
                    MaxOccurs = Once;
                    TextType = BigText;
                }
                textelement(FirmaValidador)
                {
                    MaxOccurs = Once;
                    TextType = BigText;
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
                    Company: Record 2000000006;
                    txtEmpresaReal: Text[30];
                begin
                    Limpieza.RESET;
                    IF Limpieza.FINDLAST THEN BEGIN
                        intMov := Limpieza.NMov + 1
                    END ELSE
                        intMov := 1;


                    Company.RESET;
                    Company.SETFILTER(Name, '%1', '*' + "Registro limpieza".Empresa + '*');
                    Company.FINDFIRST;

                    txtEmpresaReal := Company.Name;


                    "Registro limpieza".NMov := intMov;
                    "Registro limpieza".Empresa := txtEmpresaReal;


                    //tratar imagenes
                    Bytes := Convert.FromBase64String(FirmaLimpiador);
                    MemoryStream := MemoryStream.MemoryStream(Bytes);
                    "Registro limpieza".FirmaLimpiador.CREATEOUTSTREAM(os);
                    MemoryStream.WriteTo(os);


                    Bytes := Convert.FromBase64String(FirmaValidador);
                    MemoryStream := MemoryStream.MemoryStream(Bytes);
                    "Registro limpieza".FirmaValidador.CREATEOUTSTREAM(os);
                    MemoryStream.WriteTo(os);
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
        Bytes: DotNet BCArray;
        Convert: DotNet BCConvert;
        MemoryStream: DotNet BCMemoryStream;
        os: OutStream;
}

