report 50161 "Import Inventory Variantes"
{
    // 1448 30.10.19 vcatalan: Proceso importación Dosieres.

    Caption = 'Importación Excel';
    ProcessingOnly = true;

    dataset
    {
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
                    group("Import from")
                    {
                        Caption = 'Import from';
                        field(g_texFileName; g_texFileName)
                        {
                            Caption = 'Workbook File Name';

                            trigger OnAssistEdit()
                            begin
                                UploadFile;
                            end;

                            trigger OnValidate()
                            begin
                                UploadFile;
                            end;
                        }
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        g_recExcelBuf.DELETEALL;
        MESSAGE('Proceso finalizado');
    end;

    trigger OnPreReport()
    begin
        ReadExcelSheet;
        ImportarDatos;
    end;

    var
        g_datPostingDate: Date;
        g_recItemJnlBatch: Record 233;
        g_cduNoSeriesMgt: Codeunit 396;
        g_recExcelBuf: Record 370 temporary;
        g_texFileName: Text;
        g_texFileServerName: Text;
        g_texSheetName: Text;
        g_recItemJnlLine: Record 83;
        g_codNextDocNo: Code[20];
        Text61000: Label 'Import Excel File';
        Text61001: Label 'You are not selected file.';
        Text61002: Label 'You are not selected any sheets.';
        Text61003: Label 'Excel without content.';
        Text61004: Label 'Enter the document no.';
        Text61005: Label 'Enter the posting date.';
        ExcelFileExtensionTok: Label '.xlsx', Locked = true;


    local procedure ValidatePostingDate()
    begin
        g_recItemJnlBatch.GET(g_recItemJnlLine."Journal Template Name", g_recItemJnlLine."Journal Batch Name");
        IF g_recItemJnlBatch."No. Series" = '' THEN
            g_codNextDocNo := ''
        ELSE BEGIN
            g_codNextDocNo := g_cduNoSeriesMgt.GetNextNo(g_recItemJnlBatch."No. Series", g_datPostingDate, FALSE);
            CLEAR(g_cduNoSeriesMgt);
        END;
    end;

    local procedure UploadFile()
    var
        cduFileMgt: Codeunit 419;
    begin
        g_texFileServerName := cduFileMgt.UploadFile(Text61000, ExcelFileExtensionTok);
        g_texFileName := cduFileMgt.GetFileName(g_texFileServerName);
    end;

    local procedure ReadExcelSheet()
    begin
        IF g_texFileServerName = '' THEN
            ERROR(Text61001);

        g_texSheetName := g_recExcelBuf.SelectSheetsName(g_texFileServerName);
        IF g_texSheetName = '' THEN
            ERROR(Text61002);

        g_recExcelBuf.OpenBook(g_texFileServerName, g_texSheetName);
        g_recExcelBuf.ReadSheet;
    end;

    local procedure FormatData(TextToFormat: Text[250]): Text[250]
    var
        FormatInteger: Integer;
        FormatDecimal: Decimal;
        FormatDate: Date;
    begin
        CASE TRUE OF
            EVALUATE(FormatInteger, TextToFormat):
                EXIT(FORMAT(FormatInteger));
            EVALUATE(FormatDecimal, TextToFormat):
                EXIT(FORMAT(FormatDecimal));
            EVALUATE(FormatDate, TextToFormat):
                EXIT(FORMAT(FormatDate));
            ELSE
                EXIT(TextToFormat);
        END;
    end;

    local procedure ImportarDatos()
    var
        dlgVentana: Dialog;
        DeliverySpecipications: Record 50072;
        intContador: integer;
        codClave: Code[20];
        txt1: Text;
        txt2: text;
        txt3: text;
        txtFin: Text;
        OutStream: OutStream;
        lot: code[50];
        item: code[20];
        codvariant: code[10];
        datRetest: date;
        rec6505: record 6505;
        coste: decimal;
        cantidad: decimal;
        ItemJournalLine: record "Item Journal Line";
        LotNoInformationOld: record "Lot No. Information";
        LotNoInformationNew: record "Lot No. Information";
        LineNo: integer;
        recItem: record item;
        ReservationEntry: record "Reservation Entry";
        intEntry: Integer;
        almacen: code[10];
        blnBloqueado: Boolean;

    begin
        WITH g_recExcelBuf DO BEGIN
            SETFILTER("Row No.", '>%1', 1);
            IF NOT FINDSET THEN
                ERROR(Text61003);
            IF GUIALLOWED THEN
                dlgVentana.OPEN('Importando datos...\\' +
                          'Línea   #1#############\');

            LineNo := 10000;
            REPEAT
                intContador := intContador + 1;
                IF GUIALLOWED THEN
                    dlgVentana.UPDATE(1, intContador);

                CASE "Column No." OF

                    1 /*producto*/ :
                        BEGIN
                            item := "Cell Value as Text";
                        END;
                    2 /*variante*/ :
                        BEGIN
                            codvariant := "Cell Value as Text";
                        END;
                    3 /*lote*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            lot := "Cell Value as Text";
                        END;

                    4 /*lote*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            almacen := "Cell Value as Text";
                        END;

                    5 /*Cantidad*/ :
                        BEGIN
                            blnBloqueado := false;
                            evaluate(Cantidad, "Cell Value as Text");
                            recItem.GET(item);
                            if recItem.Blocked then begin
                                recItem.Blocked := false;
                                recItem.Modify();
                                blnBloqueado := true;
                            end;

                            //ajuste negativo
                            ItemJournalLine.INIT;
                            ItemJournalLine."Journal Template Name" := 'PRODUCTO';
                            ItemJournalLine."Journal Batch Name" := 'GENERICO';
                            ItemJournalLine."Line No." := LineNo;
                            ItemJournalLine.VALIDATE("Item No.", item);
                            ItemJournalLine."Posting Date" := WORKDATE;
                            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
                            ItemJournalLine."Document No." := 'Carga_INICIAL2';
                            ItemJournalLine."Location Code" := almacen;
                            if almacen = 'MOEHS' THEN
                                ItemJournalLine."Bin Code" := 'GENERAL';
                            ItemJournalLine.VALIDATE(Quantity, cantidad);
                            recItem.GET(ItemJournalLine."Item No.");
                            ItemJournalLine."Unit Cost" := recItem."Unit Cost";
                            ItemJournalLine."Variant Code" := '';
                            ItemJournalLine.INSERT;

                            IF lot <> '' THEN BEGIN
                                ReservationEntry.reset;
                                ReservationEntry.FindLast();
                                intEntry := ReservationEntry."Entry No." + 1;

                                ReservationEntry.INIT;
                                ReservationEntry."Entry No." := intEntry;
                                intEntry += 1;

                                ReservationEntry.Positive := false;
                                ReservationEntry."Item No." := item;
                                ReservationEntry."Location Code" := ItemJournalLine."Location Code";
                                ReservationEntry."Quantity (Base)" := -cantidad;
                                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                                ReservationEntry.Description := recItem.Description;
                                ReservationEntry."Creation Date" := WORKDATE;
                                ReservationEntry."Source Type" := 83;
                                ReservationEntry."Source Subtype" := 3;
                                ReservationEntry."Source ID" := 'PRODUCTO';
                                ReservationEntry."Source Batch Name" := 'GENERICO';
                                ReservationEntry."Source Ref. No." := LineNo;
                                ReservationEntry."Expected Receipt Date" := WORKDATE;
                                ReservationEntry."Created By" := 'MOEHS\DSOLANELLAS';
                                ReservationEntry."Qty. per Unit of Measure" := 1;
                                ReservationEntry.Quantity := -cantidad;
                                ReservationEntry."Qty. to Handle (Base)" := -cantidad;
                                ReservationEntry."Qty. to Invoice (Base)" := -cantidad;
                                ReservationEntry."Quantity Invoiced (Base)" := 0;
                                ReservationEntry."Lot No." := lot;
                                ReservationEntry."Variant Code" := '';
                                ReservationEntry.Correction := FALSE;
                                ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                                ReservationEntry.INSERT;
                            end;
                            LineNo += 10000;

                            //ajuste positivo
                            LotNoInformationOld.GET(item, '', lot);
                            LotNoInformationNew.INIT;
                            LotNoInformationNew.TRANSFERFIELDS(LotNoInformationOld);
                            LotNoInformationNew."Variant Code" := codvariant;
                            LotNoInformationNew."fecha de creación" := WORKDATE;
                            LotNoInformationNew."hora de creación" := TIME;
                            LotNoInformationOld.CALCFIELDS(Inventory);
                            LotNoInformationNew.Quantity := LotNoInformationOld.Inventory;
                            IF LotNoInformationNew.INSERT THEN;

                            ItemJournalLine.INIT;
                            ItemJournalLine."Journal Template Name" := 'PRODUCTO';
                            ItemJournalLine."Journal Batch Name" := 'GENERICO';
                            ItemJournalLine."Line No." := LineNo;
                            ItemJournalLine.VALIDATE("Item No.", item);
                            ItemJournalLine."Posting Date" := WORKDATE;
                            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
                            ItemJournalLine."Document No." := 'Carga_INICIAL2';
                            ItemJournalLine."Location Code" := almacen;
                            IF almacen = 'MOEHS' THEN
                                ItemJournalLine."Bin Code" := 'GENERAL';
                            ItemJournalLine.VALIDATE(Quantity, cantidad);
                            recItem.GET(ItemJournalLine."Item No.");
                            ItemJournalLine."Unit Cost" := recItem."Unit Cost";
                            ItemJournalLine."Variant Code" := codvariant;
                            ItemJournalLine.INSERT;

                            IF lot <> '' THEN BEGIN
                                ReservationEntry.reset;
                                ReservationEntry.FindLast();
                                intEntry := ReservationEntry."Entry No." + 1;

                                ReservationEntry.INIT;
                                ReservationEntry."Entry No." := intEntry;
                                ReservationEntry.Positive := TRUE;
                                ReservationEntry."Item No." := item;
                                ReservationEntry."Location Code" := ItemJournalLine."Location Code";
                                ReservationEntry."Quantity (Base)" := cantidad;
                                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                                ReservationEntry.Description := recItem.Description;
                                ReservationEntry."Creation Date" := WORKDATE;
                                ReservationEntry."Source Type" := 83;
                                ReservationEntry."Source Subtype" := 2;
                                ReservationEntry."Source ID" := 'PRODUCTO';
                                ReservationEntry."Source Batch Name" := 'GENERICO';
                                ReservationEntry."Source Ref. No." := LineNo;
                                ReservationEntry."Expected Receipt Date" := WORKDATE;
                                ReservationEntry."Created By" := 'MOEHS\DSOLANELLAS';
                                ReservationEntry."Qty. per Unit of Measure" := 1;
                                ReservationEntry.Quantity := cantidad;
                                ReservationEntry."Qty. to Handle (Base)" := cantidad;
                                ReservationEntry."Qty. to Invoice (Base)" := cantidad;
                                ReservationEntry."Quantity Invoiced (Base)" := 0;
                                ReservationEntry."Lot No." := lot;
                                ReservationEntry."Variant Code" := codvariant;
                                ReservationEntry.Correction := FALSE;
                                ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                                ReservationEntry.INSERT;
                            end;
                            LineNo += 10000;
                            if blnBloqueado then begin
                                recItem.Blocked := true;
                                recItem.Modify();
                            end;
                        END;
                END;
            UNTIL g_recExcelBuf.NEXT = 0;
            IF GUIALLOWED THEN
                dlgVentana.CLOSE;

        END;
        MESSAGE('FIN');

    end;
}

