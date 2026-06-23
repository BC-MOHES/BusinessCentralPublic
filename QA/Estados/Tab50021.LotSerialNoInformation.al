table 50021 "Lot/Serial No. Information"
{

    // 229 15.12.20 VCC: Añadir campos de pesos para evitar que se borren al cambiar de estado.

    Caption = 'Lot/Serial No. Information';
    DataCaptionFields = "Item No.", "Variant Code", "Lot No.", Description;
    DrillDownPageID = "Lot No. List";
    LookupPageID = "Lot No. List";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(4; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(10; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(11; "Test Quality"; Option)
        {
            Caption = 'Test Quality';
            OptionCaption = ' ,Good,Average,Bad';
            OptionMembers = " ",Good,"Average",Bad;
        }
        field(12; "Certificate Number"; Code[20])
        {
            Caption = 'Certificate Number';
        }
        field(13; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(14; Comment; Boolean)
        {
            CalcFormula = Exist("Item Tracking Comment" WHERE(Type = CONST("Lot No."),
                                                               "Item No." = FIELD("Item No."),
                                                               "Variant Code" = FIELD("Variant Code"),
                                                               "Serial/Lot No." = FIELD("Lot No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; Inventory; Decimal)
        {
            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                  "Variant Code" = FIELD("Variant Code"),
                                                                  "Lot No." = FIELD("Lot No."),
                                                                  "Serial No." = FIELD("Serial No."),
                                                                  "Location Code" = FIELD("Location Filter")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(22; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(23; "Bin Filter"; Code[20])
        {
            Caption = 'Bin Filter';
            FieldClass = FlowFilter;
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Filter"));
        }
        field(24; "Expired Inventory"; Decimal)
        {
            CalcFormula = Sum("Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                              "Variant Code" = FIELD("Variant Code"),
                                                                              "Lot No." = FIELD("Lot No."),
                                                                              "Location Code" = FIELD("Location Filter"),
                                                                              "Expiration Date" = FIELD("Date Filter")));
            //Open=CONST(Yes),
            //Positive=CONST(Yes)

            Caption = 'Expired Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';
            Editable = false;
        }
        field(40; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
            Editable = false;
        }
        field(50; Status; Code[20])
        {
            Caption = 'Status';
            Editable = false;
            TableRelation = "Lot-/ Serial No. Status";

            //    trigger OnValidate()
            //   var
            //        LotStatusMgt: Codeunit "5034605";
            //    begin
            //        LotStatusMgt.CheckLotRelease(Rec);
            //    end;
        }
        field(60; "Quarantine Date"; Date)
        {
            Caption = 'Quarantine Date';
            Editable = false;
        }
        field(70; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            Editable = false;
        }
        field(80; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
            Editable = false;
        }
        field(90; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                // >> #PMW16.00.03.01:T505
                // >> #PMW17.00.00.01:T502  undo #PMW16.00.03.01:T505
                // IF "New Expiration Date" <> 0D THEN BEGIN
                //   CheckUniqueExpDate;
                // END;
                // << #PMW17.00.00.01:T502
                // << #PMW16.00.03.01:T505
            end;
        }


        field(180; "Last Test Date"; Date)
        {
            Caption = 'Last Test Date';
            Editable = false;
        }
        field(190; "Last Test Resp. Center Code"; Code[10])
        {
            Caption = 'Last Test Resp. Center Code';
            Editable = false;
            TableRelation = "Responsibility Center";
        }
        //field(200;"Last Test Order No.";Code[20])
        //{
        //    Caption = 'Last Test Order No.';
        //    Editable = false;
        //    TableRelation = "Test Order";
        //}
        field(210; "Original Lot No."; Code[30])
        {
            Caption = 'Original Lot No.';
            Editable = false;
        }
        field(220; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            Editable = false;
        }

        field(260; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Description = '#QMW17.00:104';
            Editable = false;
            FieldClass = FlowField;
        }
        field(270; "Lot Inventory"; Decimal)
        {
            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                  "Variant Code" = FIELD("Variant Code"),
                                                                  "Lot No." = FIELD("Lot No."),
                                                                  "Location Code" = FIELD("Location Filter")));
            Caption = 'Lot Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(50050; "Net Weight Container"; Decimal)
        {
            Caption = 'Net Weight Container';
            Description = '229';
        }
        field(50051; "Gross Weight Container"; Decimal)
        {
            Caption = 'Gross Weight Container';
            Description = '229';
        }
        field(50052; "Net Weight Rest"; Decimal)
        {
            Caption = 'Net Weight Rest';
            Description = '229';
        }
        field(50053; "Gross Weight Rest"; Decimal)
        {
            Caption = 'Gross Weight Rest';
            Description = '229';
        }
        field(5034550; "No. of Units"; Integer)
        {
            Caption = 'No. of Units';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Lot No.", "Serial No.")
        {
        }
        key(Key2; "Lot No.")
        {
        }
        key(Key3; "Serial No.")
        {
        }
        key(Key4; Status)
        {
        }
    }

    fieldgroups
    {
    }
}

