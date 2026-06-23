xmlport 50008 "Lista Salas"
{
    // 232 17.12.20 VCC: Creación.

    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(SalasList)
        {
            MaxOccurs = Once;
            tableelement(Salas; Salas)
            {
                MinOccurs = Zero;
                XmlName = 'Sala';
                fieldelement(Code; Salas.Sala)
                {

                    trigger OnBeforePassField()
                    var
                        INT: Integer;
                    begin
                        //INT +=1
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    CONTADOR: Integer;
                begin
                    //Salas.SETRANGE(Empresa,g_txtEmpresa);
                    //CONTADOR +=1;
                end;

                trigger OnPreXmlItem()
                begin
                    Salas.SETRANGE(Empresa, g_txtEmpresa);
                end;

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

    procedure SetEmpresa(txtEmpresa: Text[30])
    var
        Company: Record 2000000006;
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        g_txtEmpresa := Company.Name;
    end;
}

