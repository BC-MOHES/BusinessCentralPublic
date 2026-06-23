table 50014 "Archive Prod. Structure Line"
{
    Caption = 'Archive Production Structure Line M';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            TableRelation = "Archive Prod. Structure Header"."No.";
        }
        Field(2; "Version No."; Integer)
        {
            Caption = 'Version No.';
            DataClassification = ToBeClassified;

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

        }
        field(100; "Type"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Work Center","Machine Center",Item,"Production BOM";
        }
        field(101; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;

        }
        field(105; Description; Text[80])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(201; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;

        }
        field(210; "Quantity per"; Decimal)
        {
            Caption = 'Quantity per';
            DataClassification = ToBeClassified;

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
        key(PK; "Document No.", "Version No.", "Line No.")
        {
            Clustered = true;
        }
    }

}
