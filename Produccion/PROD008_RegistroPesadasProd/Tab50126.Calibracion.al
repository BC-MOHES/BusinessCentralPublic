table 50126 "Calibracion"
{
    fields
    {
        field(1; "No_Registro"; Integer)
        {
        }
        field(2; "Nombre_Maquina"; Text[200])
        {
        }
        field(3; "Bascula"; Text[200])
        {
        }
        field(4; "Modulo"; Text[200])
        {
        }
        field(5; Peso1Verificado; Decimal)
        {
        }
        field(6; Peso2Verificado; Decimal)
        {
        }
        field(7; FechaHora; DateTime)
        {
        }
        field(8; "Empresa"; Text[200])
        {
        }
        field(9; "User ID"; Code[200])
        {
        }
        field(10; "Validator ID"; Code[200])
        {
        }
    }

    keys
    {
        key(Key1; "No_Registro")
        {
        }
    }

    fieldgroups
    {
    }
}