//Q17184
table 50031 "Packing Buffer"
{
    Caption = 'Packing Buffer';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            DataClassification = ToBeClassified;
            Editable = False;
        }
        field(2; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            Editable = False;
        }
        field(3; "Container by Pallet"; Integer)
        {
            Caption = 'Container by Pallet';
            Editable = False;
        }
        field(4; "Qty. by Container"; Decimal)
        {
            Caption = 'Qty. by Container';
            Editable = False;
        }
        field(5; "Qty. by Lot"; Decimal)
        {
            Caption = 'Qty. by Lot';
            Editable = False;
        }
        field(6; "Pallet Code"; Code[20])
        {
            Caption = 'Pallet Code';
            Editable = False;
        }
        field(7; "Qty. Filled Container"; Integer)
        {
            Caption = 'Qty. Filled Containers';
            Editable = False;
        }
        field(8; "Qty. Empty Container"; Integer)
        {
            Caption = 'Qty. Empty Containers';
            Editable = False;
        }
        field(9; "Cointainer Total"; Integer)
        {
            Caption = 'Cointainers Total';
            Editable = False;
        }
        field(10; "Pallet Total"; Integer)
        {
            Caption = 'Pallets Total';
            Editable = False;
        }
    }

    keys
    {
        key(Key1; "Shipment No.", "Lot No.")
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}