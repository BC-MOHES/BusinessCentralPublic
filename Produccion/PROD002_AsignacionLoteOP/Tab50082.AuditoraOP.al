
table 50082 "Auditoría OP"
{
    Caption = 'Production Order Audit';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "OP No."; Code[20])
        {
            Caption = 'OP No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Deletion Reason"; Text[250])
        {
            Caption = 'Deletion Reason';
            DataClassification = ToBeClassified;
        }
        field(4; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
        }
        field(5; "Deletion Date"; DateTime)
        {
            Caption = 'Deletion Date';
            DataClassification = ToBeClassified;
        }
        field(6; "Item No"; Code[20])
        {
            Caption = 'Item No';
            DataClassification = ToBeClassified;
        }
        field(7; "Lot No"; Code[20])
        {
            Caption = 'Lot No';
            DataClassification = ToBeClassified;
        }
        field(8; "Item Name"; Text[100])
        {
            Caption = 'Item Name';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
