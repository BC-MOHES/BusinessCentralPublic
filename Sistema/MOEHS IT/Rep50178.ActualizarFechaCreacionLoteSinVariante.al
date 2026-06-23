report 50178 "Import Fecha lote sin variante"
{
    // 1448 30.10.19 vcatalan: Proceso importación Dosieres.

    Caption = 'Import Fecha creación lote sin variante';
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
        TempRelacion: Record 5054 temporary;
        Relacion: Record 5054;

        TempLote: Record "Lot No. Information" temporary;
        Lote: Record "Lot No. Information";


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


    begin
        WITH g_recExcelBuf DO BEGIN
            SETFILTER("Row No.", '>%1', 1);
            IF NOT FINDSET THEN
                ERROR(Text61003);
            IF GUIALLOWED THEN
                dlgVentana.OPEN('Importando datos...\\' +
                          'Línea   #1#############\');


            REPEAT
                intContador := intContador + 1;
                IF GUIALLOWED THEN
                    dlgVentana.UPDATE(1, intContador);

                CASE "Column No." OF

                    1 /*blob*/ :
                        BEGIN
                            //txt1 := "Cell Value as Text";
                            //TempRelacion."Contact No." := "Cell Value as Text";
                            TempLote."Item No." := "Cell Value as Text";

                        END;
                    2 /*blob*/ :
                        BEGIN
                            //txt2 := "Cell Value as Text";
                            //TempRelacion."Business Relation Code" := "Cell Value as Text";
                            TempLote."Variant Code" := "Cell Value as Text";
                        END;
                    3 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            //Evaluate(TempRelacion."Link to Table", "Cell Value as Text");
                            TempLote."Lot No." := "Cell Value as Text";
                        END;
                    4 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempLote."Fecha de creación", "Cell Value as Text");
                            TempLote.Insert();
                            TempLote.Init();
                        END;



                END;


            UNTIL g_recExcelBuf.NEXT = 0;
            IF GUIALLOWED THEN
                dlgVentana.CLOSE;

        END;
        //RECORRER TABLA REAL Y TABLA TEMPORAL
        // TempRelacion.Reset();
        // if TempRelacion.FindSet() then begin
        //     repeat

        //         if not Relacion.get(TempRelacion."Contact No.", TempRelacion."Business Relation Code") then begin
        //             Relacion.Init();
        //             Relacion.TransferFields(TempRelacion);
        //             Relacion.Insert();
        //         end else begin
        //             Relacion.TransferFields(TempRelacion);
        //             Relacion.Modify();
        //         end;
        //     until TempRelacion.Next() = 0;
        // end;

        TempLote.Reset();
        if TempLote.FindSet() then begin
            repeat
                Lote.Reset();
                Lote.SetRange("Item No.", TempLote."Item No.");
                Lote.SetRange("Lot No.", TempLote."Lot No.");
                if Lote.FindSet() then begin
                    repeat
                        Lote."Fecha de creación" := TempLote."Fecha de creación";
                        Lote.Modify();
                    until Lote.Next() = 0;
                end;
            until TempLote.Next() = 0;
        end;
        MESSAGE('FIN');

    end;
}