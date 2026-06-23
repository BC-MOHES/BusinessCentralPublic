table 50033 "Config. Impresión Muestras"
{
    Caption = 'Config. Impresión Muestras';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No de muestras"; Integer)
        {
            Caption = 'No. of samples';
            DataClassification = ToBeClassified;

        }
        field(2; "Esquema de impresión"; Text[50])
        {
            Caption = 'Print scheme';
            DataClassification = ToBeClassified;

        }
    }
}