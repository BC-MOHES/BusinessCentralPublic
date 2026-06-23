table 50010 "Inventory Overview"
{

    // 226 15.12.20 VCC Pasar campo Muestra de físico a calculado.

    Caption = 'Inventory Overview';
    DrillDownPageID = "Inventory Overview";
    LookupPageID = "Inventory Overview";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';

        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = lookup(InfoLoteAlmacen.Quantity where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), Location = field("Location Code"), "Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo con otro cálculo';
        }
        field(15; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = lookup(InfoLoteAlmacen.Quantity where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), Location = field("Location Code"), "Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'No necesario';
        }
        field(50; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(65; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
        }

        field(100; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Description = '#QMW16.00.03:R269';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Base Unit of Measure" where("No." = field("Item No.")));
        }
        //CAL002
        field(101; "Unit of Measure Code 2"; Code[10])
        {
            Caption = 'Unit of Measure Code 2';
            TableRelation = "Unit of Measure";
        }
        field(102; "Qty Unit of Measure Code 2"; Decimal)
        {
            Caption = 'Qty Unit of Measure Code 2';
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5704; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = '#QMW110.00:T101';
            TableRelation = "Item Category";
        }
        field(5707; "Product Group Code"; Code[10])
        {
            Caption = 'Item Category';
            TableRelation = "Item Category".Code WHERE(Code = FIELD("Item Category Code"));
        }
        field(6500; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            TableRelation = "Serial No. Information"."Serial No." WHERE("Item No." = FIELD("Item No."),
                                                                         "Variant Code" = FIELD("Variant Code"),
                                                                         "Serial No." = FIELD("Serial No."));
        }
        field(6501; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            TableRelation = "Lot No. Information"."Lot No." WHERE("Item No." = FIELD("Item No."),
                                                                   "Variant Code" = FIELD("Variant Code"),
                                                                   "Lot No." = FIELD("Lot No."));
        }
        field(6502; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
        }
        field(6503; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(50000; Muestra; Boolean)
        {
            CalcFormula = Lookup("Lot No. Information".Muestra WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
            Description = 'Sample';
            FieldClass = FlowField;
        }
        field(50001; Analizando; Boolean)
        {
            Caption = 'Analyzing...';
            Description = 'XGG';
        }
        field(50007; Finished; Option)
        {
            Caption = 'Finished';
            Description = '250';
            OptionMembers = " ",MC,MCJ;
        }
        //COM013
        field(50060; "Manufacturer Code"; Code[20])
        {
            CalcFormula = lookup("Lot No. Information"."Manufacturer Code" Where("Lot No." = field("Lot No."), "Item No." = field("Item No.")));
            Caption = 'Manufacturer Code';
            Description = 'COM013';
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';

        }
        field(50070; "Manufacturer Name"; Text[50])
        {
            CalcFormula = Lookup("Manufacturer Moehs".Name WHERE(Code = FIELD("Manufacturer Code New")));
            Caption = 'Manufacturer Name';
            Description = 'COM013';
            FieldClass = FlowField;
        }
        field(50080; "No. pedido compra"; Code[20])
        {

            Caption = 'Purchase Order No.';
            Description = 'COM013';
        }
        field(50100; "Lot No. Trading Unit"; Code[20])
        {
            Caption = 'Lot No. Trading Unit';
            Description = '#PMW16.00.03:T251';
        }
        field(50101; "Trading Unit No."; Code[20])
        {
            Caption = 'Trading Unit No.';
            Description = '#PMW16.00.03:T251';
        }
        field(50102; "Quarantine Date"; Date)
        {
            Caption = 'Quarantine Date';

            trigger OnValidate()
            begin
                IF FORMAT("Quarantine Date") <> '' THEN BEGIN
                    VALIDATE("Availability Date", ("Quarantine Date" + 1));
                END;
            end;
        }
        field(50103; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo';
        }
        field(50104; Status; Code[20])
        {
            Caption = 'Status';
            //Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information".Status where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        field(50105; "Status Description"; Text[30])
        {
            CalcFormula = Lookup("Lot-/ Serial No. Status".Description WHERE(Code = FIELD("Status New")));
            Caption = 'Status Description';
            Description = 'COM013';
            FieldClass = FlowField;
        }
        field(50106; "Availability Date"; Date)
        {
            Caption = 'Availability Date';
        }
        field(50107; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."External Lot No." where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        //CAL002
        field(50108; "Fecha creacion lote"; Date)
        {
            Caption = 'Lot creation date';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Fecha de creación" where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        field(50109; "Homologación"; Boolean)
        {
            Caption = 'In Homologation';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."En Homologación" where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        field(50110; "Fecha movimiento"; Date)
        {
            Caption = 'Fecha movimiento';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Entry Date" where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        field(50111; "Fecha caducidad"; Date)
        {
            Caption = 'Fecha de caducidad';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Fecha caducidad" where("Lot No." = field("Lot No.")));
            ObsoleteState = Removed;
            ObsoleteReason = 'Nuevo campo calculado';
        }
        field(50112; "Fecha retest New"; Date)
        {
            Caption = 'Restest Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Retest Date" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50113; "Manufacturer Code New"; Code[20])
        {
            Caption = 'Manufacturer Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Manufacturer Code" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50114; "Status New"; Code[20])
        {
            Caption = 'Status';
            //Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information".Status WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50115; "External Lot No. New"; Text[30])
        {
            Caption = 'External Lot No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."External Lot No." WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50116; "Fecha creacion lote New"; Date)
        {
            Caption = 'Lot creation date';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Fecha de creación" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50117; "Fecha movimiento New"; Date)
        {
            Caption = 'Movement Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Entry Date" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50118; "Fecha caducidad New"; Date)
        {
            Caption = 'Date of Expiry';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Fecha caducidad" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50119; "Homologación New"; Boolean)
        {
            Caption = 'In Homologation';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."En Homologación" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        //-->INC0000153
        field(50120; "Nº envases almacén"; Integer)
        {
            Caption = 'No. of warehouse containers';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Nº Envases almacén" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        field(50121; "Nº envases muestra"; Integer)
        {
            Caption = 'No. of sample packages';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."Nº Envases muestra" WHERE("Item No." = FIELD("Item No."),
                                                                      "Lot No." = FIELD("Lot No."),
                                                                      "Variant Code" = FIELD("Variant Code")));
        }
        //<--INC0000153
        field(50200; ItemQuantity; Decimal)
        {
            Caption = 'Item Quantity';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry"."Remaining Quantity" where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Lot No." = field("Lot No."), "Location Code" = field("Location Code")));
        }

        field(50201; MovAlmacenItemQuantity; Decimal)
        {
            Caption = 'Mov Almacen Item Quantity';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Warehouse Entry".Quantity where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Lot No." = field("Lot No."), "Location Code" = field("Location Code")));
        }

        field(50202; "Item Classification"; Option)
        {
            CalcFormula = Lookup(Item."Clasificación" WHERE("No." = FIELD("Item No.")));
            OptionMembers = " ","PA","PI","MP","SUM","RES";
            Caption = 'Item Classification';
            Editable = false;
            FieldClass = FlowField;
        }



    }

    keys
    {
        key(Key1; "Entry No.")
        {

        }

        key(Key2; "Item No.", "Variant Code", "Serial No.", "Lot No.", "Location Code", "Bin Code", "Expiration Date")
        {
            // SumIndexFields = Quantity, "Quantity (Base)";
        }

    }

    fieldgroups
    {
    }

}

