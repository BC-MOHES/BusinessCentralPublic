/// <summary>
/// Table Cost Structure Header (ID 50101).
/// Tabla para costes, no debe de tener LM asociada 09/01/24
/// </summary>
table 50101 "Cost Structure Header"
{
    Caption = 'Cost Structure Header';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No." where(Type = const(Inventory));
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(40; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = Enabled,Disabled,Archived;
        }
        field(60; "Production Structure Type"; Option)
        {
            Caption = 'Cost Structure Type';
            DataClassification = ToBeClassified;
            OptionMembers = Cost,Estimated,Budget;
        }
        field(70; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(80; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(90; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Item No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No.")) ELSE
            IF ("Item No." = FILTER('')) "Unit of Measure".Code;
        }
        field(100; "Lot Size"; Decimal)
        {
            Caption = 'Lot Size Std.';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(110; "Version"; Code[10])
        {
            Caption = 'Version';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(120; "Observaciones"; Text[2048])
        {
            Caption = 'Observaciones';
            DataClassification = ToBeClassified;

        }
        field(130; "Last Modified by"; Code[50])
        {
            Caption = 'Last Modified by';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(140; Archivada; Boolean)
        {
            Caption = 'Archivada';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "No.", Version)
        {
            Clustered = true;
        }
    }
    trigger OnModify()
    begin
        "Last Date Modified" := TODAY;
        "Last Modified by" := USERID;
        "Creation Date" := Today;
    end;
}
