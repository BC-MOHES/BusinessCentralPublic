report 50058 "Registrar consumos pesadas"
{
    // 058 VCC 21.03.19
    // 273 22.03.21 VCC: Corrección consumos,traspasar campos Unidad consumo Nº lote en mov. producto.
    // 312 23.08.21 VCC: Identificar las líneas de diario creadas por tablets.

    Caption = 'Calc. Consumption pesadas';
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

        ProductionOrder.GET(ProductionOrder.Status::Released, VarProdOrderNo);
        Window.UPDATE(1, ProductionOrder."No.");

        Pesadas.Reset;
        Pesadas.SETRANGE("Nº OP", ProductionOrder."No.");
        intEnvases := Pesadas.COUNT;
        IF Pesadas.findfirst then begin
            REPEAT
                TaraDrum.GET(Pesadas."Nº Tambor");
                IF TaraDrum."Bag batch" <> '' then begin
                    LotInfoBolsa1.reset;
                    LotInfoBolsa1.setrange("Lot No.", TaraDrum."Bag batch");
                    //-INTERNA012
                    //LotInfoBolsa1.FINDFIRST;
                    IF LotInfoBolsa1.FINDFIRST THEN BEGIN
                        //+INTERNA012
                        if NOT TempItemLot.GET(LotInfoBolsa1."Item No.", '', TaraDrum."Bag batch") THEN BEGIN
                            TempItemLot.INIT;
                            TempItemLot."Item No." := LotInfoBolsa1."Item No.";
                            TempItemLot."Lot No." := TaraDrum."Bag batch";
                            TempItemLot.Quantity := 1;
                            TempItemLot.INSERT;
                        END ELSE BEGIN
                            TempItemLot.Quantity += 1;
                            TempItemLot.MODIFY;
                        END;
                    END;
                END;

                IF TaraDrum."Bag batch 2" <> '' then begin
                    LotInfoBolsa2.reset;
                    LotInfoBolsa2.setrange("Lot No.", TaraDrum."Bag batch 2");
                    //-INTERNA012
                    //LotInfoBolsa2.FINDFIRST;
                    IF LotInfoBolsa2.FINDFIRST THEN BEGIN
                        //+INTERNA012
                        if NOT TempItemLot.GET(LotInfoBolsa2."Item No.", '', TaraDrum."Bag batch 2") THEN BEGIN
                            TempItemLot.INIT;
                            TempItemLot."Item No." := LotInfoBolsa2."Item No.";
                            TempItemLot."Lot No." := TaraDrum."Bag batch 2";
                            TempItemLot.Quantity := 1;
                            TempItemLot.INSERT;
                        END ELSE BEGIN
                            TempItemLot.Quantity += 1;
                            TempItemLot.MODIFY;
                        END;
                    END;
                END;
            UNTIL Pesadas.next = 0;
        end;


        ProdOrderComponent.RESET;
        ProdOrderComponent.SETRANGE(Status, ProductionOrder.Status);
        ProdOrderComponent.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        ProdOrderComponent.SETFILTER("Item No.", '<>%1', codProductoPrincipal);
        IF ProdOrderComponent.FINDFIRST THEN BEGIN
            REPEAT
                Window.UPDATE(2, ProdOrderComponent."Item No.");
                TempItemLot.RESET;
                TempItemLot.SETRANGE("Item No.", ProdOrderComponent."Item No.");
                IF TempItemLot.FINDFIRST THEN BEGIN
                    REPEAT
                        CLEAR(ItemJnlLine);
                        NeededQty := 0;
                        NeededQty := TempItemLot.Quantity;
                        if NeededQty <> 0 then begin
                            CreateConsumpJnlLineMOEHS(ProdOrderComponent."Location Code", '', NeededQty, TempItemLot."Lot No.");
                            LastItemJnlLine := ItemJnlLine;
                        END;
                    UNTIL TempItemLot.NEXT = 0;
                END ELSE BEGIN
                    NeededQty := intEnvases;
                    if NeededQty <> 0 then begin
                        //-INC0000180
                        //CreateConsumpJnlLineMOEHS(ProdOrderComponent."Location Code", '', NeededQty, TempItemLot."Lot No.");
                        CreateConsumpJnlLineMOEHS(ProdOrderComponent."Location Code", '', NeededQty, '');
                        //+INC0000180
                        LastItemJnlLine := ItemJnlLine;
                    END;
                END;
            until ProdOrderComponent.NEXT = 0;
        END;



    end;

    var
        Text000: Label 'Calculating consumption...\\';
        Text001: Label 'Prod. Order No.   #1##########\';
        Text002: Label 'Item No.          #2##########\';
        Text003: Label 'Quantity          #3##########';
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
        ProductionOrder: Record 5405;
        Pesadas: record "Registro pesadas producción";
        TaraDrum: record "Tara Drum";
        LotInfoBolsa1: record "Lot No. Information";
        LotInfoBolsa2: record "Lot No. Information";
        blnEncontradoEnPesadas: boolean;
        TempItemLot: record "Lot No. Information" temporary;
        ProdOrderComponent: record "Prod. Order Component";
        codProductoPrincipal: code[20];
        intEnvases: integer;

    procedure SetTemplateAndBatchNameComsuption(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderLineNo: Integer; ProdOrderNo: Code[20]; codPrmProductoPrincipal: code[20])
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        VarProdOrderLineNo := ProdOrderLineNo;
        VarProdOrderNo := ProdOrderNo;
        Especial := TRUE;
        codProductoPrincipal := codPrmProductoPrincipal
    end;

    local procedure CreateConsumpJnlLineMOEHS(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal; LotNo: Code[20])
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        TempItemTrackingLine: Record 336 temporary;
        LotNoInformation: Record 6505;
        recItem: Record item;
    begin
        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        recItem.GET(ProdOrderComponent."Item No.");

        IF (ItemJnlLine."Item No." = ProdOrderComponent."Item No.") AND
           (LocationCode = ItemJnlLine."Location Code") AND
           (BinCode = ItemJnlLine."Bin Code")
        THEN BEGIN
            IF recItem."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, recItem."Rounding Precision", '>'))
            ELSE
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, 0.00001));
            ItemJnlLine.MODIFY;
        END ELSE BEGIN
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
            IF recItem."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, recItem."Rounding Precision", '>'))
            ELSE
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            ItemJnlLine."Variant Code" := ProdOrderComponent."Variant Code";
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            IF BinCode <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            ItemJnlLine.VALIDATE("Order Line No.", ProdOrderComponent."Prod. Order Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", ProdOrderComponent."Line No.");
            ItemJnlLine.Position := ProdOrderComponent.Position;
            //-312
            ItemJnlLine."Source Code" := 'PESADAS';
            //+312
            //-266
            IF LotNo <> '' THEN BEGIN
                //-INTERNA012
                //LotNoInformation.GET(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", LotNo)
                IF LotNoInformation.GET(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", LotNo) THEN
                    //+INTERNA012
                    LotNoInformation.TESTFIELD(Status, '2');
            END;

            //-INC0000180
            if LotNo <> '' then begin
                //+INC0000180
                //+266
                //insertar mov. reserva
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
                MovReserva.VALIDATE("Quantity (Base)", (ROUND(QtyToPost * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                MovReserva.VALIDATE("Lot No.", LotNo);
                //-273
                //IF LotNoInformation.GET(ProdOrderComponentDisponibles."Item No.", ProdOrderComponentDisponibles."Variant Code", ProdOrderComponentDisponibles."Lot No.") THEN BEGIN
                //    MovReserva."Lot No. Trading Unit" := LotNoInformation."Lot No. Trading Unit";
                //    MovReserva."Trading Unit No." := LotNoInformation."Trading Unit No.";
                //END;
                //+273
                MovReserva."Creation Date" := WORKDATE;
                //MovReserva."Quarantine Date":=MovsProductos."Quarantine Date";
                //MovReserva."Expiration Date":=MovsProductos."Expiration Date";
                //MovReserva."Retest Date":= MovsProductos."Retest Date";
                //<< P0010
                //MovReserva."Entry Date" := MovsProductos."Entry Date";
                MovReserva."No. of Units" := 1;
                MovReserva.INSERT;

                ItemJnlLine."Num Lote" := MovReserva."Lot No.";
                //-273
                //ItemJnlLine."Lot No. Trading Unit" := MovReserva."Lot No. Trading Unit";
                //+273
                ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
                ItemJnlLine."Retest Date" := MovReserva."Retest Date";
                //-INC0000180
            end;
            //+INC0000180
            ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            //INSERTAR SEGUIMIENTO
            //-INC0000180
            //IF Item."Item Tracking Code" <> '' THEN
            IF recItem."Item Tracking Code" <> '' THEN begin
                //+INC0000180


                TempItemTrackingLine.DELETEALL;
                TempItemTrackingLine.INIT;
                TempItemTrackingLine."Quantity (Base)" := ItemJnlLine."Quantity (Base)";
                TempItemTrackingLine."Lot No." := ItemJnlLine."Num Lote";
                //-273
                //TempItemTrackingLine."Lot No. Trading Unit" := ItemJnlLine."Lot No. Trading Unit";
                //+273
                TempItemTrackingLine.INSERT;
                InsertarSegLinDiarioProd(ItemJnlLine, TempItemTrackingLine);
                //-INC0000180
            end;
            //+INC0000180
        END;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;


    procedure InitializeRequestTABLETS(NewPostingDate: Date; NewCalcBasedOn: Option; NewLocationCode: Code[10]; NewProdOrderNo: Code[20])
    begin
        PostingDate := NewPostingDate;
        CalcBasedOn := NewCalcBasedOn;
        LocationCode := NewLocationCode;
        VarProdOrderNo := NewProdOrderNo;
    end;

    local procedure InsertarSegLinDiarioProd(ItemJournalLine: Record 83; var TempItemTrackingLine: Record 336 temporary)
    var
        recItem: Record 27;
        TrackingSpecification: Record 336;
        decCdadUdMedida: Decimal;
    begin
        IF ItemJournalLine."Item No." = '' THEN
            EXIT;
        IF NOT recItem.GET(ItemJournalLine."Item No.") THEN
            EXIT;
        IF recItem."Item Tracking Code" = '' THEN
            EXIT;

        WITH TempItemTrackingLine DO BEGIN
            RESET;
            IF FINDFIRST THEN BEGIN
                IF ItemJournalLine."Qty. per Unit of Measure" = 0 THEN
                    ItemJournalLine."Qty. per Unit of Measure" := 1;
                TrackingSpecification.InitFromItemJnlLine(ItemJournalLine);
                REPEAT
                    decCdadUdMedida := "Quantity (Base)" / ItemJournalLine."Qty. per Unit of Measure";
                    TrackingSpecification."Serial No." := "Serial No.";
                    TrackingSpecification."Lot No." := "Lot No.";
                    //-273
                    //TrackingSpecification."Lot No. Trading Unit" := "Lot No. Trading Unit";
                    //+273
                    TrackingSpecification."Warranty Date" := "Warranty Date";
                    TrackingSpecification."Expiration Date" := "Expiration Date";
                    TrackingSpecification."Quantity (Base)" := "Quantity (Base)";
                    TrackingSpecification."Qty. to Handle" := decCdadUdMedida;
                    TrackingSpecification."Qty. to Handle (Base)" := "Quantity (Base)";
                    TrackingSpecification."Qty. to Invoice" := decCdadUdMedida;
                    TrackingSpecification."Qty. to Invoice (Base)" := "Quantity (Base)";
                    GenerarSeguimiento(TrackingSpecification, ItemJournalLine."Posting Date");
                UNTIL NEXT = 0;
            END;
        END;
    end;

    local procedure GenerarSeguimiento(TrackingSpecification: Record 336; datDate: Date): Boolean
    var
        decCurrentSignFactor: Decimal;
        datExpectedReceiptDate: Date;
        datShipmentDate: Date;
        optCurrentEntryStatus: Option Reservation,Tracking,Surplus,Prospect;
        ReservationEntry: Record 337;
        ItemTrackingManagement: Codeunit 6500;
        CreateReservEntry: Codeunit 99000830;
        recItem: Record 27;
        ReservationEngineMgt: Codeunit 99000831;
    begin
        WITH TrackingSpecification DO BEGIN
            IF ItemTrackingManagement.IsOrderNetworkEntity("Source Type", "Source Subtype") THEN
                optCurrentEntryStatus := optCurrentEntryStatus::Surplus
            ELSE
                optCurrentEntryStatus := optCurrentEntryStatus::Prospect;

            ReservationEntry."Source Type" := "Source Type";
            ReservationEntry."Source Subtype" := "Source Subtype";
            decCurrentSignFactor := CreateReservEntry.SignFactor(ReservationEntry);
            ReservationEntry."Lot No." := "Lot No.";

            IF decCurrentSignFactor < 0 THEN BEGIN
                datExpectedReceiptDate := 0D;
                datShipmentDate := datDate;
            END ELSE BEGIN
                datExpectedReceiptDate := datDate;
                datShipmentDate := 0D;
            END;

            IF "Quantity (Base)" = 0 THEN
                EXIT(TRUE);

            //CreateReservEntry.SetNewSerialLotNo("New Serial No.", "New Lot No.");
            CreateReservEntry.SetNewTrackingFromNewTrackingSpecification(TrackingSpecification);
            CreateReservEntry.SetNewExpirationDate("New Expiration Date");
            CreateReservEntry.SetDates("Warranty Date", "Expiration Date");
            CreateReservEntry.SetApplyFromEntryNo("Appl.-from Item Entry");
            CreateReservEntry.SetApplyToEntryNo("Appl.-to Item Entry");
            //-273
            //CreateReservEntry.CreateReservEntryForTradgUnit("Lot No. Trading Unit","Trading Unit No.");
            //+273
            CreateReservEntry.CreateReservEntryFor("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.", "Qty. per Unit of Measure", 0, "Quantity (Base)", ReservationEntry);
            CreateReservEntry.CreateEntry("Item No.", "Variant Code", "Location Code", Description, datExpectedReceiptDate, datShipmentDate, 0, optCurrentEntryStatus);

            recItem.GET("Item No.");
            IF recItem."Order Tracking Policy" = recItem."Order Tracking Policy"::"Tracking & Action Msg." THEN BEGIN
                CreateReservEntry.GetLastEntry(ReservationEntry);
                ReservationEngineMgt.UpdateActionMessages(ReservationEntry);
            END;
            EXIT(TRUE);
        END;
    end;
}

