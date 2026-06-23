table 50048 "Auditoría muestras"
{
    Caption = 'Auditoría muestras';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Nº mov."; Integer)
        {
            Caption = 'Nº mov.';
            DataClassification = ToBeClassified;
        }
        field(2; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";

        }
        field(3; "Fecha/Hora registro"; DateTime)
        {
            Caption = 'Registration DateTime';
            DataClassification = ToBeClassified;
        }
        field(4; Producto; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
        }
        field(5; Variante; Code[20])
        {
            Caption = 'Variant';
            DataClassification = ToBeClassified;
        }
        field(6; "Ha leído manual"; Boolean)
        {
            Caption = 'Has read manual';
            DataClassification = ToBeClassified;
        }
        field(7; "Nº lote"; Code[20])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(8; "Nº muestras"; Integer)
        {
            Caption = 'Number of samples';
            DataClassification = ToBeClassified;
        }
        field(9; "Etiquetas imprimidas"; Boolean)
        {
            Caption = 'Printed labels';
            DataClassification = ToBeClassified;
        }
        field(10; "Inspección envases"; Boolean)
        {
            Caption = 'Inspection of transport, packaging, closures and seals';
            DataClassification = ToBeClassified;
        }
        field(11; "Certificado limpieza"; Boolean)
        {
            Caption = 'Cleaning certificate';
            DataClassification = ToBeClassified;
        }
        field(12; "Nº pedido compra"; Code[20])
        {
            Caption = 'Purchase Order No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Nº mov.")
        {
            Clustered = true;
        }
    }
}
