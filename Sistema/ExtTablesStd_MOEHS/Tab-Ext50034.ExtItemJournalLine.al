tableextension 50034 "ExtItem Journal Line" extends "Item Journal Line"
{
    fields
    {
        field(50000; "Cantidad en OP"; Decimal)
        {
            FieldClass = FlowField;
            Caption = 'Quantity in OP';
            CalcFormula = Sum("Prod. Order Component"."Expected Quantity" WHERE("Prod. Order No." = FIELD("Prod. Order No."), "Item No." = FIELD("Item No.")));
        }
        field(50001; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production Order"."No." WHERE(Status = CONST(Released));
        }
        field(50002; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
            DataClassification = ToBeClassified;
            TableRelation = "Prod. Order Line"."Line No." WHERE(Status = CONST(Released), "Prod. Order No." = FIELD("Prod. Order No."));
        }
        field(50003; "Num Lote"; Code[20])
        {
            Caption = 'Lot No.';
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
        field(50600; Position; Code[10])
        {
            Caption = 'Position';
            DataClassification = ToBeClassified;
        }
        field(50601; "Nº partida"; Code[20])
        {
            Caption = 'Picking No.';
            DataClassification = ToBeClassified;
        }
        field(50602; "Nº etiquetas a imprimir"; Integer)
        {
            Caption = 'Labels No. to print';
            DataClassification = ToBeClassified;
        }
        field(50603; "Cantidad línea componente"; Decimal)
        {
            FieldClass = FlowField;
            Caption = 'Component line quantity';
            CalcFormula = Lookup("Prod. Order Component"."Expected Quantity" WHERE("Prod. Order No." = FIELD("Prod. Order No."), "Prod. Order Line No." = FIELD("Prod. Order Line No."), "Line No." = FIELD("Prod. Order Comp. Line No.")));
        }
        field(50610; Consumir; Boolean)
        {
            Caption = 'Consume';
            DataClassification = ToBeClassified;
        }
        field(50611; "Work Group"; Enum NewWorkGroup)
        {
            DataClassification = CustomerContent;
            Caption = 'Work Group';
        }
        field(50612; Turno; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shift';
        }



        // field(5012500; "Lot No. Trading Unit"; Code[20])
        // {
        //     Caption = 'Lot No. Trading Unit';
        //     DataClassification = ToBeClassified;
        // }

        // field(5012502; "New Lot No. Trading Unit"; Code[20])
        // {
        //     Caption = 'New Lot No. Trading Unit';
        //     DataClassification = ToBeClassified;
        // }

        field(50621; "Orden Envasado Relacionada"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Related Packaging Order';
        }
        field(50622; "Omitir consumo"; Boolean)
        {
            Caption = 'Skip consumption';
            DataClassification = ToBeClassified;
        }
        field(50623; "Usuario RFID"; Code[50])
        {
            Caption = 'RFID User';
            DataClassification = ToBeClassified;
        }
        field(50624; "Nº Orden"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Order No.';
        }
        field(50625; "Observaciones internas"; Text[2048])
        {
            DataClassification = ToBeClassified;
            Caption = 'Internal observations';
        }



    }

    procedure ItemVerification(Operation: Integer; pItemJnlLine: Record "Item Journal Line")
    var
        LicPermission: Record "License Permission";
    begin
        // LicPermission.Get(LicPermission."Object Type"::Codeunit, Codeunit::"Item Verification Line Mgmt.");
        if LicPermission."Execute Permission" <> LicPermission."Execute Permission"::Yes then
            exit;
    end;
}
