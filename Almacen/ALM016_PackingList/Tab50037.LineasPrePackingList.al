table 50037 "Lineas Pre-Packing List"
{
    DataClassification = CustomerContent;
    Caption = 'Pre-Packing List Lines';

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
            TableRelation = "Cab. Packing List".Envío WHERE("Tipo Registro" = FIELD("Tipo Registro"));
        }
        field(3; "Nº Linea envío"; Integer)
        {
            Caption = 'Shipping Line No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Documento origen"; Option)
        {
            Caption = 'Source Document';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer",,,,,,,,"Service Order";
        }
        field(5; "Nº Pedido"; Code[20])
        {
            Caption = 'Order No.';
            DataClassification = ToBeClassified;
        }
        field(6; Producto; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
        }
        field(7; "Descripción"; Text[50])
        {
            Caption = 'Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field(Producto)));
            Editable = false;
        }
        field(8; "Peso Neto / UM base"; Decimal)
        {
            Caption = 'Net Weight / base unit';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Net Weight" where("No." = field(Producto)));
            Editable = false;
        }
        field(9; "Cód. Env. (Pallets)"; Code[20])
        {
            Caption = 'Shipping Code (Pallets)';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = FILTER(Pallet));
            trigger OnValidate()
            var
                TiposEnvase: Record "Tipos de Envase";
            begin
                IF "Cód. Env. (Pallets)" = '' THEN
                    TESTFIELD("Cdad.Cód.Env. (Pallet)", 0);

                IF "Cdad. Packages" <> 0 THEN
                    CalcularValores;
            end;
        }
        field(10; "Desc. Cód. Env. (Pallets)"; Text[50])
        {
            Caption = 'Shipping Code Description (Pallets)';
            FieldClass = FlowField;
            CalcFormula = lookup("Tipos de Envase".Nombre where(Clase = FILTER(Pallet), "Código" = field("Cód. Env. (Pallets)")));
            Editable = false;
        }
        field(11; "Tara (Kg) Cód.Env. (Pallet)"; Decimal)
        {
            Caption = 'Tare (Kg) Shipping Code (Pallet)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Tara (Kg)" WHERE(Clase = FILTER(Pallet), Código = FIELD("Cód. Env. (Pallets)")));
            Editable = false;
        }
        field(12; "S.real (m2) Cod.Env. (Pallet)"; Decimal)
        {
            Caption = 'S.real (m2) Shipping Code (Pallet)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Superficie real (m2)" WHERE(Clase = FILTER(Pallet), Código = FIELD("Cód. Env. (Pallets)")));
            Editable = false;
        }
        field(13; "S.Ap. (m2) Cod. Env. (Pallet)"; Decimal)
        {
            Caption = 'S.Ap. (m2) Shipping Code (Pallet)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Superficie Aparente (m2)" WHERE(Clase = FILTER(Pallet), Código = FIELD("Cód. Env. (Pallets)")));
            Editable = false;
        }
        field(14; "Altura (m) Cod. Env.(Pallet)"; Decimal)
        {
            Caption = 'Height (m) Shipping Code (Pallet)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Altura (m)" WHERE(Clase = FILTER(Pallet), Código = FIELD("Cód. Env. (Pallets)")));
            Editable = false;
        }
        field(15; "Cdad.Cód.Env. (Pallet)"; Decimal)
        {
            Caption = 'Qty. Shipping Code (Pallet)';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Cód. Env. (Pallets)");
                CalcularValores;
            end;
        }
        field(16; "Cód. Env. (Pack.)"; Code[20])
        {
            Caption = 'Shipping Code (Pack.)';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = FILTER(Package));
            trigger OnValidate()
            var
                TiposEnvase: Record "Tipos de Envase";
            begin
                IF "Cód. Env. (Pack.)" = '' THEN
                    TESTFIELD("Cdad.Cód.Env. (Pack.)", 0);

                IF "Cdad. Packages" <> 0 THEN
                    CalcularValores;
            end;
        }
        field(17; "Desc. Cód. Env. (Pack.)"; Text[50])
        {
            Caption = 'Shipping Code Description (Pack.)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase".Nombre WHERE(Clase = FILTER(Package), Código = FIELD("Cód. Env. (Pack.)")));
            Editable = false;
        }
        field(18; "Tara (Kg) Cód.Env. (Pack.)"; Decimal)
        {
            Caption = 'Tare (Kg) Shipping Code (Pack.)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Tara (Kg)" WHERE(Clase = FILTER(Package), Código = FIELD("Cód. Env. (Pack.)")));
            Editable = false;
        }
        field(19; "S.real (m2) Cod.Env. (Pack.)"; Decimal)
        {
            Caption = 'S.real (m2) Shipping Code (Pack.)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Superficie real (m2)" WHERE(Clase = FILTER(Package), Código = FIELD("Cód. Env. (Pack.)")));
            Editable = false;
        }
        field(20; "S.Ap. (m2) Cod. Env. (Pack.)"; Decimal)
        {
            Caption = 'S.Ap. (m2) Shipping Code (Pack.)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Superficie Aparente (m2)" WHERE(Clase = FILTER(Package), Código = FIELD("Cód. Env. (Pack.)")));
            Editable = false;
        }
        field(21; "Altura (m) Cod. Env.(Pack.)"; Decimal)
        {
            Caption = 'Height (m) Shipping Code (Pack.)';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipos de envase"."Altura (m)" WHERE(Clase = FILTER(Package), Código = FIELD("Cód. Env. (Pack.)")));
            Editable = false;
        }
        field(22; "Cdad.Cód.Env. (Pack.)"; Decimal)
        {
            Caption = 'Qty. Shipping Code (Pack.)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                TESTFIELD("Cód. Env. (Pack.)");
                CalcularValores;
            end;
        }
        field(23; "Cdad. Packages"; Decimal)
        {
            Caption = 'Qty. Packages';
            DataClassification = ToBeClassified;
        }
        field(24; "Nº lote"; Code[20])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(25; "Cdad. Lote"; Decimal)
        {
            Caption = 'Lot Qty.';
            DataClassification = ToBeClassified;

            // trigger OnValidate()
            // begin
            //     T338.RESET;
            //     T338.SETRANGE("Serial No.", 'TEMPORAL');
            //     IF T338.FINDFIRST THEN
            //         T338.DELETEALL;

            //     T338.LOCKTABLE;

            //     LinVenta.RESET;
            //     LinVenta.SETRANGE("Document Type", LinVenta."Document Type"::Order);
            //     LinVenta.SETRANGE("Document No.", "Nº Pedido");
            //     LinVenta.SETRANGE(Type, LinVenta.Type::Item);
            //     IF LinVenta.FINDFIRST THEN
            //         REPEAT
            //             T337.RESET;
            //             T337.SETCURRENTKEY("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            //             T337.SETRANGE("Source Type", 37);
            //             T337.SETRANGE("Source Subtype", 1);
            //             T337.SETRANGE("Source ID", LinVenta."Document No.");
            //             T337.SETRANGE("Source Batch Name", '');
            //             T337.SETRANGE("Source Prod. Order Line", 0);
            //             T337.SETRANGE("Source Ref. No.", LinVenta."Line No.");
            //             IF T337.FINDFIRST THEN
            //                 REPEAT
            //                     T338.SETRANGE("Lot No.", T337."Lot No.");
            //                     T338.SETRANGE("Serial No.", 'TEMPORAL');
            //                     IF NOT T338.FINDLAST THEN BEGIN
            //                         T338.INIT;
            //                         T338."Entry No." += 1;
            //                         T338."Lot No." := T337."Lot No.";
            //                         T338."Serial No." := 'TEMPORAL';
            //                         CantLoteAsign := CalCantLoteAsign("Nº Pedido", T337."Lot No."); // aqui calculamos las cantidades de lote que ya hemos ido poniendo en las lineas del packing list

            //                         IF T338."Lot No." = "Nº lote" THEN
            //                             CantAnt := (T337."Quantity (Base)" * (-1)) - CantLoteAsign;

            //                         T338."Total Reserved Quantity" := (T337."Quantity (Base)" * (-1)) - CantLoteAsign;
            //                         T338.INSERT;
            //                     END
            //                     ELSE BEGIN
            //                         IF T338."Lot No." = "Nº lote" THEN
            //                             CantAnt += (T337."Quantity (Base)" * (-1));

            //                         T338."Total Reserved Quantity" += (T337."Quantity (Base)" * (-1));
            //                         T338.MODIFY;
            //                     END;
            //                 UNTIL T337.NEXT = 0;
            //         UNTIL LinVenta.NEXT = 0;
            //     COMMIT;

            //     T338.RESET;
            //     T338.SETRANGE("Serial No.", 'TEMPORAL');
            //     IF T338.FINDFIRST THEN
            //         T338.DELETEALL;

            //     IF "Cdad. Lote" > (CantAnt + xRec."Cdad. Lote") THEN
            //         ERROR(MOEHS003, (T338."Total Reserved Quantity" + xRec."Cdad. Lote"));
            // end;
        }
        field(26; "Peso Neto/Package"; Decimal)
        {
            Caption = 'Net Weight/Package';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                CalcularValores();
            end;
        }
        field(27; "Peso Bruto/Package"; Decimal)
        {
            Caption = 'Gross Weight/Package';
            DataClassification = ToBeClassified;
        }
        field(28; "Total Peso Neto"; Decimal)
        {
            Caption = 'Total Net Weight';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesOrderLine: Record "Sales Line";
                Text001: Label 'This quantity cannot be established since it exceeds the maximum of the purchase order %1';
            begin
                SalesOrderLine.SetRange("Document Type", SalesOrderLine."Document Type"::Order);
                SalesOrderLine.SetRange("Document No.", Rec."Nº Pedido");
                if SalesOrderLine.FindFirst() then begin
                    if Rec."Total Peso Neto" > SalesOrderLine.Quantity then
                        Error(Text001, Rec."Nº Pedido");
                end;
            end;
        }
        field(29; "Total Peso Bruto"; Decimal)
        {
            Caption = 'Total Gross Weight';
            DataClassification = ToBeClassified;
        }
        field(30; "Total Vol. Real (m3)"; Decimal)
        {
            Caption = 'Total Real Vol. (m3)';
            DataClassification = ToBeClassified;
        }
        field(31; "Total Vol. Aparente (m3)"; Decimal)
        {
            Caption = 'Total Vol. Apparent (m3)';
            DataClassification = ToBeClassified;
        }
        field(32; "Línea Albarán Venta"; Integer)
        {
            Caption = 'Sales Delivery Note Line';
            DataClassification = ToBeClassified;
        }
        field(33; "Albarán Venta"; Code[20])
        {
            Caption = 'Sales Delivery note';
            DataClassification = ToBeClassified;
        }
        field(34; "Nº Prepacking"; Code[20])
        {
            Caption = 'Prepacking No.';
            DataClassification = ToBeClassified;
        }
        field(35; "Nº Linea Prepacking"; Integer)
        {
            Caption = 'Prepacking Line No.';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Tipo Registro", "Nº Pedido", "Nº Prepacking", "Nº Linea Prepacking")
        {
            Clustered = true;
        }
    }

    var
        TCabecera: Record "Cab. Pre-Packing List";
        Cambiar: Boolean;
        Cambiar2: Boolean;
        QtyLot: Decimal;
        T337: Record "Reservation Entry";
        LinVenta: Record "Sales Line";
        T338: Record "Entry Summary";
        P6500: Page LotesDisponibles;
        CantLoteAsign: Decimal;
        CantAnt: Decimal;
        MOEHS003: Label 'Qty. lot can´t be exceed %1';

    trigger OnInsert()
    begin
        IF TCabecera.GET("Tipo Registro", "Nº Prepacking", "Nº Pedido") THEN BEGIN
            "Documento origen" := TCabecera."Documento origen";
            "Nº Pedido" := TCabecera."Nº Pedido";
            "Nº Prepacking" := TCabecera."Nº Prepacking";
            Producto := TCabecera.Producto;
        END;
        CalcularValores;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

    procedure CalcularValores()
    begin
        CALCFIELDS("Peso Neto / UM base", "Tara (Kg) Cód.Env. (Pack.)", "Tara (Kg) Cód.Env. (Pallet)", "S.real (m2) Cod.Env. (Pallet)", "Altura (m) Cod. Env.(Pallet)",
                  "S.real (m2) Cod.Env. (Pack.)", "Altura (m) Cod. Env.(Pack.)", "S.Ap. (m2) Cod. Env. (Pallet)", "S.Ap. (m2) Cod. Env. (Pack.)");
        Cambiar := FALSE;
        Cambiar2 := FALSE;
        IF "Cdad.Cód.Env. (Pallet)" = 0 THEN BEGIN
            "Cdad. Packages" := "Cdad.Cód.Env. (Pack.)";
            Cambiar := TRUE;
        END;
        IF "Cdad.Cód.Env. (Pack.)" = 0 THEN BEGIN
            "Cdad. Packages" := "Cdad.Cód.Env. (Pallet)";
            Cambiar2 := TRUE;
        END;

        IF ("Cdad.Cód.Env. (Pallet)" <> 0) AND ("Cdad.Cód.Env. (Pack.)" <> 0) THEN
            "Cdad. Packages" := "Cdad.Cód.Env. (Pallet)" * "Cdad.Cód.Env. (Pack.)";

        IF "Cdad. Packages" <> 0 THEN
            VALIDATE("Cdad. Lote", "Peso Neto/Package" * "Cdad. Packages");
        IF "Peso Neto / UM base" <> 0 THEN
            "Total Peso Neto" := "Cdad. Lote" * "Peso Neto / UM base";

        "Peso Bruto/Package" := "Peso Neto/Package" + "Tara (Kg) Cód.Env. (Pack.)";
        IF "Peso Neto / UM base" <> 0 THEN
            "Total Peso Bruto" := ("Cdad.Cód.Env. (Pallet)" * "Tara (Kg) Cód.Env. (Pallet)") +
                                  ("Cdad. Packages" * "Tara (Kg) Cód.Env. (Pack.)") +
                                  ("Cdad. Lote" * "Peso Neto / UM base");

        IF Cambiar THEN
            "Cdad.Cód.Env. (Pallet)" := 0;
        IF Cambiar2 THEN
            "Cdad.Cód.Env. (Pack.)" := 0;

        IF "Cód. Env. (Pallets)" <> '' THEN BEGIN
            "Total Vol. Aparente (m3)" := ("Altura (m) Cod. Env.(Pallet)" + "Altura (m) Cod. Env.(Pack.)") * "S.Ap. (m2) Cod. Env. (Pallet)" * "Cdad.Cód.Env. (Pallet)";
            "Total Vol. Real (m3)" := "Total Vol. Aparente (m3)";
        END ELSE BEGIN
            IF ("Cód. Env. (Pack.)" <> '') AND ("Cdad.Cód.Env. (Pallet)" = 0) THEN BEGIN
                "Total Vol. Real (m3)" := "Altura (m) Cod. Env.(Pack.)" * "S.real (m2) Cod.Env. (Pack.)" * "Cdad. Packages";
                "Total Vol. Aparente (m3)" := "Altura (m) Cod. Env.(Pack.)" * "S.Ap. (m2) Cod. Env. (Pack.)" * "Cdad. Packages";
            END ELSE BEGIN
                "Total Vol. Real (m3)" := 0;
                "Total Vol. Aparente (m3)" := 0;
            END;
        END;
    end;

    procedure CalCantLoteAsign(var NumEnvio: Code[20]; var NumLote: Code[20]) CantReserv: Decimal
    var
        PackingListLin: Record "Lineas Packing List";
    begin
        CantReserv := 0;
        PackingListLin.RESET;
        PackingListLin.SETRANGE("Tipo Registro", 0);
        PackingListLin.SETRANGE(Envío, NumEnvio);
        PackingListLin.SETRANGE("Nº lote", NumLote);
        IF PackingListLin.FINDFIRST THEN
            REPEAT
                CantReserv += PackingListLin."Cdad. Lote";
            UNTIL PackingListLin.NEXT = 0;
        EXIT(CantReserv);
    end;
}