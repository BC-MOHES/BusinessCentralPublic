/// <summary>
/// Table BC_Solicitudes_Reimpresion (ID 50011).
/// </summary>
table 50066 BC_Solicitudes_Reimpresion
{
    Caption = 'BC_Solicitudes_Reimpresion';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
            DataClassification = ToBeClassified;
        }
        field(2; IdSolicitudes; Integer)
        {
            Caption = 'IdSolicitudes';
            DataClassification = ToBeClassified;
        }
        field(3; ORIGREC; Integer)
        {
            Caption = 'ORIGREC';
            DataClassification = ToBeClassified;
        }
        field(4; Usuario; Text[100])
        {
            Caption = 'User';
            DataClassification = ToBeClassified;
        }
        field(5; Fecha; DateTime)
        {
            Caption = 'Date';
            DataClassification = ToBeClassified;
        }
        field(6; Estado; Boolean)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; ID)
        {
            Clustered = true;
        }
    }
}
