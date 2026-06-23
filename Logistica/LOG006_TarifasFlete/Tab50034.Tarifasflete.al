/// <summary>
/// Table Tarifas flete (ID 50034).
/// </summary>
table 50034 "Tarifas flete"
{
    Caption = 'Freight rates';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Destino; Code[10])
        {
            Caption = 'Destination';
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region".Code;
        }
        field(2; "Filtro código"; Text[250])
        {
            Caption = 'Code filter';
            DataClassification = ToBeClassified;
        }
        field(3; Transporte; Code[20])
        {
            Caption = 'Transport';
            DataClassification = ToBeClassified;
            TableRelation = "Shipping Agent".Code;
        }
        field(4; KG; Decimal)
        {
            Caption = 'KG';
            DataClassification = ToBeClassified;
        }
        field(5; Precio; Decimal)
        {
            Caption = 'Price';
            DataClassification = ToBeClassified;
        }
        field(6; "% Peaje"; Decimal)
        {
            Caption = '% Toll';
            DataClassification = ToBeClassified;
        }
        field(7; "Código hasta"; Code[20])
        {
            Caption = 'Code up';
            DataClassification = ToBeClassified;
        }
        field(8; "% Fuel"; Decimal)
        {
            Caption = '% Fuel';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; Destino, "Filtro código", Transporte, KG)
        {
            Clustered = true;
        }
    }

}
