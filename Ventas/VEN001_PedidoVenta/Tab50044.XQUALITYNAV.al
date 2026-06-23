/// <summary>
/// Table "X_QUALITY_NAV" (ID 50044).
/// </summary>
table 50044 X_QUALITY_NAV
{
    Caption = 'Calidades LIMS';
    TableType = ExternalSQL;
    ExternalName = 'X_QUALITY_NAV';
    ExternalSchema = 'dbo';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; ORIGREC; Integer)
        {
            Caption = 'ORIGREC';
            DataClassification = ToBeClassified;
        }
        field(20; ORIGSTS; Text[1])
        {
            Caption = 'ORIGSTS';
            DataClassification = ToBeClassified;
        }
        field(30; MATCODE; Text[30])
        {
            Caption = 'MATCODE';
            DataClassification = ToBeClassified;
        }
        field(40; SAMPLEGROUPNAME; Text[250])
        {
            Caption = 'SAMPLEGROUPNAME';
            DataClassification = ToBeClassified;
        }
        field(50; PLANT; Text[25])
        {
            Caption = 'PLANT';
            DataClassification = ToBeClassified;
        }
        field(60; SENDTO; Text[50])
        {
            Caption = 'SENDTO';
            DataClassification = ToBeClassified;
        }
        field(70; TYPE_ITEM; Text[25])
        {
            Caption = 'TYPE_ITEM';
            DataClassification = ToBeClassified;
        }
        field(80; COMMENT; Text[50])
        {
            Caption = 'COMMENT';
            DataClassification = ToBeClassified;
        }
        field(90; UPD_DATE; DateTime)
        {
            Caption = 'UPD_DATE';
            DataClassification = ToBeClassified;
        }
        field(100; QUALITY; Text[250])
        {
            Caption = 'QUALITY';
            DataClassification = ToBeClassified;
        }
        field(110; "VERSION"; Integer)
        {
            Caption = 'VERSION';
            DataClassification = ToBeClassified;
        }
        field(120; SAMPLEGROUPCODE; Text[15])
        {
            Caption = 'SAMPLEGROUPCODE';
            DataClassification = ToBeClassified;
        }
        field(130; RASCLIENTID; Text[15])
        {
            Caption = 'RASCLIENTID';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; ORIGREC)
        {
            Clustered = true;
        }
    }
}
