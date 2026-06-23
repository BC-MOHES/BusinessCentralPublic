/// <summary>
/// Table Cost Structure Line (ID 50102).
/// Tabla para costes, no debe de tener LM asociada 09/01/24
/// </summary>
table 50102 "Cost Structure Line"
{
    Caption = 'Cost Structure Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(30; "Production Structure Version"; Code[10])
        {
            Caption = 'Production Structure Type';
            DataClassification = ToBeClassified;
        }
        field(40; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No." where(Type = const(Inventory));
        }
        field(50; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(60; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            Editable = False;
        }
        field(70; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Item No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No.")) ELSE
            IF ("Item No." = FILTER('')) "Unit of Measure".Code;
        }
        field(80; Archivada; Boolean)
        {
            Caption = 'Archivada';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No.", "Production Structure Version", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        CostStrucHeader: Record "Cost Structure Header";
    begin
        CostStrucHeader.Reset();
        CostStrucHeader.SetRange("No.", Rec."Document No.");
        if CostStrucHeader.Findfirst() then begin
            Rec."Production Structure Version" := CostStrucHeader.Version;
            Rec.Modify();
        end;
    end;

    var

        Item: record Item;

}
