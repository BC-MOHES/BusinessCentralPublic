/// <summary>
/// Table Waste Shipment Line (ID 50109).
/// </summary>
/// 
/// XGG 170624 - Nueva funcionalidad para residuos
/// 
table 50109 "Waste Shipment Line"
{
    Caption = 'Waste Shipment Line';
    DataClassification = ToBeClassified;
    ObsoleteState = Removed;
    ObsoleteReason = 'Cambio de PK';

    fields
    {
        field(10; "Line No."; Code[10])
        {
            Caption = 'Line No.';
        }
        field(15; "Line No. New"; Integer)
        {
            Caption = 'Line No.';
        }
        field(20; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(30; Item; Code[20])
        {
            Caption = 'Item';
            TableRelation = Item;
        }
        field(40; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field(Item));
        }
        field(50; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ObsoleteState = Removed;
            ObsoleteReason = 'No estaba apuntando a ninguna tabla';

        }
        field(55; "Item Description New"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field(Item)));
            Editable = false;

        }
        field(60; Units; Decimal)
        {
            Caption = 'Units';
        }
        field(70; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(80; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(90; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
        }
        field(100; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.';
        }
        field(110; Vendor; Code[20])
        {
            Caption = 'Vendor';
        }

    }
    keys
    {
        key(PK; "Line No.", "Document No.")
        {
            Clustered = true;
        }
        key(Key2; Vendor)
        {

        }

    }

    trigger OnInsert()
    var
        WasteHeader: Record "Waste Shipment Header";
    begin
        if WasteHeader.Get(Rec."Document No.") then begin
            if WasteHeader.Vendor <> '' then begin
                Rec.Vendor := WasteHeader.Vendor;
            end;
        end;
    end;


}
