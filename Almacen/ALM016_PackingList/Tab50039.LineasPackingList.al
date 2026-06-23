table 50039 "Lineas Packing List"
{
    Caption = 'Lineas Packing List';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Tipo Registro"; Option)
        {
            Caption = 'Tipo Registro';
            DataClassification = ToBeClassified;
            OptionMembers = "Cab. Packing List","Hist. Cab. Packing List";
        }
        field(2; "Envío"; Code[20])
        {
            Caption = 'Envío';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Tipo Registro" = FILTER("Cab. Packing List")) "Warehouse Shipment Header"."No."
            ELSE
            IF ("Tipo Registro" = FILTER("Hist. Cab. Packing List")) "Posted Whse. Shipment Header"."No.";
        }
        field(3; "Nº Linea envío"; Integer)
        {
            Caption = 'Nº Linea envío';
            DataClassification = ToBeClassified;
        }
        field(4; "Documento origen"; Option)
        {
            Caption = 'Documento origen';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer",,,,,,,,"Service Order";
        }
        field(5; "Nº Pedido"; Code[20])
        {
            Caption = 'Nº Pedido';
            DataClassification = ToBeClassified;
        }
        field(6; Producto; Code[20])
        {
            Caption = 'Producto';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                Item.Get(Producto);
                "Descripción" := Item.Description;
            end;
        }
        field(7; "Descripción"; Text[50])
        {
            Caption = 'Descripción';
            DataClassification = ToBeClassified;
        }
        field(8; "Peso Neto / UM base"; Decimal)
        {
            Caption = 'Peso Neto / UM base';
            DataClassification = ToBeClassified;
        }
        field(9; "Cód. Env. (Pallets)"; Code[20])
        {
            Caption = 'Cód. Env. (Pallets)';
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

                TiposEnvase.Reset();
                TiposEnvase.SetRange(Clase, TiposEnvase.Clase::Pallet);
                TiposEnvase.SetRange("Código", "Cód. Env. (Pallets)");
                if TiposEnvase.FindFirst() then
                    "Desc. Cód. Env. (Pallets)" := TiposEnvase.Nombre;


            end;
        }
        field(10; "Desc. Cód. Env. (Pallets)"; Text[50])
        {
            Caption = 'Desc. Cód. Env. (Pallets)';
            DataClassification = ToBeClassified;
        }
        field(11; "Tara (Kg) Cód.Env. (Pallet)"; Decimal)
        {
            Caption = 'Tara (Kg) Cód.Env. (Pallet)';
            DataClassification = ToBeClassified;
        }
        field(12; "S.real (m2) Cod.Env. (Pallet)"; Decimal)
        {
            Caption = 'S.real (m2) Cod.Env. (Pallet)';
            DataClassification = ToBeClassified;
        }
        field(13; "S.Ap. (m2) Cod. Env. (Pallet)"; Decimal)
        {
            Caption = 'S.Ap. (m2) Cod. Env. (Pallet)';
            DataClassification = ToBeClassified;
        }
        field(14; "Altura (m) Cod. Env.(Pallet)"; Decimal)
        {
            Caption = 'Altura (m) Cod. Env.(Pallet)';
            DataClassification = ToBeClassified;
        }
        field(15; "Cdad.Cód.Env. (Pallet)"; Decimal)
        {
            Caption = 'Cdad.Cód.Env. (Pallet)';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Cód. Env. (Pallets)");
                CalcularValores;
            end;
        }
        field(16; "Cód. Env. (Pack.)"; Code[20])
        {
            Caption = 'Cód. Env. (Pack.)';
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

                TiposEnvase.Reset();
                TiposEnvase.SetRange(Clase, TiposEnvase.Clase::Package);
                TiposEnvase.SetRange("Código", "Cód. Env. (Pack.)");
                if TiposEnvase.FindFirst() then
                    "Desc. Cód. Env. (Pack.)" := TiposEnvase.Nombre;
            end;
        }
        field(17; "Desc. Cód. Env. (Pack.)"; Text[50])
        {
            Caption = 'Desc. Cód. Env. (Pack.)';
            DataClassification = ToBeClassified;
        }
        field(18; "Tara (Kg) Cód.Env. (Pack.)"; Decimal)
        {
            Caption = 'Tara (Kg) Cód.Env. (Pack.)';
            DataClassification = ToBeClassified;
        }
        field(19; "S.real (m2) Cod.Env. (Pack.)"; Decimal)
        {
            Caption = 'S.real (m2) Cod.Env. (Pack.)';
            DataClassification = ToBeClassified;
        }
        field(20; "S.Ap. (m2) Cod. Env. (Pack.)"; Decimal)
        {
            Caption = 'S.Ap. (m2) Cod. Env. (Pack.)';
            DataClassification = ToBeClassified;
        }
        field(21; "Altura (m) Cod. Env.(Pack.)"; Decimal)
        {
            Caption = 'Altura (m) Cod. Env.(Pack.)';
            DataClassification = ToBeClassified;
        }
        field(22; "Cdad.Cód.Env. (Pack.)"; Decimal)
        {
            Caption = 'Cdad.Cód.Env. (Pack.)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                TESTFIELD("Cód. Env. (Pack.)");
                CalcularValores;
            end;
        }
        field(23; "Cdad. Packages"; Decimal)
        {
            Caption = 'Cdad. Packages';
            DataClassification = ToBeClassified;
        }
        field(24; "Nº lote"; Code[20])
        {
            Caption = 'Nº lote';
            DataClassification = ToBeClassified;
        }
        field(25; "Cdad. Lote"; Decimal)
        {
            Caption = 'Cdad. Lote';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                T338.RESET;
                T338.SETRANGE("Serial No.", 'TEMPORAL');
                IF T338.FINDFIRST THEN
                    T338.DELETEALL;

                T338.LOCKTABLE;

                LineasEnvio.RESET;
                LineasEnvio.SETRANGE(LineasEnvio."No.", Envío);
                IF LineasEnvio.FINDFIRST THEN
                    REPEAT
                        T337.RESET;
                        T337.SETCURRENTKEY("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
                        T337.SETRANGE("Source Type", 37);
                        T337.SETRANGE("Source Subtype", 1);
                        T337.SETRANGE("Source ID", LineasEnvio."Source No.");
                        T337.SETRANGE("Source Batch Name", '');
                        T337.SETRANGE("Source Prod. Order Line", 0);
                        T337.SETRANGE("Source Ref. No.", LineasEnvio."Source Line No.");
                        IF T337.FINDFIRST THEN
                            REPEAT
                                T338.SETRANGE("Lot No.", T337."Lot No.");
                                T338.SETRANGE("Serial No.", 'TEMPORAL');
                                IF NOT T338.FINDLAST THEN BEGIN
                                    T338.INIT;
                                    T338."Entry No." += 1;
                                    T338."Lot No." := T337."Lot No.";
                                    T338."Serial No." := 'TEMPORAL';
                                    CantLoteAsign := CalCantLoteAsign(Envío, T337."Lot No."); // aqui calculamos las cantidades de lote que ya hemos ido poniendo en las lineas del packing list

                                    IF T338."Lot No." = "Nº lote" THEN
                                        CantAnt := (T337."Quantity (Base)" * (-1)) - CantLoteAsign;

                                    T338."Total Reserved Quantity" := (T337."Quantity (Base)" * (-1)) - CantLoteAsign;
                                    T338.INSERT;
                                END
                                ELSE BEGIN
                                    IF T338."Lot No." = "Nº lote" THEN
                                        CantAnt += (T337."Quantity (Base)" * (-1));

                                    T338."Total Reserved Quantity" += (T337."Quantity (Base)" * (-1));
                                    T338.MODIFY;
                                END;
                            UNTIL T337.NEXT = 0;
                    UNTIL LineasEnvio.NEXT = 0;
                COMMIT;

                T338.RESET;
                T338.SETRANGE("Serial No.", 'TEMPORAL');
                IF T338.FINDFIRST THEN
                    T338.DELETEALL;

                IF "Cdad. Lote" > (CantAnt + xRec."Cdad. Lote") THEN
                    ERROR(MOEHS003, (T338."Total Reserved Quantity" + xRec."Cdad. Lote"));
            end;
        }
        field(26; "Peso Neto/Package"; Decimal)
        {
            Caption = 'Peso Neto/Package';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                CalcularValores();
            end;
        }
        field(27; "Peso Bruto/Package"; Decimal)
        {
            Caption = 'Peso Bruto/Package';
            DataClassification = ToBeClassified;
        }
        field(28; "Total Peso Neto"; Decimal)
        {
            Caption = 'Total Peso Neto';
            DataClassification = ToBeClassified;
        }
        field(29; "Total Peso Bruto"; Decimal)
        {
            Caption = 'Total Peso Bruto';
            DataClassification = ToBeClassified;
        }
        field(30; "Total Vol. Real (m3)"; Decimal)
        {
            Caption = 'Total Vol. Real (m3)';
            DataClassification = ToBeClassified;
        }
        field(31; "Total Vol. Aparente (m3)"; Decimal)
        {
            Caption = 'Total Vol. Aparente (m3)';
            DataClassification = ToBeClassified;
        }
        field(32; "Línea Albarán Venta"; Integer)
        {
            Caption = 'Línea Albarán Venta';
            DataClassification = ToBeClassified;
        }
        field(33; "Albarán Venta"; Code[20])
        {
            Caption = 'Albarán Venta';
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
            DataClassification = ToBeClassified;
        }
        field(50012; "Total Peso Bruto Humedo (Kg)"; Decimal)
        {
            Caption = 'Total Peso Bruto Humedo (Kg)';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Tipo Registro", "Envío", "Nº Linea envío")
        {
            Clustered = true;
        }
    }

    var
        TCabecera: Record "Cab. Packing List";
        Cambiar: Boolean;
        Cambiar2: Boolean;
        QtyLot: Decimal;
        T337: Record "Reservation Entry";
        LineasEnvio: Record "Warehouse Shipment Line";
        T338: Record "Entry Summary";
        P6500: Page LotesDisponibles;
        CantLoteAsign: Decimal;
        CantAnt: Decimal;
        MOEHS003: Label 'Qty. lot can´t be exceed %1';

    trigger OnInsert()
    begin
        IF TCabecera.GET("Tipo Registro", Envío) THEN BEGIN
            "Documento origen" := TCabecera."Documento origen";
            "Nº Pedido" := TCabecera."Nº Pedido";
            Producto := TCabecera.Producto;
        END;
        CalcularValores;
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
