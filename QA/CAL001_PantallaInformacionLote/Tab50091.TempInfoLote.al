table 50091 "Temp Info Lote"
{
    fields
    {

        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            NotBlank = true;
        }

        field(50200; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';

            Editable = false;
        }

        field(50230; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            Editable = false;
        }

        field(50270; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            Editable = true;
        }

    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Expiration Date", "Retest Date", "Entry Date", "Lot No.")
        {
            Clustered = true;
        }

    }
}