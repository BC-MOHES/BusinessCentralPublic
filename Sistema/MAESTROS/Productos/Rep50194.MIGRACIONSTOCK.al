report 50194 "MIGRACION STOCK"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Inventory Overview"; "Inventory Overview")
        {

            trigger OnAfterGetRecord()
            var
                LotNoInformation: Record 6505;
                Item: Record 27;
                ItemVariant: Record 5401;
            begin
                // IF LotNoInformation.GET("Inventory Overview"."Item No.","Inventory Overview"."Variant Code","Inventory Overview"."Lot No.") THEN BEGIN
                // LotNoInformationMIGRACION.INIT;
                // LotNoInformationMIGRACION.TRANSFERFIELDS(LotNoInformation);
                // LotNoInformationMIGRACION."fecha de creación" := WORKDATE;
                // LotNoInformationMIGRACION."hora de creación" := TIME;
                // LotNoInformation.CALCFIELDS(Inventory);
                // LotNoInformationMIGRACION.Quantity:=LotNoInformation.Inventory;
                // IF LotNoInformation."Variant Code" = '' THEN BEGIN
                //   ItemVariant.SETRANGE("Item No.",LotNoInformation."Item No.");
                //   IF ItemVariant.FINDFIRST THEN BEGIN
                //     LotNoInformationMIGRACION."Variant Code":=ItemVariant.Code;
                //     VariantCode:=ItemVariant.Code;
                //     END;
                // END;
                // IF LotNoInformationMIGRACION.INSERT THEN;
                // END;

                ItemJournalLineMIGRACION.INIT;
                ItemJournalLineMIGRACION."Journal Template Name" := 'PRODUCTO';
                ItemJournalLineMIGRACION."Journal Batch Name" := 'GENERICO';
                ItemJournalLineMIGRACION."Line No." := LineNo;
                ItemJournalLineMIGRACION."Item No." := "Inventory Overview"."Item No.";

                ItemJournalLineMIGRACION."Posting Date" := WORKDATE;
                ItemJournalLineMIGRACION."Entry Type" := ItemJournalLineMIGRACION."Entry Type"::"Positive Adjmt.";
                ItemJournalLineMIGRACION."Document No." := 'Carga_INICIAL';
                ItemJournalLineMIGRACION."Location Code" := "Inventory Overview"."Location Code";
                IF ItemJournalLineMIGRACION."Location Code" = 'MOEHS' THEN
                    ItemJournalLineMIGRACION."Bin Code" := 'GENERAL';
                //"Inventory Overview".CalcFields("Quantity (Base)");
                "Inventory Overview".CalcFields(ItemQuantity);
                //ItemJournalLineMIGRACION."Quantity (Base)" := "Inventory Overview"."Quantity (Base)";
                //ItemJournalLineMIGRACION.Validate("Quantity (Base)", "Inventory Overview"."Quantity (Base)");
                ItemJournalLineMIGRACION.Validate("Quantity (Base)", "Inventory Overview".ItemQuantity);
                Item.GET(ItemJournalLineMIGRACION."Item No.");
                ItemJournalLineMIGRACION."Unit Cost" := Item."Unit Cost";
                ItemJournalLineMIGRACION."Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
                IF "Inventory Overview"."Variant Code" <> '' THEN
                    ItemJournalLineMIGRACION."Variant Code" := "Inventory Overview"."Variant Code";
                // ELSE
                //   ItemJournalLineMIGRACION."Variant Code" := VariantCode;
                ItemJournalLineMIGRACION.INSERT;

                IF "Inventory Overview"."Lot No." <> '' THEN BEGIN
                    ReservationEntryMIGRACION.INIT;
                    ReservationEntryMIGRACION."Entry No." := EntryNo;
                    ReservationEntryMIGRACION.Positive := TRUE;
                    ReservationEntryMIGRACION."Item No." := "Inventory Overview"."Item No.";
                    ReservationEntryMIGRACION."Location Code" := "Inventory Overview"."Location Code";
                    //ReservationEntryMIGRACION."Quantity (Base)" := "Inventory Overview"."Quantity (Base)";
                    ReservationEntryMIGRACION."Quantity (Base)" := "Inventory Overview".ItemQuantity;
                    ReservationEntryMIGRACION."Reservation Status" := ReservationEntryMIGRACION."Reservation Status"::Prospect;
                    ReservationEntryMIGRACION.Description := Item.Description;
                    ReservationEntryMIGRACION."Creation Date" := WORKDATE;
                    //ReservationEntryMIGRACION."Transferred from Entry No."
                    ReservationEntryMIGRACION."Source Type" := 83;
                    ReservationEntryMIGRACION."Source Subtype" := 2;
                    ReservationEntryMIGRACION."Source ID" := 'PRODUCTO';
                    ReservationEntryMIGRACION."Source Batch Name" := 'GENERICO';
                    //ReservationEntryMIGRACION."Source Prod. Order Line"
                    ReservationEntryMIGRACION."Source Ref. No." := LineNo;
                    //ReservationEntryMIGRACION."Item Ledger Entry No."
                    ReservationEntryMIGRACION."Expected Receipt Date" := WORKDATE;
                    //ReservationEntryMIGRACION."Shipment Date"
                    //ReservationEntryMIGRACION."Serial No."
                    ReservationEntryMIGRACION."Created By" := USERID;
                    //ReservationEntryMIGRACION."Changed By"
                    ReservationEntryMIGRACION."Qty. per Unit of Measure" := 1;
                    ReservationEntryMIGRACION.Quantity := "Inventory Overview".ItemQuantity;
                    //ReservationEntryMIGRACION.Binding
                    ReservationEntryMIGRACION."Qty. to Handle (Base)" := "Inventory Overview".ItemQuantity;
                    ReservationEntryMIGRACION."Qty. to Invoice (Base)" := "Inventory Overview".ItemQuantity;
                    ReservationEntryMIGRACION."Quantity Invoiced (Base)" := 0;
                    ReservationEntryMIGRACION."Lot No." := "Inventory Overview"."Lot No.";
                    ReservationEntryMIGRACION."Variant Code" := ItemJournalLineMIGRACION."Variant Code";
                    ReservationEntryMIGRACION.Correction := FALSE;
                    ReservationEntryMIGRACION."Item Tracking" := ReservationEntryMIGRACION."Item Tracking"::"Lot No.";
                    ReservationEntryMIGRACION.INSERT;
                END;
                LineNo += 10000;
                EntryNo += 1;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('SE ACABÓ');
            end;

            trigger OnPreDataItem()
            begin
                LineNo := 10000;
                ReservationEntryMIGRACION.reset;
                if ReservationEntryMIGRACION.FindLast() then
                    EntryNo := ReservationEntryMIGRACION."Entry No." + 1
                else
                    EntryNo := 1;
            end;
        }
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

    var
        ReservationEntryMIGRACION: Record "Reservation Entry";
        LotNoInformationMIGRACION: Record "Lot No. Information";
        ItemJournalLineMIGRACION: Record "Item Journal Line";
        LineNo: Integer;
        EntryNo: Integer;
        VariantCode: Code[30];
}

