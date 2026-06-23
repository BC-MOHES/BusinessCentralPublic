table 50133 "Reprint Request Log"
{
    Caption = 'Reprint Request Log';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }

        field(2; "Request No."; Code[20])
        {
            Caption = 'Request No.';
        }

        field(3; "Entry Type"; Enum "Reprint Log Type")
        {
            Caption = 'Entry Type';
        }

        field(4; "User ID"; Code[50])
        {
            Caption = 'User ID';
        }

        field(5; "Entry DateTime"; DateTime)
        {
            Caption = 'Entry Date-Time';
        }

        field(6; "Comment"; Text[250])
        {
            Caption = 'Comment';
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