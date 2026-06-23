report 50166 "Importación Proveedores"
{
    // 07.02.23 vcatalan: Proceso importación Proveedores.

    Caption = 'Importación Proveedores';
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
        TempVendor: Record Vendor temporary;
        VarText: Date;
        Vendor: Record Vendor;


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
            SETFILTER("Row No.", '>%1', 3);
            IF NOT FINDSET THEN
                ERROR(Text61003);
            IF GUIALLOWED THEN
                dlgVentana.OPEN('Importando datos...\\' +
                          'Línea   #1#############\');

            // TempVendor.Reset();
            // TempVendor.Init();
            REPEAT
                intContador := intContador + 1;
                IF GUIALLOWED THEN
                    dlgVentana.UPDATE(1, intContador);

                CASE "Column No." OF

                    1 /*blob*/ :
                        BEGIN
                            //txt1 := "Cell Value as Text";
                            TempVendor."No." := "Cell Value as Text";

                        END;
                    2 /*blob*/ :
                        BEGIN
                            //txt2 := "Cell Value as Text";
                            TempVendor.Name := "Cell Value as Text";
                        END;
                    3 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Search Name" := "Cell Value as Text";
                        END;
                    4 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Name 2" := "Cell Value as Text";
                        END;
                    5 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor.Address := "Cell Value as Text";
                        END;
                    6 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Address 2" := "Cell Value as Text";
                        END;
                    7 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor.City := "Cell Value as Text";

                        END;
                    8 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor.Contact := "Cell Value as Text";
                        END;
                    9 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Phone No." := "Cell Value as Text";
                        END;
                    10 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Telex No." := "Cell Value as Text";
                        END;

                    11 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Our Account No." := "Cell Value as Text";
                        END;
                    12 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Vendor Posting Group" := "Cell Value as Text";
                        END;
                    13 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Currency Code" := "Cell Value as Text";
                        END;
                    14 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Language Code" := "Cell Value as Text";
                        END;
                    15 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Payment Terms Code" := "Cell Value as Text";
                        END;
                    16 /*blob*/ :
                        BEGIN
                            TempVendor."Shipment Method Code" := "Cell Value as Text";
                        END;

                    17 /*blob*/ :
                        BEGIN
                            TempVendor."Invoice Disc. Code" := "Cell Value as Text";
                        END;

                    18 /*blob*/ :
                        BEGIN
                            TempVendor."Country/Region Code" := "Cell Value as Text";
                        END;
                    19 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempVendor.Blocked, "Cell Value as Text");
                        END;
                    20 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Pay-to Vendor No." := "Cell Value as Text";
                        END;
                    21 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Payment Method Code" := "Cell Value as Text";
                        END;
                    22 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempVendor."Last Date Modified", "Cell Value as Text");
                        END;
                    23 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            evaluate(TempVendor."Prices Including VAT", "Cell Value as Text");
                        END;
                    24 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Fax No." := "Cell Value as Text";
                        END;
                    25 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."VAT Registration No." := "Cell Value as Text";
                        END;
                    26 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Gen. Bus. Posting Group" := "Cell Value as Text";
                        END;
                    27 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Post Code" := "Cell Value as Text";
                        END;
                    28 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor.County := "Cell Value as Text";
                        END;
                    29 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."E-Mail" := "Cell Value as Text";
                        END;
                    30 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Home Page" := "Cell Value as Text";
                        END;
                    31 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."No. Series" := "Cell Value as Text";
                        END;
                    32 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."VAT Bus. Posting Group" := "Cell Value as Text";
                        END;
                    33 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            evaluate(TempVendor."Block Payment Tolerance", "Cell Value as Text");
                        END;
                    34 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Primary Contact No." := "Cell Value as Text";
                        END;
                    35 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Payment Days Code" := "Cell Value as Text";
                        END;
                    36 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempVendor."Non-Paymt. Periods Code" := "Cell Value as Text";
                        END;

                    37 /*Clave*/ :
                        BEGIN
                            //evaluate(datRetest, "Cell Value as Text");
                            TempVendor.Insert();
                            //inicializar
                            TempVendor.Init();

                        END;
                END;


            UNTIL g_recExcelBuf.NEXT = 0;
            IF GUIALLOWED THEN
                dlgVentana.CLOSE;

        END;
        //RECORRER TABLA REAL Y TABLA TEMPORAL
        TempVendor.Reset();
        if TempVendor.FindSet() then begin
            repeat

                if not Vendor.get(TempVendor."No.") then begin
                    Vendor.Init();
                    Vendor.TransferFields(TempVendor);
                    Vendor.Insert();
                end
                else begin
                    //if Vendor.Name = '' then begin
                    Vendor.TransferFields(TempVendor);
                    Vendor.Modify();
                    //end;
                end;
            until TempVendor.Next() = 0;
        end;
        MESSAGE('FIN');

    end;
}

