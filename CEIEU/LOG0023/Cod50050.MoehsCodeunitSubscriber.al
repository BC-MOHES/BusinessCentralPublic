codeunit 50050 "Moehs Codeunit Subscriber"
{
    //Q15939 - LOG004 -
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Print", 'OnBeforePrintProformaSalesInvoice', '', false, false)]
    local procedure DocumentPrint_OnBeforePrintProformaSalesInvoice(var SalesHeader: Record "Sales Header"; ReportUsage: Integer; var IsPrinted: Boolean)
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;

    begin
        // if (SalesHeader."Posting No." <> '') or (SalesHeader."Posting No. Series" = '') or (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) then
        //     exit;

        // SalesHeader."Posting No." := NoSeriesMgt.GetNextNo(SalesHeader."Posting No. Series", Today, true);
        // SalesHeader.Modify();
        // Commit();
    end;
    //Q15939 - LOG004 +

    //+Q17181 FIN005
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnBeforeTransferLineToSalesDoc', '', false, false)]
    local procedure SalesGetShipment_OnBeforeInsertInvoiceLineFromShipmentLine(SalesShipmentHeader: Record "Sales Shipment Header"; var SalesHeader: Record "Sales Header")
    begin
        SalesHeader."Salesperson Code" := SalesShipmentHeader."Salesperson Code";
        SalesHeader."2nd Salesperson Code" := SalesShipmentHeader."2nd Salesperson Code";
        SalesHeader."3rt Salesperson Code" := SalesShipmentHeader."3rt Salesperson Code";
        SalesHeader."Importe Seguro (Divisa) New" := SalesShipmentHeader."Importe Seguro (Divisa)";
        SalesHeader.Modify();
    end;
    //-Q17181 FIN005

    //+Q17181 FIN005
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostSalesLineOnBeforeTestUnitOfMeasureCode', '', false, false)]
    local procedure SalesPost_OnPostSalesLineOnBeforeTestUnitOfMeasureCode(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    var
        FOB: Decimal;
        Commission: Decimal;
    begin
        FOB := 0;
        Commission := 0;

        SalesHeader.CalcFields("Importe Seguro (Divisa) New");

        Commission := 1 + ((SalesLine."% Commission Salesperson" + SalesLine."% Commission 2nd Salesperson" + SalesLine."% Commission 3rt Salesperson") / 100);
        FOB := SalesLine."VAT Base Amount" - SalesHeader."Importe Seguro (Divisa) New" - SalesHeader."Gastos Aduana Destino (Euros)" - SalesHeader."Importe Flete (Divisa)";
        if Commission <> 0 then
            FOB := FOB / Commission;

        if SalesLine."% Commission Salesperson" <> 0 then
            SalesLine."Amount Com. Salesperson" := (FOB * SalesLine."% Commission Salesperson") / 100;
        if SalesLine."% Commission 2nd Salesperson" <> 0 then
            SalesLine."Amount Com. 2nd Salesperson" := (FOB * SalesLine."% Commission 2nd Salesperson") / 100;
        if SalesLine."% Commission 3rt Salesperson" <> 0 then
            SalesLine."Amount Com. 3rt Salesperson" := (FOB * SalesLine."% Commission 3rt Salesperson") / 100;
    end;
    //-Q17181 FIN005

    //+Q17181 FIN005
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure SalesPost_OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; SalesInvHdrNo: Code[20]; SalesShptHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GeneralLedgerSetup: Record "General Ledger Setup";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlLineNextNo: Integer;
        Vendor: Record "Vendor";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        Commissions: Decimal;
    begin
        if (SalesInvHdrNo <> '') OR (SalesCrMemoHdrNo <> '') then begin
            GeneralLedgerSetup.Get();
            GenJnlLine.Reset();
            GenJnlLine.SetRange("Journal Template Name", GeneralLedgerSetup."Journal Template Name");
            GenJnlLine.SetRange("Journal Batch Name", GeneralLedgerSetup."Journal Batch Name");
            IF GenJnlLine.FindLast() THEN
                GenJnlLineNextNo := GenJnlLine."Line No.";

            if SalesHeader."Salesperson Code" <> '' then begin
                Commissions := 0;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin //FIN005_001
                    SalesInvoiceLine.Reset();
                    SalesInvoiceLine.SetRange("Document No.", SalesInvHdrNo);
                    if SalesInvoiceLine.FindSet() then
                        repeat
                            Commissions += SalesInvoiceLine."Amount Com. Salesperson";
                        until SalesInvoiceLine.Next = 0;
                    //+Q19922
                    if SalesInvoiceHeader.get(SalesInvHdrNo) then
                        if SalesInvoiceHeader."Currency Code" <> '' then
                            if SalesInvoiceHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesInvoiceHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922
                end;
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHdrNo);
                    if SalesCrMemoLine.FindSet() then
                        repeat
                            Commissions += SalesCrMemoLine."Amount Com. Salesperson";
                        until SalesCrMemoLine.Next = 0;
                    //+Q19922
                    if SalesCrMemoHeader.get(SalesCrMemoHdrNo) then
                        if SalesCrMemoHeader."Currency Code" <> '' then
                            if SalesCrMemoHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesCrMemoHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922

                end;
                //FIN005_001 +



                GenJnlLineNextNo := GenJnlLineNextNo + 10000;

                SalespersonPurchaser.Get(SalesHeader."Salesperson Code");
                Vendor.Get(SalespersonPurchaser."Vendor No.");

                Clear(GenJnlLine);
                GenJnlLine.Init();
                GenJnlLine."Line No." := GenJnlLineNextNo;
                GenJnlLine."Journal Template Name" := GeneralLedgerSetup."Journal Template Name";
                GenJnlLine."Journal Batch Name" := GeneralLedgerSetup."Journal Batch Name";
                //Q18002 FIN005-002 -                
                GenJnlLine."Posting Date" := CalcDate('<CM>', WorkDate());
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then
                    GenJnlLine."Document No." := SalesInvHdrNo + '_1';
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
                    GenJnlLine."Document No." := SalesCrMemoHdrNo + '_1';
                //FIN005_001 +
                //Q18002 FIN005-002 +
                GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
                GenJnlLine.VALIDATE("Account No.", Vendor."Commission expense account");
                //Q18002 FIN005-002 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesInvHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, Commissions);
                end;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesCrMemoHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, -Commissions);
                end;
                //Q18002 FIN005-002 +
                GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
                GenJnlLine."Bal. Account No." := Vendor."Offset provision commission";
                GenJnlLine."Salespers./Purch. Code" := SalesHeader."Salesperson Code";

                GenJnlLine.Insert();

            end;

            if SalesHeader."2nd Salesperson Code" <> '' then begin
                Commissions := 0;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin //FIN005_001
                    SalesInvoiceLine.Reset();
                    SalesInvoiceLine.SetRange("Document No.", SalesInvHdrNo);
                    if SalesInvoiceLine.FindSet() then
                        repeat
                            Commissions += SalesInvoiceLine."Amount Com. 2nd Salesperson";
                        until SalesInvoiceLine.Next = 0;
                    //+Q19922
                    if SalesInvoiceHeader.get(SalesInvHdrNo) then
                        if SalesInvoiceHeader."Currency Code" <> '' then
                            if SalesInvoiceHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesInvoiceHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922
                end;
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHdrNo);
                    if SalesCrMemoLine.FindSet() then
                        repeat
                            Commissions += SalesCrMemoLine."Amount Com. 2nd Salesperson";
                        until SalesCrMemoLine.Next = 0;
                    //+Q19922
                    if SalesCrMemoHeader.get(SalesCrMemoHdrNo) then
                        if SalesCrMemoHeader."Currency Code" <> '' then
                            if SalesCrMemoHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesCrMemoHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922
                end;
                //FIN005_001 +                
                GenJnlLineNextNo := GenJnlLineNextNo + 10000;

                SalespersonPurchaser.Get(SalesHeader."2nd Salesperson Code");
                Vendor.Get(SalespersonPurchaser."Vendor No.");

                Clear(GenJnlLine);
                GenJnlLine.Init();
                GenJnlLine."Line No." := GenJnlLineNextNo;
                GenJnlLine."Journal Template Name" := GeneralLedgerSetup."Journal Template Name";
                GenJnlLine."Journal Batch Name" := GeneralLedgerSetup."Journal Batch Name";
                //Q18002 FIN005-002 -                
                GenJnlLine."Posting Date" := CalcDate('<CM>', WorkDate());
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then
                    GenJnlLine."Document No." := SalesInvHdrNo + '_2';
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
                    GenJnlLine."Document No." := SalesCrMemoHdrNo + '_2';
                //FIN005_001 +
                //Q18002 FIN005-002 +                
                GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
                GenJnlLine.VALIDATE("Account No.", Vendor."Commission expense account");
                //Q18002 FIN005-002 -                
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesInvHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, Commissions);
                end;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesCrMemoHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, -Commissions);
                end;
                //Q18002 FIN005-002 +                
                GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
                GenJnlLine."Bal. Account No." := Vendor."Offset provision commission";
                GenJnlLine."Salespers./Purch. Code" := SalesHeader."2nd Salesperson Code";

                GenJnlLine.Insert();

            end;

            if SalesHeader."3rt Salesperson Code" <> '' then begin
                Commissions := 0;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin //FIN005_001                
                    SalesInvoiceLine.Reset();
                    SalesInvoiceLine.SetRange("Document No.", SalesInvHdrNo);
                    if SalesInvoiceLine.FindSet() then
                        repeat
                            Commissions += SalesInvoiceLine."Amount Com. 3rt Salesperson";
                        until SalesInvoiceLine.Next = 0;
                    //+Q19922
                    if SalesInvoiceHeader.get(SalesInvHdrNo) then
                        if SalesInvoiceHeader."Currency Code" <> '' then
                            if SalesInvoiceHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesInvoiceHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922
                end;
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHdrNo);
                    if SalesCrMemoLine.FindSet() then
                        repeat
                            Commissions += SalesCrMemoLine."Amount Com. 3rt Salesperson";
                        until SalesCrMemoLine.Next = 0;
                    //+Q19922
                    if SalesCrMemoHeader.get(SalesCrMemoHdrNo) then
                        if SalesCrMemoHeader."Currency Code" <> '' then
                            if SalesCrMemoHeader."Currency Factor" <> 0 then
                                Commissions := Commissions / SalesCrMemoHeader."Currency Factor"
                            else
                                Commissions := 0;
                    //-Q19922
                end;
                //FIN005_001 +                  
                GenJnlLineNextNo := GenJnlLineNextNo + 10000;

                SalespersonPurchaser.Get(SalesHeader."3rt Salesperson Code");
                Vendor.Get(SalespersonPurchaser."Vendor No.");

                Clear(GenJnlLine);
                GenJnlLine.Init();
                GenJnlLine."Line No." := GenJnlLineNextNo;
                GenJnlLine."Journal Template Name" := GeneralLedgerSetup."Journal Template Name";
                GenJnlLine."Journal Batch Name" := GeneralLedgerSetup."Journal Batch Name";
                //Q18002 FIN005-002 -                
                GenJnlLine."Posting Date" := CalcDate('<CM>', WorkDate());
                //FIN005_001 -
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then
                    GenJnlLine."Document No." := SalesInvHdrNo + '_3';
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
                    GenJnlLine."Document No." := SalesCrMemoHdrNo + '_3';
                //FIN005_001 +
                //Q18002 FIN005-002 +                
                GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
                GenJnlLine.VALIDATE("Account No.", Vendor."Commission expense account");
                //Q18002 FIN005-002 -                
                //Q18002 FIN005-002 -                
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesInvHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, Commissions);
                end;
                if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
                    GenJnlLine.Description := CopyStr(NoSeriesMgt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WORKDATE, TRUE) + ' ' + SalesCrMemoHdrNo + ' ' + SalesHeader."Sell-to Customer Name", 1, 100);
                    GenJnlLine.VALIDATE(Amount, -Commissions);
                end;
                //Q18002 FIN005-002 +   
                //Q18002 FIN005-002 +                
                GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
                GenJnlLine."Bal. Account No." := Vendor."Offset provision commission";
                GenJnlLine."Salespers./Purch. Code" := SalesHeader."3rt Salesperson Code";

                GenJnlLine.Insert();
            end;
        end;
    end;
    //-Q17181 FIN005
    //ALM019 - 
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeModifySalesOrderHeader', '', false, false)]
    local procedure SalesQuotetoOrder_OnbeforeModifySalesOrderHeader(var SalesOrderHeader: Record "Sales Header"; SalesQuoteHeader: Record "Sales Header")
    begin
        SalesOrderHeader."Logistic Request" := SalesQuoteHeader."Logistic Request";
        SalesOrderHeader."Location Request" := SalesQuoteHeader."Location Request";
        SalesOrderHeader."Laboratoy Request" := SalesQuoteHeader."Laboratoy Request";
    end;
    //ALM019 + 

    //+Q18249 LOG0023
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterReleaseSalesDoc', '', false, false)]
    local procedure ReleaseSalesDocument_OnAfterReleaseSalesDoc(var SalesHeader: Record "Sales Header")
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesLine: Record "Sales Line";
        DocumentTexts: Record "Document Texts";
        DocumentTexts2: Record "Document Texts";
        Country: Code[20];
        Item: Code[20];
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
            Country := '';
            SalesLine.Reset();
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.Setrange(Type, SalesLine.Type::Item);
            SalesLine.SetFilter("Shipment No.", '<>%1', '');
            if SalesLine.FindFirst() then begin
                SalesShipmentHeader.Reset();
                SalesShipmentHeader.SetRange("No.", SalesLine."Shipment No.");
                if SalesShipmentHeader.FindFirst() then
                    Country := SalesShipmentHeader."Ship-to Country/Region Code";
            end;

            if Country = '' then
                Country := SalesHeader."Ship-to Country/Region Code";

            Item := '';
            SalesLine.Reset();
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.Setrange(Type, SalesLine.Type::Item);
            if SalesLine.FindFirst() then
                Item := SalesLine."No.";

            DocumentTexts.Reset();
            DocumentTexts.SetRange(Code, SalesHeader."No.");
            DocumentTexts.SetRange(Type, DocumentTexts.Type::Document);
            DocumentTexts.SetRange("Document Type", 'Factura venta');
            if not DocumentTexts.FindFirst() then begin

                if SalesHeader."Sell-to Customer No." <> '' then begin
                    DocumentTexts.Reset();
                    DocumentTexts.SetRange(Type, DocumentTexts.Type::Customer);
                    DocumentTexts.SetRange(Code, SalesHeader."Sell-to Customer No.");
                    if DocumentTexts.FindSet() then
                        repeat
                            DocumentTexts2.Reset();
                            DocumentTexts2.Init();
                            DocumentTexts2.Type := DocumentTexts2.Type::Document;
                            DocumentTexts2."Document Type" := 'Factura venta';
                            DocumentTexts2.Code := SalesHeader."No.";
                            DocumentTexts2.Use := 'Factura';
                            DocumentTexts2.Text := DocumentTexts.Text;
                            DocumentTexts2.Insert(true);
                        until DocumentTexts.Next() = 0;
                end;

                if Item <> '' then begin
                    DocumentTexts.Reset();
                    DocumentTexts.SetRange(Type, DocumentTexts.Type::Item);
                    DocumentTexts.SetRange(Code, Item);
                    // DocumentTexts.SetFilter("Fecha inicio", '<=%1', Today);
                    // DocumentTexts.SetFilter("Fecha fin", '>=%1', Today);
                    if DocumentTexts.FindSet() then
                        repeat
                            DocumentTexts2.Reset();
                            DocumentTexts2.Init();
                            DocumentTexts2.Type := DocumentTexts2.Type::Document;
                            DocumentTexts2."Document Type" := 'Factura venta';
                            DocumentTexts2.Code := SalesHeader."No.";
                            DocumentTexts2.Use := 'Factura';
                            DocumentTexts2.Text := DocumentTexts.Text;
                            DocumentTexts2.Insert(true);
                        until DocumentTexts.Next() = 0;
                end;

                if Country <> '' then begin
                    DocumentTexts.Reset();
                    DocumentTexts.SetRange(Type, DocumentTexts.Type::Country);
                    DocumentTexts.SetRange(Code, Country);
                    if DocumentTexts.FindSet() then
                        repeat
                            DocumentTexts2.Reset();
                            DocumentTexts2.Init();
                            DocumentTexts2.Type := DocumentTexts2.Type::Document;
                            DocumentTexts2."Document Type" := 'Factura venta';
                            DocumentTexts2.Code := SalesHeader."No.";
                            DocumentTexts2.Use := 'Factura';
                            DocumentTexts2.Text := DocumentTexts.Text;
                            DocumentTexts2.Insert(true);
                        until DocumentTexts.Next() = 0;

                end
            end;
        end;
    end;
    //-Q18249 LOG0023  OnBeforeInsertCapLedgEntry(CapLedgEntry, ItemJnlLine);
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCapLedgEntry', '', false, false)]
    local procedure ItemJnlPostLine_OnBeforeInsertCapLedgEntry(var CapLedgEntry: Record "Capacity Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    begin
        CapLedgEntry."Work Group" := ItemJournalLine."Work Group";
    end;

}
