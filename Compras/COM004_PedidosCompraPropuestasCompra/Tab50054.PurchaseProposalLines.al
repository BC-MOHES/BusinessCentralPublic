/// <summary>
/// Table Purchase Proposal Lines (ID 50054).
/// </summary>
table 50054 "Purchase Proposal Lines"
{
    Caption = 'Purchase Proposal Lines';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; No; Code[20])
        {
            Caption = 'No';
            DataClassification = ToBeClassified;

        }
        field(20; "Nº línea"; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(30; Item; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Type Line" = CONST(Item)) Item."No.";
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TESTFIELD("Type Line", "Type Line"::Item);
                IF Item.GET(Rec.Item) THEN BEGIN
                    Item.TestField(Blocked, false);
                    Description := Item.Description;
                    UM := Item."Purch. Unit of Measure";
                    Variant := '';
                END;
            end;

        }

        field(40; "Variant"; Code[10])
        {
            Caption = 'Variant';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD(Item));

            trigger OnValidate()
            VAR
                ItemVariant: record "Item Variant";
            begin
                IF ItemVariant.GET(Item, Variant) THEN
                    Description := ItemVariant.Description;
            end;
        }
        field(50; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(60; UM; Code[10])
        {
            Caption = 'UM';
            DataClassification = ToBeClassified;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD(Item));
        }
        field(70; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(80; "Delivery Date"; Date)
        {
            Caption = 'Delivery Date';
            DataClassification = ToBeClassified;
        }
        field(90; Converted; Boolean)
        {
            Caption = 'Converted';
            DataClassification = ToBeClassified;
        }
        field(100; "Purchase Order"; Code[20])
        {
            Caption = 'Purchase Order';
            DataClassification = ToBeClassified;
        }
        field(110; "Type Line"; Option)
        {
            Caption = 'Type Line';
            DataClassification = ToBeClassified;
            OptionMembers = "",Item;
        }
        field(111; Observaciones; Text[250])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(120; Confirmado; Boolean)
        {
            Caption = 'Confirmed';
            DataClassification = ToBeClassified;
        }
        field(122; "Nº contrato"; Code[20])
        {
            Caption = 'Contractt No.';
            FieldClass = FlowField;
            CalcFormula = Lookup("Purchase Line"."Nº contrato compra" WHERE("Nº propuesta compra" = FIELD(No), "Nº lín. propuesta compra" = FIELD("Nº línea")));
        }
        field(130; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location where("Use As In-Transit" = filter(FALSE));
        }
        field(135; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Solicitado,Lanzado,Aprobado,Finalizado,Rechazado;
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Proposal Header".Status where(No = field(No)));
        }
    }
    keys
    {
        key(PK; No, "Nº línea")
        {
            Clustered = true;
        }
    }
    var
        PurchaseProposalHeader: Record "Purchase Proposal Header";

    trigger OnInsert();
    BEGIN
        PurchaseProposalHeader.GET(No);
        PurchaseProposalHeader.TESTFIELD(Status, PurchaseProposalHeader.Status::Solicitado);
    END;

}
