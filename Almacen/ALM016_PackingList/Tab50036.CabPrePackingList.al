table 50036 "Cab. Pre-Packing List"
{
    DataClassification = CustomerContent;
    Caption = 'Cab. Pre-Packing List';

    fields
    {
        field(1; "Tipo Registro"; Option)
        {
            Caption = 'Record Type';
            DataClassification = ToBeClassified;
            OptionMembers = "Cab. Packing List","Hist. Cab. Packing List";
        }
        field(2; "Envío"; Code[20])
        {
            Caption = 'Shipping Code';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Tipo Registro" = filter("Cab. Packing List")) "Warehouse Shipment Header"."No."
            else
            if ("Tipo Registro" = filter("Hist. Cab. Packing List")) "Posted Whse. Shipment Header"."No.";
        }
        field(3; "Documento origen"; Option)
        {
            Caption = 'Source Document';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer",,,,,,,,"Service Order";
        }
        field(4; "Nº Pedido"; Code[20])
        {
            Caption = 'Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FILTER(Order));
        }
        field(5; Producto; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            Editable = False;
            TableRelation = Item."No.";
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                Item.Get(Producto);
                "Descripción" := Item.Description;
            end;
        }
        field(6; "Descripción"; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
            Editable = False;
        }
        field(7; "Total Cdad. Pallets"; Decimal)
        {
            Caption = 'Total Qty. Pallets';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Cdad.Cód.Env. (Pallet)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking"), "Cód. Env. (Pallets)" = FILTER(<> '')));
            Editable = False;
        }
        field(8; "Total Cdad. Packages"; Decimal)
        {
            Caption = 'Total Qty. Packages';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Cdad. Packages" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking")));
            Editable = False;
        }
        field(9; "Total Cdad. Lote"; Decimal)
        {
            Caption = 'Total Qty. Lot';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Cdad. Lote" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking")));
            Editable = False;
        }
        field(10; "Total Peso Neto (Kg)"; Decimal)
        {
            Caption = 'Total Net Weight (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Total Peso Neto" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = field("Nº Prepacking")));
            Editable = False;
        }
        field(11; "Total Peso Bruto (Kg)"; Decimal)
        {
            Caption = 'Total Gross Weight (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Total Peso Bruto" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking")));
            Editable = False;
        }
        field(12; "Total Vol. Real (m3)"; Decimal)
        {
            Caption = 'Total Real Vol. (m3)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Total Vol. Real (m3)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking")));
            Editable = False;
        }
        field(13; "Total Vol. Ap. (m3)"; Decimal)
        {
            Caption = 'Total Vol. Ap. (m3)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Pre-Packing List"."Total Vol. Aparente (m3)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking")));
            Editable = False;
        }
        field(14; "Fecha Preparación"; Date)
        {
            Caption = 'Preparation Date';
            DataClassification = ToBeClassified;
        }
        field(15; "Fecha Disponibilidad"; Date)
        {
            Caption = 'Date Availability';
            DataClassification = ToBeClassified;
        }
        field(16; "Albarán venta"; Code[20])
        {
            Caption = 'Sale delivery note';
            FieldClass = FlowField;
            CalcFormula = Lookup("Posted Whse. Shipment Line"."Posted Source No." WHERE("No." = FIELD(Envío)));
            Editable = False;
        }
        field(17; Comment; Boolean)
        {
            Caption = 'Comment';
            //FieldClass = FlowField;
            //CalcFormula = Exist("Warehouse Comment Line" WHERE ("Table Name" = const("Packing List"),Type = const(" "),"No." = field("Nº Prepacking")));
            Editable = False;
        }
        field(18; "Comment Posted"; Boolean)
        {
            Caption = 'Comment Posted';
            // FieldClass = FlowField;
            // CalcFormula = Exist("Warehouse Comment Line" WHERE(Type = CONST(" "), "No." = FIELD(Envío)));
            Editable = False;
        }
        field(19; "Nº Prepacking"; Code[20])
        {
            Caption = 'Prepacking No.';
        }
        field(50000; Commets; Text[250])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(50050; "Prepacking disponible"; Boolean)
        {
            Caption = 'Prepacking available';
        }
        field(50055; "Packing en GR"; Boolean)
        {

        }
    }

    keys
    {
        key(PK; "Tipo Registro", "Nº Prepacking", "Nº Pedido")
        {
            Clustered = true;
        }
    }

    var
        TLinPackList: Record "Lineas Pre-Packing List";
        WhseComment: Record "Warehouse Comment Line";

        NoSeriesMgt: Codeunit "NoSeriesManagement";
        NoSeries: record "No. Series";
        SalesSetup: record "Sales & Receivables Setup";
        AlbaranVenta: Record "Sales Shipment Header";

    trigger OnInsert()
    begin
        IF "Nº Prepacking" = '' THEN BEGIN
            SalesSetup.GET;
            SalesSetup.TESTFIELD("PrePacking Nos.");
            NoSeries.GET(SalesSetup."PrePacking Nos.");
            IF (NOT NoSeries."Default Nos.") AND (NoSeries.Code <> '') THEN
                "Nº Prepacking" := NoSeriesMgt.GetNextNo(NoSeries.Code, TODAY, TRUE)
            ELSE
                NoSeriesMgt.InitSeries(NoSeries.Code, '', TODAY, "Nº Prepacking", SalesSetup."PrePacking Nos.");
        END;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin
        TLinPackList.RESET;
        TLinPackList.SETRANGE("Tipo Registro", "Tipo Registro");
        TLinPackList.SETRANGE("Nº Pedido", "Nº Pedido");
        IF TLinPackList.FINDFIRST THEN
            TLinPackList.DELETEALL;

        // WhseComment.SETRANGE("Table Name", WhseComment."Table Name"::"Packing List");
        // WhseComment.SETRANGE(Type, WhseComment.Type::" ");
        // WhseComment.SETRANGE("No.", "Nº Prepacking");
        // WhseComment.DELETEALL;
    end;

    trigger OnRename()
    begin

    end;

}