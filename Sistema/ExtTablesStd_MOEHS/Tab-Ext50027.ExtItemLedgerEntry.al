tableextension 50027 "ExtItem Ledger Entry" extends "Item Ledger Entry"
{
    fields
    {
        field(50000; "Hora Registro"; Time)
        {
            Caption = 'Registration Time';
            DataClassification = ToBeClassified;
        }
        field(50050; "Net Weight Container"; Decimal)
        {
            Caption = 'Net Weight Container';
            DataClassification = ToBeClassified;
        }
        field(50051; "Gross Weight Container"; Decimal)
        {
            Caption = 'Gross Weight Container';
            DataClassification = ToBeClassified;
        }
        field(50052; "Net Weight Rest"; Decimal)
        {
            Caption = 'Net Weight Rest';
            DataClassification = ToBeClassified;
        }
        field(50053; "Gross Weight Rest"; Decimal)
        {
            Caption = 'Gross Weight Rest';
            DataClassification = ToBeClassified;
        }
        field(50054; "LIMS Labels Number"; Integer)
        {
            Caption = 'LIMS Labels Number';
            DataClassification = ToBeClassified;
        }
        field(50500; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50501; "Manufacturer Name"; Text[50])
        {
            Caption = 'Manufacturer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Manufacturer.Name where(Code = field("Manufacturer Code")));
            Editable = false;
        }
        field(50502; "Producto en homologación"; Boolean)
        {
            Caption = 'Item in homologation';
            DataClassification = ToBeClassified;
        }
        field(50503; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            DataClassification = ToBeClassified;
        }
        field(50504; "Status"; Code[20])
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            TableRelation = "Lot-/ Serial No. Status";
        }
        field(50505; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            DataClassification = ToBeClassified;
        }
        field(50506; "Quarantine Date"; Date)
        {
            Caption = 'Quarantine Date';
            DataClassification = ToBeClassified;
        }
        // field(50507; "Trading Unit No."; Code[20])
        // {
        //     Caption = 'Trading Unit No.';
        //     DataClassification = ToBeClassified;
        // }
        // field(50508; "Lot No. Trading Unit"; Code[20])
        // {
        //     Caption = 'Lot No. Trading Unit';
        //     DataClassification = ToBeClassified;

        //     trigger OnLookup()
        //     var
        //         ItemTrackingMgt: Codeunit "Item Tracking Management";
        //     begin
        //         ItemTrackingMgt.LookupTrackingNoInfo("Item No.", "Variant Code", 1, "Lot No.");
        //     end;
        // }

        field(50509; "No. of Units"; Integer)
        {
            Caption = 'No. of Units';
            DataClassification = ToBeClassified;
        }
        field(50510; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';
            DataClassification = ToBeClassified;
        }
        field(50511; "Status Description"; Text[50])
        {
            Caption = 'Status Description';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot-/ Serial No. Status".Description where(Code = field(status)));
        }

        field(50621; "Orden Envasado Relacionada"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Related Bottling Order';
        }
        field(50622; "No mov LIMS"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No mov LIMS';
        }
        field(50623; "Usuario RFID"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'RFID User';
        }
        field(50624; Bulk; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Bulk where("No." = field("Item No.")));
        }
        field(50625; "Observaciones internas"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50626; Devolucion; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Return';
        }
        field(50627; "No costes"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Item."No costes" where("No." = field("Item No.")));
        }
        field(50628; "Created By Name"; Text[100])
        {
            Caption = 'Created By Name';
            FieldClass = FlowField;
            CalcFormula = lookup(User."User Name" where("User Security ID" = field(SystemCreatedBy)));
        }

    }
}
