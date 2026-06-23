tableextension 50003 "ExtPurchaseLine" extends "Purchase Line"
{
    fields
    {

        field(50000; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = IF (Type = FILTER(Item)) "Item Vendor MOEHS"."Manufacturer Code" WHERE("Item No." = FIELD("No."), "Vendor No." = FIELD("Buy-from Vendor No."));

            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
                ItemVendor: Record "Item Vendor Moehs";
            begin
                PurchaseHeader.Reset();
                PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
                PurchaseHeader.SetRange("No.", "Document No.");
                if PurchaseHeader.FindFirst() then begin
                    ItemVendor.Reset();
                    ItemVendor.SetRange("Manufacturer Code", "Manufacturer Code");
                    ItemVendor.SetRange("Vendor No.", PurchaseHeader."Buy-from Vendor No.");
                    ItemVendor.SetRange("Item No.", "No.");
                    if ItemVendor.FindFirst() then begin
                        if ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::"En Homologación" then begin
                            PurchaseHeader."Pedido en homologación" := true;
                            PurchaseHeader.Modify();
                        end
                        else begin
                            PurchaseHeader."Pedido en homologación" := false;
                            PurchaseHeader.Modify();
                        end;
                    end;

                end;
            end;
        }
        field(50001; "Manufacturer Name"; Text[50])
        {
            Caption = 'Manufacturer Name';
            //DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = Lookup("Manufacturer Moehs".Name WHERE(Code = FIELD("Manufacturer Code")));
        }
        field(50002; "Nº CAS"; Text[30])
        {
            Caption = 'Nº CAS';
            DataClassification = ToBeClassified;
        }
        field(50003; "Search Description"; Code[50])
        {
            Caption = 'Search Description';
            DataClassification = ToBeClassified;
        }
        field(50010; Full; Boolean)
        {
            Caption = 'Full';
            DataClassification = ToBeClassified;
        }
        field(50054; "LIMS Labels Number"; Integer)
        {
            Caption = 'LIMS Labels Number';
            DataClassification = ToBeClassified;
        }
        field(50094; "Return Qty."; Decimal)
        {
            Caption = 'Return Qty.';
            DataClassification = ToBeClassified;
        }
        field(50500; "Document Date"; Date)
        {
            Caption = 'Document Date';
            DataClassification = ToBeClassified;
        }
        field(50601; Cerrado; Boolean)
        {
            Caption = 'Closed';
            DataClassification = ToBeClassified;
        }
        field(50700; "Consol. Company"; Boolean)
        {
            Caption = 'Consol. Company';
            DataClassification = ToBeClassified;
        }
        field(50701; "Cdad. pendiente consol."; Decimal)
        {
            Caption = 'Qty. pending consolidation';
            DataClassification = ToBeClassified;
        }
        field(50702; "Cdad. devoluciones"; Decimal)
        {
            Caption = 'Qty. returns';
            DataClassification = ToBeClassified;
        }
        field(50703; "Nº propuesta compra"; Code[20])
        {
            Caption = 'Purchase Proposal No.';
            DataClassification = ToBeClassified;
        }
        field(50704; "Nº lín. propuesta compra"; Integer)
        {
            Caption = 'Purchase Proposal Line No.';
            DataClassification = ToBeClassified;
        }
        field(50705; "Cdad. devoluciones total"; Decimal)
        {
            Caption = 'Qty. total returns';
            DataClassification = ToBeClassified;
        }
        field(50710; "Nº contrato compra"; Code[20])
        {
            Caption = 'Purchase Contract No.';
            DataClassification = ToBeClassified;
            TableRelation = "Cabecera contrato"."No.";
        }
        field(50711; "Nº lín. contrato compra"; Integer)
        {
            Caption = 'Purchase Contract Line No.';
            DataClassification = ToBeClassified;
        }
        field(50712; "Waste Doc. No."; Code[20])
        {
            Caption = 'Waste Doc. No.';
            DataClassification = ToBeClassified;

        }
        field(50713; "Waste Doc. Line No."; Integer)
        {
            Caption = 'Waste Doc. Line No.';
            DataClassification = ToBeClassified;
        }
        field(62000; "Precio manual informado"; Boolean)
        {
            Caption = 'Informed manual price';
            DataClassification = ToBeClassified;
        }
        field(62001; "Precio manual"; Decimal)
        {
            Caption = 'Manual Price';
            DataClassification = ToBeClassified;
        }
        field(62002; "No. de Unidades"; Integer)
        {
            Caption = 'No. of Units';
            DataClassification = ToBeClassified;
        }

    }

    trigger OnAfterInsert()
    var
        PurchHeader: Record "Purchase Header";
    begin
        PurchHeader.RESET;
        PurchHeader.SETRANGE("Document Type", Rec."Document Type");
        PurchHeader.SETRANGE("No.", Rec."Document No.");
        PurchHeader.LOCKTABLE;
        IF PurchHeader.FINDFIRST THEN BEGIN
            Rec."Document Date" := PurchHeader."Document Date";
            Rec.MODIFY;
        END;
    end;
}
