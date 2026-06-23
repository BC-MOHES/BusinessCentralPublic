table 50098 "Cambio Estado Incidencia"
{
    Caption = 'Cambio Estado Incidencia';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(10; "No. cambio"; Integer)
        {
            Caption = 'No. cambio';
            DataClassification = ToBeClassified;
        }
        field(15; "No. incidencia"; Code[20])
        {
            Caption = 'No. incidencia';
            DataClassification = ToBeClassified;

        }
        field(20; "Estado anterior"; Code[20])
        {
            Caption = 'Estado anterior';
            DataClassification = ToBeClassified;
        }
        field(25; "Estado nuevo"; Code[20])
        {
            Caption = 'Estado nuevo';
            DataClassification = ToBeClassified;
        }
        field(30; "Usuario"; Code[20])
        {
            Caption = 'Usuario';
            DataClassification = ToBeClassified;
        }
        field(40; "Fecha y hora"; DateTime)
        {
            Caption = 'Fecha y hora';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No. cambio", "No. incidencia")
        {
        }

    }
}