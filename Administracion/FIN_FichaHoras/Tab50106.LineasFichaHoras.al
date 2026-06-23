table 50106 "Lineas Ficha Horas"
{
    Caption = 'Líneas Ficha Horas';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(2; "OP No."; Code[20])
        {
            Caption = 'OP No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Hours"; Decimal)
        {
            Caption = 'Hours';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "No.", "OP No.")
        {
            Clustered = true;
        }
    }
}