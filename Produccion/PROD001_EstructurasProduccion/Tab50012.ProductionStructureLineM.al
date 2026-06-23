table 50012 "Production Structure Line M"
{
    Caption = 'Production Structure Line M';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production Structure Header M"."No.";
        }
        field(9; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(20; "Production Structure Type"; Option)
        {
            Caption = 'Production Structure Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Development Structure","Re-Bottling Structure","Manufacturing Structure","Bottling Structure","External Work Structure";
        }
        field(80; "Expected Line No."; Integer)
        {
            Caption = 'Expected Line No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(90; "Routing Link Code"; Code[10])
        {
            Caption = 'Routing Link Code';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Line";
            trigger OnValidate()
            begin
                IF "Routing Link Code" <> '' THEN BEGIN
                    IF (Type <> Type::" ") AND (Type <> Type::"Work Center") AND
                        (Type <> Type::"Machine Center") AND (Type <> Type::"Item")
                    THEN BEGIN
                        FIELDERROR(Type);
                    END;
                    TESTFIELD("No.");
                END;
            end;
        }
        field(100; "Type"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Work Center","Machine Center",Item,"Production BOM";
            trigger OnValidate()
            begin
                TestStatus();
                ProdStrucLine := Rec;
                INIT;
                "Expected Line No." := ProdStrucLine."Expected Line No.";
                Type := ProdStrucLine.Type;
                "Production Structure Type" := ProdStrucLine."Production Structure Type";
            end;

        }
        field(101; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = IF (Type = CONST(" ")) "Standard Text"
            ELSE
            IF (Type = CONST("Work Center")) "Work Center"
            ELSE
            IF (Type = CONST("Machine Center")) "Machine Center"
            ELSE
            IF (Type = CONST(Item)) Item WHERE(Type = CONST(Inventory))
            ELSE
            IF (Type = CONST("Production BOM")) "Production BOM Header";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                StrProdOrder: Record "Production Structure Header M";
                VarText: Text;
                Text001: Label 'Cannot add an MT product (work) to a re-bottling structure';
            begin
                TestStatus();
                ProdStrucLine := Rec;
                init;
                "Expected Line No." := ProdStrucLine."Expected Line No.";
                Type := ProdStrucLine.Type;
                "No." := ProdStrucLine."No.";
                "Production Structure Type" := ProdStrucLine."Production Structure Type";
                CASE Type OF

                    Type::" ":
                        BEGIN
                            StandardText.GET("No.");
                            Description := StandardText.Description;
                        END;

                    Type::"Work Center":
                        BEGIN
                            WorkCenter.GET("No.");
                            WorkCenter.TESTFIELD(Blocked, FALSE);
                            //ProductionStructureMgt.CheckWorkCentProdStructureLine(Rec, 1, FALSE);
                            WorkCenterTransferfields;
                        END;


                    Type::"Item":
                        BEGIN
                            Item.GET("No.");
                            Description := Item.Description;
                            Item.TESTFIELD("Base Unit of Measure");
                            "Unit of Measure Code" := Item."Base Unit of Measure";
                            //-->INC0000190
                            StrProdOrder.Reset();
                            StrProdOrder.Get("Document No.");
                            if StrProdOrder."Production Structure Type" = StrProdOrder."Production Structure Type"::"Re-Bottling Structure" then begin
                                VarText := Format("No.");
                                if VarText.StartsWith('MT') then
                                    Error(Text001);
                            end;
                            //<--INC0000190
                        END;

                    Type::"Production BOM":
                        BEGIN
                            ProdBOMHeader.Get("No.");
                            Description := ProdBOMHeader.Description;
                            "Unit of Measure Code" := ProdBOMHeader."Unit of Measure Code";
                        END;
                END;
            end;
        }
        field(105; Description; Text[80])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(200; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = IF (Type = CONST(Item), "No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("No.")) ELSE
            IF (Type = CONST(Item), "No." = FILTER('')) "Unit of Measure" ELSE
            IF (Type = CONST("Production BOM")) "Unit of Measure";
            trigger OnValidate()
            begin
                IF (Type <> Type::Item) THEN
                    FIELDERROR(Type);
                TESTFIELD("No.");
            end;
        }
        field(201; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            begin
                IF "Variant Code" = '' THEN BEGIN
                    EXIT;
                END;
                IF Type <> Type::Item THEN
                    FIELDERROR(Type);
                TESTFIELD("No.");
                ItemVariant.GET("No.", "Variant Code");
                Description := ItemVariant.Description;
            end;
        }
        field(210; "Quantity per"; Decimal)
        {
            Caption = 'Quantity per';
            DataClassification = ToBeClassified;
            DecimalPlaces = 5 :;
            // trigger OnValidate()
            // begin
            //     IF ("Quantity per" <> 0) AND (Type <> Type::Item) THEN
            //         FIELDERROR(Type);
            // end;
        }
        field(213; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            Editable = False;
        }
        field(250; Position; Code[10])
        {
            Caption = 'Position';
            DataClassification = ToBeClassified;
        }
        field(251; "Position 2"; Code[10])
        {
            Caption = 'Position 2';
            DataClassification = ToBeClassified;
        }
        field(252; "Position 3"; Code[10])
        {
            Caption = 'Position 3';
            DataClassification = ToBeClassified;
        }
        field(500; "Production BOM No."; Code[20])
        {
            Caption = 'Production BOM No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Header"."No." WHERE(Status = CONST(Certified));
        }
        field(501; "Production BOM Version Code"; Code[20])
        {
            Caption = 'Production BOM Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("Production BOM No."));
        }
        field(502; "Production BOM Line No."; Integer)
        {
            Caption = 'Production BOM Line No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Line"."Line No." WHERE("Production BOM No." = FIELD("Production BOM No."), "Version Code" = FIELD("Production BOM Version Code"));
        }
        field(550; "Line No.Subtable"; Integer)
        {
            Caption = 'Line No.Subtable';
            DataClassification = ToBeClassified;
        }
        field(600; "Routing No."; Code[20])
        {
            Caption = 'Routing No.';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Header"."No." WHERE(Status = CONST(Certified));
        }
        field(601; "Routing Version Code"; Code[20])
        {
            Caption = 'Routing Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Version"."Version Code" WHERE("Routing No." = FIELD("Routing No."));
        }
        field(602; "Routing Operation No."; Code[10])
        {
            Caption = 'Routing Operation No.';
            DataClassification = ToBeClassified;
        }
        field(1000; "BOM_Production BOM No."; Code[20])
        {
            Caption = 'BOM_Production BOM No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Header";
        }
        field(1001; "BOM_Line No."; Integer)
        {
            Caption = 'BOM_Line No.';
            DataClassification = ToBeClassified;
        }
        field(1002; "BOM_Version Code"; Code[20])
        {
            Caption = 'BOM_Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("BOM_Production BOM No."));
        }
        field(1003; BOM_Type; Option)
        {
            Caption = 'BOM_Type';
            DataClassification = ToBeClassified;
            OptionMembers = "",Item,"Production BOM";
        }
        field(1004; "BOM_No."; Code[20])
        {
            Caption = 'BOM_No.';
            DataClassification = ToBeClassified;
            TableRelation = IF (BOM_Type = CONST(Item)) Item ELSE
            IF (BOM_Type = CONST("Production BOM")) "Production BOM Header";
        }
        field(1005; BOM_Description; Text[50])
        {
            Caption = 'BOM_Description';
            DataClassification = ToBeClassified;
        }
        field(1006; "BOM_Unit of Measure Code"; Code[10])
        {
            Caption = 'BOM_Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = IF (BOM_Type = CONST(Item)) "Item Unit of Measure".Code WHERE("Item No." = FIELD("BOM_No.")) ELSE
            IF (BOM_Type = CONST("Production BOM")) "Unit of Measure";
        }
        field(1007; BOM_Quantity; Decimal)
        {
            Caption = 'BOM_Quantity';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(1008; BOM_Position; Code[10])
        {
            Caption = 'BOM_Position';
            DataClassification = ToBeClassified;
        }
        field(1009; "BOM_Position 2"; Code[10])
        {
            Caption = 'BOM_Position 2';
            DataClassification = ToBeClassified;
        }
        field(1010; "BOM_Position 3"; Code[10])
        {
            Caption = 'BOM_Position 3';
            DataClassification = ToBeClassified;
        }
        field(1012; "BOM_Routing Link Code"; Code[10])
        {
            Caption = 'BOM_Routing Link Code';
            DataClassification = ToBeClassified;
        }
        field(1023; "BOM_Quantity per"; Decimal)
        {
            Caption = 'BOM_Quantity per';
            DataClassification = ToBeClassified;
        }
        field(1024; "BOM_Item Type"; Option)
        {
            Caption = 'BOM_Item Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Share of Recipe",Item;
        }
        field(2000; "BOM_Com_Production BOM No."; Code[20])
        {
            Caption = 'BOM_Com_Production BOM No.';
            DataClassification = ToBeClassified;
        }
        field(2003; "BOM_Com_Version Code"; Code[20])
        {
            Caption = 'BOM_Com_Version Code';
            DataClassification = ToBeClassified;
        }
        field(3000; "Rtng_Routing No."; Code[20])
        {
            Caption = 'Rtng_Routing No.';
            DataClassification = ToBeClassified;
        }
        field(3001; "Rtng_Version Code"; Code[20])
        {
            Caption = 'Rtng_Version Code';
            DataClassification = ToBeClassified;
        }
        field(3002; "Rtng_Operation No."; Code[10])
        {
            Caption = 'Rtng_Operation No.';
            DataClassification = ToBeClassified;
        }
        field(3003; "Rtng_Next Operation No."; Code[10])
        {
            Caption = 'Rtng_Next Operation No.';
            DataClassification = ToBeClassified;
        }
        field(3004; "Rtng_Previous Operation No."; Code[30])
        {
            Caption = 'Rtng_Previous Operation No.';
            DataClassification = ToBeClassified;
        }
        field(3005; Rtng_Type; Option)
        {
            Caption = 'Rtng_Type';
            DataClassification = ToBeClassified;
            OptionMembers = "Work Center","Machine Center","";
        }
        field(3006; "Rtng_No."; Code[20])
        {
            Caption = 'Rtng_No.';
            DataClassification = ToBeClassified;
        }
        field(3007; "Rtng_Work Center No."; Code[20])
        {
            Caption = 'Rtng_Work Center No.';
            DataClassification = ToBeClassified;
        }
        field(3008; "Rtng_Work Center Group Code"; Code[10])
        {
            Caption = 'Rtng_Work Center Group Code';
            DataClassification = ToBeClassified;
        }
        field(3009; Rtng_Description; Text[50])
        {
            Caption = 'Rtng_Description';
            DataClassification = ToBeClassified;
        }
        field(3025; "Rtng_Routing Link Code"; Code[10])
        {
            Caption = 'Rtng_Routing Link Code';
            DataClassification = ToBeClassified;
        }
        field(3030; "Rtng_Sequence No. (Forward)"; Integer)
        {
            Caption = 'Rtng_Sequence No. (Forward)';
            DataClassification = ToBeClassified;
        }
        field(3031; "Rtng_Sequence No. (Backward)"; Integer)
        {
            Caption = 'Rtng_Sequence No. (Backward)';
            DataClassification = ToBeClassified;
        }
        field(4000; "Rtng_Com_Routing No."; Code[20])
        {
            Caption = 'Rtng_Com_Routing No.';
            DataClassification = ToBeClassified;
        }
        field(4001; "Rtng_Com_Operation No."; Code[10])
        {
            Caption = 'Rtng_Com_Operation No.';
            DataClassification = ToBeClassified;
        }
        field(4002; "Rtng_Com_Line No."; Integer)
        {
            Caption = 'Rtng_Com_Line No.';
            DataClassification = ToBeClassified;
        }
        field(4003; "Rtng_Com_Version Code"; Code[20])
        {
            Caption = 'Rtng_Com_Version Code';
            DataClassification = ToBeClassified;
        }
        field(4004; Rtng_Com_Date; Date)
        {
            Caption = 'Rtng_Com_Date';
            DataClassification = ToBeClassified;
        }
        field(4005; Rtng_Com_Comment; Text[80])
        {
            Caption = 'Rtng_Com_Comment';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        ProdStrucLine: record "Production Structure Line M";
        ProdStrucHeader: record "Production Structure Header M";
        StandardText: record "Standard Text";
        Item: record Item;
        WorkCenter: record "Work Center";
        MachineCenter: record "Machine Center";
        ProdBOMHeader: record "Production BOM Header";
        ToolWorkCenter: record "Work Center";
        ItemVariant: record "Item Variant";

    procedure TestStatus();
    begin
        GetHeader;
        IF ProdStrucHeader.Status = ProdStrucHeader.Status::Certified THEN BEGIN
            ProdStrucHeader.FIELDERROR(Status);
        END;
    end;

    procedure GetHeader()
    begin
        IF ProdStrucHeader."No." <> "Document No." THEN BEGIN
            ProdStrucHeader.GET("Document No.");
        END;
    end;

    procedure WorkCenterTransferfields()
    begin
        "Rtng_Work Center No." := WorkCenter."No.";
        "Rtng_Work Center Group Code" := WorkCenter."Work Center Group Code";
        Description := WorkCenter.Name;
    end;

    procedure TransferData(VAR lProdStrucLine: Record "Production Structure Line M")
    var
        lProdStrucLine2: record "Production Structure Line M";
    begin
        lProdStrucLine2.COPY(lProdStrucLine);
        WITH lProdStrucLine2 DO BEGIN
            CASE Type OF
                Type::" ":
                    BEGIN
                        // BOM_Com_Date := WORKDATE;
                        // BOM_Com_Comment := COPYSTR(Description, 1, MAXSTRLEN(BOM_Com_Comment));
                        // BOM_Com_Code := '';
                        Rtng_Com_Date := WORKDATE;
                        Rtng_Com_Comment := COPYSTR(Description, 1, MAXSTRLEN(Rtng_Com_Comment));
                        // Rtng_Com_Code := '';
                    END;
                Type::"Work Center", Type::"Machine Center":
                    BEGIN
                        CASE Type OF
                            Type::"Work Center":
                                BEGIN
                                    Rtng_Type := Rtng_Type::"Work Center";
                                END;
                            Type::"Machine Center":
                                BEGIN
                                    Rtng_Type := Rtng_Type::"Machine Center";
                                END;
                        END;

                        "Rtng_No." := "No.";
                        Rtng_Description := COPYSTR(Description, 1, MAXSTRLEN(Rtng_Description));
                        "Rtng_Routing Link Code" := "Routing Link Code";

                    END;
                Type::Item, Type::"Production BOM":
                    BEGIN

                        CASE Type OF

                            Type::Item:
                                BEGIN
                                    BOM_Type := BOM_Type::Item;
                                    "BOM_Item Type" := "BOM_Item Type"::Item;
                                END;

                            Type::"Production BOM":
                                BEGIN
                                    BOM_Type := BOM_Type::"Production BOM";
                                    "BOM_Item Type" := "BOM_Item Type"::Item;
                                END;
                        END;

                        "BOM_No." := "No.";
                        BOM_Description := COPYSTR(Description, 1, MAXSTRLEN(BOM_Description));
                        "BOM_Unit of Measure Code" := "Unit of Measure Code";
                        BOM_Quantity := Quantity;
                        BOM_Position := Position;
                        "BOM_Position 2" := "Position 2";
                        "BOM_Position 3" := "Position 3";
                        "BOM_Routing Link Code" := "Routing Link Code";
                        "BOM_Quantity per" := "Quantity per";

                    END;




            END;

        END;
        lProdStrucLine := lProdStrucLine2;
    end;
}

