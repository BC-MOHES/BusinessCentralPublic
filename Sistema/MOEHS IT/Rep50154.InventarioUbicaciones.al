report 50154 "Inventario Ubicaciones"
{
    // 1448 30.10.19 vcatalan: Proceso importación Dosieres.

    Caption = 'Inventario Ubicaciones';
    ProcessingOnly = true;


    trigger OnPreReport()
    begin
        ImportarDatos;
    end;

    local procedure ImportarDatos()
    var

        ItemJournalLine: record "Item Journal Line";
        recItem: record item;
        ItemLedgerEntry: record "Item Ledger Entry";
        blnBloqueado: Boolean;
        ReservationEntry: record "Reservation Entry";
        LineNo: Integer;
        intEntry: integer;
        CdadBase: Decimal;
        UOM: RECORD "Item Unit of Measure";


    begin
        //proceso 1. deja en sección GENERICO las líneas de ajuste negativo y en GENERICO2 las líneas de ajuste positivo.
        //registrar sección GENERICO
        //activar lote en almacén (esto es en el código de seguimiento)
        //registrar sección GENERICO2


        LineNo := 10000;
        ItemLedgerEntry.reset;
        //ItemLedgerEntry.SETRANGE("Entry No.", 90746);
        ItemLedgerEntry.setrange(Open, true);
        ItemLedgerEntry.setrange("Location Code", 'MOEHS');
        IF ItemLedgerEntry.FindSet() THEN begin
            repeat
                recItem.GET(ItemLedgerEntry."Item No.");
                if recItem.Blocked then begin
                    recItem.Blocked := false;
                    recItem.Modify();
                    blnBloqueado := true;
                end;

                //AJUSTE NEGATIVO
                ItemJournalLine.INIT;
                ItemJournalLine."Journal Template Name" := 'PRODUCTO';
                ItemJournalLine."Journal Batch Name" := 'GENERICO';
                ItemJournalLine."Line No." := LineNo;
                ItemJournalLine.VALIDATE("Item No.", ItemLedgerEntry."Item No.");
                ItemJournalLine."Posting Date" := WORKDATE;
                ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
                ItemJournalLine."Document No." := 'AJUSTES_UBI';
                ItemJournalLine."Location Code" := ItemLedgerEntry."Location Code";
                ItemJournalLine."Bin Code" := 'GENERAL';
                ItemJournalLine.VALIDATE(Quantity, ItemLedgerEntry."Remaining Quantity");
                recItem.GET(ItemJournalLine."Item No.");
                ItemJournalLine."Unit Cost" := recItem."Unit Cost";
                ItemJournalLine."Variant Code" := ItemLedgerEntry."Variant Code";
                ItemJournalLine.validate("Unit of Measure Code", recItem."Base Unit of Measure");
                ItemJournalLine.INSERT;

                IF ItemLedgerEntry."Lot No." <> '' THEN BEGIN
                    ReservationEntry.reset;
                    ReservationEntry.FindLast();
                    intEntry := ReservationEntry."Entry No." + 1;

                    ReservationEntry.INIT;
                    ReservationEntry."Entry No." := intEntry;
                    intEntry += 1;

                    // if ItemJournalLine."Qty. per Unit of Measure" <> 1 then
                    //     CdadBase := (ROUND(ItemJournalLine.Quantity * ItemJournalLine."Qty. per Unit of Measure", 0.00001))
                    // else
                    CdadBase := ItemJournalLine.Quantity;




                    ReservationEntry.Positive := false;
                    ReservationEntry."Item No." := ItemLedgerEntry."Item No.";
                    ReservationEntry."Location Code" := ItemJournalLine."Location Code";
                    ReservationEntry."Quantity (Base)" := -CdadBase;
                    ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                    ReservationEntry.Description := recItem.Description;
                    ReservationEntry."Creation Date" := WORKDATE;
                    ReservationEntry."Source Type" := 83;
                    ReservationEntry."Source Subtype" := 3;
                    ReservationEntry."Source ID" := 'PRODUCTO';
                    ReservationEntry."Source Batch Name" := 'GENERICO';
                    ReservationEntry."Source Ref. No." := LineNo;
                    ReservationEntry."Expected Receipt Date" := WORKDATE;
                    //ReservationEntry."Created By" := 'MOEHS\DSOLANELLAS';
                    ReservationEntry."Qty. per Unit of Measure" := 1;
                    ReservationEntry.Quantity := -CdadBase;
                    ReservationEntry."Qty. to Handle (Base)" := -CdadBase;
                    ReservationEntry."Qty. to Invoice (Base)" := -CdadBase;
                    ReservationEntry."Quantity Invoiced (Base)" := 0;
                    ReservationEntry."Lot No." := ItemLedgerEntry."Lot No.";
                    ReservationEntry."Variant Code" := ItemLedgerEntry."Variant Code";
                    ReservationEntry.Correction := FALSE;
                    ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                    ReservationEntry.INSERT;
                end;
                LineNo += 10000;



                ItemJournalLine.INIT;
                ItemJournalLine."Journal Template Name" := 'PRODUCTO';
                ItemJournalLine."Journal Batch Name" := 'GENERICO2';
                ItemJournalLine."Line No." := LineNo;
                ItemJournalLine.VALIDATE("Item No.", ItemLedgerEntry."Item No.");
                ItemJournalLine."Posting Date" := WORKDATE;
                ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
                ItemJournalLine."Document No." := 'AJUSTES_UBI';
                ItemJournalLine."Location Code" := ItemLedgerEntry."Location Code";
                ItemJournalLine."Bin Code" := 'GENERAL';
                ItemJournalLine.VALIDATE(Quantity, ItemLedgerEntry."Remaining Quantity");
                recItem.GET(ItemJournalLine."Item No.");
                ItemJournalLine."Unit Cost" := recItem."Unit Cost";
                ItemJournalLine."Variant Code" := ItemLedgerEntry."Variant Code";
                ItemJournalLine.validate("Unit of Measure Code", recItem."Base Unit of Measure");
                ItemJournalLine.INSERT;

                IF ItemLedgerEntry."Lot No." <> '' THEN BEGIN
                    ReservationEntry.reset;
                    ReservationEntry.FindLast();
                    intEntry := ReservationEntry."Entry No." + 1;

                    // if ItemJournalLine."Qty. per Unit of Measure" <> 1 then
                    //     CdadBase := (ROUND(ItemJournalLine.Quantity * ItemJournalLine."Qty. per Unit of Measure", 0.00001))
                    // else
                    CdadBase := ItemJournalLine.Quantity;

                    ReservationEntry.INIT;
                    ReservationEntry."Entry No." := intEntry;
                    ReservationEntry.Positive := TRUE;
                    ReservationEntry."Item No." := ItemLedgerEntry."Item No.";
                    ReservationEntry."Location Code" := ItemJournalLine."Location Code";
                    ReservationEntry."Quantity (Base)" := CdadBase;
                    ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                    ReservationEntry.Description := recItem.Description;
                    ReservationEntry."Creation Date" := WORKDATE;
                    ReservationEntry."Source Type" := 83;
                    ReservationEntry."Source Subtype" := 2;
                    ReservationEntry."Source ID" := 'PRODUCTO';
                    ReservationEntry."Source Batch Name" := 'GENERICO2';
                    ReservationEntry."Source Ref. No." := LineNo;
                    ReservationEntry."Expected Receipt Date" := WORKDATE;
                    //ReservationEntry."Created By" := 'MOEHS\DSOLANELLAS';
                    ReservationEntry."Qty. per Unit of Measure" := 1;
                    ReservationEntry.Quantity := CdadBase;
                    ReservationEntry."Qty. to Handle (Base)" := CdadBase;
                    ;
                    ReservationEntry."Qty. to Invoice (Base)" := CdadBase;
                    ;
                    ReservationEntry."Quantity Invoiced (Base)" := 0;
                    ReservationEntry."Lot No." := ItemLedgerEntry."Lot No.";
                    ReservationEntry."Variant Code" := ItemLedgerEntry."Variant Code";
                    ReservationEntry.Correction := FALSE;
                    ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                    ReservationEntry.INSERT;
                end;
                LineNo += 10000;
                if blnBloqueado then begin
                    recItem.Blocked := true;
                    recItem.Modify();
                end;
            until ItemLedgerEntry.next = 0;
        end;

    end;
}

