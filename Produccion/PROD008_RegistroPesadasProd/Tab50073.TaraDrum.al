table 50073 "Tara Drum"
{
    // 186 25.06.20 VCC: Registro diario producción desde info básculas.

    Caption = 'Drum tara';

    fields
    {
        field(1; "N_Tambor"; Code[10])
        {
            Caption = 'Tambor No.';
        }
        field(2; Tara; Decimal)
        {
            Caption = 'Tare';
        }
        field(3; Fecha; DateTime)
        {
            Caption = 'Date';
        }
        field(4; Usuario; Text[30])
        {
            Caption = 'User';
        }
        field(5; "Bag batch"; Code[10])
        {
            Caption = 'Bag Lot';
        }
        field(6; "Bag batch 2"; Code[10])
        {
            Caption = 'Bag Lot 2';
        }
        field(100; Printed; Boolean)
        {
            Caption = 'Printed';
        }
        field(110; Modulo; Integer)
        {
            Caption = 'Module';
        }
        field(120; Printer; Code[200])
        {
            Caption = 'Printer';
        }
    }

    keys
    {
        key(Key1; "N_Tambor")
        {
        }
    }

    fieldgroups
    {
    }
}

