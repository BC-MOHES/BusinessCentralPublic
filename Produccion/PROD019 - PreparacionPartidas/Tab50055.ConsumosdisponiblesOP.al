table 50055 "Consumos disponibles O.P"
{
    // 058 VCC 22.03.19
    // 256 12.02.21 VCC: Preparación de partidas y consumos, tratar la posición como un entero para poder ordenar.
    // 265 03.03.21 VCC: Gestión posición 2.
    // 294 26.05.21VCC: Cambiar decimal places de Quantity, de 0:5 a undefinded (será2).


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
        field(32; "Leído"; Boolean)
        {
            Caption = 'Read';
        }
        field(33; "Cantidad pendiente"; Decimal)
        {
            Caption = 'Outstanding quantity';
        }
        field(34; "Partida origen"; Code[20])
        {
            Caption = 'Origin Picking';
        }
        field(35; "Cantidad devuleta"; Decimal)
        {
            Caption = 'Returned quantity';
        }
        field(36; "Cantidad OP"; Decimal)
        {
            Caption = 'Production Order quantity';
        }
        field(37; NumPos; Integer)
        {
            Description = '256';
        }
        field(38; Position2; Code[10])
        {
            Caption = 'Position2';
            Description = '265';
        }
        field(39; NumPos2; Integer)
        {
            Description = '265';
        }
        field(40; "Cantidad esperada OP"; Decimal)
        {
            Caption = 'Expected Production Order quantity';
            FieldClass = FlowField;
            CalcFormula = Lookup("Prod. Order Component"."Expected Quantity" WHERE(Status = FIELD(Status), "Prod. Order No." = FIELD("Prod. Order No."), "Prod. Order Line No." = field("Prod. Order Line No."), "Line No." = field("Line No.")));
        }
        field(41; "Cantidad esperada"; Decimal)
        {
            Caption = 'Expected quantity';
        }

    }

    keys
    {
        key(Key1; Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.", "Item No.", "Lot No.", NumPos)
        {
        }
    }

    fieldgroups
    {
    }
}

