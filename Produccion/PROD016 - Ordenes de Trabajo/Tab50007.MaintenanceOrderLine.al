/// <summary>
/// Table Maintenance Order Line (ID 50007).
/// 20220525. DTM. VC DTM. Se añaden estos dos campos ("Libro diario OM" y "Seccion diario OM") para que en las operaciones de las tablas de Ordenes de 
///                        Mantenimiento tab50007 no hallan interferencias con el diario de consumos o de devoluciones que utiliza el Pablo Mora
///                        Añadidos en la Extension de tabla 50005.ExtManufacturingSetup
/// </summary>
table 50007 "Maintenance Order Line"
{
    Caption = 'Maintenance Order Line';

    fields
    {
        field(10; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Maint. Order,Maint. Order Archive';
            OptionMembers = "Maint. Order","Maint. Order Archive";
        }
        field(20; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
        }
        field(30; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(40; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = Item;

            trigger OnValidate()
            begin

                TestStatusNew();
                TEmpMaintenanceOrderLine := Rec;
                Init();
                "No." := TEmpMaintenanceOrderLine."No.";

                MaintenanceOrder.GET("Document Type", "Document No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN begin
                    InsertLinkedJnlLine;
                end;


            end;
        }
        field(50; "Variant Code"; code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("No."));
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                MaintenanceOrder.GET("Document Type", "Document No.");
                MaintenanceOrder.TestField(Status, MaintenanceOrder.Status::New);
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE("Variant Code", "Variant Code");
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }
        field(55; Description; Text[100])
        {
            Caption = 'Description';
            TableRelation = Item where("No." = field("No."));
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE(Description, Description);
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }
        field(60; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE("Location Code", "Location Code");
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }

        field(61; "Bin Code"; Code[10])
        {
            Caption = 'Bin Code';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE("Bin Code", "Bin Code");
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }

        field(70; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE(Quantity, Quantity);
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }

        field(80; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
            trigger OnValidate()
            begin
                TestStatusNew();
                TESTFIELD("No.");
                IF "Document Type" = "Document Type"::"Maint. Order" THEN BEGIN
                    ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                    ItemJnlLine.VALIDATE("Unit of Measure Code", "Unit of Measure Code");
                    ItemJnlLine.MODIFY;
                    GetItemJnlLineFields(ItemJnlLine);
                END;
            end;
        }
        field(100; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
        }
        field(110; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }

        field(120; "Journal Line No."; Integer)
        {
            Caption = 'Journal Line No.';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
        }
        field(50000; Registrada; Boolean)
        {
            Caption = 'Registrada';
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.", "Line No.")
        {
        }
    }

    trigger OnDelete()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Text001: Label 'You cannot delete the Order as it has associated movements.';
    begin
        TestStatusNew();
        //-->INTERNA013
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Document No.", "Document No.");
        ItemLedgEntry.SetRange("Item No.", "No.");
        ItemLedgEntry.SetRange("Variant Code", "Variant Code");
        if ItemLedgEntry.FindFirst() then begin
            Error(Text001);
        end;
        //<--INTERNA013

        IF ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.") THEN
            ItemJnlLine.DELETE(TRUE);
    end;

    local procedure InsertLinkedJnlLine()
    var
        MaintenanceSetup: record "Manufacturing setup";
        MaintenanceOrder: record "Maintenance Order";
    begin
        if "No." <> xRec."No." then begin
            IF ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.") THEN
                ItemJnlLine.DELETE(TRUE);
        END;

        IF "Document Type" <> "Document Type"::"Maint. Order" THEN
            EXIT;


        IF "No." = '' THEN BEGIN
            "Journal Template Name" := '';
            "Journal Batch Name" := '';
            "Journal Line No." := 0;
        END ELSE BEGIN
            MaintenanceSetup.GET;
            MaintenanceOrder.GET("Document Type", "Document No.");

            /// 20220525. DTM. VC DTM. Se añaden estos dos campos ("Libro diario OM" y "Seccion diario OM") para que en las operaciones de las tablas de Ordenes de 
            ///                        Mantenimiento tab50007 no hallan interferencias con el diario de consumos o de devoluciones que utiliza el Pablo Mora
            // Create new Item journal Lines
            MaintenanceSetup.TESTFIELD(MaintenanceSetup."Libro diario OM");
            MaintenanceSetup.TESTFIELD(MaintenanceSetup."Sección diario OM");
            "Journal Template Name" := MaintenanceSetup."Libro diario OM";
            "Journal Batch Name" := MaintenanceSetup."Sección diario OM";

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", "Journal Template Name");
            ItemJnlLine.SETRANGE("Journal Batch Name", "Journal Batch Name");
            IF ItemJnlLine.FINDLAST THEN BEGIN
                "Journal Line No." := ItemJnlLine."Line No." + 10000;
            END ELSE BEGIN
                "Journal Line No." := 10000;
            END;

            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := "Journal Template Name";
            ItemJnlLine."Journal Batch Name" := "Journal Batch Name";
            ItemJnlLine."Line No." := "Journal Line No.";
            ItemJnlLine.INSERT(TRUE);

            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::"Negative Adjmt.");
            ItemJnlLine.VALIDATE("Document No.", "Document No.");
            ItemJnlLine.Validate("Item No.", "No.");
            ItemJnlLine.MODIFY;

            "Location Code" := ItemJnlLine."Location Code";
            "Bin Code" := ItemJnlLine."Bin Code";
            Description := ItemJnlLine.Description;
            Quantity := ItemJnlLine.Quantity;
            "Variant Code" := ItemJnlLine."Variant Code";
            "Unit of Measure Code" := ItemJnlLine."Unit of Measure Code";
            "Dimension Set ID" := ItemJnlLine."Dimension Set ID";

        END;
    end;

    local procedure GetItemJnlLineFields(var lItemJnlLine: Record "Item Journal Line")
    begin
        "Location Code" := lItemJnlLine."Location Code";
        "Bin Code" := lItemJnlLine."Bin Code";
        Description := lItemJnlLine.Description;
        Quantity := lItemJnlLine.Quantity;
        "Variant Code" := lItemJnlLine."Variant Code";
        "Unit of Measure Code" := lItemJnlLine."Unit of Measure Code";
        "Dimension Set ID" := lItemJnlLine."Dimension Set ID";
        MODIFY;
    end;

    local procedure TestStatusNew()
    begin
        MaintenanceOrder.GET("Document Type", "Document No.");
        MaintenanceOrder.TestField(Status, MaintenanceOrder.Status::New);
    end;

    var
        ItemJnlLine: Record "Item Journal Line";
        MaintenanceOrder: Record "Maintenance Order";

        TEmpMaintenanceOrderLine: Record "Maintenance Order Line" temporary;


}