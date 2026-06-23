table 50118 "Cab. productos costes"
{
    Caption = 'Cab. productos costes';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Item; Code[20])
        {
            Caption = 'Item';
        }

        field(5; Dec1; Decimal)
        {
            Caption = 'Dec1';
        }
        field(6; Dec2; Decimal)
        {
            Caption = 'Dec2';
        }
        field(7; Dec3; Decimal)
        {
            Caption = 'Dec3';
        }
        field(8; Dec4; Decimal)
        {
            Caption = 'Dec4';
        }
        field(9; Dec5; Decimal)
        {
            Caption = 'Dec5';
        }
        field(10; Dec6; Decimal)
        {
            Caption = 'Dec6';
        }
        field(11; Dec7; Decimal)
        {
            Caption = 'Dec7';
        }
        field(12; Dec8; Decimal)
        {
            Caption = 'Dec8';
        }
        field(13; Description; Text[250])
        {
            Caption = 'Dec8';
        }

    }
    keys
    {
        key(PK; Item)
        {
            Clustered = true;
        }
    }
}
