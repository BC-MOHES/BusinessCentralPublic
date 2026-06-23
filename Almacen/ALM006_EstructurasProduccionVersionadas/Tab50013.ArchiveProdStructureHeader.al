table 50013 "Archive Prod. Structure Header"
{
    Caption = 'Archive Production Structure Header M';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;

        }
        Field(2; "Version No."; Integer)
        {
            Caption = 'Version No.';
            DataClassification = ToBeClassified;

        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No." where(Type = const(Inventory));
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(12; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = New,Certified,"Under Development",Closed,"En aprobación";

        }

        field(40; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(45; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(51; "Series No."; Code[10])
        {
            Caption = 'Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(60; "Production Structure Type"; Option)
        {
            Caption = 'Production Structure Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Development Structure","Re-Bottling Structure","Manufacturing Structure","Bottling Structure","External Work Structure";

        }
        field(61; "Lot Size"; Decimal)
        {
            Caption = 'Lot Size';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;

        }
        field(100; "Production BOM No."; Code[20])
        {
            Caption = 'Production BOM No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Header"."No." WHERE(Status = CONST(Certified));
        }
        field(101; "Production BOM Version Code"; Code[20])
        {
            Caption = 'Production BOM Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("Production BOM No."));
        }
        field(102; "Production BOM Series No."; Code[10])
        {
            Caption = 'Production BOM Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(103; "New Production BOM"; Boolean)
        {
            Caption = 'New Production BOM';
            DataClassification = ToBeClassified;

        }
        field(104; "Production BOM Vers.Series No."; Code[10])
        {
            Caption = 'Production BOM Vers.Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(111; "Manuf. BOM No."; Code[20])
        {
            Caption = 'Manuf. BOM No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Header"."No." WHERE(Status = CONST(Certified));
        }
        field(112; "Manuf. BOM Version Code"; Code[20])
        {
            Caption = 'Manuf. BOM Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("Production BOM No."));
        }
        field(113; "Manuf. BOM Series No."; Code[10])
        {
            Caption = 'Manuf. BOM Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(114; "Manuf. BOM Vers.Series No."; Code[10])
        {
            Caption = 'Manuf. BOM Vers.Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }

        field(150; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;

        }
        field(200; "Routing No."; Code[20])
        {
            Caption = 'Routing No.';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Header"."No." WHERE(Status = CONST(Certified));
        }
        field(201; "Routing Version Code"; Code[20])
        {
            Caption = 'Routing Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Version"."Version Code" WHERE("Routing No." = FIELD("Routing No."));
        }
        field(202; "Routing Series No."; Code[10])
        {
            Caption = 'Routing Series No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(203; "New Routing"; Boolean)
        {
            Caption = 'New Routing';
            DataClassification = ToBeClassified;

        }
        field(204; "Routing Vers. Series No."; Code[10])
        {
            Caption = 'Routing Vers. Series No.';
            DataClassification = ToBeClassified;
            Editable = False;
            TableRelation = "No. Series";
        }
        field(300; "Production Variant"; Boolean)
        {
            Caption = 'Production Variant';
            DataClassification = ToBeClassified;

        }
        field(301; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

        }
        field(302; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = "Location";

        }
        field(305; "Observaciones"; Text[2048])
        {
            Caption = 'Observaciones';
            DataClassification = ToBeClassified;

        }

        field(5060461; "Last Modified by"; Code[50])
        {
            Caption = 'Last Modified by';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;

        }
    }
    keys
    {
        key(PK; "No.", "Version No.")
        {
            Clustered = true;
        }
    }

    var

    trigger OnInsert()
    begin
    end;

    trigger OnModify()
    begin
    end;

    trigger OnDelete()
    begin

    end;

}
