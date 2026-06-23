report 50153 "Ajustes Salida sin ubicacion"
{
    // 1448 30.10.19 vcatalan: Proceso importación Dosieres.

    Caption = 'Ajustes Salida sin ubicacion';
    ProcessingOnly = true;

    dataset
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {

            RequestFilterFields = "Location Code", Open, "Lot No.";

            trigger OnPreDataItem()
            begin
                LineNo := 10000;
            end;

            trigger OnAfterGetRecord()
            var
                ItemJournalLine: record "Item Journal Line";
                recItem: record item;
                blnBloqueado: Boolean;
                ReservationEntry: record "Reservation Entry";
                intEntry: integer;
                CdadBase: Decimal;
                UOM: RECORD "Item Unit of Measure";
            begin

                //AJUSTE NEGATIVO
                ItemJournalLine.INIT;
                ItemJournalLine."Journal Template Name" := 'PRODUCTO';
                ItemJournalLine."Journal Batch Name" := 'GENERICO';
                ItemJournalLine."Line No." := LineNo;
                ItemJournalLine.VALIDATE("Item No.", ItemLedgerEntry."Item No.");
                ItemJournalLine."Posting Date" := WORKDATE;
                ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
                ItemJournalLine."Document No." := 'AJUSTES_STOCK';
                ItemJournalLine."Location Code" := ItemLedgerEntry."Location Code";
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

            end;
        }
    }

    var
        LineNo: Integer;

}

