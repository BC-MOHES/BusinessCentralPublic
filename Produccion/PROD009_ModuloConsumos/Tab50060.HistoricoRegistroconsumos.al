table 50060 "Historico registro consumos"
{
    Caption = 'Historico registro consumos';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Simulated,Planned,Firm Planned,Released,Finished';
            OptionMembers = Simulated,Planned,"Firm Planned",Released,Finished;
        }
        field(2; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            //TableRelation = "Production Order"."No." WHERE(Status = FIELD(Status));
        }
        field(3; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
            //TableRelation = "Prod. Order Line"."Line No." WHERE(Status = FIELD(Status),
            //                                                     "Prod. Order No." = FIELD("Prod. Order No."));
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            //TableRelation = Item WHERE(Type = CONST(Inventory));

            trigger OnValidate()
            var

            begin
            end;
        }
        field(12; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            //TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; Quantity; Decimal)
        {
            Caption = 'Quantity';
            Description = '294';
        }
        field(15; Position; Code[10])
        {
            Caption = 'Position';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            //TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));


        }
        field(30; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            //TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(31; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(32; "Nº entrada"; Integer)
        {
            Caption = 'Entry No.';
        }
        field(33; "Fecha/hora"; Datetime)
        {
            Caption = 'DateTime';
        }
        field(34; Usuario; Text[30])
        {
            Caption = 'User';
        }

        field(35; Position2; Code[10])
        {
            Caption = 'Position2';

        }
        field(36; Preconsumo; Boolean)
        {
            Caption = 'Preconsumo';

        }

        field(37; Verificado; Boolean)
        {
            Caption = 'Verified';

        }
        field(38; NumPos; Integer)
        {
            Caption = 'NumPos';
        }
        field(39; NumPos2; Integer)
        {
            Caption = 'NumPos2';
        }
        field(40; Fecha; Date)
        {
            Caption = 'Date';
        }
        field(41; Hora; Time)
        {
            Caption = 'Time';
        }
    }

    keys
    {
        key(Key1; Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.", "Item No.", "Lot No.", "Nº entrada", "Fecha/hora")
        {
        }
    }

    fieldgroups
    {
    }
}
