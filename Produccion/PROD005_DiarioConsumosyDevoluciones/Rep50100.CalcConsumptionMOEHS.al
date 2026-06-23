report 50100 "Calc. Consumption MOEHS"
{


    Caption = 'Calc. Consumption MOEHS';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Production Order"; 5405)
        {
            DataItemTableView = SORTING(Status, "No.")
                                WHERE(Status = CONST(Released));
            RequestFilterFields = "No.";
            dataitem("Prod. Order Component"; 5407)
            {
                DataItemLink = Status = FIELD(Status),
                               "Prod. Order No." = FIELD("No.");
                RequestFilterFields = "Item No.";

                trigger OnAfterGetRecord()
                var
                    NeededQty: Decimal;
                begin
                    Window.UPDATE(2, "Item No.");

                    CLEAR(ItemJnlLine);
                    Item.GET("Item No.");
                    ProdOrderLine.GET(Status, "Prod. Order No.", "Prod. Order Line No.");

                    NeededQty := GetNeededQty(CalcBasedOn, TRUE);


                    IF NeededQty <> 0 THEN BEGIN
                        IF LocationCode <> '' THEN
                            CreateConsumpJnlLineMOEHS_BC(LocationCode, '', NeededQty)
                        ELSE
                            CreateConsumpJnlLineMOEHS_BC("Location Code", "Bin Code", NeededQty);
                        LastItemJnlLine := ItemJnlLine;
                    END;

                end;

                trigger OnPreDataItem()
                begin
                    SETFILTER("Flushing Method", '<>%1&<>%2', "Flushing Method"::Backward, "Flushing Method"::"Pick + Backward");
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Window.UPDATE(1, "No.");
            end;

            trigger OnPreDataItem()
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
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PostingDate; PostingDate)
                    {
                        Caption = 'Posting Date';
                    }
                    field(CalcBasedOn; CalcBasedOn)
                    {
                        Caption = 'Calculation Based on';
                        OptionCaption = 'Actual Output,Expected Output';
                    }
                    field(LocationCode; LocationCode)
                    {
                        Caption = 'Picking Location';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Location: Record 14;
                        begin
                            IF PAGE.RUNMODAL(0, Location) = ACTION::LookupOK THEN BEGIN
                                Text := Location.Code;
                                EXIT(TRUE);
                            END;
                            EXIT(FALSE);
                        end;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            InitializeRequest(WORKDATE, CalcBasedOn::"Expected Output");
        end;
    }

    labels
    {
    }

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
        VarUsuarioRFID: Code[50];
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
        TStatus: Record 50020;

    procedure InitializeRequest(NewPostingDate: Date; NewCalcBasedOn: Option)
    begin
        PostingDate := NewPostingDate;
        CalcBasedOn := NewCalcBasedOn;
        //>> ASB081015
        IF VarProdOrderNo <> '' THEN BEGIN
            "Production Order".SETRANGE("Production Order"."No.", VarProdOrderNo);
        END;
        //<< ASB081015
    end;



    procedure SetTemplateAndBatchNameComsuption(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderLineNo: Integer; ProdOrderNo: Code[20]; UsuarioRFID: Code[50])
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        VarProdOrderLineNo := ProdOrderLineNo;
        VarProdOrderNo := ProdOrderNo;
        VarUsuarioRFID := UsuarioRFID;
    end;

    local procedure CreateConsumpJnlLineMOEHS(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
    begin
        Window.UPDATE(3, QtyToPost);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        IF Location.GET(LocationCode) AND Location."Require Pick" AND Location."Require Shipment" THEN
            "Prod. Order Component".AdjustQtyToQtyPicked(QtyToPost);

        IF (ItemJnlLine."Item No." = "Prod. Order Component"."Item No.") AND
           (LocationCode = ItemJnlLine."Location Code") AND
           (BinCode = ItemJnlLine."Bin Code")
        THEN BEGIN
            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, Item."Rounding Precision", '>'))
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
            ItemJnlLine.VALIDATE("Order No.", "Prod. Order Component"."Prod. Order No.");
            ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Posting Date", PostingDate);
            ItemJnlLine.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
            ItemJnlLine.VALIDATE("Unit of Measure Code", "Prod. Order Component"."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
            ItemJnlLine.Validate("Usuario RFID", VarUsuarioRFID);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
            ItemJnlLine.Description := "Prod. Order Component".Description;
            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
            ELSE
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            ItemJnlLine."Variant Code" := "Prod. Order Component"."Variant Code";
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            IF BinCode <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            ItemJnlLine.VALIDATE("Order Line No.", "Prod. Order Component"."Prod. Order Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", "Prod. Order Component"."Line No.");
            //ItemJnlLine.INSERT;

            // >> #RAW16.00:T100
            //ItemJnlLine.ItemVerification(Operation::INSERT, ItemJnlLine);
            // << #RAW16.00:T100

            IF Item."Item Tracking Code" <> '' THEN BEGIN
                Cantidad := QtyToPost;
                ItemJnlLine.Quantity := 0;

                ItemJnlLine3.RESET;
                ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                IF NOT ItemJnlLine3.FIND('+') THEN
                    NumLinea := 10000
                ELSE
                    NumLinea := ItemJnlLine3."Line No." + 10000;
                Encontrado := FALSE;

                MovsProductos.RESET;
                //>> P0010
                //Old key
                //MovsProductos.SETCURRENTKEY("Item No.","Variant Code",Open,Positive,"Location Code","Entry Date","Expiration Date","Lot No.");
                //New key
                MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Expiration Date", "Retest Date", "Entry Date", "Lot No.");
                //MovsProductos.SETCURRENTKEY("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.", "Package No.");
                //<< P0010
                MovsProductos.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                MovsProductos.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
                MovsProductos.SETRANGE(Open, TRUE);
                MovsProductos.SETRANGE(Positive, TRUE);
                MovsProductos.SETRANGE("Location Code", LocationCode);
                MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                //>> P0010
                MovsProductos.SETFILTER("Expiration Date", '>%1', 0D);
                //<< P0010
                IF MovsProductos.FINDFIRST THEN
                    REPEAT

                        //>> QC-QM IF ComprobarFecha("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.",MovsProductos."QC Status") THEN BEGIN
                        CLEAR(TStatus);
                        IF MovsProductos.Status <> '' THEN
                            TStatus.GET(MovsProductos.Status);
                        IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                            //<< QC-QM
                            IF ComprobarFecha("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.", MovsProductos.Status) THEN BEGIN

                                Encontrado := TRUE;
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                ItemJnlLine2.SETRANGE("Lot No.", MovsProductos."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END
                                ELSE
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
                                MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                //
                                /*
                                IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                 MovReserva.VALIDATE("Quantity (Base)", - Cantidad)
                                ELSE
                                 MovReserva.VALIDATE("Quantity (Base)", - MovsProductos."Remaining Quantity");
                                */
                                IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(MovsProductos."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                                //

                                MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := MovsProductos."Quarantine Date";
                                MovReserva."Expiration Date" := MovsProductos."Expiration Date";
                                //>> P0010
                                MovReserva."Retest Date" := MovsProductos."Retest Date";
                                //<< P0010
                                MovReserva."Entry Date" := MovsProductos."Entry Date";
                                MovReserva."No. of Units" := 1;
                                //>> ASB011215
                                //>> QC-QM MovReserva."QC Status":=MovsProductos."QC Status";
                                MovReserva.Status := MovsProductos.Status;
                                //<< ASB011215
                                MovReserva.INSERT;

                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                //>> P0010
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                //<< P0010
                                ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                ItemJnlLine2."Bin Code" := BinCode;
                                IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                ELSE
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + MovsProductos."Remaining Quantity");
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                Cantidad := Cantidad - MovsProductos."Remaining Quantity";
                            END;
                            //>> QC-QM
                        END;
                    //<< QC-QM
                    UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                //>> P0010
                IF Cantidad > 0 THEN BEGIN // MIREN
                    MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Expiration Date", "Retest Date", "Entry Date", "Lot No.");
                    MovsProductos.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                    MovsProductos.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
                    MovsProductos.SETRANGE(Open, TRUE);
                    MovsProductos.SETRANGE(Positive, TRUE);
                    MovsProductos.SETRANGE("Location Code", LocationCode);
                    MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                    MovsProductos.SETRANGE("Expiration Date", 0D);
                    IF MovsProductos.FINDFIRST THEN
                        REPEAT
                            CLEAR(TStatus);
                            IF MovsProductos.Status <> '' THEN
                                TStatus.GET(MovsProductos.Status);
                            IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                                IF ComprobarFecha("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.", MovsProductos.Status) THEN BEGIN
                                    Encontrado := TRUE;
                                    ItemJnlLine2.RESET;
                                    ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                    ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                    ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                    ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                    ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                    ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                    ItemJnlLine2.SETRANGE("Lot No.", MovsProductos."Lot No.");
                                    IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                        NumLinea := NumLinea + 10000;
                                        NextConsumpJnlLineNo := NumLinea;
                                        ItemJnlLine2.INIT;
                                        ItemJnlLine2.COPY(ItemJnlLine);
                                        ItemJnlLine2."Line No." := NumLinea;
                                        ItemJnlLine2."Bin Code" := BinCode;
                                        ItemJnlLine2.INSERT;
                                    END
                                    ELSE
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
                                    MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                    MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                    MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                    IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                    ELSE
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(MovsProductos."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                                    MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                    //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                    //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                    MovReserva."Creation Date" := WORKDATE;
                                    MovReserva."Quarantine Date" := MovsProductos."Quarantine Date";
                                    MovReserva."Expiration Date" := MovsProductos."Expiration Date";
                                    //>> P0010
                                    MovReserva."Retest Date" := MovsProductos."Retest Date";
                                    //<< P0010
                                    MovReserva."Entry Date" := MovsProductos."Entry Date";
                                    MovReserva."No. of Units" := 1;
                                    MovReserva.Status := MovsProductos.Status;
                                    MovReserva.INSERT;
                                    ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                    ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                    //>> P0010
                                    ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                    //<< P0010
                                    ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                    ELSE
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + MovsProductos."Remaining Quantity");
                                    ItemJnlLine2.MODIFY;
                                    NumMov += 1;
                                    Cantidad := Cantidad - MovsProductos."Remaining Quantity";
                                END;
                            END;
                        UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                END; // MIREN
                     //<< P0010
                IF NOT Encontrado THEN
                    ItemJnlLine.INSERT;
            END;
        END;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;

    end;

    local procedure CreateConsumpJnlLineMOEHS_LOTE(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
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
            "Prod. Order Component".AdjustQtyToQtyPicked(QtyToPost);

        IF (ItemJnlLine."Item No." = "Prod. Order Component"."Item No.") AND
           (LocationCode = ItemJnlLine."Location Code") AND
           (BinCode = ItemJnlLine."Bin Code")
        THEN BEGIN
            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, Item."Rounding Precision", '>'))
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
            ItemJnlLine.VALIDATE("Order No.", "Prod. Order Component"."Prod. Order No.");
            ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Posting Date", PostingDate);
            ItemJnlLine.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
            ItemJnlLine.VALIDATE("Unit of Measure Code", "Prod. Order Component"."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
            ItemJnlLine.Validate("Usuario RFID", VarUsuarioRFID);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
            ItemJnlLine.Description := "Prod. Order Component".Description;
            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
            ELSE
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            ItemJnlLine."Variant Code" := "Prod. Order Component"."Variant Code";
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            IF BinCode <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            ItemJnlLine.VALIDATE("Order Line No.", "Prod. Order Component"."Prod. Order Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", "Prod. Order Component"."Line No.");

            IF Item."Item Tracking Code" <> '' THEN BEGIN
                Cantidad := QtyToPost;
                ItemJnlLine.Quantity := 0;

                ItemJnlLine3.RESET;
                ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                IF NOT ItemJnlLine3.FIND('+') THEN
                    NumLinea := 10000
                ELSE
                    NumLinea := ItemJnlLine3."Line No." + 10000;
                Encontrado := FALSE;

                //rellenar temporal info lote para ordenar por fechas
                InfoLote.RESET;
                InfoLote.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                InfoLote.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
                if InfoLote.FindFirst() then begin
                    repeat
                        TempInfoLote.init;
                        TempInfoLote.TransferFields(InfoLote);
                        TempInfoLote.insert;
                    until InfoLote.next = 0;
                end;



                TempInfoLote.RESET;
                TempInfoLote.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                TempInfoLote.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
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
                                    decCdadDisp += ItemLedgerEntry."Remaining Quantity";
                                    ;
                                UNTIL ItemLedgerEntry.next = 0;

                            END;

                            IF decCdadDisp <> 0 THEN BEGIN
                                Encontrado := TRUE;
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                ItemJnlLine2.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END
                                ELSE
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
                                MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                IF decCdadDisp > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(decCdadDisp * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));

                                MovReserva.VALIDATE("Lot No.", InfoLote."Item No.");
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                MovReserva."Retest Date" := InfoLote."Retest Date";
                                MovReserva."Entry Date" := InfoLote."Entry Date";
                                MovReserva."No. of Units" := 1;
                                MovReserva.Status := InfoLote.Status;
                                MovReserva.INSERT;

                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                ItemJnlLine2."Location Code" := LocationCode;
                                ItemJnlLine2."Bin Code" := BinCode;
                                IF decCdadDisp > Cantidad THEN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                ELSE
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + decCdadDisp);
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                Cantidad := Cantidad - decCdadDisp;
                            END;
                        end;
                    UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);

                end;

                IF Cantidad > 0 THEN BEGIN
                    TempInfoLote.RESET;
                    TempInfoLote.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                    TempInfoLote.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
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
                                        decCdadDisp += ItemLedgerEntry."Remaining Quantity";
                                        ;
                                    UNTIL ItemLedgerEntry.next = 0;

                                END;

                                IF decCdadDisp <> 0 THEN BEGIN
                                    Encontrado := TRUE;
                                    ItemJnlLine2.RESET;
                                    ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                    ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                    ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                    ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                    ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                    ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                    ItemJnlLine2.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                                    IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                        NumLinea := NumLinea + 10000;
                                        NextConsumpJnlLineNo := NumLinea;
                                        ItemJnlLine2.INIT;
                                        ItemJnlLine2.COPY(ItemJnlLine);
                                        ItemJnlLine2."Line No." := NumLinea;
                                        ItemJnlLine2."Bin Code" := BinCode;
                                        ItemJnlLine2.INSERT;
                                    END
                                    ELSE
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
                                    MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                    MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                    MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                    IF decCdadDisp > Cantidad THEN
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                    ELSE
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(decCdadDisp * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));

                                    MovReserva.VALIDATE("Lot No.", InfoLote."Item No.");
                                    MovReserva."Creation Date" := WORKDATE;
                                    MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                    MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                    MovReserva."Retest Date" := InfoLote."Retest Date";
                                    MovReserva."Entry Date" := InfoLote."Entry Date";
                                    MovReserva."No. of Units" := 1;
                                    MovReserva.Status := InfoLote.Status;
                                    MovReserva.INSERT;

                                    ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                    ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                    ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                    ItemJnlLine2."Location Code" := LocationCode;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    IF decCdadDisp > Cantidad THEN
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                    ELSE
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + decCdadDisp);
                                    ItemJnlLine2.MODIFY;
                                    NumMov += 1;
                                    Cantidad := Cantidad - decCdadDisp;
                                END;
                            end;
                        UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);

                    end;
                END;

                IF Cantidad > 0 THEN BEGIN
                    TempInfoLote.RESET;
                    TempInfoLote.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                    TempInfoLote.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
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
                                        decCdadDisp += ItemLedgerEntry."Remaining Quantity";
                                        ;
                                    UNTIL ItemLedgerEntry.next = 0;

                                END;

                                IF decCdadDisp <> 0 THEN BEGIN
                                    Encontrado := TRUE;
                                    ItemJnlLine2.RESET;
                                    ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                    ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                    ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                    ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                    ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                    ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                    ItemJnlLine2.SETRANGE("Lot No.", TempInfoLote."Lot No.");
                                    IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                        NumLinea := NumLinea + 10000;
                                        NextConsumpJnlLineNo := NumLinea;
                                        ItemJnlLine2.INIT;
                                        ItemJnlLine2.COPY(ItemJnlLine);
                                        ItemJnlLine2."Line No." := NumLinea;
                                        ItemJnlLine2."Bin Code" := BinCode;
                                        ItemJnlLine2.INSERT;
                                    END
                                    ELSE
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
                                    MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                    MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                    MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                    IF decCdadDisp > Cantidad THEN
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                    ELSE
                                        MovReserva.VALIDATE("Quantity (Base)", -(ROUND(decCdadDisp * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));

                                    MovReserva.VALIDATE("Lot No.", InfoLote."Item No.");
                                    MovReserva."Creation Date" := WORKDATE;
                                    MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                    MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                    MovReserva."Retest Date" := InfoLote."Retest Date";
                                    MovReserva."Entry Date" := InfoLote."Entry Date";
                                    MovReserva."No. of Units" := 1;
                                    MovReserva.Status := InfoLote.Status;
                                    MovReserva.INSERT;

                                    ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                    ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                    ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                    ItemJnlLine2."Location Code" := LocationCode;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    IF decCdadDisp > Cantidad THEN
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                    ELSE
                                        ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + decCdadDisp);
                                    ItemJnlLine2.MODIFY;
                                    NumMov += 1;
                                    Cantidad := Cantidad - decCdadDisp;
                                END;
                            end;
                        UNTIL (TempInfoLote.NEXT = 0) OR (Cantidad <= 0);

                    end;
                END;

                IF NOT Encontrado THEN
                    ItemJnlLine.INSERT;
            END;
        END;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;

    end;

    local procedure CreateConsumpJnlLineMOEHS_BC(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal)
    var
        Location: Record 14;
        ItemTrackingMgt: Codeunit 6500;
        Operation: Option INSERT,MODIFY,DELETE;
        InfoLote: record "Lot No. Information";
    begin
        Window.UPDATE(3, QtyToPost);
        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;
        IF Location.GET(LocationCode) AND Location."Require Pick" AND Location."Require Shipment" THEN
            "Prod. Order Component".AdjustQtyToQtyPicked(QtyToPost);
        IF (ItemJnlLine."Item No." = "Prod. Order Component"."Item No.") AND
           (LocationCode = ItemJnlLine."Location Code") AND
           (BinCode = ItemJnlLine."Bin Code")
        THEN BEGIN
            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, Item."Rounding Precision", '>'))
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
            ItemJnlLine.VALIDATE("Order No.", "Prod. Order Component"."Prod. Order No.");
            ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Posting Date", PostingDate);
            ItemJnlLine.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
            ItemJnlLine.VALIDATE("Unit of Measure Code", "Prod. Order Component"."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Prod. Order No.", VarProdOrderNo);
            ItemJnlLine.Validate("Usuario RFID", VarUsuarioRFID);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", VarProdOrderLineNo);
            ItemJnlLine.Description := "Prod. Order Component".Description;
            //-INC0000155: corrección calculo consumos con ubicación.
            ItemJnlLine."Variant Code" := "Prod. Order Component"."Variant Code";
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            IF BinCode <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            //+INC0000155: corrección calculo consumos con ubicación.

            IF Item."Rounding Precision" > 0 THEN
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
            ELSE
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            //-INC0000155: corrección calculo consumos con ubicación.
            // ItemJnlLine."Variant Code" := "Prod. Order Component"."Variant Code";
            // ItemJnlLine.VALIDATE("Location Code", LocationCode);
            // IF BinCode <> '' THEN
            //     ItemJnlLine.VALIDATE("Bin Code", BinCode);
            //+INC0000155: corrección calculo consumos con ubicación.
            ItemJnlLine.VALIDATE("Order Line No.", "Prod. Order Component"."Prod. Order Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", "Prod. Order Component"."Line No.");
            //ItemJnlLine.INSERT;
            // >> #RAW16.00:T100
            //ItemJnlLine.ItemVerification(Operation::INSERT, ItemJnlLine);
            // << #RAW16.00:T100
            IF Item."Item Tracking Code" <> '' THEN BEGIN
                Cantidad := QtyToPost;
                ItemJnlLine.Quantity := 0;
                ItemJnlLine3.RESET;
                ItemJnlLine3.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                ItemJnlLine3.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                IF NOT ItemJnlLine3.FIND('+') THEN
                    NumLinea := 10000
                ELSE
                    NumLinea := ItemJnlLine3."Line No." + 10000;
                Encontrado := FALSE;
                MovsProductos.RESET;
                //>> P0010
                //Old key
                //MovsProductos.SETCURRENTKEY("Item No.","Variant Code",Open,Positive,"Location Code","Entry Date","Expiration Date","Lot No.");
                //New key
                //MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Expiration Date", "Retest Date", "Entry Date", "Lot No.");
                MovsProductos.SETCURRENTKEY("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.", "Package No.");
                //<< P0010
                MovsProductos.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                MovsProductos.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
                MovsProductos.SETRANGE(Open, TRUE);
                MovsProductos.SETRANGE(Positive, TRUE);
                MovsProductos.SETRANGE("Location Code", LocationCode);
                MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                //>> P0010
                MovsProductos.SETFILTER("Expiration Date", '>%1', 0D);
                //<< P0010
                IF MovsProductos.FINDFIRST THEN
                    REPEAT
                        //>> QC-QM IF ComprobarFecha("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.",MovsProductos."QC Status") THEN BEGIN
                        //CLEAR(TStatus);
                        //IF MovsProductos.Status <> '' THEN
                        //    TStatus.GET(MovsProductos.Status);
                        //IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                        //<< QC-QM
                        //IF ComprobarFecha("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.", MovsProductos.Status) THEN BEGIN
                        IF ComprobarFechaBC("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.") THEN BEGIN
                            Encontrado := TRUE;
                            InfoLote.GET("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.");
                            ItemJnlLine2.RESET;
                            ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                            ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                            ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                            ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                            ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                            ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                            ItemJnlLine2.SETRANGE("Lot No.", MovsProductos."Lot No.");
                            IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                NumLinea := NumLinea + 10000;
                                NextConsumpJnlLineNo := NumLinea;
                                ItemJnlLine2.INIT;
                                ItemJnlLine2.COPY(ItemJnlLine);
                                ItemJnlLine2."Line No." := NumLinea;
                                ItemJnlLine2."Bin Code" := BinCode;
                                ItemJnlLine2.INSERT;
                            END
                            ELSE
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
                            MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                            MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                            MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                            //
                            /*
                            IF MovsProductos."Remaining Quantity" > Cantidad THEN
                             MovReserva.VALIDATE("Quantity (Base)", - Cantidad)
                            ELSE
                             MovReserva.VALIDATE("Quantity (Base)", - MovsProductos."Remaining Quantity");
                            */
                            IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                            ELSE
                                MovReserva.VALIDATE("Quantity (Base)", -(ROUND(MovsProductos."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                            //
                            MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                            //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                            //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                            MovReserva."Creation Date" := WORKDATE;
                            MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                            MovReserva."Expiration Date" := InfoLote."Expiration Date";
                            //>> P0010
                            MovReserva."Retest Date" := InfoLote."Retest Date";
                            //<< P0010
                            MovReserva."Entry Date" := InfoLote."Entry Date";
                            MovReserva."No. of Units" := 1;
                            //>> ASB011215
                            //>> QC-QM MovReserva."QC Status":=MovsProductos."QC Status";
                            MovReserva.Status := InfoLote.Status;
                            //<< ASB011215
                            MovReserva.INSERT;
                            ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                            ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                            //>> P0010
                            ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                            //<< P0010
                            ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                            ItemJnlLine2."Bin Code" := BinCode;
                            IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                            ELSE
                                ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + MovsProductos."Remaining Quantity");
                            ItemJnlLine2.MODIFY;
                            NumMov += 1;
                            Cantidad := Cantidad - MovsProductos."Remaining Quantity";
                        END;
                    //>> QC-QM
                    //END;
                    //<< QC-QM
                    UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                //>> P0010
                IF Cantidad > 0 THEN BEGIN // MIREN
                    //MovsProductos.SETCURRENTKEY("Item No.", "Variant Code", Open, Positive, "Location Code", "Expiration Date", "Retest Date", "Entry Date", "Lot No.");
                    MovsProductos.SETCURRENTKEY("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.", "Package No.");
                    MovsProductos.SETRANGE("Item No.", "Prod. Order Component"."Item No.");
                    MovsProductos.SETRANGE("Variant Code", "Prod. Order Component"."Variant Code");
                    MovsProductos.SETRANGE(Open, TRUE);
                    MovsProductos.SETRANGE(Positive, TRUE);
                    MovsProductos.SETRANGE("Location Code", LocationCode);
                    MovsProductos.SETFILTER("Lot No.", '<>%1', '');
                    MovsProductos.SETRANGE("Expiration Date", 0D);
                    IF MovsProductos.FINDFIRST THEN
                        REPEAT
                            //CLEAR(TStatus);
                            //IF MovsProductos.Status <> '' THEN
                            //    TStatus.GET(MovsProductos.Status);
                            //IF (TStatus."Status Type" = TStatus."Status Type"::Released) THEN BEGIN
                            IF ComprobarFechaBC("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.") THEN BEGIN
                                Encontrado := TRUE;
                                InfoLote.GET("Prod. Order Component"."Item No.", "Prod. Order Component"."Variant Code", MovsProductos."Lot No.");
                                ItemJnlLine2.RESET;
                                ItemJnlLine2.SETRANGE("Journal Template Name", ItemJnlLine."Journal Template Name");
                                ItemJnlLine2.SETRANGE("Journal Batch Name", ItemJnlLine."Journal Batch Name");
                                ItemJnlLine2.SETRANGE("Item No.", ItemJnlLine."Item No.");
                                ItemJnlLine2.SETRANGE("Location Code", ItemJnlLine."Location Code");
                                ItemJnlLine2.SETRANGE("Variant Code", ItemJnlLine."Variant Code");
                                ItemJnlLine2.SETRANGE("Bin Code", BinCode);
                                ItemJnlLine2.SETRANGE("Lot No.", MovsProductos."Lot No.");
                                IF NOT ItemJnlLine2.FIND('-') THEN BEGIN
                                    NumLinea := NumLinea + 10000;
                                    NextConsumpJnlLineNo := NumLinea;
                                    ItemJnlLine2.INIT;
                                    ItemJnlLine2.COPY(ItemJnlLine);
                                    ItemJnlLine2."Line No." := NumLinea;
                                    ItemJnlLine2."Bin Code" := BinCode;
                                    ItemJnlLine2.INSERT;
                                END
                                ELSE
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
                                MovReserva.VALIDATE("Item No.", "Prod. Order Component"."Item No.");
                                MovReserva.VALIDATE("Variant Code", "Prod. Order Component"."Variant Code");
                                MovReserva.VALIDATE("Location Code", "Prod. Order Component"."Location Code");
                                IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Cantidad * ItemJnlLine."Qty. per Unit of Measure", 0.00001)))
                                ELSE
                                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(MovsProductos."Remaining Quantity" * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                                MovReserva.VALIDATE("Lot No.", MovsProductos."Lot No.");
                                //MovReserva."Lot No. Trading Unit" := MovsProductos."Lot No. Trading Unit";
                                //MovReserva."Trading Unit No." := MovsProductos."Trading Unit No.";
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva."Quarantine Date" := InfoLote."Quarantine Date";
                                MovReserva."Expiration Date" := InfoLote."Expiration Date";
                                //>> P0010
                                MovReserva."Retest Date" := InfoLote."Retest Date";
                                //<< P0010
                                MovReserva."Entry Date" := InfoLote."Entry Date";
                                MovReserva."No. of Units" := 1;
                                MovReserva.Status := InfoLote.Status;
                                MovReserva.INSERT;
                                ItemJnlLine2."Num Lote" := MovReserva."Lot No.";
                                ItemJnlLine2."Expiration Date" := MovReserva."Expiration Date";
                                //>> P0010
                                ItemJnlLine2."Retest Date" := MovReserva."Retest Date";
                                //<< P0010
                                ItemJnlLine2."Location Code" := MovsProductos."Location Code";
                                ItemJnlLine2."Bin Code" := BinCode;
                                IF MovsProductos."Remaining Quantity" > Cantidad THEN
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + Cantidad)
                                ELSE
                                    ItemJnlLine2.VALIDATE(Quantity, ItemJnlLine2.Quantity + MovsProductos."Remaining Quantity");
                                ItemJnlLine2.MODIFY;
                                NumMov += 1;
                                Cantidad := Cantidad - MovsProductos."Remaining Quantity";
                            END;
                        //END;
                        UNTIL (MovsProductos.NEXT = 0) OR (Cantidad <= 0);
                END; // MIREN
                     //<< P0010
                IF NOT Encontrado THEN
                    ItemJnlLine.INSERT;
            END;
        END;
        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;



    procedure ComprobarFecha(Producto: Code[20]; Variante: Code[10]; NumLote: Code[20]; Status: Code[20]): Boolean
    var
        TLote: Record 6505;
        LotStatus: Record 50020;
    begin
        IF TProd.GET(Producto) THEN BEGIN
            IF TLote.GET(Producto, Variante, NumLote) THEN BEGIN
                IF LotStatus.GET(Status) THEN BEGIN
                    //>> QC-QM IF (LotStatus.Consumption) AND (TLote."Expiration Date" >= WORKDATE) THEN
                    //>> P0010
                    IF TLote."Expiration Date" <> 0D THEN BEGIN
                        //<< P0010
                        IF TLote."Expiration Date" >= WORKDATE THEN
                            EXIT(TRUE);
                        //>> P0010
                    END
                    ELSE
                        IF TLote."Retest Date" <> 0D THEN
                            EXIT(TRUE)
                        ELSE
                            EXIT(FALSE);
                    //<< P0010
                END;
            END;
        END;
        EXIT(FALSE);
    end;


    procedure ComprobarFechaBC(Producto: Code[20]; Variante: Code[10]; NumLote: Code[20]): Boolean
    var
        TLote: Record 6505;
        LotStatus: Record 50020;
    begin
        IF TProd.GET(Producto) THEN BEGIN
            IF TLote.GET(Producto, Variante, NumLote) THEN BEGIN
                IF LotStatus.GET(TLote.Status) AND (LotStatus."Status Type" = LotStatus."Status Type"::Released) THEN BEGIN
                    //>> QC-QM IF (LotStatus.Consumption) AND (TLote."Expiration Date" >= WORKDATE) THEN
                    if LotStatus."Consumo Manufacturing" then begin
                        //>> P0010
                        IF TLote."Expiration Date" <> 0D THEN BEGIN
                            //<< P0010
                            IF TLote."Expiration Date" >= WORKDATE THEN
                                EXIT(TRUE);
                            //>> P0010
                        END
                        ELSE
                            IF TLote."Retest Date" <> 0D THEN
                                EXIT(TRUE)
                            ELSE
                                EXIT(FALSE);
                        //<< P0010
                    end;
                END;
            END;
        END;
        EXIT(FALSE);
    end;
}

