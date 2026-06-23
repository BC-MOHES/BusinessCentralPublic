page 50248 "Pre-Packing GR List Subform"
{
    PageType = ListPart;
    //ApplicationArea = All;
    //UsageCategory = Lists;
    SourceTable = "Lineas Pre-Packing List";
    SourceTableView = where("Tipo Registro" = filter("Cab. Packing List"));
    Caption = 'Pre-Packing GR List Subform';
    DelayedInsert = true;
    AutoSplitKey = true;
    LinksAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Tipo Registro"; "Tipo Registro")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Documento origen"; "Documento origen")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Nº Pedido"; "Nº Pedido")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Producto; Producto)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Peso Neto / UM base"; "Peso Neto / UM base")
                {
                    ApplicationArea = All;
                    Visible = false;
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
                        TEnvase.SetRange(Gramos, true);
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
                field("Tara (gr) Cód.Env. (Pallet)"; "Tara (Kg) Cód.Env. (Pallet)")
                {
                    ApplicationArea = All;
                    Visible = false;
                    Caption = 'Tara (gr) Cód.Env. (Pallet)';
                }
                field("S.real (m2) Cod.Env. (Pallet)"; "S.real (m2) Cod.Env. (Pallet)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("S.Ap. (m2) Cod. Env. (Pallet)"; "S.Ap. (m2) Cod. Env. (Pallet)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Altura (m) Cod. Env.(Pallet)"; "Altura (m) Cod. Env.(Pallet)")
                {
                    ApplicationArea = All;
                    Visible = false;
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
                        TEnvase.SETRANGE(Gramos, true);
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
                field("Cdad.Cód.Env. (Pallet)"; "Cdad.Cód.Env. (Pallet)")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Desc. Cód. Env. (Pack.)"; "Desc. Cód. Env. (Pack.)")
                {
                    ApplicationArea = All;
                }
                field("Tara (gr) Cód.Env. (Pack.)"; "Tara (Kg) Cód.Env. (Pack.)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("S.real (m2) Cod.Env. (Pack.)"; "S.real (m2) Cod.Env. (Pack.)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("S.Ap. (m2) Cod. Env. (Pack.)"; "S.Ap. (m2) Cod. Env. (Pack.)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Altura (m) Cod. Env.(Pack.)"; "Altura (m) Cod. Env.(Pack.)")
                {
                    ApplicationArea = All;
                    Visible = false;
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
                    var
                        VarItemUOM: Record "Item Unit of Measure";
                        VarItem: Record Item;
                    begin
                        IF "Cód. Env. (Pack.)" = '' THEN
                            ERROR(MOEHS001);

                        T338.RESET;
                        T338.SETRANGE("Serial No.", 'TEMPORAL');
                        IF T338.FINDFIRST THEN
                            T338.DELETEALL;

                        T338.LOCKTABLE;

                        LinVenta.RESET;
                        LinVenta.SETRANGE("Document Type", LinVenta."Document Type"::Order);
                        LinVenta.SETRANGE("Document No.", "Nº Pedido");
                        LinVenta.SETRANGE(Type, LinVenta.Type::Item);
                        IF LinVenta.FINDFIRST THEN
                            REPEAT
                                T337.RESET;
                                T337.SETCURRENTKEY("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
                                T337.SETRANGE("Source Type", 37);
                                T337.SETRANGE("Source Subtype", 1);
                                T337.SETRANGE("Source ID", LinVenta."Document No.");
                                T337.SETRANGE("Source Batch Name", '');
                                T337.SETRANGE("Source Prod. Order Line", 0);
                                T337.SETRANGE("Source Ref. No.", LinVenta."Line No.");
                                IF T337.FINDFIRST THEN
                                    REPEAT
                                        T338.SETRANGE("Lot No.", T337."Lot No.");
                                        T338.SETRANGE("Serial No.", 'TEMPORAL');
                                        IF NOT T338.FINDLAST THEN BEGIN
                                            T338.INIT;
                                            T338."Entry No." += 1;
                                            T338."Lot No." := T337."Lot No.";
                                            T338."Serial No." := 'TEMPORAL';
                                            //CantLoteAsign := CalCantLoteAsign("Nº Pedido", T337."Lot No."); // aqui calculamos las cantidades de lote que ya hemos ido poniendo en las lineas del packing list
                                            CantLoteAsign := CalcCantLoteAsign2("Nº Pedido", T337."Lot No.");

                                            //TRANSFORMAR CANTIDADES DE UNIDAD MEDIDA BASE A GR
                                            IF VarItem."Base Unit of Measure" <> 'GR' then begin
                                                VarItemUOM.Reset;
                                                VarItemUOM.SetRange("Item No.", LinVenta."No.");
                                                VarItemUOM.SetRange(Code, 'GR');
                                                if VarItemUOM.FindFirst() then begin
                                                    //CantLoteAsign := ROUND(CantLoteAsign / VarItemUOM."Qty. per Unit of Measure", 0.00001);
                                                    T338."Total Reserved Quantity" := ROUND((T337."Quantity (Base)" * (-1)) / VarItemUOM."Qty. per Unit of Measure", 0.00001) - CantLoteAsign;
                                                end;
                                            end;
                                            T338.INSERT;
                                        END
                                        ELSE BEGIN
                                            //TRANSFORMAR CANTIDADES DE UNIDAD MEDIDA BASE A GR
                                            IF VarItem."Base Unit of Measure" <> 'GR' then begin
                                                VarItemUOM.Reset;
                                                VarItemUOM.SetRange("Item No.", LinVenta."No.");
                                                VarItemUOM.SetRange(Code, 'GR');
                                                if VarItemUOM.FindFirst() then begin
                                                    T338."Total Reserved Quantity" := ROUND((T337."Quantity (Base)" * (-1)) / VarItemUOM."Qty. per Unit of Measure", 0.00001);
                                                end;
                                            end;
                                            T338.MODIFY;
                                        END;
                                    UNTIL T337.NEXT = 0;
                            UNTIL LinVenta.NEXT = 0;
                        COMMIT;

                        T338.RESET;

                        if Page.RunModal(50073, T338) = ACTION::LookupOK THEN begin
                            IF T338."Total Reserved Quantity" = 0 THEN
                                ERROR(MOEHS002);

                            "Nº lote" := T338."Lot No.";
                            "Cdad. Lote" := T338."Total Reserved Quantity";
                        end;


                        CalcularValores;
                        CurrPage.UPDATE(TRUE);

                        T338.RESET;
                        T338.SETRANGE("Serial No.", 'TEMPORAL');
                        IF T338.FINDFIRST THEN
                            T338.DELETEALL;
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
                field("Cdad. Lote"; "Cdad. Lote")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction();
                begin

                end;
            }
        }
    }

    var
        T337: Record "Reservation Entry";
        LinVenta: Record "Sales Line";
        T338: Record "Entry Summary" temporary;
        P6500: page LotesDisponibles;
        P50073: PAGE 50073;
        CantLoteAsign: Decimal;
        PackingListLin: Record "Lineas Pre-Packing List";
        TEnvase: Record "Tipos de Envase";
        TEnvasePAGE: page "Tipos de envase GR";
        Oculto: Boolean;
        MOEHS001: Label 'You must enter a Cód. Env. (Pack.)';
        MOEHS002: Label 'Quantity available for Packing List lot is 0';

    procedure CalcCantLoteAsign2(var NumEnvio: Code[20]; var NumLote: Code[20]) CantReserv: Decimal;
    begin
        CantReserv := 0;
        PackingListLin.RESET;
        PackingListLin.SETRANGE("Tipo Registro", 0);
        PackingListLin.SETRANGE("Nº Pedido", NumEnvio);
        PackingListLin.SETRANGE("Nº lote", NumLote);
        IF PackingListLin.FINDFIRST THEN
            REPEAT
                CantReserv += PackingListLin."Cdad. Lote";
            UNTIL PackingListLin.NEXT = 0;
        EXIT(CantReserv);
    end;
}