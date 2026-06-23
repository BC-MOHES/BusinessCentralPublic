table 50038 "Cab. Packing List"
{
    Caption = 'Cab. Packing List';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Tipo Registro"; Option)
        {
            Caption = 'Tipo Registro';
            DataClassification = ToBeClassified;
            OptionMembers = "Cab. Packing List","Hist. Cab. Packing List";
            Editable = false;
        }
        field(2; "Envío"; Code[20])
        {
            Caption = 'Código Envío';
            DataClassification = ToBeClassified;
            Editable = False;
            TableRelation = IF ("Tipo Registro" = FILTER("Cab. Packing List")) "Warehouse Shipment Header"."No."
            ELSE
            IF ("Tipo Registro" = FILTER("Hist. Cab. Packing List")) "Posted Whse. Shipment Header"."No.";
        }
        field(3; "Documento origen"; Option)
        {
            Caption = 'Documento origen';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer",,,,,,,,"Service Order";
            Editable = false;
        }
        field(4; "Nº Pedido"; Code[20])
        {
            Caption = 'Nº Pedido';
            DataClassification = ToBeClassified;
            Editable = False;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FILTER(Order));
        }
        field(5; Producto; Code[20])
        {
            Caption = 'Producto';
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
            Caption = 'Descripción';
            DataClassification = ToBeClassified;
            Editable = False;
        }
        field(7; "Total Cdad. Pallets"; Decimal)
        {
            Caption = 'Total Cdad. Pallets';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Cdad.Cód.Env. (Pallet)" WHERE("Tipo Registro" = FIELD("Tipo Registro"),
                          "Envío" = FIELD("Envío"), "Cód. Env. (Pallets)" = FILTER(<> '')));
            Editable = False;
        }
        field(8; "Total Cdad. Packages"; Decimal)
        {
            Caption = 'Total Cdad. Packages';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Cdad. Packages" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(9; "Total Cdad. Lote"; Decimal)
        {
            Caption = 'Total Cdad. Lote';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Cdad. Lote" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(10; "Total Peso Neto (Kg)"; Decimal)
        {
            Caption = 'Total Peso Neto (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Peso Neto" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(11; "Total Peso Bruto (Kg)"; Decimal)
        {
            Caption = 'Total Peso Bruto (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Peso Bruto" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(12; "Total Vol. Real (m3)"; Decimal)
        {
            Caption = 'Total Vol. Real (m3)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Vol. Real (m3)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(13; "Total Vol. Ap. (m3)"; Decimal)
        {
            Caption = 'Total Vol. Ap. (m3)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Vol. Aparente (m3)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(14; "Fecha Preparación"; Date)
        {
            Caption = 'Fecha Preparación';
            DataClassification = ToBeClassified;
        }
        field(15; "Fecha Disponibilidad"; Date)
        {
            Caption = 'Fecha Disponibilidad';
            DataClassification = ToBeClassified;
        }
        field(16; "Albarán venta"; Code[20])
        {
            Caption = 'Albarán venta';
            FieldClass = FlowField;
            CalcFormula = Lookup("Posted Whse. Shipment Line"."Posted Source No." WHERE("No." = FIELD(Envío)));
            Editable = False;

            trigger OnLookup()
            begin
                AlbaranVenta.GET("Albarán venta");
                PAGE.RUNMODAL(PAGE::"Posted Sales Shipment", AlbaranVenta);
            end;
        }
        field(17; Comment; Boolean)
        {
            Caption = 'Comment';
            FieldClass = FlowField;
            CalcFormula = Exist("Warehouse Comment Line" WHERE(Type = CONST(" "), "No." = FIELD(Envío)));
            Editable = False;
        }
        field(18; "Comment Posted"; Boolean)
        {
            Caption = 'Comment Posted';
            FieldClass = FlowField;
            CalcFormula = Exist("Warehouse Comment Line" WHERE(Type = CONST(" "), "No." = FIELD(Envío)));
            Editable = False;
        }
        field(50000; Commets; Text[250])
        {
            Caption = 'Commets';
            DataClassification = ToBeClassified;
        }
        field(50010; "Humidity Factor"; Decimal)
        {
            Caption = 'Humidity Factor';
            DataClassification = ToBeClassified;
        }
        field(50011; "Total Peso Neto Humedo (Kg)"; Decimal)
        {
            Caption = 'Total Peso Neto Humedo (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Peso Neto Humedo (Kg)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }
        field(50012; "Total Peso Bruto Humedo (Kg)"; Decimal)
        {
            Caption = 'Total Peso Bruto Humedo (Kg)';
            FieldClass = FlowField;
            CalcFormula = Sum("Lineas Packing List"."Total Peso Bruto Humedo (Kg)" WHERE("Tipo Registro" = FIELD("Tipo Registro"), "Envío" = FIELD("Envío")));
            Editable = False;
        }

    }
    keys
    {
        key(PK; "Tipo Registro", "Envío")
        {
            Clustered = true;
        }
    }
    var
        TLinPackList: Record "Lineas Packing List";
        WhseComment: Record "Warehouse Comment Line";

        NoSeriesMgt: Codeunit "NoSeriesManagement";
        NoSeries: record "No. Series";
        SalesSetup: record "Sales & Receivables Setup";
        AlbaranVenta: Record "Sales Shipment Header";

    trigger OnInsert();
    BEGIN

    END;

    trigger OnDelete();
    BEGIN
        TLinPackList.RESET;
        TLinPackList.SETRANGE("Tipo Registro", "Tipo Registro");
        TLinPackList.SETRANGE("Envío", "Envío");
        IF TLinPackList.FINDFIRST THEN
            TLinPackList.DELETEALL;

        // WhseComment.SETRANGE("Table Name", WhseComment."Table Name"::"Packing List");
        // WhseComment.SETRANGE(Type, WhseComment.Type::" ");
        // WhseComment.SETRANGE("No.", Envío);
        // WhseComment.DELETEALL;

    END;

}
