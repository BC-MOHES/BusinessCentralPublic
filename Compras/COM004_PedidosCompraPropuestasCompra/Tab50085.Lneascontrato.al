table 50085 "Líneas contrato"
{
    Caption = 'Contract Lines';
    DataClassification = ToBeClassified;
    DataPerCompany = false;
    fields
    {
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            DataClassification = ToBeClassified;
            Editable = FALSE;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            TableRelation = "Cabecera contrato"."No.";
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Type"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = " ",Item;
            TRIGGER OnValidate()
            var
                TempPurchLine: Record "Líneas contrato" temporary;
            begin
                //GetPurchHeader;
                //TestStatusOpen;
                TempPurchLine := Rec;
                INIT;
                Type := TempPurchLine.Type;
            end;
        }
        field(6; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = IF (Type = CONST(Item)) Item;
            ValidateTableRelation = FALSE;
            TRIGGER OnValidate()
            var
                TempPurchLine: record "Líneas contrato" temporary;
                PurchHeader: record "Cabecera contrato";
                Item: record Item;
                recItemVariant: record "Item Variant";
            begin

                TempPurchLine := Rec;
                INIT;
                Type := TempPurchLine.Type;
                "No." := TempPurchLine."No.";


                IF "No." = '' THEN
                    EXIT;
                IF Type <> Type::" " THEN BEGIN
                    Quantity := TempPurchLine.Quantity;
                    "Outstanding Qty. (Base)" := TempPurchLine."Outstanding Qty. (Base)";
                END;
                PurchHeader.GET("Document No.");

                PurchHeader.TESTFIELD("Buy-from Vendor No.");

                "Buy-from Vendor No." := PurchHeader."Buy-from Vendor No.";
                "Expected Receipt Date" := PurchHeader."Expected Receipt Date";
                "Location Code" := PurchHeader."Location code";

                IF Type = Type::"Item" THEN BEGIN
                    Item.GET(Rec."No.");
                    Item.TESTFIELD(Blocked, FALSE);
                    Item.TESTFIELD("Gen. Prod. Posting Group");
                    IF Item.Type = Item.Type::Inventory THEN
                        Item.TESTFIELD("Inventory Posting Group");

                    Description := Item.Description;
                    "Description 2" := Item."Description 2";
                    "Unit of Measure Code" := Item."Purch. Unit of Measure";
                    IF "Nº CAS" = '' THEN BEGIN
                        IF recItemVariant.GET(Item."No.", "Variant Code") THEN
                            "Nº CAS" := recItemVariant."Nº CAS";
                    END;
                    "Search Description" := Item."Search Description";
                    Quantity := xRec.Quantity;
                    VALIDATE("Unit of Measure Code");
                    IF Quantity <> 0 THEN
                        InitOutstanding;


                END;
            end;
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(10; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            DataClassification = ToBeClassified;
        }
        field(11; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(12; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
        }
        field(13; "Unit of Measure"; Text[10])
        {
            Caption = 'Unit of Measure';
            DataClassification = ToBeClassified;
        }
        field(15; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                "Quantity (Base)" := CalcBaseQty(Quantity);

                IF (xRec.Quantity <> Quantity) OR (xRec."Quantity (Base)" <> "Quantity (Base)") OR
                ("No." = xRec."No.")
                THEN BEGIN
                    InitOutstanding;
                END;
                IF Type = Type::Item THEN
                    UpdateAmounts;

            end;
        }
        field(16; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DataClassification = ToBeClassified;
        }
        field(17; "Quantity Difference"; Decimal)
        {
            Caption = 'Quantity Difference';
            DataClassification = ToBeClassified;
        }
        field(22; "Direct Unit Cost"; Decimal)
        {
            Caption = 'Direct Unit Cost';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin

                UpdateAmounts;
            end;
        }
        field(91; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            //Editable = false;
            TableRelation = Currency;
        }
        field(103; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Currency: record Currency;
            begin
                TESTFIELD(Type);
                TESTFIELD(Quantity);
                TESTFIELD("Direct Unit Cost");
                Currency.InitRoundingPrecision;
                "Line Amount" := ROUND("Line Amount", Currency."Amount Rounding Precision");
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            // trigger OnLookup()
            // begin
            //     ShowDimensions();
            // end;

            // trigger OnValidate()
            // begin
            //     DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
            // end;
        }
        field(5402; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = IF (Type = CONST(Item)) "Item Variant".Code WHERE("Item No." = FIELD("No."));
            trigger OnValidate()
            var
                recItem: record Item;
                Variante: record "Item Variant";
            begin
                IF "Variant Code" <> '' THEN
                    TESTFIELD(Type, Type::Item);
                "Nº CAS" := '';
                IF Type = Type::Item THEN BEGIN
                    recItem.GET("No.");
                    IF recItem."Nº CAS" <> '' THEN
                        "Nº CAS" := recItem."Nº CAS"
                    ELSE BEGIN
                        IF Variante.GET("No.", "Variant Code") THEN
                            //"Nº CAS" := Variante."Nº CAS";
                            "Nº CAS" := "Nº CAS";
                    END;
                END;

                IF (xRec."Variant Code" <> "Variant Code") THEN
                    VALIDATE("Manufacturer Code", '');

            end;
        }
        field(5403; "Bin Code"; Code[10])
        {
            Caption = 'Bin Code';
            DataClassification = ToBeClassified;
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
            trigger OnValidate()
            var
                Location: record location;
            begin
                TESTFIELD(Type, Type::Item);
                TESTFIELD("Location Code");
                IF "Bin Code" <> '' THEN BEGIN
                    Location.get(Rec."Location Code");
                    Location.TESTFIELD("Bin Mandatory");
                END;
            end;
        }
        field(5404; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DataClassification = ToBeClassified;

        }
        field(5407; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Unit of Measure".Code where("Item No." = FIELD("No."));
            trigger OnValidate()
            var
                UnitOfMeasure: record "Unit of Measure";
                Item: record Item;
                UOMMgt: CODEUNIT "Unit of Measure Management";
            begin
                IF "Unit of Measure Code" = '' THEN
                    "Unit of Measure" := ''
                ELSE BEGIN
                    UnitOfMeasure.GET("Unit of Measure Code");
                    "Unit of Measure" := UnitOfMeasure.Description;
                END;

                IF (Type = Type::Item) AND ("No." <> '') THEN BEGIN
                    Item.GET("No.");
                    "Qty. per Unit of Measure" := UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure Code");
                END ELSE
                    "Qty. per Unit of Measure" := 1;

                VALIDATE(Quantity);

            end;
        }
        field(5415; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DataClassification = ToBeClassified;
        }
        field(5416; "Outstanding Qty. (Base)"; Decimal)
        {
            Caption = 'Outstanding Qty. (Base)';
            DataClassification = ToBeClassified;
        }
        field(5752; "Completely Received"; Boolean)
        {
            Caption = 'Completely Received';
            DataClassification = ToBeClassified;
        }
        field(50000; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = IF (Type = FILTER(Item)) "Item Vendor Moehs"."Manufacturer Code" WHERE("Item No." = FIELD("No."), "Vendor No." = FIELD("Buy-from Vendor No."));

        }

        field(50001; "Manufacturer Name"; Text[50])
        {
            Caption = 'Manufacturer Name';
            FieldClass = FlowField;
            CalcFormula = Lookup("Manufacturer Moehs".Name WHERE(Code = FIELD("Manufacturer Code")));
        }
        field(50002; "Nº CAS"; Text[30])
        {
            Caption = 'Nº CAS';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50003; "Search Description"; Text[50])
        {
            Caption = 'Search Description';
            DataClassification = ToBeClassified;
        }
        //field(50005; "Status Manufacturer"; Option)
        //{
        //    Caption = 'Status Manufacturer';
        //    DataClassification = ToBeClassified;
        //}
        field(50010; Full; Boolean)
        {
            Caption = 'Full';
            DataClassification = ToBeClassified;
        }
        field(50053; Cerrado; Boolean)
        {
            Caption = 'Closed';
            DataClassification = ToBeClassified;
        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
        }
        field(50702; "Cdad. devoluciones"; Decimal)
        {
            Caption = 'Return quantity';
            DataClassification = ToBeClassified;
        }
        field(50703; "Fecha de vencimiento"; Date)
        {
            Caption = 'Due date';
            FieldClass = FlowField;
            CalcFormula = Lookup("Cabecera contrato"."Fecha de vencimiento" WHERE("No." = field("Document No.")));
        }
        field(50704; "Finalizado"; Boolean)
        {
            Caption = 'Finished';

        }
        field(50705; "Cerrado Cabecera"; Boolean)
        {
            Caption = 'Closed Header';
            FieldClass = FlowField;
            CalcFormula = Lookup("Cabecera contrato".Cerrado WHERE("No." = field("Document No.")));
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    local procedure InitOutstanding()
    var
        LinPedidoCompra: Record "Purchase Line";
        PurchLine: Record "Purchase Header";
        Text001: Label 'At least one purchase order is related to this contract. Amount cannot be subtracted';
    begin
        // if "Outstanding Quantity" <> 0 then begin
        //     "Outstanding Quantity" := Quantity - "Quantity Difference";
        // end
        // else
        //     "Outstanding Quantity" := Quantity;
        "Outstanding Qty. (Base)" := "Quantity (Base)";
        "Completely Received" := (Quantity <> 0) AND ("Outstanding Quantity" = 0);
        Finalizado := (Quantity <> 0) AND ("Outstanding Quantity" = 0);
        //CONTROL DE QUE SI SE PONE MENOS CANTIDAD QUE SALGA ERROR CUANDO HAY PEDIDO ASOCIADO AL CONTRATO
        if Quantity < "Quantity Difference" then begin
            LinPedidoCompra.RESET;
            LinPedidoCompra.SETRANGE("Document Type", PurchLine."Document Type"::Order);
            if LinPedidoCompra.FindSet() then begin
                repeat
                    if LinPedidoCompra."Nº contrato compra" = Rec."Document No." then
                        Error(Text001);
                until LinPedidoCompra.Next() = 0;
            end;

        end
        else
            "Outstanding Quantity" := "Outstanding Quantity" + abs(Quantity - "Quantity Difference");
        "Quantity Difference" := Quantity;

        Full := (Quantity <> 0) AND ("Outstanding Quantity" = 0);
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        EXIT(ROUND(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure UpdateAmounts()
    var
        Currency: record Currency;
    begin
        Currency.InitRoundingPrecision;
        IF "Line Amount" <> ROUND(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") THEN BEGIN
            "Line Amount" := ROUND(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision");
        END;
    end;

    // trigger OnInsert()
    // var
    //     CabeceraContrato: Record "Cabecera contrato";
    // begin

    //     CabeceraContrato.Reset();
    //     CabeceraContrato.SetRange("No.", Rec."Document No.");
    //     if CabeceraContrato.FindFirst() then begin
    //         Rec."Currency Code" := CabeceraContrato."Currency Code";
    //         Rec.Modify();
    //     end
    // end;




}
