table 50020 "Lot-/ Serial No. Status"
{
    // 
    // //>> QC-QM
    // MOEHS, cambios de QC a QM:
    //  - Nuevo campo "Estilo línea"

    Caption = 'Lot-/ Serial No. Status';
    LookupPageID = "Lot-/ Serial No. Status";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(5; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(10; "Pick - Sales"; Boolean)
        {
            Caption = 'Pick - Sales';
        }
        field(15; "Pick - Manufacturing"; Boolean)
        {
            Caption = 'Pick - Manufacturing';
        }
        field(20; "Pick - Transfer"; Boolean)
        {
            Caption = 'Pick - Transfer';
        }
        field(21; "Consumo Manufacturing"; Boolean)
        {
            Caption = 'Manufacturing Consumption';
        }
        field(25; "Customer Filter"; Code[250])
        {
            Caption = 'Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                TESTFIELD("Status Type", "Status Type"::"Conditionally Released");

                IF "Customer Filter" <> '' THEN BEGIN
                    "Country Filter" := '';
                    // >> #PMW16.00.02.02:T502
                    "Customer Group Filter" := '';
                    // << #PMW16.00.02.02:T502
                END;
            end;
        }
        field(35; "Country Filter"; Code[250])
        {
            Caption = 'Country Filter';
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                TESTFIELD("Status Type", "Status Type"::"Conditionally Released");

                IF "Country Filter" <> '' THEN BEGIN
                    "Customer Filter" := '';
                    // >> #PMW16.00.02.02:T502
                    "Customer Group Filter" := '';
                    // << #PMW16.00.02.02:T502
                END;
            end;
        }
        field(45; "Prod. Rel. Comp. Check"; Boolean)
        {
            Caption = 'Prod. Rel. Comp. Check';
        }
        field(50; "Allowed at Prod. Rel. Cmp. Chk"; Boolean)
        {
            Caption = 'Allowed at Prod. Rel. Comp. Check';
        }
        field(55; "Reorder Point"; Boolean)
        {
            Caption = 'Reorder Point';
        }
        field(60; "Safety Stock"; Boolean)
        {
            Caption = 'Safety Stock';
        }
        field(65; "Available for Planning"; Boolean)
        {
            Caption = 'Available for Planning';

            trigger OnValidate()
            begin
                IF "Status Type" = "Status Type"::Blocked THEN BEGIN
                    FIELDERROR("Status Type");
                END;
            end;
        }
        field(70; "Exprd. Invt. avail. for Plng."; Boolean)
        {
            Caption = 'Exprd. Invt. avail. for Plng.';
        }
        field(75; "Pick expir. Inv. - Sales"; Boolean)
        {
            Caption = 'Pick expir. Inv. - Sales';
        }
        field(80; "Pick expir. Inv. - Manuf."; Boolean)
        {
            Caption = 'Pick expir. Inv. - Manuf.';
        }
        field(85; "Pick expir. Inv. - Transfer"; Boolean)
        {
            Caption = 'Pick expir. Inv. - Transfer';
        }
        field(90; "Color Code"; Code[10])
        {
            Caption = 'Color Code';
            TableRelation = "Color Code";
        }
        field(95; Bold; Boolean)
        {
            Caption = 'Bold';
        }
        field(100; "Status Type"; Option)
        {
            Caption = 'Status Type';
            OptionCaption = ' ,Released,Blocked,Conditionally Released';
            OptionMembers = " ",Released,Blocked,"Conditionally Released";

            trigger OnValidate()
            begin
                TESTFIELD("Status Type");
                CASE "Status Type" OF
                    "Status Type"::Released:
                        BEGIN
                            "Pick - Sales" := TRUE;
                            "Pick - Manufacturing" := TRUE;
                            "Pick - Transfer" := TRUE;
                            "Customer Filter" := '';
                            // >> #PMW16.00.02.02:T502
                            "Customer Group Filter" := '';
                            // << #PMW16.00.02.02:T502
                            "Country Filter" := '';
                            "Prod. Rel. Comp. Check" := TRUE;
                            "Allowed at Prod. Rel. Cmp. Chk" := TRUE;
                            "Reorder Point" := TRUE;
                            "Safety Stock" := TRUE;
                            "Available for Planning" := TRUE;
                            "Exprd. Invt. avail. for Plng." := FALSE;
                            "Pick expir. Inv. - Sales" := FALSE;
                            "Pick expir. Inv. - Manuf." := FALSE;
                            "Pick expir. Inv. - Transfer" := FALSE;
                        END;
                    "Status Type"::Blocked:
                        BEGIN
                            "Pick - Sales" := FALSE;
                            "Pick - Manufacturing" := FALSE;
                            "Pick - Transfer" := FALSE;
                            "Customer Filter" := '';
                            // >> #PMW16.00.02.02:T502
                            "Customer Group Filter" := '';
                            // << #PMW16.00.02.02:T502
                            "Country Filter" := '';
                            "Prod. Rel. Comp. Check" := FALSE;
                            "Allowed at Prod. Rel. Cmp. Chk" := FALSE;
                            "Reorder Point" := FALSE;
                            "Safety Stock" := FALSE;
                            "Available for Planning" := FALSE;
                            "Exprd. Invt. avail. for Plng." := FALSE;
                            "Pick expir. Inv. - Sales" := FALSE;
                            "Pick expir. Inv. - Manuf." := FALSE;
                            "Pick expir. Inv. - Transfer" := FALSE;
                        END;
                END;
            end;
        }
        field(105; "Show in Inv. List / Item Card"; Boolean)
        {
            Caption = 'Show in Inv. List / Item Card';

            trigger OnValidate()
            var
                xLotSerialNoStatus: Record "Lot-/ Serial No. Status";
                LotSerialNoStatus: Record "Lot-/ Serial No. Status";
                RecCount: Integer;
            begin
                LotSerialNoStatus.SETRANGE("Show in Inv. List / Item Card", TRUE);
                RecCount := LotSerialNoStatus.COUNT;
                xLotSerialNoStatus.GET(Code);
                IF xLotSerialNoStatus."Show in Inv. List / Item Card" THEN BEGIN
                    RecCount -= 1;
                END;
                IF "Show in Inv. List / Item Card" THEN BEGIN
                    RecCount += 1;
                END;
                IF RecCount > 10 THEN BEGIN
                    ERROR(Text003, FIELDCAPTION("Show in Inv. List / Item Card"));
                END;
            end;
        }
        field(110; "Test Order Check"; Boolean)
        {
            Caption = 'Test Order Check';
        }
        field(50000; "Estilo línea"; Option)
        {
            Caption = 'Line Style';
            OptionCaption = 'None,Standar,Blue,Bold,Blue+Bold,Red+Italic,Blue+Italic,Bold+Green,Bold+Italic+Red,Yellow,Grey';
            OptionMembers = "None",Standar,StandarAccent,Strong,StrongAccent,Attention,AttentionAccent,Favorable,Unfavorable,Ambiguous,Subordinate;
        }
        field(5012580; "Customer Group Filter"; Code[250])
        {
            Caption = 'Customer Group Filter';
            TableRelation = "Customer Group";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                // >> #PMW16.00.02.02:T502
                TESTFIELD("Status Type", "Status Type"::"Conditionally Released");

                IF "Customer Group Filter" <> '' THEN BEGIN
                    "Customer Filter" := '';
                    "Country Filter" := '';
                END;
                // << #PMW16.00.02.02:T502
            end;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestAlreadyUsed;
        TestValuesSet;
    end;

    trigger OnInsert()
    begin
        TESTFIELD("Status Type");
        TestValuesSet;

        "Show in Inv. List / Item Card" := FALSE;
    end;

    trigger OnModify()
    begin
        TestValuesSet;
    end;

    trigger OnRename()
    begin
        TestAlreadyUsed;
        TestValuesSet;
    end;

    var
        Text001: Label 'Modification not possible, because Status is already in use.';
        Text002: Label 'You must set a Filter.';
        Text003: Label '%1 must only be set for 10 Records.';

    procedure TestAlreadyUsed()
    var
        LotSNInfo: Record "Lot/Serial No. Information";
    begin
        LotSNInfo.SETCURRENTKEY(Status);
        LotSNInfo.SETRANGE(Status, Code);
        IF NOT LotSNInfo.ISEMPTY THEN BEGIN
            ERROR(Text001);
        END;
    end;

    procedure TestValuesSet()
    begin
        IF "Status Type" = "Status Type"::"Conditionally Released" THEN BEGIN
            IF ("Country Filter" = '') AND
               ("Customer Filter" = '') AND
               // >> #PMW16.00.02.02:T502
               ("Customer Group Filter" = '')
            // << #PMW16.00.02.02:T502
            THEN BEGIN
                ERROR(Text002);
            END;
        END;
    end;
}

