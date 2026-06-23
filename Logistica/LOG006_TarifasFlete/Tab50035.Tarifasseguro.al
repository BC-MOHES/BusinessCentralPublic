/// <summary>
/// Table Tarifas seguro (ID 50035).
/// </summary>
table 50035 "Tarifas seguro"
{
    Caption = 'Insurance rates';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Transporte; Code[10])
        {
            Caption = 'Transport';
            DataClassification = ToBeClassified;
            TableRelation = "Shipping Agent".Code;
        }
        field(2; KG; Decimal)
        {
            Caption = 'KG';
            DataClassification = ToBeClassified;
        }
        field(3; Precio; Decimal)
        {
            Caption = 'Price';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; Transporte, KG)
        {
            Clustered = true;
        }
    }

}
