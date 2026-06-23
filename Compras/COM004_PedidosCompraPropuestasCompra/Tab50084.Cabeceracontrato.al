table 50084 "Cabecera contrato"
{
    Caption = 'Contract Header';
    DataClassification = ToBeClassified;
    DataPerCompany = false;
    LookupPageID = "Contrato compra";
    fields
    {

        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                    PurchSetup.GET;
                    NoSeriesMgt.TestManual(GetNoSeriesCode);
                    "No. Series" := '';
                END;

            end;

        }
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
            trigger OnValidate()
            var
                vend: Record Vendor;
            begin
                IF "No." = '' THEN
                    InitRecord
                else begin
                    Vend.GET("Buy-from Vendor No.");
                    Vend.CheckBlockedVendOnDocs(Vend, FALSE);
                    Vend.TESTFIELD("Payment Terms Code");
                    "Buy-from Vendor Name" := Vend.Name;
                    "Buy-from Vendor Name 2" := Vend."Name 2";
                    "Payment Terms Code" := Vend."Payment Terms Code";
                    "Shipment Method Code" := Vend."Shipment Method Code";
                    CopyBuyFromVendorAddressFieldsFromVendor(Vend);
                    VALIDATE("Location code", Vend."Location Code");
                end;
            END;

        }
        field(19; "Order Date"; Date)
        {
            Caption = 'Order Date';
            DataClassification = ToBeClassified;
        }
        field(20; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(21; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            DataClassification = ToBeClassified;
        }
        field(23; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";
        }
        field(27; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            DataClassification = ToBeClassified;
            TableRelation = "Shipment Method";
        }
        field(41; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language;


        }
        field(70; "VAT Registration No."; Text[20])
        {
            Caption = 'VAT Registration No.';
            DataClassification = ToBeClassified;
        }
        field(78; "VAT Country/Region Code"; Code[10])
        {
            Caption = 'VAT Country/Region Code';
            DataClassification = ToBeClassified;
        }
        field(79; "Buy-from Vendor Name"; Text[50])
        {
            Caption = 'Buy-from Vendor Name';
            DataClassification = ToBeClassified;
            TableRelation = Vendor.Name;
            trigger OnValidate()
            var
                Vendor: record Vendor;
            begin
                VALIDATE("Buy-from Vendor No.", Vendor.GetVendorNo("Buy-from Vendor Name"));
            end;
        }
        field(80; "Buy-from Vendor Name 2"; Text[50])
        {
            Caption = 'Buy-from Vendor Name 2';
            DataClassification = ToBeClassified;
        }
        field(81; "Buy-from Address"; Text[50])
        {
            Caption = 'Buy-from Address';
            DataClassification = ToBeClassified;
        }
        field(82; "Buy-from Address 2"; Text[50])
        {
            Caption = 'Buy-from Address 2';
            DataClassification = ToBeClassified;
        }
        field(83; "Buy-from City"; Text[30])
        {
            Caption = 'Buy-from City';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Buy-from Country/Region Code" = CONST()) "Post Code".City
            ELSE
            IF ("Buy-from Country/Region Code" = FILTER(<> '')) "Post Code".City WHERE("Country/Region Code" = FIELD("Buy-from Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            trigger OnValidate()
            var
                PostCode: record "Post Code";
            begin
                PostCode.ValidateCity(
                "Buy-from City", "Buy-from Post Code", "Buy-from County", "Buy-from Country/Region Code", (CurrFieldNo <> 0) AND GUIALLOWED);

            end;
        }
        field(88; "Buy-from Post Code"; Code[20])
        {
            Caption = 'Buy-from Post Code';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Buy-from Country/Region Code" = CONST()) "Post Code"
            ELSE
            IF ("Buy-from Country/Region Code" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("Buy-from Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            trigger OnValidate()
            var
                PostCode: record "Post Code";
            begin
                PostCode.ValidateCity(
                "Buy-from City", "Buy-from Post Code", "Buy-from County", "Buy-from Country/Region Code", (CurrFieldNo <> 0) AND GUIALLOWED);

            end;

        }

        field(89; "Buy-from County"; Text[30])
        {
            Caption = 'Buy-from County';
            DataClassification = ToBeClassified;
        }
        field(90; "Buy-from Country/Region Code"; Code[10])
        {
            Caption = 'Buy-from Country/Region Code';
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region";
        }
        field(91; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(99; "Document Date"; Date)
        {
            Caption = 'Document Date';
            DataClassification = ToBeClassified;
        }
        field(107; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
            Editable = false;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            // trigger OnLookup()
            // begin
            //     ShowDocDim;
            // end;

            // trigger OnValidate()
            // begin
            //     DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
            // end;
        }
        field(5752; "Completely Received"; Boolean)
        {
            Caption = 'Completely Received';
            DataClassification = ToBeClassified;
        }
        field(9000; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(50053; Cerrado; Boolean)
        {
            Caption = 'Closed';
            DataClassification = ToBeClassified;
        }
        field(50054; "Cantidad línea"; Decimal)
        {
            Caption = 'Line Quantity';
            DataClassification = ToBeClassified;
        }
        field(50056; "Código Producto"; Code[20])
        {
            Caption = 'Item Code';
            DataClassification = ToBeClassified;
        }
        field(50057; "Código variante"; Code[20])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
        }
        field(56000; Comentario; Blob)
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
            subType = Memo;
        }
        field(56010; Observaciones; Text[100])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(56020; "Válido hasta fecha"; Date)
        {
            Caption = 'Valid until date';
            DataClassification = ToBeClassified;
        }
        field(56021; "Location code"; Code[10])
        {
            Caption = 'Location code';
            DataClassification = ToBeClassified;
        }
        field(56022; "Fecha de vencimiento"; Date)
        {
            Caption = 'Due date';
            DataClassification = ToBeClassified;
        }
        field(56023; "Finalizado"; Boolean)
        {
            Caption = 'Finished';
            FieldClass = FlowField;
            CalcFormula = Lookup("Líneas contrato".Finalizado WHERE("Document No." = field("No.")));
        }
        field(56024; "Estado"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = Abierto,Cerrado;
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
        Text003: Label 'You cannot rename a %1.';

        PurchSetup: record "Purchases & Payables Setup";
        NoSeriesMgt: codeunit NoSeriesManagement;
        HideValidationDialog: Boolean;

    trigger OnInsert()
    begin
        InitInsert;
    end;

    trigger OnDelete()
    var
        ContratoLine: record "Líneas contrato";
    BEGIN
        ContratoLine.RESET;
        ContratoLine.SETRANGE("Document No.", "No.");
        ContratoLine.DELETEALL;
    END;

    trigger OnRename()
    BEGIN
        ERROR(Text003, TABLECAPTION);
    END;

    LOCAL PROCEDURE InitInsert();
    VAR
        NoSeries: Record 308;

    BEGIN
        IF "No." = '' THEN BEGIN
            TestNoSeries;
            NoSeries.GET(GetNoSeriesCode);
            IF (NOT NoSeries."Default Nos.") THEN
                NoSeriesMgt.SetSeries("No.")
            ELSE
                NoSeriesMgt.InitSeries(NoSeries.Code, xRec."No. Series", "Posting Date", "No.", "No. Series");
        END;

        InitRecord;
    END;

    PROCEDURE InitRecord();
    BEGIN

        "Order Date" := WORKDATE;
        "Expected Receipt Date" := WORKDATE;
        "Posting Date" := WORKDATE;
        Estado := Estado::Abierto;
        "Document Date" := WORKDATE;
        "Assigned User ID" := USERID;

    END;

    PROCEDURE AssistEdit(OldPurchHeader: Record 50084): Boolean;
    var

    BEGIN
        PurchSetup.GET;
        TestNoSeries;
        IF NoSeriesMgt.SelectSeries(GetNoSeriesCode, OldPurchHeader."No. Series", "No. Series") THEN BEGIN
            PurchSetup.GET;
            TestNoSeries;
            NoSeriesMgt.SetSeries("No.");
            EXIT(TRUE);
        END;
    END;

    LOCAL PROCEDURE TestNoSeries(): Boolean;
    BEGIN
        PurchSetup.GET;
        PurchSetup.TESTFIELD("Contract Nos.");
    END;

    LOCAL PROCEDURE GetNoSeriesCode(): Code[10];
    VAR
        NoSeriesCode: Code[10];
    BEGIN
        NoSeriesCode := PurchSetup."Contract Nos.";
        EXIT(NoSeriesMgt.GetNoSeriesWithCheck(NoSeriesCode, TRUE, "No. Series"));
    END;



    PROCEDURE PurchLinesExist(): Boolean;
    var
        ContratoLine: record "Líneas contrato";
    BEGIN
        ContratoLine.RESET;
        ContratoLine.SETRANGE("Document No.", "No.");
        EXIT(ContratoLine.FINDFIRST);
    END;


    PROCEDURE SetHideValidationDialog(NewHideValidationDialog: Boolean);
    BEGIN
        HideValidationDialog := NewHideValidationDialog;
    END;


    LOCAL PROCEDURE CopyBuyFromVendorAddressFieldsFromVendor(VAR BuyFromVendor: Record 23);
    BEGIN
        "Buy-from Address" := BuyFromVendor.Address;
        "Buy-from Address 2" := BuyFromVendor."Address 2";
        "Buy-from City" := BuyFromVendor.City;
        "Buy-from Post Code" := BuyFromVendor."Post Code";
        "Buy-from County" := BuyFromVendor.County;
        "Buy-from Country/Region Code" := BuyFromVendor."Country/Region Code";
    END;

}