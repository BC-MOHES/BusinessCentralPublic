table 50114 "Resumen Costes Mes"
{
    Caption = 'Resumen Costes Mes';
    DataClassification = ToBeClassified;
    fields
    {
        //LÍNEAS
        field(1; "Código"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Descripcion; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Precio"; Decimal)
        {
            Caption = 'Price';
        }
        field(4; Horas; Decimal)
        {
            Caption = 'Hours';
        }
        field(5; "DQO"; Decimal)
        {
            Caption = 'DQO';
        }
        field(6; "Residuos"; Decimal)
        {
            Caption = 'Waste';
        }
        field(7; Lotes; Text[2048])
        {
            Caption = 'Lots';
        }
        field(8; Estado; Code[20])
        {
            Caption = 'Estado';
        }
    }

    keys
    {
        key(PK; "Código")
        {
            Clustered = true;
        }
    }
}