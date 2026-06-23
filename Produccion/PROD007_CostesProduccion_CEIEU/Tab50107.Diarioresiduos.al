table 50107 "Diario residuos"
{
    Caption = 'Diario residuos';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Code[20])
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(4; Cost; Decimal)
        {
            Caption = 'Cost';
        }
        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(6; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(7; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.';
        }

    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Vendor No.")
        {

        }

    }
}
