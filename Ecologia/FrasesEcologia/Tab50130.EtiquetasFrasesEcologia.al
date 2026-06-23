table 50130 "Etiquetas Frases Ecologia"
{
    DataClassification = ToBeClassified;
    Caption = 'H and P Phrases Labels';

    fields
    {
        field(10; "No. impresion"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(20; Direccion; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "NTelefono/NFax"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "No. producto"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(30; Producto; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(40; NCAS; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(41; "Nº ONU"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(42; Picto; Code[10])
        {
            Caption = 'Picto';
        }
        field(50; Cabecera1; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(55; Texto1; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(60; Cabecera2; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(65; Texto2; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(70; Cabecera3; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(75; Texto3; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(80; Fecha; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(90; "No. etiqueta"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(100; "Total etiquetas"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(110; Formato; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(120; Impresa; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "No. impresion")
        {
            Clustered = true;
        }
    }
}