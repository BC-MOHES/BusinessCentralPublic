page 50291 "Lineas Packing List"
{

    //ApplicationArea = All;
    Caption = 'Lines packing list';
    SourceTable = "Lineas Packing List";
    //PageType = List;
    PageType = ListPart;
    //SourceTableView = sorting("No Registro");
    Editable = true;
    //CardPageId = "Cab Packing List";
    UsageCategory = Lists;
    DelayedInsert = true;
    AutoSplitKey = true;
    LinksAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {


                field("Tipo Registr"; "Tipo Registro")
                {
                    ApplicationArea = All;
                }
                field("Envío"; "Envío")
                {
                    ApplicationArea = All;

                }
                field("Nº Linea envío"; "Nº Linea envío")
                {
                    ApplicationArea = All;

                }
                field("Documento origen"; "Documento origen")
                {
                    ApplicationArea = All;
                }
                field("Nº Pedido"; "Nº Pedido")
                {
                    ApplicationArea = All;
                }
                field(Producto; Producto)
                {
                    ApplicationArea = All;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                }
                field("Peso Neto / UM base"; "Peso Neto / UM base")
                {
                    ApplicationArea = All;
                }
                field("Cód. Env. (Pallets)"; "Cód. Env. (Pallets)")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        IF ("Cód. Env. (Pallets)" <> '') AND ("Cdad.Cód.Env. (Pallet)" = 0) THEN
                            VALIDATE("Cdad.Cód.Env. (Pallet)", 1);
                        CurrPage.UPDATE(TRUE);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        CLEAR(TEnvasePAGE);
                        TEnvase.RESET;
                        TEnvase.SETRANGE(Clase, TEnvase.Clase::Pallet);
                        TEnvasePAGE.SETTABLEVIEW(TEnvase);
                        TEnvasePAGE.SETRECORD(TEnvase);
                        TEnvasePAGE.LOOKUPMODE(TRUE);
                        //Oculto := TRUE;
                        //TEnvasePAGE.VisbibleCampoClase(Oculto);
                        IF TEnvasePAGE.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            TEnvasePAGE.GETRECORD(TEnvase);
                            VALIDATE("Cód. Env. (Pallets)", TEnvase.Código);
                            CurrPage.UPDATE(TRUE);
                        END;
                    end;
                }
                field("Desc. Cód. Env. (Pallets)"; "Desc. Cód. Env. (Pallets)")
                {
                    ApplicationArea = All;
                }
                field("Tara (Kg) Cód.Env. (Pallet)"; "Tara (Kg) Cód.Env. (Pallet)")
                {
                    ApplicationArea = All;

                }
                field("S.real (m2) Cod.Env. (Pallet)"; "S.real (m2) Cod.Env. (Pallet)")
                {
                    ApplicationArea = All;
                }
                field("S.Ap. (m2) Cod. Env. (Pallet)"; "S.Ap. (m2) Cod. Env. (Pallet)")
                {
                    ApplicationArea = All;
                }
                field("Altura (m) Cod. Env.(Pallet)"; "Altura (m) Cod. Env.(Pallet)")
                {
                    ApplicationArea = All;
                }
                field("Cdad.Cód.Env. (Pallet)"; "Cdad.Cód.Env. (Pallet)")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Cód. Env. (Pack.)"; "Cód. Env. (Pack.)")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        IF ("Cód. Env. (Pack.)" <> '') AND ("Cdad.Cód.Env. (Pack.)" = 0) THEN
                            VALIDATE("Cdad.Cód.Env. (Pack.)", 1);
                        CurrPage.UPDATE(TRUE);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        CLEAR(TEnvasePAGE);
                        TEnvase.RESET;
                        TEnvase.SETRANGE(Clase, TEnvase.Clase::Package);
                        TEnvasePAGE.SETTABLEVIEW(TEnvase);
                        TEnvasePAGE.SETRECORD(TEnvase);
                        TEnvasePAGE.LOOKUPMODE(TRUE);
                        //Oculto := TRUE;
                        //TEnvasePAGE.VisbibleCampoClase(Oculto);
                        IF TEnvasePAGE.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            TEnvasePAGE.GETRECORD(TEnvase);
                            VALIDATE("Cód. Env. (Pack.)", TEnvase.Código);
                            CurrPage.UPDATE(TRUE);
                        END;
                    end;
                }
                field("Desc. Cód. Env. (Pack.)"; "Desc. Cód. Env. (Pack.)")
                {
                    ApplicationArea = All;
                }
                field("Tara (Kg) Cód.Env. (Pack.)"; "Tara (Kg) Cód.Env. (Pack.)")
                {
                    ApplicationArea = All;
                }
                field("S.real (m2) Cod.Env. (Pack.)"; "S.real (m2) Cod.Env. (Pack.)")
                {
                    ApplicationArea = All;
                }
                field("S.Ap. (m2) Cod. Env. (Pack.)"; "S.Ap. (m2) Cod. Env. (Pack.)")
                {
                    ApplicationArea = All;
                }
                field("Altura (m) Cod. Env.(Pack.)"; "Altura (m) Cod. Env.(Pack.)")
                {
                    ApplicationArea = All;
                }
                field("Cdad.Cód.Env. (Pack.)"; "Cdad.Cód.Env. (Pack.)")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;

                }
                field("Cdad. Packages"; "Cdad. Packages")
                {
                    ApplicationArea = All;

                }
                field("Nº lote"; "Nº lote")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        IF "Cód. Env. (Pack.)" = '' THEN
                            ERROR(MOEHS001);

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
                                            T338."Total Reserved Quantity" := (T337."Quantity (Base)" * (-1)) - CantLoteAsign;
                                            T338.INSERT;
                                        END
                                        ELSE BEGIN
                                            T338."Total Reserved Quantity" += (T337."Quantity (Base)" * (-1));
                                            T338.MODIFY;
                                        END;
                                    UNTIL T337.NEXT = 0;
                            UNTIL LineasEnvio.NEXT = 0;
                        COMMIT;

                        T338.RESET;

                        CLEAR(P6500);
                        P6500.SETTABLEVIEW(T338);
                        P6500.SETRECORD(T338);
                        P6500.LOOKUPMODE(TRUE);
                        IF P6500.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            P6500.GETRECORD(T338);
                            //>> ASB160305
                            IF T338."Total Reserved Quantity" = 0 THEN
                                ERROR(MOEHS002);
                            //<< ASB160315

                            "Nº lote" := T338."Lot No.";
                            "Cdad. Lote" := T338."Total Reserved Quantity";
                        END;
                        CalcularValores;
                        CurrPage.UPDATE(TRUE);

                        T338.RESET;
                        T338.SETRANGE("Serial No.", 'TEMPORAL');
                        IF T338.FINDFIRST THEN
                            T338.DELETEALL;
                    end;

                }
                field("Cdad. Lote"; "Cdad. Lote")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;

                }
                field("Peso Neto/Package"; "Peso Neto/Package")
                {
                    ApplicationArea = All;

                }
                field("Peso Bruto/Package"; "Peso Bruto/Package")
                {
                    ApplicationArea = All;

                }
                field("Total Peso Neto"; "Total Peso Neto")
                {
                    ApplicationArea = All;

                }
                field("Total Peso Bruto"; "Total Peso Bruto")
                {
                    ApplicationArea = All;

                }
                field("Total Vol. Real (m3)"; "Total Vol. Real (m3)")
                {
                    ApplicationArea = All;

                }
                field("Total Vol. Aparente (m3)"; "Total Vol. Aparente (m3)")
                {
                    ApplicationArea = All;

                }
                field("Línea Albarán Venta"; "Línea Albarán Venta")
                {
                    ApplicationArea = All;

                }
                field("Albarán Venta"; "Albarán Venta")
                {
                    ApplicationArea = All;

                }

                field("Humidity Factor"; "Humidity Factor")
                {
                    ApplicationArea = All;
                }
                field("Total Peso Neto Humedo (Kg)"; "Total Peso Neto Humedo (Kg)")
                {
                    ApplicationArea = All;
                }
                field("Total Peso Bruto Humedo (Kg)"; "Total Peso Bruto Humedo (Kg)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        T337: Record "Reservation Entry";
        LineasEnvio: Record "Warehouse Shipment Line";
        T338: Record "Entry Summary";
        P6500: Page LotesDisponibles;
        CantLoteAsign: Decimal;
        PackingListLin: Record "Lineas Packing List";
        TEnvase: Record "Tipos de Envase";
        TEnvasePAGE: page "Tipos de envase";
        Oculto: Boolean;
        MOEHS001: Label 'You must enter a Cód. Env.(Pack)';
        MOEHS002: Label 'Quantity available for Packing List lot is 0';

    procedure CalCantLoteAsign(var NumEnvio: Code[20]; var NumLote: Code[20]) CantReserv: Decimal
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