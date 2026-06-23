report 50164 "Importación Clientes"
{
    // 1448 30.10.19 vcatalan: Proceso importación Dosieres.

    Caption = 'Importación Clientes';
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
        TempCustomer: Record Customer temporary;
        Customer: Record Customer;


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


            REPEAT
                intContador := intContador + 1;
                IF GUIALLOWED THEN
                    dlgVentana.UPDATE(1, intContador);

                CASE "Column No." OF

                    1 /*blob*/ :
                        BEGIN
                            //txt1 := "Cell Value as Text";
                            TempCustomer."No." := "Cell Value as Text";

                        END;
                    2 /*blob*/ :
                        BEGIN
                            //txt2 := "Cell Value as Text";
                            TempCustomer.Name := "Cell Value as Text";
                        END;
                    3 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Search Name" := "Cell Value as Text";
                        END;
                    4 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Name 2" := "Cell Value as Text";
                        END;
                    5 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.Address := "Cell Value as Text";
                        END;
                    6 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Address 2" := "Cell Value as Text";
                        END;
                    7 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.City := "Cell Value as Text";
                        END;
                    8 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.Contact := "Cell Value as Text";
                        END;
                    9 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Phone No." := "Cell Value as Text";
                        END;
                    10 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Telex No." := "Cell Value as Text";
                        END;
                    11 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Our Account No." := "Cell Value as Text";
                        END;
                    12 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Credit Limit (LCY)", "Cell Value as Text");
                        END;
                    13 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Customer Posting Group" := "Cell Value as Text";
                        END;
                    14 /*blob*/ :
                        BEGIN
                            TempCustomer."Currency Code" := "Cell Value as Text";
                        END;
                    15 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Language Code" := "Cell Value as Text";
                        END;
                    16 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Payment Terms Code" := "Cell Value as Text";
                        END;
                    17 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Salesperson Code" := "Cell Value as Text";
                        END;
                    18 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Shipment Method Code" := "Cell Value as Text";
                        END;
                    19 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Shipping Agent Code" := "Cell Value as Text";
                        END;
                    20 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Invoice Disc. Code" := "Cell Value as Text";
                        END;
                    21 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Country/Region Code" := "Cell Value as Text";
                        END;
                    22 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Print Statements", "Cell Value as Text");
                        END;
                    23 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Bill-to Customer No." := "Cell Value as Text";
                        END;
                    24 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Payment Method Code" := "Cell Value as Text";
                        END;
                    25 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Application Method", "Cell Value as Text");
                        END;
                    26 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Location Code" := "Cell Value as Text";
                        END;
                    27/*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Fax No." := "Cell Value as Text";
                        END;
                    28 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."VAT Registration No." := "Cell Value as Text";
                        END;
                    29 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Gen. Bus. Posting Group" := "Cell Value as Text";
                        END;
                    30 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Post Code" := "Cell Value as Text";
                        END;
                    31 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.County := "Cell Value as Text";
                        END;
                    32 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."E-Mail" := "Cell Value as Text";
                        END;
                    33 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Home Page" := "Cell Value as Text";
                        END;
                    34 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."No. Series" := "Cell Value as Text";
                        END;
                    35 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Tax Area Code" := "Cell Value as Text";
                        END;
                    36 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."VAT Bus. Posting Group" := "Cell Value as Text";
                        END;
                    37 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Block Payment Tolerance", "Cell Value as Text");
                        END;
                    38 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Preferred Bank Account Code" := "Cell Value as Text";
                        END;
                    39 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Primary Contact No." := "Cell Value as Text";
                        END;
                    40 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Allow Line Disc.", "Cell Value as Text");
                        END;
                    41 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Payment Days Code" := "Cell Value as Text";
                        END;
                    42 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Non-Paymt. Periods Code" := "Cell Value as Text";
                        END;
                    43 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Extended Name" := "Cell Value as Text";
                        END;
                    44 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Receivable bank" := "Cell Value as Text";
                        END;
                    45 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.LogMark := "Cell Value as Text";
                        END;
                    46 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Logistics Request" := "Cell Value as Text";
                        END;
                    47 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Logistics Request Inside" := "Cell Value as Text";
                        END;
                    48 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Cód. dirección envío predet." := "Cell Value as Text";
                        END;
                    49 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Address 3" := "Cell Value as Text";
                        END;
                    50 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer.Identificador := "Cell Value as Text";
                        END;
                    51 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Phone No. 2" := "Cell Value as Text";
                        END;
                    52 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            Evaluate(TempCustomer."Bloqueado Lanzar", "Cell Value as Text");
                        END;
                    53 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Area Manager" := "Cell Value as Text";
                        END;
                    54 /*blob*/ :
                        BEGIN
                            //txt3 := "Cell Value as Text";
                            TempCustomer."Customer Group Code" := "Cell Value as Text";
                        END;
                    55 /*Clave*/ :
                        BEGIN

                            //evaluate(datRetest, "Cell Value as Text");
                            TempCustomer.Insert();
                            TempCustomer.Init();

                        END;
                END;


            UNTIL g_recExcelBuf.NEXT = 0;
            IF GUIALLOWED THEN
                dlgVentana.CLOSE;

        END;
        //RECORRER TABLA REAL Y TABLA TEMPORAL
        TempCustomer.Reset();
        if TempCustomer.FindSet() then begin
            repeat

                if not Customer.get(TempCustomer."No.") then begin
                    Customer.Init();
                    Customer.TransferFields(TempCustomer);
                    Customer.Insert();
                end
                else begin
                    //if Customer.Name = '' then begin
                    Customer.TransferFields(TempCustomer);
                    Customer.Modify();
                    //end;
                end;
            until TempCustomer.Next() = 0;
        end;
        MESSAGE('FIN');

    end;
}

