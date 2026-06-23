table 50110 "Waste Shipment Line New"
{
    Caption = 'Waste Shipment Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Line No."; Integer)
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
            TableRelation = Item."No." where("Clasificación" = filter('RES'));
        }
        field(40; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field(Item));
        }
        field(50; "Item Description"; Text[100])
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
        field(120; "Send it"; Boolean)
        {
            Caption = 'Send it';
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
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