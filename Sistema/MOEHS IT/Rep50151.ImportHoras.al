report 50151 "Import Horas"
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
        fecha: date;
        seccion: code[20];
        producto: code[20];
        lote: code[20];
        horas: decimal;
        OP: Code[20];
        turno: code[20];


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

                    1 /*fecha*/ :
                        BEGIN
                            Evaluate(fecha, "Cell Value as Text");
                        END;
                    2 /*seccion*/ :
                        BEGIN
                            seccion := "Cell Value as Text";
                        END;
                    3 /*producto*/ :
                        BEGIN
                            producto := "Cell Value as Text";
                        END;

                    4 /*lote*/ :
                        BEGIN
                            lote := "Cell Value as Text";
                        END;
                    5 /*OP*/ :
                        BEGIN
                            OP := "Cell Value as Text";
                        END;
                    6 /*turno*/ :
                        BEGIN
                            turno := "Cell Value as Text";
                        END;
                    7 /*Cantidad*/ :
                        BEGIN
                            evaluate(horas, "Cell Value as Text");
                            CreateJournal(fecha, seccion, producto, lote, OP, turno, horas);

                        END;
                END;
            UNTIL g_recExcelBuf.NEXT = 0;
            IF GUIALLOWED THEN
                dlgVentana.CLOSE;

        END;
        MESSAGE('FIN');

    end;

    procedure CreateJournal(fecha: Date; seccion: Code[20]; producto: code[20]; lote: code[20]; OP: code[20]; turno: code[20]; horas: Decimal)
    var
        LineNo: Integer;
        LineNo2: Integer;
        ProductionOrder: Record "Production Order";
        HorasDecimal: Decimal;
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        ConfFab: Record "Manufacturing Setup";
        ItemJnlLine: record "Item Journal Line";
        ProdOrderChangeStatusBulk: Codeunit ProdOrderChangeStatusBulk;
        ProdOrderStatusManagement: Codeunit "Prod. Order Status Management";
        blnOpen: Boolean;
        NewProductionOrderStatusLocal: Enum "Production Order Status";
        NewPostingDateLocal: Date;
        NewUpdateUnitCostLocal: Boolean;
        NewFinishOrderWithoutOutput: Boolean;
    begin
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", OP);
        ProductionOrder.FindLast();
        if ProductionOrder.Status = ProductionOrder.status::Finished then begin
            ProductionOrder.Reopened := false;
            ProductionOrder.Modify();
            ProdOrderStatusManagement.ReopenFinishedProdOrder(ProductionOrder);
            blnOpen := true;
        end;


        IF OP <> '' THEN begin
            ConfFab.Get();
            LineNo += 10000;
            ItemJnlLine.Init;
            ItemJnlLine."Journal Template Name" := 'SALIDA';
            ItemJnlLine."Journal Batch Name" := 'GENERICO';
            ItemJnlLine."Line No." := LineNo;
            ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Output;
            ItemJnlLine.VALIDATE("Posting Date", fecha);
            itemjnlline.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine."Prod. Order No." := OP;
            ItemJnlLine.VALIDATE("Order No.", OP);

            ProductionOrder.Reset();
            ProductionOrder.SetRange("No.", OP);
            ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
            if ProductionOrder.FindFirst() then begin
                ItemJnlLine.Validate("Item No.", ProductionOrder."Source No.");
                ProdOrderLine.SetFilterByReleasedOrderNo(OP);
                ProdOrderLine.SetRange("Item No.", ProductionOrder."Source No.");
                if ProdOrderLine.FindFirst then begin
                    ItemJnlLine.Validate("Routing No.", ProdOrderLine."Routing No.");
                    ItemJnlLine.Validate("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                    ProdOrderRoutingLine.Reset();
                    ProdOrderRoutingLine.SetRange(Status, ProdOrderRoutingLine.Status::Released);
                    ProdOrderRoutingLine.SetRange("Prod. Order No.", OP);
                    ProdOrderRoutingLine.SetRange("Routing No.", ProdOrderLine."Routing No.");
                    ProdOrderRoutingLine.SetRange("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                    if ProdOrderRoutingLine.FindFirst() then
                        ItemJnlLine.VALIDATE("Operation No.", ProdOrderRoutingLine."Operation No.");
                end;
            end;
            ItemJnlLine.VALIDATE(Type, ItemJnlLine.type::"Work Center");
            Itemjnlline.VALIDATE("No.", seccion);
            ItemJnlLine.VALIDATE("Run Time (Base)", horas);
            ItemJnlLine.Validate(Turno, turno);
            ItemJnlLine.VALIDATE("Order Line No.", 10000);
            ItemJnlline.Insert();


            ItemJnlLine.Reset();
            ItemJnlLine.SetRange("Journal Template Name", 'SALIDA');
            ItemJnlLine.SetRange("Journal Batch Name", 'GENERICO');
            IF ItemJnlLine.FINDSET THEN BEGIN
                CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", ItemJnlLine)
            end;




        end;

        if blnOpen then begin
            ProductionOrder.Reset();
            ProductionOrder.SetRange("No.", OP);
            ProductionOrder.FindLast();
            NewPostingDateLocal := WorkDate();
            NewUpdateUnitCostLocal := false;
            NewFinishOrderWithoutOutput := false;
            //ProdOrderStatusManagement.ChangeStatusWithSelectionFilter(ProductionOrder);
            ProdOrderStatusManagement.ChangeProdOrderStatus(ProductionOrder, NewProductionOrderStatusLocal::Finished, NewPostingDateLocal, NewUpdateUnitCostLocal);
            // ProdOrderChangeStatusBulk.SetParameters(NewProductionOrderStatusLocal::Finished, NewPostingDateLocal, NewUpdateUnitCostLocal, NewFinishOrderWithoutOutput);
            // ProdOrderChangeStatusBulk.Run(ProductionOrder);
        end;

    end;
}

