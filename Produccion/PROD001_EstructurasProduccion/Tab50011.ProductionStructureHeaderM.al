table 50011 "Production Structure Header M"
{
    Caption = 'Production Structure Header M';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                    ManufacturingSetup.GET;
                    NoSeriesMgt.TestManual(ManufacturingSetup."Production Structure Nos.");
                    "Series No." := '';
                END;
            end;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No." where(Type = const(Inventory));
            trigger OnValidate()
            begin

                TestStatus();

                IF ("Item No." <> xRec."Item No.") OR ("Item No." = '') THEN BEGIN
                    CLEAR("Variant Code");
                    CLEAR(Description);
                    CLEAR("Description 2");
                END;

                IF "Item No." <> '' THEN BEGIN
                    Item.GET("Item No.");

                    Description := Item.Tradename;
                    "Description 2" := Item."Description 2";

                    IF "Unit of Measure Code" = '' THEN BEGIN
                        "Unit of Measure Code" := Item."Base Unit of Measure";
                    END ELSE BEGIN
                        ItemUOM.RESET;
                        ItemUOM.SETRANGE("Item No.", "Item No.");
                        ItemUOM.SETRANGE(Code, "Unit of Measure Code");
                        IF NOT ItemUOM.FINDFIRST THEN BEGIN
                            ERROR(Text007, "Unit of Measure Code", "Item No.");
                        END;
                    END;

                END;

            end;
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(12; "Description 2"; Text[50])
        {
            Caption = 'Batch Record';
            DataClassification = ToBeClassified;
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = New,Certified,"Under Development",Closed,"En aprobación","En edición";

            trigger OnValidate()
            var
                ProductionStructureMgt: codeunit "Production Structure Mgt.";
            begin

                IF (Status <> xRec.Status) AND (Status = Status::Certified) THEN BEGIN
                    IF "Production Structure Type" <> "Production Structure Type"::"Development Structure" THEN BEGIN
                        ProductionStructureMgt.TransferProdStruc(Rec);
                        GET("No.");
                    END ELSE BEGIN
                        //ProductionStructureMgt.CheckDevProdStruc(Rec);
                    END;
                END;

                IF Status = Status::Closed THEN BEGIN
                    SetStatusClosed;
                END;

                MODIFY(TRUE);

            end;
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
            OptionMembers = " ","Development Structure","Re-Bottling Structure","Manufacturing Structure","Bottling Structure","External Work Structure";
            trigger OnValidate()
            var
            begin
                TestStatus();

                IF "Production Structure Type" <> xRec."Production Structure Type" THEN BEGIN
                    ProductionStructureLine.RESET;
                    ProductionStructureLine.SetRange("Document No.", "No.");
                    ProductionStructureLine.MODIFYALL("Production Structure Type", "Production Structure Type");
                END;
            end;
        }
        field(61; "Lot Size"; Decimal)
        {
            Caption = 'Lot Size';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                TestStatus();
            end;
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
            trigger OnValidate()
            begin
                TestStatus();
            end;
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
            TableRelation = IF ("Item No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No.")) ELSE
            IF ("Item No." = FILTER('')) "Unit of Measure".Code;
            trigger OnValidate()
            begin
                TestStatus();
                CheckUnitOfMeasureChange();
            end;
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
            trigger OnValidate()
            begin
                TestStatus;
            end;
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
            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(301; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
            trigger OnValidate()
            begin
                TestStatus();
                // IF "Variant Code" <> '' THEN BEGIN
                //     TESTFIELD("Item No.");
                //     ItemVariant.GET("Item No.", "Variant Code");
                //     Description := ItemVariant.Description;
                //     "Description 2" := ItemVariant."Description 2";
                // END ELSE BEGIN
                //     VALIDATE("Item No.");
                // END;
            end;
        }
        field(302; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = "Location";
            trigger OnValidate()
            begin
                TestStatus();
            end;
        }

        field(303; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = ToBeClassified;
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }

        field(304; "Estructura padre"; Code[20])
        {
            Caption = 'Estructura padre';
            DataClassification = ToBeClassified;
            TableRelation = "Production Structure Header M"."No.";
        }
        field(305; "Observaciones"; Text[2048])
        {
            Caption = 'Observations';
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
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    var
        ProductionStructureLine: record "Production Structure Line M";
        Item: Record Item;
        ItemVariant: record "Item Variant";
        ItemUOM: record "Item Unit of Measure";
        PostCode: record "Post Code";
        ManufacturingCommentLine: record "Manufacturing Comment Line";
        NoSeriesMgt: codeunit NoSeriesManagement;
        UserMgt: codeunit "User Setup Management";
        HideValidationDialog: Boolean;
        SkipSellToContact: Boolean;
        ManufacturingSetup: Record "Manufacturing Setup";
        Text007: Label 'Unit of measure %1 does not exist for product %2';
        Text018: Label '%1 %2 is being used in products.';
        Text012: Label 'You have modified %1 in the production structure, the production structure lines have not been recalculated.\';
        Text013: Label 'You must update existing production structure lines manually if necessary.';
        Text014: Label 'You have modified %1. Do you want to update the value of the lines based on the new %1?';

    trigger OnInsert()
    begin
        ManufacturingSetup.GET;
        IF ("No." = '') THEN BEGIN
            ManufacturingSetup.TESTFIELD("Production Structure Nos.");
            NoSeriesMgt.InitSeries(ManufacturingSetup."Production Structure Nos.", xRec."Series No.", 0D, "No.", "Series No.");
        END;

        "Creation Date" := TODAY;


        "New Production BOM" := TRUE;
        "New Routing" := TRUE;

        IF GETFILTER("Item No.") <> '' THEN
            IF GETRANGEMIN("Item No.") = GETRANGEMAX("Item No.") THEN BEGIN
                CurrFieldNo := FIELDNO("Item No.");
                VALIDATE("Item No.", GETRANGEMIN("Item No."));
            END;
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := TODAY;
        "New Production BOM" := TRUE;
        "Last Date Modified" := TODAY;
        "Last Modified by" := USERID;
    end;

    trigger OnDelete()
    begin

        TestStatus;

        Item.RESET;
        Item.SETRANGE("Production Structure No.", "No.");
        IF Item.FINDFIRST THEN BEGIN
            ERROR(Text018, TABLECAPTION, "No.");
        END;

        IF "Production BOM No." <> '' THEN BEGIN
            Item.RESET;
            Item.SETCURRENTKEY("Production BOM No.");
            Item.SETRANGE("Production BOM No.", "Production BOM No.");
            IF Item.FINDFIRST THEN BEGIN
                ERROR(Text018, FIELDCAPTION("Production BOM No."), "Production BOM No.");
            END;
        END;

        IF "Routing No." <> '' THEN BEGIN
            Item.RESET;
            Item.SETCURRENTKEY("Routing No.");
            Item.SETRANGE("Routing No.", "Routing No.");
            IF Item.FINDFIRST THEN BEGIN
                ERROR(Text018, FIELDCAPTION("Routing No."), "Routing No.");
            END;
        END;


        ProductionStructureLine.RESET;
        ProductionStructureLine.SETRANGE("Document No.", "No.");
        ProductionStructureLine.DELETEALL;


        // ManufacturingCommentLine.RESET;
        // //ManufacturingCommentLine.SETRANGE("Table Name", ManufacturingCommentLine."Table Name"::"13");
        // ManufacturingCommentLine.SETRANGE("No.", "No.");
        // ManufacturingCommentLine.DELETEALL;

    end;

    trigger OnRename()
    begin
        "Last date Modified" := TODAY;
        "Last Modified by" := USERID;
    end;

    local procedure TestStatus()
    begin
        IF Status = Status::Certified THEN BEGIN
            FIELDERROR(Status);
        END;
    end;

    local procedure SetStatusClosed()
    var
        lProductionBOMHeader: Record "Production BOM Header";
        lRoutingHeader: Record "Routing Header";
    begin

        IF "Production BOM No." <> '' THEN BEGIN

            lProductionBOMHeader.RESET;
            lProductionBOMHeader.SETRANGE("No.", "Production BOM No.");
            IF lProductionBOMHeader.FINDSET THEN BEGIN
                REPEAT
                    lProductionBOMHeader.VALIDATE(Status, lProductionBOMHeader.Status::Closed);
                    lProductionBOMHeader.MODIFY;
                UNTIL lProductionBOMHeader.NEXT = 0;
            END;

        END;

        IF "Routing No." <> '' THEN BEGIN

            lRoutingHeader.SETRANGE("No.", "Routing No.");
            IF lRoutingHeader.FINDSET THEN BEGIN
                REPEAT
                    lRoutingHeader.VALIDATE(Status, lRoutingHeader.Status::Closed);
                    lRoutingHeader.MODIFY;
                UNTIL lRoutingHeader.NEXT = 0;
            END;

        END;
    end;

    local procedure CheckUnitOfMeasureChange()
    var
        lItemUOM: record "Item Unit of Measure";
        lOLdItemUOM: record "Item Unit of Measure";
        lFactor: Decimal;
        lUpdate: Boolean;
    begin
        IF "Unit of Measure Code" <> xRec."Unit of Measure Code" THEN BEGIN
            ProductionStructureLine.RESET;
            ProductionStructureLine.SETRANGE("Document No.", "No.");
            IF ProductionStructureLine.FindFirst then begin
                IF ("Item No." = '') OR (xRec."Unit of Measure Code" = '') OR ("Unit of Measure Code" = '') THEN BEGIN
                    MESSAGE(Text012 + Text013, FIELDCAPTION("Unit of Measure Code"));
                END ELSE BEGIN

                    lItemUOM.GET("Item No.", "Unit of Measure Code");
                    lOldItemUOM.GET("Item No.", xRec."Unit of Measure Code");
                    lFactor := lItemUOM."Qty. per Unit of Measure" / lOldItemUOM."Qty. per Unit of Measure";

                    IF lFactor <> 1 THEN BEGIN
                        IF CONFIRM(Text014, TRUE, FIELDCAPTION("Unit of Measure Code")) THEN BEGIN

                            ProductionStructureLine.RESET;
                            ProductionStructureLine.SETRANGE("Document No.", "No.");
                            IF ProductionStructureLine.FINDSET THEN BEGIN
                                REPEAT

                                    lUpdate := FALSE;

                                    IF ProductionStructureLine."Quantity per" <> 0 THEN BEGIN
                                        ProductionStructureLine.VALIDATE("Quantity per",
                                        ROUND(ProductionStructureLine."Quantity per" * lFactor, 0.00001));
                                        lUpdate := TRUE;
                                    END;

                                    IF lUpdate THEN BEGIN
                                        ProductionStructureLine.MODIFY;
                                    END;

                                UNTIL ProductionStructureLine.NEXT = 0;
                            END;

                        END;
                    END;
                END;
            end;
            ;
        END;
    end;

}
