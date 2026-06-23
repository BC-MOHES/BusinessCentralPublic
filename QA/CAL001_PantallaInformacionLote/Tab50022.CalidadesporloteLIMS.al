table 50022 "Calidades por lote LIMS"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nueva tabla NAV005 

    DataPerCompany = false;
    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Description = 'Num. Item. Num. Producto';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Description = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            Description = 'Lot No.';
            NotBlank = true;
        }
        field(4; Calidad; Code[20])
        {
            Caption = 'Quality';
            Description = 'Calidad';
        }
        field(5; "Descripción"; Text[30])
        {
            Caption = 'Descripcion';
            Description = 'Descripcion';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio por texto de 100 carácteres';
        }
        field(6; "Descripción New"; Text[100])
        {
            Caption = 'Description';
            Description = 'Descripcion';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Lot No.", Calidad)
        {
        }
    }

    fieldgroups
    {
    }
}

