report 50083 "Registrar consumos tablets"
{
    // 058 VCC 21.03.19
    // 273 22.03.21 VCC: Corrección consumos,traspasar campos Unidad consumo Nº lote en mov. producto.
    // 312 23.08.21 VCC: Identificar las líneas de diario creadas por tablets.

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


        ProdOrderComponentDisponibles.RESET;
        ProdOrderComponentDisponibles.SETRANGE(Status, ProductionOrder.Status);
        ProdOrderComponentDisponibles.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        ProdOrderComponentDisponibles.SETRANGE(Leído, TRUE);
        ProdOrderComponentDisponibles.SETFILTER("Cantidad pendiente", '<>%1', 0);
        IF ProdOrderComponentDisponibles.FINDFIRST THEN BEGIN
            REPEAT
                Window.UPDATE(2, ProdOrderComponentDisponibles."Item No.");
                CLEAR(ItemJnlLine);
                NeededQty := 0;
                Item.GET(ProdOrderComponentDisponibles."Item No.");
                ProdOrderLine.GET(ProdOrderComponentDisponibles.Status, ProdOrderComponentDisponibles."Prod. Order No.", ProdOrderComponentDisponibles."Prod. Order Line No.");
                //NeededQty := ProdOrderComponentDisponibles.Quantity;
                RegistroconsumosOPtablets.SETRANGE(Status, ProdOrderComponentDisponibles.Status);
                RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProdOrderComponentDisponibles."Prod. Order No.");
                RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderComponentDisponibles."Prod. Order Line No.");
                RegistroconsumosOPtablets.SETRANGE("Line No.", ProdOrderComponentDisponibles."Line No.");
                RegistroconsumosOPtablets.SETRANGE("Lot No.", ProdOrderComponentDisponibles."Lot No.");
                IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
                    REPEAT
                        NeededQty += RegistroconsumosOPtablets.Quantity;
                    UNTIL RegistroconsumosOPtablets.NEXT = 0;
                END;
                IF NeededQty <> 0 THEN BEGIN
                    CreateConsumpJnlLineMOEHS(ProdOrderComponentDisponibles."Location Code", '', NeededQty);
                    LastItemJnlLine := ItemJnlLine;
                END;
            UNTIL ProdOrderComponentDisponibles.NEXT = 0;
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
        ProductionOrder: Record 5405;
        ProdOrderComponentDisponibles: record 50055;
        RegistroconsumosOPtablets: Record 50056;
        g_codUsuario: Code[50];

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

    local procedure CreateConsumpJnlLineMOEHS(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        TempItemTrackingLine: Record 336 temporary;
        LotNoInformation: Record 6505;
        LotSerialStatus: Record 50020;
        Text001: Label 'Lot without status';
        Text002: Label 'The status of the lot does not allow consumption.';
    begin
        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;


        IF (ItemJnlLine."Item No." = ProdOrderComponentDisponibles."Item No.") AND
           (LocationCode = ItemJnlLine."Location Code") AND
           (BinCode = ItemJnlLine."Bin Code")
        THEN BEGIN
            //-->INC0000224
            // IF Item."Rounding Precision" > 0 THEN
            //     ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, Item."Rounding Precision", '>'))
            // ELSE
            ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, 0.00001));
            //<--INC0000224
            ItemJnlLine.MODIFY;
        END ELSE BEGIN
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := ToTemplateName;
            ItemJnlLine."Journal Batch Name" := ToBatchName;
            ItemJnlLine.SetUpNewLine(LastItemJnlLine);
            ItemJnlLine."Line No." := NextConsumpJnlLineNo;

            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", ProdOrderComponentDisponibles."Prod. Order No.");
            ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Posting Date", PostingDate);
            ItemJnlLine.validate("Usuario RFID", g_codUsuario);
            ItemJnlLine.VALIDATE("Item No.", ProdOrderComponentDisponibles."Item No.");
            ItemJnlLine.VALIDATE("Unit of Measure Code", ProdOrderComponentDisponibles."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
            ItemJnlLine.Description := ProdOrderComponentDisponibles.Description;
            //-->INC0000224
            // IF Item."Rounding Precision" > 0 THEN
            //     ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
            // ELSE
            ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            //<--INC0000224
            ItemJnlLine."Variant Code" := ProdOrderComponentDisponibles."Variant Code";
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            IF BinCode <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            ItemJnlLine.VALIDATE("Order Line No.", ProdOrderComponentDisponibles."Prod. Order Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", ProdOrderComponentDisponibles."Line No.");
            ItemJnlLine.Position := ProdOrderComponentDisponibles.Position;
            //-312
            ItemJnlLine."Source Code" := 'TABLET';
            //+312
            //-266
            IF ProdOrderComponentDisponibles."Lot No." <> '' THEN BEGIN
                LotNoInformation.GET(ProdOrderComponentDisponibles."Item No.", ProdOrderComponentDisponibles."Variant Code", ProdOrderComponentDisponibles."Lot No.");
                //LotNoInformation.TESTFIELD(Status, '2');
                LotSerialStatus.Reset();
                if LotSerialStatus.get(LotNoInformation.Status) then begin
                    if not LotSerialStatus."Consumo Manufacturing" then
                        Error(Text002);
                end
                else
                    Error(Text001);

            END;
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
            MovReserva.VALIDATE("Item No.", ProdOrderComponentDisponibles."Item No.");
            MovReserva.VALIDATE("Variant Code", ProdOrderComponentDisponibles."Variant Code");
            MovReserva.VALIDATE("Location Code", ProdOrderComponentDisponibles."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", (ROUND(QtyToPost * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ProdOrderComponentDisponibles."Lot No.");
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
            ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;
            //INSERTAR SEGUIMIENTO
            IF Item."Item Tracking Code" <> '' THEN
                TempItemTrackingLine.DELETEALL;
            TempItemTrackingLine.INIT;
            TempItemTrackingLine."Quantity (Base)" := ItemJnlLine."Quantity (Base)";
            TempItemTrackingLine."Lot No." := ItemJnlLine."Num Lote";
            //-273
            //TempItemTrackingLine."Lot No. Trading Unit" := ItemJnlLine."Lot No. Trading Unit";
            //+273
            TempItemTrackingLine.INSERT;
            InsertarSegLinDiarioProd(ItemJnlLine, TempItemTrackingLine);
        END;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;


    procedure InitializeRequestTABLETS(NewPostingDate: Date; NewCalcBasedOn: Option; NewLocationCode: Code[10]; NewProdOrderNo: Code[20]; codPrmUsuario: code[50])
    begin
        PostingDate := NewPostingDate;
        CalcBasedOn := NewCalcBasedOn;
        LocationCode := NewLocationCode;
        VarProdOrderNo := NewProdOrderNo;
        g_codUsuario := codPrmUsuario;
    end;

    local procedure InsertarSegLinDiarioProd(ItemJournalLine: Record 83; var TempItemTrackingLine: Record 336 temporary)
    var
        Item: Record 27;
        TrackingSpecification: Record 336;
        decCdadUdMedida: Decimal;
    begin
        IF ItemJournalLine."Item No." = '' THEN
            EXIT;
        IF NOT Item.GET(ItemJournalLine."Item No.") THEN
            EXIT;
        IF Item."Item Tracking Code" = '' THEN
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
        Item: Record 27;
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

            Item.GET("Item No.");
            IF Item."Order Tracking Policy" = Item."Order Tracking Policy"::"Tracking & Action Msg." THEN BEGIN
                CreateReservEntry.GetLastEntry(ReservationEntry);
                ReservationEngineMgt.UpdateActionMessages(ReservationEntry);
            END;
            EXIT(TRUE);
        END;
    end;
}

