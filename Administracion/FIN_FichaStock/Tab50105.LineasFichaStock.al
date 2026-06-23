table 50105 "Lineas Ficha Stock"
{
    Caption = 'Líneas Ficha Stock';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Location"; Code[10])
        {
            Caption = 'Location';
            DataClassification = ToBeClassified;
        }
        field(4; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(5; "PMP"; Decimal)
        {
            Caption = 'PMP';
            DataClassification = ToBeClassified;
        }
        field(6; "PMIS"; Decimal)
        {
            Caption = 'PMIS';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "No.", "Item No.", Location)
        {
            Clustered = true;
        }
    }
}