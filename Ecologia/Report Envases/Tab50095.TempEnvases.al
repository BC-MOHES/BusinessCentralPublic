table 50095 "Temporal Envases"
{
    Caption = 'Temporal Envases';
    DataClassification = ToBeClassified;
    fields
    {
        field(1; Tipo; Option)
        {
            OptionMembers = Pallet,Package;
            Caption = 'Type';
        }
        field(2; "Código"; Code[20])
        {
            Caption = 'Code';
        }
        field(3; Nombre; Text[50])
        {
            Caption = 'Name';
        }
        field(4; "Cantidad"; Decimal)
        {
            Caption = 'Quantity';
        }
        field(5; Peso; Decimal)
        {
            Caption = 'Weight';
        }
        field(6; "Total peso"; Decimal)
        {
            Caption = 'Total Weight';
        }
    }

    keys
    {
        key(PK; Tipo, "Código")
        {
            Clustered = true;
        }
    }
}