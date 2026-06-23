report 50081 "Calcular consumos tablets"
{
    // 058 VCC 21.03.19 Copia para el registro de consumos desde tablets.
    // 217 09.11.20 Corrección asignación lotes cuando en realidad ya noqueda.
    // 223 13.11.20 Modificar función ComprobarFecha. Fecha retest y caducidad válida si falta más de un mes para vencer.
    // 254 VCC 17.02.21 Cambios desarrollo variantes
    // 264 VCC 01.02.21 Asignación de lotes primero de reservas.
    // 267 VCC 05.03.21 En preparación de partidas proponer lotes solo disponibles.
    // 271 VCC 12.03.21 Cambios busqueda lote:
    //                   -Reserva
    //                   -Antigüedad de retest superior a un mes
    //                   -Antigüedad de caducidad superior a un mes
    //                   -Sin retest ni caducidad, por antigüedad de movimiento

    Caption = 'Calc. Consumption';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }


    labels
    {
    }

    trigger OnPreReport()
    var
        NeededQty: Decimal;
        blnInsertar: Boolean;
        PartidasOP: Record 50064;
        ConsumosdisponiblesOP: Record 50055;
        ManufacturingSetup: record "Manufacturing Setup";
    begin
        ItemJnlLine.SETRANGE("Journal Template Name", ToTemplateName);
        ItemJnlLine.SETRANGE("Journal Batch Name", ToBatchName);
        IF ItemJnlLine.FINDLAST THEN
            NextConsumpJnlLineNo := ItemJnlLine."Line No." + 10000
        ELSE
            NextConsumpJnlLineNo := 10000;

        Window.OPEN(
          Text000 +
          Text001 +
          Text002 +
          Text003);


        IF g_codPartida = '' THEN BEGIN
            ProductionOrder.GET(ProductionOrder.Status::Released, VarProdOrderNo);
            Window.UPDATE(1, ProductionOrder."No.");

            ProdOrderComponent.RESET;
            ProdOrderComponent.SETRANGE(Status, ProductionOrder.Status);
            ProdOrderComponent.SETRANGE("Prod. Order No.", ProductionOrder."No.");
            ProdOrderComponent.SETFILTER("Flushing Method", '<>%1&<>%2', ProdOrderComponent."Flushing Method"::Backward, ProdOrderComponent."Flushing Method"::"Pick + Backward");
            ProdOrderComponent.SETRANGE("Location Code", LocationCode);
            IF ProdOrderComponent.FINDFIRST THEN BEGIN
                REPEAT
                    blnInsertar := FALSE;
                    Item.GET(ProdOrderComponent."Item No.");
                    IF ConsumoCubas AND Item.Bulk THEN
                        blnInsertar := TRUE;
                    IF NOT ConsumoCubas AND NOT Item.Bulk THEN
                        blnInsertar := TRUE;
                    IF blnInsertar THEN BEGIN
                        Window.UPDATE(2, ProdOrderComponent."Item No.");
                        ProdOrderComponent.TESTFIELD(Position);
                        CLEAR(ItemJnlLine);
                        ProdOrderLine.GET(ProdOrderComponent.Status, ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.");
                        CalcBasedOn := CalcBasedOn::"Expected Output";
                        NeededQty := ProdOrderComponent.GetNeededQty(CalcBasedOn, TRUE);

                        IF NeededQty <> 0 THEN BEGIN
                            //-INC0000177
                            //CreateConsumpJnlLineMOEHS2(LocationCode, '', NeededQty);
                            CreateConsumpJnlLineMOEHS2(LocationCode, ProdOrderComponent."Bin Code", NeededQty);
                            //+INC0000177
                            LastItemJnlLine := ItemJnlLine;
                        END;
                    END;
                UNTIL ProdOrderComponent.NEXT = 0;
            END;
        END ELSE BEGIN
            Window.UPDATE(1, PartidasOP);
            PartidasOP.RESET;
            PartidasOP.SETRANGE("Nº Partida", g_codPartida);
            IF PartidasOP.FINDFIRST THEN BEGIN
                REPEAT
                    if g_blnCompletado then begin
                        VarProdOrderNo := PartidasOP."Prod. Order No.";
                        ManufacturingSetup.get;
                        ProdOrderComponent.RESET;
                        ProdOrderComponent.SETRANGE(Status, ProdOrderComponent.Status::Released);
                        ProdOrderComponent.SETRANGE("Prod. Order No.", PartidasOP."Prod. Order No.");
                        ProdOrderComponent.SETFILTER("Flushing Method", '<>%1&<>%2', ProdOrderComponent."Flushing Method"::Backward, ProdOrderComponent."Flushing Method"::"Pick + Backward");
                        ProdOrderComponent.SETRANGE("Location Code", ManufacturingSetup."Almacén producción");
                        ProdOrderComponent.SETRANGE("Item No.", g_codComponente);
                        IF ProdOrderComponent.FINDFIRST THEN BEGIN
                            REPEAT
                                NeededQty := 0;
                                blnInsertar := FALSE;
                                Item.GET(ProdOrderComponent."Item No.");
                                IF ConsumoCubas AND Item.Bulk THEN
                                    blnInsertar := TRUE;
                                IF NOT ConsumoCubas AND NOT Item.Bulk THEN
                                    blnInsertar := TRUE;
                                IF blnInsertar THEN BEGIN
                                    Window.UPDATE(2, ProdOrderComponent."Item No.");
                                    ProdOrderComponent.TESTFIELD(Position);
                                    CLEAR(ItemJnlLine);
                                    ProdOrderLine.GET(ProdOrderComponent.Status, ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.");
                                    CreateConsumpJnlLineMOEHS_LOTE_completado(LocationCode, ProdOrderComponent."Bin Code", NeededQty);
                                    LastItemJnlLine := ItemJnlLine;
                                END;
                            UNTIL ProdOrderComponent.NEXT = 0;
                        end;
                    end else begin
                        VarProdOrderNo := PartidasOP."Prod. Order No.";
                        ProdOrderComponent.RESET;
                        //-323
                        ProdOrderComponent.SETRANGE(Status, ProdOrderComponent.Status::Released);
                        //+323
                        ProdOrderComponent.SETRANGE("Prod. Order No.", PartidasOP."Prod. Order No.");
                        ProdOrderComponent.SETFILTER("Flushing Method", '<>%1&<>%2', ProdOrderComponent."Flushing Method"::Backward, ProdOrderComponent."Flushing Method"::"Pick + Backward");
                        ProdOrderComponent.SETRANGE("Location Code", LocationCode);
                        ProdOrderComponent.SETRANGE("Item No.", g_codComponente);
                        //-254
                        //ProdOrderComponent.SETRANGE("Variant Code",g_codVariante);
                        //+254
                        IF ProdOrderComponent.FINDFIRST THEN BEGIN
                            REPEAT
                                blnInsertar := FALSE;
                                Item.GET(ProdOrderComponent."Item No.");
                                IF ConsumoCubas AND Item.Bulk THEN
                                    blnInsertar := TRUE;
                                IF NOT ConsumoCubas AND NOT Item.Bulk THEN
                                    blnInsertar := TRUE;
                                IF blnInsertar THEN BEGIN
                                    Window.UPDATE(2, ProdOrderComponent."Item No.");
                                    ProdOrderComponent.TESTFIELD(Position);
                                    CLEAR(ItemJnlLine);
                                    ProdOrderLine.GET(ProdOrderComponent.Status, ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.");
                                    CalcBasedOn := CalcBasedOn::"Expected Output";
                                    NeededQty := ProdOrderComponent.GetNeededQty(CalcBasedOn, TRUE);
                                    //restar cantidad ya traspasada
                                    ConsumosdisponiblesOP.RESET;
                                    ConsumosdisponiblesOP.SETRANGE(Status, ProdOrderComponent.Status);
                                    ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", ProdOrderComponent."Prod. Order No.");
                                    ConsumosdisponiblesOP.SETRANGE("Prod. Order Line No.", ProdOrderComponent."Prod. Order Line No.");
                                    ConsumosdisponiblesOP.SETRANGE("Line No.", ProdOrderComponent."Line No.");
                                    ConsumosdisponiblesOP.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                                    ConsumosdisponiblesOP.SETRANGE(Position, ProdOrderComponent.Position);
                                    IF ConsumosdisponiblesOP.FINDSET THEN BEGIN
                                        REPEAT
                                            NeededQty := NeededQty - ConsumosdisponiblesOP.Quantity;
                                        UNTIL ConsumosdisponiblesOP.NEXT = 0;
                                    END;

                                    IF NeededQty <> 0 THEN BEGIN
                                        //-INC0000177
                                        //CreateConsumpJnlLineMOEHS_LOTE(LocationCode, '', NeededQty);
                                        CreateConsumpJnlLineMOEHS_LOTE(LocationCode, ProdOrderComponent."Bin Code", NeededQty);
                                        //+INC0000177
                                        LastItemJnlLine := ItemJnlLine;
                                    END;
                                END;
                            UNTIL ProdOrderComponent.NEXT = 0;
                        END;
                    end;
                UNTIL PartidasOP.NEXT = 0;
            END;
        END;
    end;

    var
        Text000: Label 'Calculating consumption...\\';
        Text001: Label 'Prod. Order No.   #1##########\';
        Text002: Label 'Item No.          #2##########\';
        Text003: Label 'Quantity          #3##########';
        Item: Record 27;
        ProdOrderLine: Record 5406;
        ItemJnlLine: Record 83;
        LastItemJnlLine: Record 83;
        Window: Dialog;
        PostingDate: Date;
        CalcBasedOn: Option "Actual Output","Expected Output";
        LocationCode: Code[10];
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        NextConsumpJnlLineNo: Integer;
        VarProdOrderLineNo: Integer;
        VarProdOrderNo: Code[20];
        Cantidad: Decimal;
        TProd: Record 27;
        ItemTrackingCode: Record 6502;
        ItemJnlLine2: Record 83;
        MovsProductos: Record 32;
        ItemJnlLine3: Record 83;
        NumLinea: Integer;
        Encontrado: Boolean;
        MovReserva: Record 337;
        NumMov: Integer;
        InfoLote: Record 6505;
        Especial: Boolean;
        TStatus: Record 50020; //SI QUE ESTÁ --> FALTA ADAPTARLO
        ProductionOrder: Record 5405;
        ProdOrderComponent: Record 5407;
        ConsumoCubas: Boolean;
        g_codPartida: Code[20];
        g_codComponente: Code[20];
        g_codVariante: Code[20];
        g_MovProductoTemp: Record 32 temporary;
        MovReservaComponente: Record 337;
        g_codUsuario: Code[50];
        g_blnCompletado: Boolean;



    procedure SetTemplateAndBatchName(TemplateName: Code[10]; BatchName: Code[10])
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
    end;

    procedure SetTemplateAndBatchNameComsuption(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderLineNo: Integer; ProdOrderNo: Code[20])
    begin
        //>> ASB081015
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        VarProdOrderLineNo := ProdOrderLineNo;
        VarProdOrderNo := ProdOrderNo;
        Especial := TRUE;
        //<< ASB081015
    end;





    procedure InitializeRequestTABLETS(NewPostingDate: Date; NewCalcBasedOn: Option; NewLocationCode: Code[10]; NewProdOrderNo: Code[20]; NewConsumoCubas: Boolean; codPrmUsuario: code[50])
    begin
        PostingDate := NewPostingDate;
        CalcBasedOn := NewCalcBasedOn;
        LocationCode := NewLocationCode;
        VarProdOrderNo := NewProdOrderNo;
        ConsumoCubas := NewConsumoCubas;
        g_codUsuario := codPrmUsuario;

    end;


    local procedure CreateConsumpJnlLineMOEHS_LOTE(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        ReservEngineMgt: Codeunit 99000831;
        MovReservaComponente2: Record 337;
        LotNoInformation: Record 6505;
        TempInfoLote: record 50091 temporary;
        InfoLote: record "Lot No. Information";
        recInfoxAlmacen: record "InfoLoteAlmacen" temporary;
        ItemLedgerEntry: record "Item Ledger Entry";
        decCdadDisp: decimal;
    begin
        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        IF Location.GET(LocationCode) AND Location."Require Pick" AND Location."Require Shipment" THEN
            ProdOrderComponent.AdjustQtyToQtyPicked(QtyToPost);

        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := ToTemplateName;
        ItemJnlLine."Journal Batch Name" := ToBatchName;
        ItemJnlLine.SetUpNewLine(LastItemJnlLine);
        ItemJnlLine."Line No." := NextConsumpJnlLineNo;

        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProdOrderComponent."Prod. Order No.");
        ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Posting Date", PostingDate);
        ItemJnlLine.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProdOrderComponent."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
        ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
        ItemJnlLine.Description := ProdOrderComponent.Description;
        //-INC0000177
        ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        ItemJnlLine.VALIDATE("Location Code", LocationCode);
        IF BinCode <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        IF Item."Rounding Precision" > 0 THEN
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
        ELSE
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
        //-INC0000177
        //ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        //ItemJnlLine.VALIDATE("Location Code", LocationCode);
        //IF BinCode <> '' THEN
        //    ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        ItemJnlLine.VALIDATE("Order Line No.", ProdOrderComponent."Prod. Order Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", ProdOrderComponent."Line No.");
        ItemJnlLine.Position := ProdOrderComponent.Position;
        ItemJnlLine."Nº partida" := g_codPartida;
        ItemJnlLine.ItemVerification(Operation::INSERT, ItemJnlLine);
        IF Item."Item Tracking Code" <> '' THEN BEGIN
            Cantidad := ItemJnlLine."Quantity (Base)";
            ItemJnlLine.Quantity := 0;

            ItemJnlLine3.RESET;
            ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
            ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
            IF NOT ItemJnlLine3.FIND('+') THEN
                NumLinea := 10000
            ELSE
                NumLinea := ItemJnlLine3."Line No." + 10000;
            Encontrado := FALSE;
            //-264
            //Primero  mirar si hay alguna reserva
            MovReservaComponente.RESET;
            MovReservaComponente.SETRANGE("Reservation Status", MovReservaComponente."Reservation Status"::Reservation);
            MovReservaComponente.SETRANGE("Source Type", 5407);
            MovReservaComponente.SETRANGE("Source Subtype", 3);
            MovReservaComponente.SETRANGE("Source ID", ProdOrderComponent."Prod. Order No.");
            MovReservaComponente.SETRANGE("Source Batch Name", '');
            MovReservaComponente.SETRANGE("Source Prod. Order Line", ProdOrderComponent."Prod. Order Line No.");
            MovReservaComponente.SETRANGE("Source Ref. No.", ProdOrderComponent."Line No.");
            IF MovReservaComponente.FINDSET THEN BEGIN
                REPEAT
                    Encontrado := TRUE;
                    ItemJnlLine2.RESET;
                    ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                    ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                    ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                    ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                    ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                    ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                    ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                    ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                    ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                    ItemJnlLine2.SETRANGE("Num Lote", MovReservaComponente."Lot No.");
                    IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                        NumLinea := NumLinea + 10000;
                        NextConsumpJnlLineNo := NumLinea;
                        ItemJnlLine2.INIT;
                        ItemJnlLine2.COPY(ItemJnlLine);
                        ItemJnlLine2."Line No." := NumLinea;
                        ItemJnlLine2."Bin Code" := BinCode;
                        ItemJnlLine2.INSERT;
                    END ELSE
                        NumLinea := ItemJnlLine2."Line No.";
                    MovReserva.INIT;
                    MovReserva."Entry No." := NumMov;
                    MovReserva.Positive := FALSE;
                    MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                    MovReserva.VALIDATE("Source Type", 83);
                    MovReserva.VALIDATE("Source Subtype", 5);
                    MovReserva.VALIDATE("Source ID", ToTemplateName);
                    MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                    MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                    MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                    MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                    MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                    //-323
                    //IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
                    //  MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                    //ELSE
                    //  MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
                    IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
                        MovReserva.VALIDATE("Quantity (Base)", -(Cantidad))
                    ELSE
                        MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
                    //+323
                    //buscar lote
                    MovReservaComponente2.GET(MovReservaComponente."Entry No.", TRUE);
                    MovReserva.VALIDATE("Lot No.", MovReservaComponente2."Lot No.");
                    //MovReserva."Lot No. Trading Unit" := MovReservaComponente2."Lot No. Trading Unit";
                    //MovReserva."Trading Unit No." := MovReservaComponente2."Trading Unit No.";
                    MovReserva."Creation Date" := WORKDATE;
                    MovReserva."Quarantine Date" := MovReservaComponente2."Quarantine Date";
                    MovReserva."Expiration Date" := MovReservaComponente2."Expiration Date";
                    MovReserva."Retest Date" := MovReservaComponente2."Retest Date";
                    MovReserva."Entry Date" := MovReservaComponente2."Entry Date";
                    MovReserva."No. of Units" := 1;
                    MovReserva.Status := MovReservaComponente2.Status;
                    MovReserva.INSERT;

                    ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                    ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                    ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                    ItemJnlLine2."Location Code" := MovReserva."Location Code";
                    ItemJnlLine2."Bin Code" := BinCode;
                    //-217
                    //-323
                    // IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN BEGIN
                    // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
                    // Cantidad := 0;
                    // END ELSE BEGIN
                    // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ABS(MovReservaComponente."Quantity (Base)"));
                    // Cantidad := Cantidad - ABS(MovReservaComponente."Quantity (Base)");
                    // END;
                    // //+217
                    // ItemJnlLine2.MODIFY;
                    // NumMov += 1; 
                    // UNTIL (MovReservaComponente.NEXT=0) OR (Cantidad <= 0); 

                    IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN BEGIN
                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (Cantidad / ItemJnlLine2."Qty. per Unit of Measure"));
                        Cantidad := 0;
                    END ELSE BEGIN
                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure"));
                        Cantidad := Cantidad - (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure");
                    END;
                    //+217
                    ItemJnlLine2.MODIFY;
                    NumMov += 1;
                UNTIL (MovReservaComponente.NEXT = 0) OR (Cantidad <= 0);
                //+323
                //ELIMIANR RESERVAS
                IF MovReservaComponente.FINDFIRST THEN BEGIN
                    REPEAT
                        IF MovReservaComponente."Disallow Cancellation" = FALSE THEN BEGIN
                            ReservEngineMgt.CancelReservation(MovReservaComponente);
                            COMMIT;
                        END;
                    UNTIL MovReservaComponente.NEXT = 0;
                END;
            END;

            IF Cantidad > 0 THEN BEGIN
                //rellenar temporal info lote para ordenar por fechas
                InfoLote.RESET;
                InfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                InfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                InfoLote.SETRANGE(Status, '2');
                if InfoLote.FindFirst() then begin
                    repeat
                        TempInfoLote.init;
                        TempInfoLote.TransferFields(InfoLote);
                        TempInfoLote.insert;
                    until InfoLote.next = 0;
                end;


                TempInfoLote.RESET;
                TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                TempInfoLote.SETFILTER("Retest Date", '>%1', 0D);
                IF TempInfoLote.FINDFIRST THEN begin
                    REPEAT
                        decCdadDisp := 0;
                        InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
                        CLEAR(TStatus);
                        IF InfoLote.Status <> '' THEN
                            TStatus.GET(InfoLote.Status);
                        IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                            //tiene cantidad en el almacén?
                            ItemLedgerEntry.RESET;
                            ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
                            ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
                            ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
                            ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                            ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
                            ItemLedgerEntry.SETRANGE(Open, TRUE);
                            IF ItemLedgerEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    Encontrado := TRUE;
                                    //insertar en temporal
                                    //217
                                    IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
                                        g_MovProductoTemp.INIT;
                                        g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
                                        g_MovProductoTemp.INSERT;
                                    END;
                                    //+217
                                    //-217
                                    IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                        //+217
                                        ItemJnlLine2.RESET;
                                        ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                        ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                        ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                        ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                        ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                        ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                        //-VC
                                        ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                        ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                        //+VC
                                        ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                        ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
                                        IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                            NumLinea := NumLinea + 10000;
                                            NextConsumpJnlLineNo := NumLinea;
                                            ItemJnlLine2.INIT;
                                            ItemJnlLine2.COPY(ItemJnlLine);
                                            ItemJnlLine2."Line No." := NumLinea;
                                            ItemJnlLine2."Bin Code" := BinCode;
                                            ItemJnlLine2.INSERT;
                                        END ELSE
                                            NumLinea := ItemJnlLine2."Line No.";
                                        MovReserva.INIT;
                                        MovReserva."Entry No." := NumMov;
                                        MovReserva.Positive := FALSE;
                                        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                        MovReserva.VALIDATE("Source Type", 83);
                                        MovReserva.VALIDATE("Source Subtype", 5);
                                        MovReserva.VALIDATE("Source ID", ToTemplateName);
                                        MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                        MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                        MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                        MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                        MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                        //-323
                                        //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                        // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                        //ELSE
                                        // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
                                        IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                        ELSE
                                            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                        //+323
                                        MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
                                        //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                        //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                        MovReserva."Creation Date" := WORKDATE;
                                        MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                        MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                        MovReserva."Retest Date" := InfoLote."Retest Date";
                                        MovReserva."Entry Date" := InfoLote."Entry Date";
                                        MovReserva."No. of Units" := 1;
                                        MovReserva.Status := InfoLote.Status;
                                        MovReserva.INSERT;

                                        ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
                                        ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
                                        ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
                                        ItemJnlLine2."Location Code" := LocationCode;
                                        ItemJnlLine2."Bin Code" := BinCode;
                                        //-217
                                        //-323
                                        // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
                                        // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
                                        // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
                                        // g_MovProductoTemp.MODIFY;
                                        // Cantidad := 0;
                                        // END ELSE BEGIN
                                        // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
                                        // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
                                        // g_MovProductoTemp."Remaining Quantity" := 0;
                                        // g_MovProductoTemp.MODIFY;
                                        // END; 
                                        IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                            ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                            g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                            g_MovProductoTemp.MODIFY;
                                            Cantidad := 0;
                                        END ELSE BEGIN
                                            ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                            Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                            g_MovProductoTemp."Remaining Quantity" := 0;
                                            g_MovProductoTemp.MODIFY;
                                        END;
                                        //+323
                                        //+217
                                        ItemJnlLine2.MODIFY;
                                        NumMov += 1;
                                        //-217
                                    END;
                                //+217
                                UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
                            end;
                        END;
                    UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
                END;
                //-264

                IF Cantidad > 0 THEN BEGIN
                    TempInfoLote.RESET;
                    TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                    TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                    TempInfoLote.SETRANGE("Retest Date", 0D);
                    TempInfoLote.SETFILTER("Expiration Date", '>%1', 0D);
                    IF TempInfoLote.FINDFIRST THEN begin
                        REPEAT
                            decCdadDisp := 0;
                            InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
                            CLEAR(TStatus);
                            IF InfoLote.Status <> '' THEN
                                TStatus.GET(InfoLote.Status);
                            IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                                //tiene cantidad en el almacén?
                                ItemLedgerEntry.RESET;
                                ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
                                ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
                                ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
                                ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                                ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
                                ItemLedgerEntry.SETRANGE(Open, TRUE);
                                IF ItemLedgerEntry.FINDFIRST THEN BEGIN
                                    REPEAT
                                        Encontrado := TRUE;
                                        //insertar en temporal
                                        //217
                                        IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
                                            g_MovProductoTemp.INIT;
                                            g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
                                            g_MovProductoTemp.INSERT;
                                        END;
                                        //+217
                                        //-217
                                        IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                            //+217
                                            ItemJnlLine2.RESET;
                                            ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                            ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                            ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                            ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                            ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                            ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                            //-VC
                                            ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                            ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                            //+VC
                                            ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                            ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
                                            IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                                NumLinea := NumLinea + 10000;
                                                NextConsumpJnlLineNo := NumLinea;
                                                ItemJnlLine2.INIT;
                                                ItemJnlLine2.COPY(ItemJnlLine);
                                                ItemJnlLine2."Line No." := NumLinea;
                                                ItemJnlLine2."Bin Code" := BinCode;
                                                ItemJnlLine2.INSERT;
                                            END ELSE
                                                NumLinea := ItemJnlLine2."Line No.";
                                            MovReserva.INIT;
                                            MovReserva."Entry No." := NumMov;
                                            MovReserva.Positive := FALSE;
                                            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                            MovReserva.VALIDATE("Source Type", 83);
                                            MovReserva.VALIDATE("Source Subtype", 5);
                                            MovReserva.VALIDATE("Source ID", ToTemplateName);
                                            MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                            MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                            MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                            MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                            MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                            //-323
                                            //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                            // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                            //ELSE
                                            // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
                                            IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                            ELSE
                                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                            //+323
                                            MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
                                            //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                            //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                            MovReserva."Creation Date" := WORKDATE;
                                            MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                            MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                            MovReserva."Retest Date" := InfoLote."Retest Date";
                                            MovReserva."Entry Date" := InfoLote."Entry Date";
                                            MovReserva."No. of Units" := 1;
                                            MovReserva.Status := InfoLote.Status;
                                            MovReserva.INSERT;

                                            ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
                                            ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
                                            ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
                                            ItemJnlLine2."Location Code" := LocationCode;
                                            ItemJnlLine2."Bin Code" := BinCode;
                                            //-217
                                            //-323
                                            // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
                                            // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
                                            // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
                                            // g_MovProductoTemp.MODIFY;
                                            // Cantidad := 0;
                                            // END ELSE BEGIN
                                            // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
                                            // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
                                            // g_MovProductoTemp."Remaining Quantity" := 0;
                                            // g_MovProductoTemp.MODIFY;
                                            // END; 
                                            IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                                g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                                g_MovProductoTemp.MODIFY;
                                                Cantidad := 0;
                                            END ELSE BEGIN
                                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                                Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                                g_MovProductoTemp."Remaining Quantity" := 0;
                                                g_MovProductoTemp.MODIFY;
                                            END;
                                            //+323
                                            //+217
                                            ItemJnlLine2.MODIFY;
                                            NumMov += 1;
                                            //-217
                                        END;
                                    //+217
                                    UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
                                end;
                            END;
                        UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
                    end;
                END;

                IF Cantidad > 0 THEN BEGIN
                    TempInfoLote.RESET;
                    TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                    TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                    TempInfoLote.SETRANGE("Retest Date", 0D);
                    TempInfoLote.SETRANGE("Expiration Date", 0D);
                    TempInfoLote.SETFILTER("Entry Date", '>%1', 0D);
                    IF TempInfoLote.FINDFIRST THEN begin
                        REPEAT
                            decCdadDisp := 0;
                            InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
                            CLEAR(TStatus);
                            IF InfoLote.Status <> '' THEN
                                TStatus.GET(InfoLote.Status);
                            IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                                //tiene cantidad en el almacén?
                                ItemLedgerEntry.RESET;
                                ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
                                ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
                                ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
                                ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                                ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
                                ItemLedgerEntry.SETRANGE(Open, TRUE);
                                IF ItemLedgerEntry.FINDFIRST THEN BEGIN
                                    REPEAT
                                        Encontrado := TRUE;
                                        //insertar en temporal
                                        //217
                                        IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
                                            g_MovProductoTemp.INIT;
                                            g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
                                            g_MovProductoTemp.INSERT;
                                        END;
                                        //+217
                                        //-217
                                        IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                            //+217
                                            ItemJnlLine2.RESET;
                                            ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                            ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                            ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                            ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                            ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                            ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                            //-VC
                                            ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                            ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                            //+VC
                                            ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                            ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
                                            IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                                NumLinea := NumLinea + 10000;
                                                NextConsumpJnlLineNo := NumLinea;
                                                ItemJnlLine2.INIT;
                                                ItemJnlLine2.COPY(ItemJnlLine);
                                                ItemJnlLine2."Line No." := NumLinea;
                                                ItemJnlLine2."Bin Code" := BinCode;
                                                ItemJnlLine2.INSERT;
                                            END ELSE
                                                NumLinea := ItemJnlLine2."Line No.";
                                            MovReserva.INIT;
                                            MovReserva."Entry No." := NumMov;
                                            MovReserva.Positive := FALSE;
                                            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                            MovReserva.VALIDATE("Source Type", 83);
                                            MovReserva.VALIDATE("Source Subtype", 5);
                                            MovReserva.VALIDATE("Source ID", ToTemplateName);
                                            MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                            MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                            MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                            MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                            MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                            //-323
                                            //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                            // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                            //ELSE
                                            // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
                                            IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                            ELSE
                                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                            //+323
                                            MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
                                            //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                            //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                            MovReserva."Creation Date" := WORKDATE;
                                            MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                            MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                            MovReserva."Retest Date" := InfoLote."Retest Date";
                                            MovReserva."Entry Date" := InfoLote."Entry Date";
                                            MovReserva."No. of Units" := 1;
                                            MovReserva.Status := InfoLote.Status;
                                            MovReserva.INSERT;

                                            ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
                                            ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
                                            ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
                                            ItemJnlLine2."Location Code" := LocationCode;
                                            ItemJnlLine2."Bin Code" := BinCode;
                                            //-217
                                            //-323
                                            // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
                                            // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
                                            // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
                                            // g_MovProductoTemp.MODIFY;
                                            // Cantidad := 0;
                                            // END ELSE BEGIN
                                            // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
                                            // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
                                            // g_MovProductoTemp."Remaining Quantity" := 0;
                                            // g_MovProductoTemp.MODIFY;
                                            // END; 
                                            IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                                g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                                g_MovProductoTemp.MODIFY;
                                                Cantidad := 0;
                                            END ELSE BEGIN
                                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                                Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                                g_MovProductoTemp."Remaining Quantity" := 0;
                                                g_MovProductoTemp.MODIFY;
                                            END;
                                            //+323
                                            //+217
                                            ItemJnlLine2.MODIFY;
                                            NumMov += 1;
                                            //-217
                                        END;
                                    //+217
                                    UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
                                end;
                            END;
                        UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
                    END;
                end;
            END;
            //+264

            IF NOT Encontrado THEN
                ItemJnlLine.INSERT;
        END;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;

    local procedure CreateConsumpJnlLineMOEHS_LOTE_COMPLETADO(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        ReservEngineMgt: Codeunit 99000831;
        MovReservaComponente2: Record 337;
        LotNoInformation: Record 6505;
        TempInfoLote: record 50091 temporary;
        InfoLote: record "Lot No. Information";
        recInfoxAlmacen: record "InfoLoteAlmacen" temporary;
        ItemLedgerEntry: record "Item Ledger Entry";
        decCdadDisp: decimal;
    begin
        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        IF Location.GET(LocationCode) AND Location."Require Pick" AND Location."Require Shipment" THEN
            ProdOrderComponent.AdjustQtyToQtyPicked(QtyToPost);

        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := ToTemplateName;
        ItemJnlLine."Journal Batch Name" := ToBatchName;
        ItemJnlLine.SetUpNewLine(LastItemJnlLine);
        ItemJnlLine."Line No." := NextConsumpJnlLineNo;

        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProdOrderComponent."Prod. Order No.");
        ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Posting Date", PostingDate);
        ItemJnlLine.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProdOrderComponent."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
        ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
        ItemJnlLine.Description := ProdOrderComponent.Description;
        //-INC0000177
        ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        ItemJnlLine.VALIDATE("Location Code", LocationCode);
        IF BinCode <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        IF Item."Rounding Precision" > 0 THEN
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
        ELSE
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
        //-INC0000177
        //ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        //ItemJnlLine.VALIDATE("Location Code", LocationCode);
        //IF BinCode <> '' THEN
        //    ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        ItemJnlLine.VALIDATE("Order Line No.", ProdOrderComponent."Prod. Order Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", ProdOrderComponent."Line No.");
        ItemJnlLine.Position := ProdOrderComponent.Position;
        ItemJnlLine."Nº partida" := g_codPartida;
        ItemJnlLine.ItemVerification(Operation::INSERT, ItemJnlLine);
        // IF Item."Item Tracking Code" <> '' THEN BEGIN
        //     Cantidad := ItemJnlLine."Quantity (Base)";
        //     ItemJnlLine.Quantity := 0;

        //     ItemJnlLine3.RESET;
        //     ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
        //     ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        //     IF NOT ItemJnlLine3.FIND('+') THEN
        //         NumLinea := 10000
        //     ELSE
        //         NumLinea := ItemJnlLine3."Line No." + 10000;
        //     Encontrado := FALSE;
        //     //-264
        //     //Primero  mirar si hay alguna reserva
        //     MovReservaComponente.RESET;
        //     MovReservaComponente.SETRANGE("Reservation Status", MovReservaComponente."Reservation Status"::Reservation);
        //     MovReservaComponente.SETRANGE("Source Type", 5407);
        //     MovReservaComponente.SETRANGE("Source Subtype", 3);
        //     MovReservaComponente.SETRANGE("Source ID", ProdOrderComponent."Prod. Order No.");
        //     MovReservaComponente.SETRANGE("Source Batch Name", '');
        //     MovReservaComponente.SETRANGE("Source Prod. Order Line", ProdOrderComponent."Prod. Order Line No.");
        //     MovReservaComponente.SETRANGE("Source Ref. No.", ProdOrderComponent."Line No.");
        //     IF MovReservaComponente.FINDSET THEN BEGIN
        //         REPEAT
        //             Encontrado := TRUE;
        //             ItemJnlLine2.RESET;
        //             ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
        //             ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        //             ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
        //             ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
        //             ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
        //             ItemJnlLine2.SETRANGE("Bin Code", BinCode);
        //             ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
        //             ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
        //             ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
        //             ItemJnlLine2.SETRANGE("Num Lote", MovReservaComponente."Lot No.");
        //             IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
        //                 NumLinea := NumLinea + 10000;
        //                 NextConsumpJnlLineNo := NumLinea;
        //                 ItemJnlLine2.INIT;
        //                 ItemJnlLine2.COPY(ItemJnlLine);
        //                 ItemJnlLine2."Line No." := NumLinea;
        //                 ItemJnlLine2."Bin Code" := BinCode;
        //                 ItemJnlLine2.INSERT;
        //             END ELSE
        //                 NumLinea := ItemJnlLine2."Line No.";
        //             MovReserva.INIT;
        //             MovReserva."Entry No." := NumMov;
        //             MovReserva.Positive := FALSE;
        //             MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        //             MovReserva.VALIDATE("Source Type", 83);
        //             MovReserva.VALIDATE("Source Subtype", 5);
        //             MovReserva.VALIDATE("Source ID", ToTemplateName);
        //             MovReserva.VALIDATE("Source Batch Name", ToBatchName);
        //             MovReserva.VALIDATE("Source Ref. No.", NumLinea);
        //             MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        //             MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
        //             MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
        //             //-323
        //             //IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
        //             //  MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
        //             //ELSE
        //             //  MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
        //             IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
        //                 MovReserva.VALIDATE("Quantity (Base)", -(Cantidad))
        //             ELSE
        //                 MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
        //             //+323
        //             //buscar lote
        //             MovReservaComponente2.GET(MovReservaComponente."Entry No.", TRUE);
        //             MovReserva.VALIDATE("Lot No.", MovReservaComponente2."Lot No.");
        //             //MovReserva."Lot No. Trading Unit" := MovReservaComponente2."Lot No. Trading Unit";
        //             //MovReserva."Trading Unit No." := MovReservaComponente2."Trading Unit No.";
        //             MovReserva."Creation Date" := WORKDATE;
        //             MovReserva."Quarantine Date" := MovReservaComponente2."Quarantine Date";
        //             MovReserva."Expiration Date" := MovReservaComponente2."Expiration Date";
        //             MovReserva."Retest Date" := MovReservaComponente2."Retest Date";
        //             MovReserva."Entry Date" := MovReservaComponente2."Entry Date";
        //             MovReserva."No. of Units" := 1;
        //             MovReserva.Status := MovReservaComponente2.Status;
        //             MovReserva.INSERT;

        //             ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
        //             ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
        //             ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
        //             ItemJnlLine2."Location Code" := MovReserva."Location Code";
        //             ItemJnlLine2."Bin Code" := BinCode;
        //             //-217
        //             //-323
        //             // IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN BEGIN
        //             // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
        //             // Cantidad := 0;
        //             // END ELSE BEGIN
        //             // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ABS(MovReservaComponente."Quantity (Base)"));
        //             // Cantidad := Cantidad - ABS(MovReservaComponente."Quantity (Base)");
        //             // END;
        //             // //+217
        //             // ItemJnlLine2.MODIFY;
        //             // NumMov += 1; 
        //             // UNTIL (MovReservaComponente.NEXT=0) OR (Cantidad <= 0); 

        //             IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN BEGIN
        //                 ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (Cantidad / ItemJnlLine2."Qty. per Unit of Measure"));
        //                 Cantidad := 0;
        //             END ELSE BEGIN
        //                 ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure"));
        //                 Cantidad := Cantidad - (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure");
        //             END;
        //             //+217
        //             ItemJnlLine2.MODIFY;
        //             NumMov += 1;
        //         UNTIL (MovReservaComponente.NEXT = 0) OR (Cantidad <= 0);
        //         //+323
        //         //ELIMIANR RESERVAS
        //         IF MovReservaComponente.FINDFIRST THEN BEGIN
        //             REPEAT
        //                 IF MovReservaComponente."Disallow Cancellation" = FALSE THEN BEGIN
        //                     ReservEngineMgt.CancelReservation(MovReservaComponente);
        //                     COMMIT;
        //                 END;
        //             UNTIL MovReservaComponente.NEXT = 0;
        //         END;
        //     END;

        //     IF Cantidad > 0 THEN BEGIN
        //         //rellenar temporal info lote para ordenar por fechas
        //         InfoLote.RESET;
        //         InfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
        //         InfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
        //         InfoLote.SETRANGE(Status, '2');
        //         if InfoLote.FindFirst() then begin
        //             repeat
        //                 TempInfoLote.init;
        //                 TempInfoLote.TransferFields(InfoLote);
        //                 TempInfoLote.insert;
        //             until InfoLote.next = 0;
        //         end;


        //         TempInfoLote.RESET;
        //         TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
        //         TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
        //         TempInfoLote.SETFILTER("Retest Date", '>%1', 0D);
        //         IF TempInfoLote.FINDFIRST THEN begin
        //             REPEAT
        //                 decCdadDisp := 0;
        //                 InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
        //                 CLEAR(TStatus);
        //                 IF InfoLote.Status <> '' THEN
        //                     TStatus.GET(InfoLote.Status);
        //                 IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
        //                     //tiene cantidad en el almacén?
        //                     ItemLedgerEntry.RESET;
        //                     ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
        //                     ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
        //                     ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
        //                     ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
        //                     ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
        //                     ItemLedgerEntry.SETRANGE(Open, TRUE);
        //                     IF ItemLedgerEntry.FINDFIRST THEN BEGIN
        //                         REPEAT
        //                             Encontrado := TRUE;
        //                             //insertar en temporal
        //                             //217
        //                             IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
        //                                 g_MovProductoTemp.INIT;
        //                                 g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
        //                                 g_MovProductoTemp.INSERT;
        //                             END;
        //                             //+217
        //                             //-217
        //                             IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
        //                                 //+217
        //                                 ItemJnlLine2.RESET;
        //                                 ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
        //                                 ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        //                                 ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
        //                                 ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
        //                                 ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
        //                                 ItemJnlLine2.SETRANGE("Bin Code", BinCode);
        //                                 //-VC
        //                                 ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
        //                                 ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
        //                                 //+VC
        //                                 ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
        //                                 ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
        //                                 IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
        //                                     NumLinea := NumLinea + 10000;
        //                                     NextConsumpJnlLineNo := NumLinea;
        //                                     ItemJnlLine2.INIT;
        //                                     ItemJnlLine2.COPY(ItemJnlLine);
        //                                     ItemJnlLine2."Line No." := NumLinea;
        //                                     ItemJnlLine2."Bin Code" := BinCode;
        //                                     ItemJnlLine2.INSERT;
        //                                 END ELSE
        //                                     NumLinea := ItemJnlLine2."Line No.";
        //                                 MovReserva.INIT;
        //                                 MovReserva."Entry No." := NumMov;
        //                                 MovReserva.Positive := FALSE;
        //                                 MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        //                                 MovReserva.VALIDATE("Source Type", 83);
        //                                 MovReserva.VALIDATE("Source Subtype", 5);
        //                                 MovReserva.VALIDATE("Source ID", ToTemplateName);
        //                                 MovReserva.VALIDATE("Source Batch Name", ToBatchName);
        //                                 MovReserva.VALIDATE("Source Ref. No.", NumLinea);
        //                                 MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        //                                 MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
        //                                 MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
        //                                 //-323
        //                                 //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
        //                                 // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
        //                                 //ELSE
        //                                 // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
        //                                 IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
        //                                     MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
        //                                 ELSE
        //                                     MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
        //                                 //+323
        //                                 MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
        //                                 //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
        //                                 //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
        //                                 MovReserva."Creation Date" := WORKDATE;
        //                                 MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
        //                                 MovReserva."Expiration Date" := InfoLote."Expiration Date";
        //                                 MovReserva."Retest Date" := InfoLote."Retest Date";
        //                                 MovReserva."Entry Date" := InfoLote."Entry Date";
        //                                 MovReserva."No. of Units" := 1;
        //                                 MovReserva.Status := InfoLote.Status;
        //                                 MovReserva.INSERT;

        //                                 ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
        //                                 ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
        //                                 ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
        //                                 ItemJnlLine2."Location Code" := LocationCode;
        //                                 ItemJnlLine2."Bin Code" := BinCode;
        //                                 //-217
        //                                 //-323
        //                                 // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
        //                                 // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
        //                                 // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
        //                                 // g_MovProductoTemp.MODIFY;
        //                                 // Cantidad := 0;
        //                                 // END ELSE BEGIN
        //                                 // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
        //                                 // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
        //                                 // g_MovProductoTemp."Remaining Quantity" := 0;
        //                                 // g_MovProductoTemp.MODIFY;
        //                                 // END; 
        //                                 IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
        //                                     ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
        //                                     g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
        //                                     g_MovProductoTemp.MODIFY;
        //                                     Cantidad := 0;
        //                                 END ELSE BEGIN
        //                                     ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
        //                                     Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
        //                                     g_MovProductoTemp."Remaining Quantity" := 0;
        //                                     g_MovProductoTemp.MODIFY;
        //                                 END;
        //                                 //+323
        //                                 //+217
        //                                 ItemJnlLine2.MODIFY;
        //                                 NumMov += 1;
        //                                 //-217
        //                             END;
        //                         //+217
        //                         UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
        //                     end;
        //                 END;
        //             UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
        //         END;
        //         //-264

        //         IF Cantidad > 0 THEN BEGIN
        //             TempInfoLote.RESET;
        //             TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
        //             TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
        //             TempInfoLote.SETRANGE("Retest Date", 0D);
        //             TempInfoLote.SETFILTER("Expiration Date", '>%1', 0D);
        //             IF TempInfoLote.FINDFIRST THEN begin
        //                 REPEAT
        //                     decCdadDisp := 0;
        //                     InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
        //                     CLEAR(TStatus);
        //                     IF InfoLote.Status <> '' THEN
        //                         TStatus.GET(InfoLote.Status);
        //                     IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
        //                         //tiene cantidad en el almacén?
        //                         ItemLedgerEntry.RESET;
        //                         ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
        //                         ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
        //                         ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
        //                         ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
        //                         ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
        //                         ItemLedgerEntry.SETRANGE(Open, TRUE);
        //                         IF ItemLedgerEntry.FINDFIRST THEN BEGIN
        //                             REPEAT
        //                                 Encontrado := TRUE;
        //                                 //insertar en temporal
        //                                 //217
        //                                 IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
        //                                     g_MovProductoTemp.INIT;
        //                                     g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
        //                                     g_MovProductoTemp.INSERT;
        //                                 END;
        //                                 //+217
        //                                 //-217
        //                                 IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
        //                                     //+217
        //                                     ItemJnlLine2.RESET;
        //                                     ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
        //                                     ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        //                                     ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
        //                                     ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
        //                                     ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
        //                                     ItemJnlLine2.SETRANGE("Bin Code", BinCode);
        //                                     //-VC
        //                                     ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
        //                                     ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
        //                                     //+VC
        //                                     ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
        //                                     ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
        //                                     IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
        //                                         NumLinea := NumLinea + 10000;
        //                                         NextConsumpJnlLineNo := NumLinea;
        //                                         ItemJnlLine2.INIT;
        //                                         ItemJnlLine2.COPY(ItemJnlLine);
        //                                         ItemJnlLine2."Line No." := NumLinea;
        //                                         ItemJnlLine2."Bin Code" := BinCode;
        //                                         ItemJnlLine2.INSERT;
        //                                     END ELSE
        //                                         NumLinea := ItemJnlLine2."Line No.";
        //                                     MovReserva.INIT;
        //                                     MovReserva."Entry No." := NumMov;
        //                                     MovReserva.Positive := FALSE;
        //                                     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        //                                     MovReserva.VALIDATE("Source Type", 83);
        //                                     MovReserva.VALIDATE("Source Subtype", 5);
        //                                     MovReserva.VALIDATE("Source ID", ToTemplateName);
        //                                     MovReserva.VALIDATE("Source Batch Name", ToBatchName);
        //                                     MovReserva.VALIDATE("Source Ref. No.", NumLinea);
        //                                     MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        //                                     MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
        //                                     MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
        //                                     //-323
        //                                     //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
        //                                     // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
        //                                     //ELSE
        //                                     // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
        //                                     IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
        //                                         MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
        //                                     ELSE
        //                                         MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
        //                                     //+323
        //                                     MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
        //                                     //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
        //                                     //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
        //                                     MovReserva."Creation Date" := WORKDATE;
        //                                     MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
        //                                     MovReserva."Expiration Date" := InfoLote."Expiration Date";
        //                                     MovReserva."Retest Date" := InfoLote."Retest Date";
        //                                     MovReserva."Entry Date" := InfoLote."Entry Date";
        //                                     MovReserva."No. of Units" := 1;
        //                                     MovReserva.Status := InfoLote.Status;
        //                                     MovReserva.INSERT;

        //                                     ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
        //                                     ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
        //                                     ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
        //                                     ItemJnlLine2."Location Code" := LocationCode;
        //                                     ItemJnlLine2."Bin Code" := BinCode;
        //                                     //-217
        //                                     //-323
        //                                     // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
        //                                     // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
        //                                     // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
        //                                     // g_MovProductoTemp.MODIFY;
        //                                     // Cantidad := 0;
        //                                     // END ELSE BEGIN
        //                                     // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
        //                                     // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
        //                                     // g_MovProductoTemp."Remaining Quantity" := 0;
        //                                     // g_MovProductoTemp.MODIFY;
        //                                     // END; 
        //                                     IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
        //                                         ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp.MODIFY;
        //                                         Cantidad := 0;
        //                                     END ELSE BEGIN
        //                                         ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
        //                                         Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp."Remaining Quantity" := 0;
        //                                         g_MovProductoTemp.MODIFY;
        //                                     END;
        //                                     //+323
        //                                     //+217
        //                                     ItemJnlLine2.MODIFY;
        //                                     NumMov += 1;
        //                                     //-217
        //                                 END;
        //                             //+217
        //                             UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
        //                         end;
        //                     END;
        //                 UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
        //             end;
        //         END;

        //         IF Cantidad > 0 THEN BEGIN
        //             TempInfoLote.RESET;
        //             TempInfoLote.SETRANGE("Item No.", ProdOrderComponent."Item No.");
        //             TempInfoLote.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
        //             TempInfoLote.SETRANGE("Retest Date", 0D);
        //             TempInfoLote.SETRANGE("Expiration Date", 0D);
        //             TempInfoLote.SETFILTER("Entry Date", '>%1', 0D);
        //             IF TempInfoLote.FINDFIRST THEN begin
        //                 REPEAT
        //                     decCdadDisp := 0;
        //                     InfoLote.get(TempInfoLote."Item No.", TempInfoLote."Variant Code", TempInfoLote."Lot No.");
        //                     CLEAR(TStatus);
        //                     IF InfoLote.Status <> '' THEN
        //                         TStatus.GET(InfoLote.Status);
        //                     IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
        //                         //tiene cantidad en el almacén?
        //                         ItemLedgerEntry.RESET;
        //                         ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
        //                         ItemLedgerEntry.SETRANGE("Item No.", TempInfoLote."Item No.");
        //                         ItemLedgerEntry.SETRANGE("Variant Code", TempInfoLote."Variant Code");
        //                         ItemLedgerEntry.SETRANGE("Lot No.", TempInfoLote."Lot No.");
        //                         ItemLedgerEntry.SETRANGE("Location Code", LocationCode);
        //                         ItemLedgerEntry.SETRANGE(Open, TRUE);
        //                         IF ItemLedgerEntry.FINDFIRST THEN BEGIN
        //                             REPEAT
        //                                 Encontrado := TRUE;
        //                                 //insertar en temporal
        //                                 //217
        //                                 IF NOT g_MovProductoTemp.GET(ItemLedgerEntry."Entry No.") THEN BEGIN
        //                                     g_MovProductoTemp.INIT;
        //                                     g_MovProductoTemp.TRANSFERFIELDS(ItemLedgerEntry);
        //                                     g_MovProductoTemp.INSERT;
        //                                 END;
        //                                 //+217
        //                                 //-217
        //                                 IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
        //                                     //+217
        //                                     ItemJnlLine2.RESET;
        //                                     ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
        //                                     ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        //                                     ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
        //                                     ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
        //                                     ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
        //                                     ItemJnlLine2.SETRANGE("Bin Code", BinCode);
        //                                     //-VC
        //                                     ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
        //                                     ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
        //                                     //+VC
        //                                     ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
        //                                     ItemJnlLine2.SETRANGE("Num Lote", InfoLote."Lot No.");
        //                                     IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
        //                                         NumLinea := NumLinea + 10000;
        //                                         NextConsumpJnlLineNo := NumLinea;
        //                                         ItemJnlLine2.INIT;
        //                                         ItemJnlLine2.COPY(ItemJnlLine);
        //                                         ItemJnlLine2."Line No." := NumLinea;
        //                                         ItemJnlLine2."Bin Code" := BinCode;
        //                                         ItemJnlLine2.INSERT;
        //                                     END ELSE
        //                                         NumLinea := ItemJnlLine2."Line No.";
        //                                     MovReserva.INIT;
        //                                     MovReserva."Entry No." := NumMov;
        //                                     MovReserva.Positive := FALSE;
        //                                     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        //                                     MovReserva.VALIDATE("Source Type", 83);
        //                                     MovReserva.VALIDATE("Source Subtype", 5);
        //                                     MovReserva.VALIDATE("Source ID", ToTemplateName);
        //                                     MovReserva.VALIDATE("Source Batch Name", ToBatchName);
        //                                     MovReserva.VALIDATE("Source Ref. No.", NumLinea);
        //                                     MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        //                                     MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
        //                                     MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
        //                                     //-323
        //                                     //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
        //                                     // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
        //                                     //ELSE
        //                                     // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
        //                                     IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
        //                                         MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
        //                                     ELSE
        //                                         MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
        //                                     //+323
        //                                     MovReserva.VALIDATE("Lot No.", InfoLote."Lot No.");
        //                                     //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
        //                                     //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
        //                                     MovReserva."Creation Date" := WORKDATE;
        //                                     MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
        //                                     MovReserva."Expiration Date" := InfoLote."Expiration Date";
        //                                     MovReserva."Retest Date" := InfoLote."Retest Date";
        //                                     MovReserva."Entry Date" := InfoLote."Entry Date";
        //                                     MovReserva."No. of Units" := 1;
        //                                     MovReserva.Status := InfoLote.Status;
        //                                     MovReserva.INSERT;

        //                                     ItemJnlLine2."Num Lote" := InfoLote."Lot No.";
        //                                     ItemJnlLine2."Expiration Date" := InfoLote."Expiration Date";
        //                                     ItemJnlLine2."Retest Date" := InfoLote."Retest Date";
        //                                     ItemJnlLine2."Location Code" := LocationCode;
        //                                     ItemJnlLine2."Bin Code" := BinCode;
        //                                     //-217
        //                                     //-323
        //                                     // IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN BEGIN
        //                                     // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad);
        //                                     // g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - Cantidad;
        //                                     // g_MovProductoTemp.MODIFY;
        //                                     // Cantidad := 0;
        //                                     // END ELSE BEGIN
        //                                     // ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + g_MovProductoTemp."Remaining Quantity");
        //                                     // Cantidad := Cantidad - g_MovProductoTemp."Remaining Quantity";
        //                                     // g_MovProductoTemp."Remaining Quantity" := 0;
        //                                     // g_MovProductoTemp.MODIFY;
        //                                     // END; 
        //                                     IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
        //                                         ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp.MODIFY;
        //                                         Cantidad := 0;
        //                                     END ELSE BEGIN
        //                                         ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
        //                                         Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
        //                                         g_MovProductoTemp."Remaining Quantity" := 0;
        //                                         g_MovProductoTemp.MODIFY;
        //                                     END;
        //                                     //+323
        //                                     //+217
        //                                     ItemJnlLine2.MODIFY;
        //                                     NumMov += 1;
        //                                     //-217
        //                                 END;
        //                             //+217
        //                             UNTIL (ItemLedgerEntry.NEXT = 0) OR (Cantidad <= 0);
        //                         end;
        //                     END;
        //                 UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);
        //             END;
        //         end;
        //     END;
        //     //+264

        //     IF NOT Encontrado THEN
        //         ItemJnlLine.INSERT;
        // END;
        ItemJnlLine.INSERT;
        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;

    local procedure CreateConsumpJnlLineMOEHS2(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        ReservEngineMgt: Codeunit 99000831;
        MovReservaComponente2: Record 337;
        LotNoInformation: Record 6505;
        TempInfoLote: record 50091 temporary;
        InfoLote: record "Lot No. Information";
        recInfoxAlmacen: record "InfoLoteAlmacen" temporary;
        ItemLedgerEntry: record "Item Ledger Entry";
        decCdadDisp: decimal;
    begin

        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        IF Location.GET(LocationCode) AND Location."Require Pick" AND Location."Require Shipment" THEN
            ProdOrderComponent.AdjustQtyToQtyPicked(QtyToPost);

        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := ToTemplateName;//
        ItemJnlLine."Journal Batch Name" := ToBatchName;
        ItemJnlLine.SetUpNewLine(LastItemJnlLine);
        ItemJnlLine."Line No." := NextConsumpJnlLineNo;

        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProdOrderComponent."Prod. Order No.");
        ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Posting Date", PostingDate);
        ItemJnlLine.Validate("Usuario RFID", g_codUsuario);
        ItemJnlLine.VALIDATE("Item No.", ProdOrderComponent."Item No.");
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProdOrderComponent."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
        ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
        ItemJnlLine.Description := ProdOrderComponent.Description;
        //-INC0000177
        ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        ItemJnlLine.VALIDATE("Location Code", LocationCode);
        IF BinCode <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        IF Item."Rounding Precision" > 0 THEN
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
        ELSE
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
        //-INC0000177
        //ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
        //ItemJnlLine.VALIDATE("Location Code", LocationCode);
        //IF BinCode <> '' THEN
        //    ItemJnlLine.VALIDATE("Bin Code", BinCode);
        //+INC0000177
        ItemJnlLine.VALIDATE("Order Line No.", ProdOrderComponent."Prod. Order Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", ProdOrderComponent."Line No.");
        ItemJnlLine.Position := ProdOrderComponent.Position;
        ItemJnlLine."Nº partida" := g_codPartida;
        //ItemJnlLine.INSERT;
        // >> #RAW16.00:T100
        ItemJnlLine.ItemVerification(Operation::INSERT, ItemJnlLine);
        // << #RAW16.00:T100

        IF Item."Item Tracking Code" <> '' THEN BEGIN
            //-323
            //Cantidad := QtyToPost;
            Cantidad := ItemJnlLine."Quantity (Base)";
            //+323
            ItemJnlLine.Quantity := 0;

            ItemJnlLine3.RESET;
            ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
            ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
            IF NOT ItemJnlLine3.FIND('+') THEN
                NumLinea := 10000
            ELSE
                NumLinea := ItemJnlLine3."Line No." + 10000;
            Encontrado := FALSE;
            //-264
            //Primero  mirar si hay alguna reserva
            MovReservaComponente.RESET;
            MovReservaComponente.SETRANGE("Reservation Status", MovReservaComponente."Reservation Status"::Reservation);
            MovReservaComponente.SETRANGE("Source Type", 5407);
            MovReservaComponente.SETRANGE("Source Subtype", 3);
            MovReservaComponente.SETRANGE("Source ID", ProdOrderComponent."Prod. Order No.");
            MovReservaComponente.SETRANGE("Source Batch Name", '');
            MovReservaComponente.SETRANGE("Source Prod. Order Line", ProdOrderComponent."Prod. Order Line No.");
            MovReservaComponente.SETRANGE("Source Ref. No.", ProdOrderComponent."Line No.");
            IF MovReservaComponente.FINDSET THEN BEGIN
                REPEAT
                    Encontrado := TRUE;
                    ItemJnlLine2.RESET;
                    ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                    ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                    ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                    ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                    ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                    ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                    ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                    ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                    ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                    ItemJnlLine2.SETRANGE("Num Lote", MovReservaComponente."Lot No.");
                    IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                        NumLinea := NumLinea + 10000;
                        NextConsumpJnlLineNo := NumLinea;
                        ItemJnlLine2.INIT;
                        ItemJnlLine2.COPY(ItemJnlLine);
                        ItemJnlLine2."Line No." := NumLinea;
                        ItemJnlLine2."Bin Code" := BinCode;
                        ItemJnlLine2.INSERT;
                    END ELSE
                        NumLinea := ItemJnlLine2."Line No.";
                    MovReserva.INIT;
                    MovReserva."Entry No." := NumMov;
                    MovReserva.Positive := FALSE;
                    MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                    MovReserva.VALIDATE("Source Type", 83);
                    MovReserva.VALIDATE("Source Subtype", 5);
                    MovReserva.VALIDATE("Source ID", ToTemplateName);
                    MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                    MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                    MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                    MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                    MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                    //-323
                    //IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
                    //  MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                    //ELSE
                    //  MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
                    IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN
                        MovReserva.VALIDATE("Quantity (Base)", -(Cantidad))
                    ELSE
                        MovReserva.VALIDATE("Quantity (Base)", MovReservaComponente."Quantity (Base)");
                    //+323
                    //buscar lote
                    MovReservaComponente2.GET(MovReservaComponente."Entry No.", TRUE);
                    MovReserva.VALIDATE("Lot No.", MovReservaComponente2."Lot No.");
                    //MovReserva."Lot No. Trading Unit" := MovReservaComponente2."Lot No. Trading Unit";
                    //MovReserva."Trading Unit No." := MovReservaComponente2."Trading Unit No.";
                    MovReserva."Creation Date" := WORKDATE;
                    MovReserva."Quarantine Date" := MovReservaComponente2."Quarantine Date";
                    MovReserva."Expiration Date" := MovReservaComponente2."Expiration Date";
                    MovReserva."Retest Date" := MovReservaComponente2."Retest Date";
                    MovReserva."Entry Date" := MovReservaComponente2."Entry Date";
                    MovReserva."No. of Units" := 1;
                    MovReserva.Status := MovReservaComponente2.Status;
                    MovReserva.INSERT;

                    ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                    ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                    ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                    ItemJnlLine2."Location Code" := MovReserva."Location Code";
                    ItemJnlLine2."Bin Code" := BinCode;
                    //-217
                    //-323

                    IF ABS(MovReservaComponente."Quantity (Base)") > Cantidad THEN BEGIN
                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (Cantidad / ItemJnlLine2."Qty. per Unit of Measure"));
                        Cantidad := 0;
                    END ELSE BEGIN
                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure"));
                        Cantidad := Cantidad - (ABS(MovReservaComponente."Quantity (Base)") / ItemJnlLine2."Qty. per Unit of Measure");
                    END;
                    //+217
                    ItemJnlLine2.MODIFY;
                    NumMov += 1;
                UNTIL (MovReservaComponente.NEXT = 0) OR (Cantidad <= 0);
                //+323
                //ELIMIANR RESERVAS
                IF MovReservaComponente.FINDFIRST THEN BEGIN
                    REPEAT
                        IF MovReservaComponente."Disallow Cancellation" = FALSE THEN BEGIN
                            ReservEngineMgt.CancelReservation(MovReservaComponente);
                            COMMIT;
                        END;
                    UNTIL MovReservaComponente.NEXT = 0;
                END;
            END;

            IF Cantidad > 0 THEN BEGIN
                //+264
                MovsProductos.RESET;
                //-271
                //MovsProductos.SETCURRENTKEY("Item No.","Variant Code",Open,Positive,"Location Code","Expiration Date","Retest Date","Entry Date","Lot No.");
                MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Retest Date", "Expiration Date", "Entry Date", "Lot No.");
                MovsProductos.ASCENDING(TRUE);
                //+271
                MovsProductos.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                MovsProductos.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                MovsProductos.SETRANGE(Open, TRUE);
                MovsProductos.SETRANGE(Positive, TRUE);
                MovsProductos.SETRANGE("Location Code", LocationCode);
                MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                //-271
                //MovsProductos.SETFILTER("Expiration Date",'>%1',0D);
                MovsProductos.SETFILTER("Retest Date", '>%1', 0D);
                //+271
                //-267
                //IF g_codPartida <> '' THEN
                //MovsProductos.SETRANGE(Status,'2');
                //+267
                IF MovsProductos.FINDFIRST THEN BEGIN
                    REPEAT
                        CLEAR(TStatus);
                        //IF MovsProductos.Status <> '' THEN
                        //    TStatus.GET(MovsProductos.Status);
                        LotNoInformation.GET(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.");
                        IF TStatus.GET(LotNoInformation.Status) AND (TStatus."Status Type" = TStatus."Status Type"::Released) AND (LotNoInformation.Status = '2') THEN BEGIN
                            //-271
                            //IF ComprobarFecha(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.",MovsProductos.Status) THEN BEGIN
                            //+271
                            Encontrado := TRUE;
                            //insertar en temporal
                            //217
                            IF NOT g_MovProductoTemp.GET(MovsProductos."Entry No.") THEN BEGIN
                                g_MovProductoTemp.INIT;
                                g_MovProductoTemp.TRANSFERFIELDS(MovsProductos);
                                g_MovProductoTemp.INSERT;
                            END;
                            //+217
                            //-217
                            IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                //+217
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                //-VC
                                ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                //+VC
                                ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                ItemJnlLine2.SETRANGE("Num Lote", MovsProductos."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END ELSE
                                    NumLinea := ItemJnlLine2."Line No.";
                                MovReserva.INIT;
                                MovReserva."Entry No." := NumMov;
                                MovReserva.Positive := FALSE;
                                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                MovReserva.VALIDATE("Source Type", 83);
                                MovReserva.VALIDATE("Source Subtype", 5);
                                MovReserva.VALIDATE("Source ID", ToTemplateName);
                                MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                //-323
                                //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                //ELSE
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001))); 
                                IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                //+323
                                MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := LotNoInformation."Quarantine Date";
                                MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
                                MovReserva."Retest Date" := LotNoInformation."Retest Date";
                                MovReserva."Entry Date" := LotNoInformation."Entry Date";
                                MovReserva."No. of Units" := 1;
                                MovReserva.Status := LotNoInformation.Status;
                                MovReserva.INSERT;

                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                ItemJnlLine2."Bin Code" := BinCode;
                                //-217
                                //-323

                                IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp.MODIFY;
                                    Cantidad := 0;
                                END ELSE BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                    Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := 0;
                                    g_MovProductoTemp.MODIFY;
                                END;
                                //+323
                                //+217
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                //-217
                            END;
                            //+217
                        END;
                    UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                END;
                //-264
            END;
            //+264 


            IF Cantidad > 0 THEN BEGIN
                //+264
                MovsProductos.RESET;
                //-271
                //MovsProductos.SETCURRENTKEY("Item No.","Variant Code",Open,Positive,"Location Code","Expiration Date","Retest Date","Entry Date","Lot No.");
                MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Retest Date", "Expiration Date", "Entry Date", "Lot No.");
                MovsProductos.ASCENDING(TRUE);
                //+271
                MovsProductos.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                MovsProductos.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                MovsProductos.SETRANGE(Open, TRUE);
                MovsProductos.SETRANGE(Positive, TRUE);
                MovsProductos.SETRANGE("Location Code", LocationCode);
                MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                //-271
                //MovsProductos.SETFILTER("Expiration Date",'>%1',0D);
                MovsProductos.SETRANGE("Retest Date", 0D);
                MovsProductos.SETFILTER("Expiration Date", '>%1', 0D);
                //+271
                //-267
                //IF g_codPartida <> '' THEN
                //MovsProductos.SETRANGE(Status,'DISPONIBLE');
                //+267
                IF MovsProductos.FINDFIRST THEN BEGIN
                    REPEAT
                        CLEAR(TStatus);
                        //IF MovsProductos.Status <> '' THEN
                        //    TStatus.GET(MovsProductos.Status);
                        //IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                        LotNoInformation.GET(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.");
                        IF TStatus.GET(LotNoInformation.Status) AND (TStatus."Status Type" = TStatus."Status Type"::Released) AND (LotNoInformation.Status = '2') THEN BEGIN
                            //-271
                            //IF ComprobarFecha(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.",MovsProductos.Status) THEN BEGIN
                            //+271
                            Encontrado := TRUE;
                            //insertar en temporal
                            //217
                            IF NOT g_MovProductoTemp.GET(MovsProductos."Entry No.") THEN BEGIN
                                g_MovProductoTemp.INIT;
                                g_MovProductoTemp.TRANSFERFIELDS(MovsProductos);
                                g_MovProductoTemp.INSERT;
                            END;
                            //+217
                            //-217
                            IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                //+217
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                //-VC
                                ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                //+VC
                                ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                ItemJnlLine2.SETRANGE("Num Lote", MovsProductos."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END ELSE
                                    NumLinea := ItemJnlLine2."Line No.";
                                MovReserva.INIT;
                                MovReserva."Entry No." := NumMov;
                                MovReserva.Positive := FALSE;
                                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                MovReserva.VALIDATE("Source Type", 83);
                                MovReserva.VALIDATE("Source Subtype", 5);
                                MovReserva.VALIDATE("Source ID", ToTemplateName);
                                MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                //-323
                                //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                //ELSE
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001)));
                                IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                //+323
                                MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := LotNoInformation."Quarantine Date";
                                MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
                                MovReserva."Retest Date" := LotNoInformation."Retest Date";
                                MovReserva."Entry Date" := LotNoInformation."Entry Date";
                                MovReserva."No. of Units" := 1;
                                MovReserva.Status := LotNoInformation.Status;
                                MovReserva.INSERT;

                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                ItemJnlLine2."Bin Code" := BinCode;
                                //-217
                                //-323

                                IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp.MODIFY;
                                    Cantidad := 0;
                                END ELSE BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                    Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := 0;
                                    g_MovProductoTemp.MODIFY;
                                END;
                                //+323
                                //+217
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                //-217
                            END;
                            //+217
                        END;
                    UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                END;
                //-264
            END;
            //+264  

            IF Cantidad > 0 THEN BEGIN
                //+264
                MovsProductos.RESET;
                //-271
                //MovsProductos.SETCURRENTKEY("Item No.","Variant Code",Open,Positive,"Location Code","Expiration Date","Retest Date","Entry Date","Lot No.");
                MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Retest Date", "Expiration Date", "Entry Date", "Lot No.");
                MovsProductos.ASCENDING(TRUE);
                //+271
                MovsProductos.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                MovsProductos.SETRANGE("Variant Code", ProdOrderComponent."Variant Code");
                MovsProductos.SETRANGE(Open, TRUE);
                MovsProductos.SETRANGE(Positive, TRUE);
                MovsProductos.SETRANGE("Location Code", LocationCode);
                MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                //-271
                //MovsProductos.SETFILTER("Expiration Date",'>%1',0D);
                MovsProductos.SETRANGE("Retest Date", 0D);
                MovsProductos.SETRANGE("Expiration Date", 0D);
                MovsProductos.SETFILTER("Entry Date", '>%1', 0D);
                //+271
                //-267
                //IF g_codPartida <> '' THEN
                //MovsProductos.SETRANGE(Status,'DISPONIBLE');
                //+267
                IF MovsProductos.FINDFIRST THEN BEGIN
                    REPEAT
                        CLEAR(TStatus);
                        //IF MovsProductos.Status <> '' THEN
                        //    TStatus.GET(MovsProductos.Status);
                        //IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                        LotNoInformation.GET(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.");
                        IF TStatus.GET(LotNoInformation.Status) AND (TStatus."Status Type" = TStatus."Status Type"::Released) AND (LotNoInformation.Status = '2') THEN BEGIN
                            //-271
                            //IF ComprobarFecha(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", MovsProductos."Lot No.",MovsProductos.Status) THEN BEGIN
                            //+271
                            Encontrado := TRUE;
                            //insertar en temporal
                            //217
                            IF NOT g_MovProductoTemp.GET(MovsProductos."Entry No.") THEN BEGIN
                                g_MovProductoTemp.INIT;
                                g_MovProductoTemp.TRANSFERFIELDS(MovsProductos);
                                g_MovProductoTemp.INSERT;
                            END;
                            //+217
                            //-217
                            IF g_MovProductoTemp."Remaining Quantity" > 0 THEN BEGIN
                                //+217
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                //-VC
                                ItemJnlLine2.SETRANGE("Prod. Order Comp. Line No.", ItemJnlLine."Prod. Order Comp. Line No.");
                                ItemJnlLine2.SETRANGE(Position, ItemJnlLine.Position);
                                //+VC
                                ItemJnlLine2.SETRANGE("Prod. Order No.", ItemJnlLine."Prod. Order No.");
                                ItemJnlLine2.SETRANGE("Num Lote", MovsProductos."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END ELSE
                                    NumLinea := ItemJnlLine2."Line No.";
                                MovReserva.INIT;
                                MovReserva."Entry No." := NumMov;
                                MovReserva.Positive := FALSE;
                                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                                MovReserva.VALIDATE("Source Type", 83);
                                MovReserva.VALIDATE("Source Subtype", 5);
                                MovReserva.VALIDATE("Source ID", ToTemplateName);
                                MovReserva.VALIDATE("Source Batch Name", ToBatchName);
                                MovReserva.VALIDATE("Source Ref. No.", NumLinea);
                                MovReserva.VALIDATE("Item No.", ProdOrderComponent."Item No.");
                                MovReserva.VALIDATE("Variant Code", ProdOrderComponent."Variant Code");
                                MovReserva.VALIDATE("Location Code", ProdOrderComponent."Location Code");
                                //-323
                                //IF g_MovProductoTemp."Remaining Quantity" > Cantidad THEN
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure",0.00001)))
                                //ELSE
                                // MovReserva.VALIDATE("Quantity (Base)", - (ROUND(g_MovProductoTemp."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure",0.00001)));
                                IF ((g_MovProductoTemp."Remaining Quantity") * (g_MovProductoTemp."Qty. per Unit of Measure")) > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad, 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure", 0.00001)));
                                //+323
                                MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := LotNoInformation."Quarantine Date";
                                MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
                                MovReserva."Retest Date" := LotNoInformation."Retest Date";
                                MovReserva."Entry Date" := LotNoInformation."Entry Date";
                                MovReserva."No. of Units" := 1;
                                MovReserva.Status := LotNoInformation.Status;
                                MovReserva.INSERT;

                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                ItemJnlLine2."Bin Code" := BinCode;
                                //-217
                                //-323               
                                IF ((g_MovProductoTemp."Remaining Quantity") * g_MovProductoTemp."Qty. per Unit of Measure") > Cantidad THEN BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad / ItemJnlLine2."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := g_MovProductoTemp."Remaining Quantity" - (Cantidad / g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp.MODIFY;
                                    Cantidad := 0;
                                END ELSE BEGIN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + ((g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure") / ItemJnlLine2."Qty. per Unit of Measure"));
                                    Cantidad := Cantidad - (g_MovProductoTemp."Remaining Quantity" * g_MovProductoTemp."Qty. per Unit of Measure");
                                    g_MovProductoTemp."Remaining Quantity" := 0;
                                    g_MovProductoTemp.MODIFY;
                                END;

                                //+323

                                //+217
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                //-217
                            END;
                            //+217
                        END;
                    UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                END;
                //-264
            END;
            //+264  

            IF NOT Encontrado THEN
                ItemJnlLine.INSERT;
        END;


        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;

    procedure SetComponentePartida(codComponente: Code[20]; codPartida: Code[20]; codVariante: Code[20])
    begin
        g_codComponente := codComponente;
        g_codPartida := codPartida;
        g_codVariante := codVariante;
    end;

    procedure SetCompletado(blnComletado: Boolean)
    begin
        g_blnCompletado := blnComletado;

    end;
}

