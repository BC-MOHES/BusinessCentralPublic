table 50132 "Reprint Request Line"
{
    Caption = 'Reprint Request Line';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Request No.';
            TableRelation = "Solicitud Re-impresion";
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(3; "Source ID"; Integer)
        {
            Caption = 'Source Record ID';
        }

        field(4; Quantity; Integer)
        {
            Caption = 'Quantity';
        }

        field(5; "Line Status"; Enum "Reprint Line Status")
        {
            Caption = 'Line Status';
        }
    }

    keys
    {
        key(PK; "No.", "Line No.")
        {
            Clustered = true;
        }
    }
}