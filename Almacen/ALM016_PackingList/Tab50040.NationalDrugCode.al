table 50040 "National Drug Code"
{
    Caption = 'National Drug Code';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[30])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Item No.", "Code")
        {
            Clustered = true;
        }
    }
}
