table 50111 "Temp informes OP"
{
    Caption = 'Temp informes OP';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Item; Code[20])
        {
            Caption = 'Item';
        }
        field(2; OP; Code[20])
        {
            Caption = 'OP';
        }
        field(3; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(4; Lot; Code[20])
        {
            Caption = 'Lot';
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

        field(14; Dec9; Decimal)
        {
            Caption = 'Dec9';
        }
        field(15; Dec10; Decimal)
        {
            Caption = 'Dec10';
        }

    }
    keys
    {
        key(PK; Item, OP)
        {
            Clustered = true;
        }
    }
}
