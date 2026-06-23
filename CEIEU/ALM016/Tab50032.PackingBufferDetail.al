//Q17184
table 50032 "Packing Buffer Detail"
{
    Caption = 'Packing Buffer Detail';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            Editable = False;
        }
        field(2; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            Editable = false;
        }
        field(3; "Pallet No."; Integer)
        {
            Caption = 'Pallet No.';
            Editable = false;
        }
        field(4; "Qty. by Container"; Decimal)
        {
            Caption = 'Qty. by Container';
            Editable = false;
        }
        field(5; "Net Kg per Pallet"; Decimal)
        {
            Caption = 'Net Kg per Pallet';
            Editable = false;
        }
        field(6; "Containers"; Integer)
        {
            Caption = 'Containers';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Shipment No.", "Lot No.", "Pallet No.")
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