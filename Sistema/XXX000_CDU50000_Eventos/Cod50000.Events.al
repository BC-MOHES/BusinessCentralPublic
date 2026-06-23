codeunit 50000 "Events"
{
    Permissions = TableData "Item Ledger Entry" = rimd,
                  TableData "Sales Shipment Line" = rimd;

    [EventSubscriber(ObjectType::Table, 5405, 'OnBeforeTestNoSeries', '', false, false)]
    local procedure t5405_OnBeforeTestNoSeries(ProductionOrder: Record "Production Order"; MfgSetup: Record "Manufacturing Setup"; var IsHandled: Boolean)
    var
        recMfgSetup: Record "Manufacturing Setup";
    begin
        recMfgSetup.Get();
        ProductionOrder.CalcFields("Order Structure Type");
        if ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"Bottling Structure" then begin
            recMfgSetup.TestField("Bottling Order Nos.");
            IsHandled := true;
        end;
        if ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"re-Bottling Structure" then begin
            recMfgSetup.TestField("re-Bottling Order Nos.");
            IsHandled := true;
        end;



    end;

    [EventSubscriber(ObjectType::Table, 5405, 'OnBeforeGetNoSeriesCode', '', false, false)]
    local procedure t5405_OnBeforeGetNoSeriesCode(var ProductionOrder: Record "Production Order"; MfgSetup: Record "Manufacturing Setup"; var NoSeriesCode: Code[20]; var IsHandled: Boolean)
    var
        recMfgSetup: Record "Manufacturing Setup";
    begin
        recMfgSetup.Get();
        ProductionOrder.CalcFields("Order Structure Type");
        if ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"Bottling Structure" then begin
            NoSeriesCode := MfgSetup."Bottling Order Nos.";
            IsHandled := true;
        end;
        if ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"re-Bottling Structure" then begin
            NoSeriesCode := MfgSetup."re-Bottling Order Nos.";
            IsHandled := true;
        end;


    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Invoice Subform", 'OnBeforeActionEvent', 'GetShipmentLines', false, false)]
    local procedure Page47_OnBeforeActionEvent_GetShipmentLines(var Rec: Record "Sales Line")
    var
        SalesHeader: record "Sales Header";
    begin
        //-001
        SalesHeader.GET(Rec."Document Type", Rec."Document No.");
        SalesHeader.TESTFIELD("Shipping Agent Code");
        //+001
    end;

    //OnCopySalesDocOnAfterCopySalesDocLines
    [EventSubscriber(ObjectType::Codeunit, 6620, 'OnCopySalesDocOnAfterCopySalesDocLines', '', false, false)]
    local procedure Cdu6620_OnCopySalesDocOnAfterCopySalesDocLines(var ToSalesHeader: Record "Sales Header"; FromDocNo: Code[20]; FromDocType: Option; FromSalesHeader: Record "Sales Header")
    var
        Logistica: Record "Logística";
        Editarfactboxrequerimientos: Record "Editar factbox requerimientos";
        Editarfactboxrequerimientos2: Record "Editar factbox requerimientos";
    begin
        IF (FromSalesHeader."Document Type" = FromSalesHeader."Document Type"::Quote) AND (ToSalesHeader."Document Type" = ToSalesHeader."Document Type"::Quote) THEN BEGIN
            IF Editarfactboxrequerimientos.GET(FromSalesHeader."Document Type", FromSalesHeader."No.") THEN BEGIN
                // Editarfactboxrequerimientos.CALCFIELDS("Warehouse Req", "Logistics Req", "QC Req");
                Editarfactboxrequerimientos2.INIT;
                Editarfactboxrequerimientos2."Document Type" := ToSalesHeader."Document Type";
                Editarfactboxrequerimientos2."No." := ToSalesHeader."No.";
                Editarfactboxrequerimientos2."Warehouse Req New" := Editarfactboxrequerimientos."Warehouse Req New";
                Editarfactboxrequerimientos2."Logistics Req New" := Editarfactboxrequerimientos."Logistics Req New";
                Editarfactboxrequerimientos2."QC Req New" := Editarfactboxrequerimientos."QC Req New";
                Editarfactboxrequerimientos2."Client Remarks" := Editarfactboxrequerimientos."Client Remarks";
                IF NOT Editarfactboxrequerimientos2.INSERT THEN
                    Editarfactboxrequerimientos2.MODIFY;
            END;
        END;

    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesCrMemoHeaderInsert', '', false, false)]
    local procedure Cdu80_OnBeforeSalesCrMemoHeaderInsert(var IsHandled: Boolean; CommitIsSuppressed: Boolean; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SalesHeader: Record "Sales Header")
    var
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::"Return Order" then
            SalesCrMemoHeader."Return Order No." := SalesHeader."Nº devolución";
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforeSalesInvHeaderInsert', '', false, false)]
    local procedure Cdu80_OnBeforeSalesInvHeaderInsert(SalesHeader: Record "Sales Header"; var IsHandled: Boolean; var SalesInvHeader: Record "Sales Invoice Header")
    var
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            SalesInvHeader."Order No." := SalesHeader."Nº pedido";
    end;

    [EventSubscriber(ObjectType::Codeunit, 6620, 'OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry', '', false, false)]
    local procedure Cdu6620_OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry(var ToSalesHeader: Record "Sales Header"; FromDocNo: Code[20]; FromDocType: Option)
    var
        Logistica: Record "Logística";
    begin
        ToSalesHeader."Rev. Logistica" := False;
        ToSalesHeader."Pedido preparado" := false;
        ToSalesHeader."Tiene Packing" := false;
        ToSalesHeader."Tiene Prepacking" := false;
        // ToSalesHeader."Shipping Agent Code" := '';
        // ToSalesHeader."Shipping Agent Service Code" := '';
        ToSalesHeader."Pedido Recogido" := false;

    end;

    [EventSubscriber(ObjectType::Codeunit, 6620, 'OnAfterCopySalesHeader', '', false, false)]
    local procedure Cdu6620_OnAfterCopySalesHeader(FromSalesHeader: Record "Sales Header"; OldSalesHeader: Record "Sales Header"; var ToSalesHeader: Record "Sales Header")
    var
        Logistica: Record "Logística";
        DocumentTexts: Record "Document Texts";
        Text001: Label 'There are previous mentions in the order. Do you want to delete them?';
    begin

        //-145
        IF (FromSalesHeader."Document Type" = FromSalesHeader."Document Type"::Order) AND (ToSalesHeader."Document Type" = ToSalesHeader."Document Type"::Invoice) THEN BEGIN
            IF NOT Logistica.GET(Logistica."Document Type"::Order, FromSalesHeader."No.") THEN BEGIN
                Logistica.INIT;
                Logistica."Document Type" := Logistica."Document Type"::Order;
                Logistica."No." := FromSalesHeader."No.";
                Logistica.INSERT;
            END;
            Logistica."Apertura de factura" := TRUE;
            //-179
            Logistica."Nº apertura factura" := ToSalesHeader."No.";
            //+179
            Logistica.MODIFY;
            //-179
            //buscar si ese borrador de factura estaba asignado a otro pedido antes.
            Logistica.RESET;
            Logistica.SETRANGE("Nº apertura factura", ToSalesHeader."No.");
            IF Logistica.FINDSET THEN BEGIN
                REPEAT
                    if Logistica."No." <> FromSalesHeader."No." then begin
                        Logistica."Apertura de factura" := FALSE;
                        Logistica."Nº apertura factura" := '';
                        Logistica.modify;
                    end;
                UNTIL Logistica.NEXT = 0;
                //factura reasignada, borrar textos.
                // DocumentTexts.Reset();
                // DocumentTexts.SETRANGE(Type, DocumentTexts.Type::Document);
                // DocumentTexts.SETRANGE("Document Type", 'Factura venta');
                // DocumentTexts.SETRANGE(Code, ToSalesHeader."No.");                
                // DocumentTexts.DELETEALL;

                DocumentTexts.Reset();
                DocumentTexts.SETRANGE(Type, DocumentTexts.Type::Document);
                DocumentTexts.SETRANGE("Document Type", 'Factura venta');
                DocumentTexts.SETRANGE(Code, ToSalesHeader."No.");
                if not DocumentTexts.isempty then begin
                    IF CONFIRM(Text001, true) then
                        DocumentTexts.DELETEALL;
                end;

            END;
            //+179
            //-216
            ToSalesHeader."Nº pedido" := FromSalesHeader."No.";
            ToSalesHeader."External Document No." := FromSalesHeader."External Document No.";
            ToSalesHeader."Receivable Bank" := FromSalesHeader."Receivable Bank";
            //+216


        END;
        //+145  
    end;

    [EventSubscriber(ObjectType::Page, 43, 'OnAfterActionEvent', 'CalcularFlete', false, false)]

    LOCAL PROCEDURE Page43_OnAfterActionEvent_CalcularFlete(VAR Rec: Record 36);
    var
        Text50004: Label 'Do you confirm that you want to calculate the freight cost?';
    BEGIN

        //-047
        IF CONFIRM(Text50004, TRUE) THEN
            CalcularFlete(Rec);
        //+047
    END;

    [EventSubscriber(ObjectType::Page, 47, 'OnAfterActionEvent', 'GetShipmentLines', false, false)]
    LOCAL PROCEDURE Page47_OnAfterActionEvent_GetShipmentLines(VAR Rec: Record 37);
    VAR
        SalesHeaderFac: Record 36;
        SalesLineFac: Record 37;
        SalesShipmentHeader: record "Sales Shipment Header";
        Logistica: RECORD "Logística";
        CabPedidoVenta: Record "Sales Header";
        SalesLine: Record 37;
        SalesHeader: Record 36;
        ShipmentMethod: Record "Shipment Method";
    BEGIN
        //-001
        //calcular flete :)
        SalesLineFac.Reset();
        SalesLineFac.SETRANGE(SalesLineFac."Document Type", Rec."Document Type");
        SalesLineFac.SETRANGE(SalesLineFac."Document No.", Rec."Document No.");
        SalesLineFac.SETRANGE(SalesLineFac.Type, SalesLineFac.Type::Item);
        IF SalesLineFac.FINDFIRST THEN BEGIN
            SalesHeaderFac.GET(SalesLineFac."Document Type", SalesLineFac."Document No.");
            IF SalesLineFac."Shipment No." <> '' THEN BEGIN
                SalesShipmentHeader.GET(SalesLineFac."Shipment No.");
                CabPedidoVenta.get(CabPedidoVenta."Document Type"::Order, SalesShipmentHeader."Order No.");
                SalesHeaderFac."Quote No." := SalesShipmentHeader."Quote No.";
                SalesHeaderFac."Nº pedido" := SalesShipmentHeader."Order No.";

                if SalesLineFac."Transport Method" <> 'TIR' then begin
                    SalesHeaderFac."Importe Flete (Divisa)" := CabPedidoVenta."Importe Flete (Divisa)";
                    SalesHeaderFac."Importe Flete" := CabPedidoVenta."Importe Flete";
                    SalesHeaderFac.MODIFY;
                end
                else begin
                    //DEPENDIENDO DEL CÓDIGO QUE HAY EN LA FACTURA SE HACE EL CÁLCULO O QUEDA A 0
                    ShipmentMethod.Reset();
                    ShipmentMethod.SetRange(Code, SalesHeaderFac."Shipment Method Code");
                    if ShipmentMethod.FindFirst() then begin
                        if ShipmentMethod."Freight calculation" then
                            CalcularFlete(SalesHeaderFac);
                    end;
                end;

                IF NOT Logistica.GET(Logistica."Document Type"::Order, SalesShipmentHeader."Order No.") THEN BEGIN
                    Logistica.INIT;
                    Logistica."Document Type" := Logistica."Document Type"::Order;
                    Logistica."No." := SalesShipmentHeader."Order No.";
                    Logistica.INSERT;
                END;
                Logistica."Emisión factura" := TRUE;
                Logistica.MODIFY;




            end;

        end;


        //-048
        //Traer Nº Oferta y Nº pedido.
        COMMIT;
        SalesLine.SETRANGE(SalesLine."Document Type", Rec."Document Type");
        SalesLine.SETRANGE(SalesLine."Document No.", Rec."Document No.");
        SalesLine.SETRANGE(SalesLine.Type, SalesLine.Type::Item);
        IF SalesLine.FINDFIRST THEN BEGIN
            SalesHeader.GET(SalesLine."Document Type", SalesLine."Document No.");
            IF SalesLine."Shipment No." <> '' THEN BEGIN
                SalesShipmentHeader.GET(SalesLine."Shipment No.");
                SalesHeader."Quote No." := SalesShipmentHeader."Quote No.";
                SalesHeader."Nº pedido" := SalesShipmentHeader."Order No.";
                SalesHeader.MODIFY;
                //-145
                IF NOT Logistica.GET(Logistica."Document Type"::Order, SalesShipmentHeader."Order No.") THEN BEGIN
                    Logistica.INIT;
                    Logistica."Document Type" := Logistica."Document Type"::Order;
                    Logistica."No." := SalesShipmentHeader."Order No.";
                    Logistica.INSERT;
                END;
                Logistica."Emisión factura" := TRUE;
                Logistica.MODIFY;
                //+145.
                SalesLine."Nº Pedido Invoice" := SalesShipmentHeader."Order No.";
                //Calcular importe seguro (divisa)
                ShipmentMethod.Reset();
                ShipmentMethod.SetRange(Code, SalesHeaderFac."Shipment Method Code");
                if ShipmentMethod.FindFirst() then begin
                    SalesLine."Importe Seguro (Divisa)" := SalesLine.Amount * (ShipmentMethod."% Insurance" / 100);
                    SalesLine.Modify();
                end;
                SalesLine.Modify();
            END;
        END;
        //+048

    end;

    //-LOG005
    [EventSubscriber(ObjectType::Table, 36, 'OnAfterValidateEvent', 'Ship-to Code', FALSE, FALSE)]
    LOCAL PROCEDURE Table36_OnAfterValidate_ShipToCode(VAR Rec: Record 36; VAR xRec: Record 36; CurrFieldNo: Integer);
    VAR
        ShipToAddr: Record 222;
        blnChanged: Boolean;
        GLSetup: Record 98;
        Cust: Record 18;
    BEGIN
        //-172
        IF Rec."Ship-to Code" <> '' THEN BEGIN
            blnChanged := FALSE;
            ShipToAddr.GET(Rec."Sell-to Customer No.", Rec."Ship-to Code");
            IF ShipToAddr."VAT Registration No." <> '' THEN BEGIN
                Rec."VAT Registration No." := ShipToAddr."VAT Registration No.";
                blnChanged := TRUE;
            END;
            IF ShipToAddr."Gen. Bus. Posting Group" <> '' THEN BEGIN
                Rec.VALIDATE("Gen. Bus. Posting Group", ShipToAddr."Gen. Bus. Posting Group");
                blnChanged := TRUE;
            END;
            IF ShipToAddr."VAT Bus. Posting Group" <> '' THEN BEGIN
                Rec.VALIDATE("VAT Bus. Posting Group", ShipToAddr."VAT Bus. Posting Group");
                blnChanged := TRUE;
            END;
        END ELSE BEGIN
            IF (Rec."Bill-to Customer No." <> '') AND (Rec."Bill-to Customer No." <> Rec."Sell-to Customer No.") THEN BEGIN
                GLSetup.GET;
                IF GLSetup."Bill-to/Sell-to VAT Calc." = GLSetup."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No." THEN
                    Cust.GET(Rec."Bill-to Customer No.")
                ELSE
                    Cust.GET(Rec."Sell-to Customer No.");
            END ELSE BEGIN
                Cust.GET(Rec."Sell-to Customer No.");
            END;
            Rec."VAT Bus. Posting Group" := Cust."VAT Bus. Posting Group";
            Rec."VAT Country/Region Code" := Cust."Country/Region Code";
            Rec."VAT Registration No." := Cust."VAT Registration No.";
            Rec."Gen. Bus. Posting Group" := Cust."Gen. Bus. Posting Group";
        END;
        //+172
    END;

    [EventSubscriber(ObjectType::Table, 36, 'OnAfterValidateEvent', 'Bill-to Customer No.', false, false)]
    LOCAL PROCEDURE Table36_OnAfterValidate_BillToCustNo(VAR Rec: Record 36; VAR xRec: Record 36; CurrFieldNo: Integer);
    VAR
        Cust: Record 18;
        blnChanged: Boolean;
    BEGIN
        //-172
        IF xRec."Bill-to Customer No." <> Rec."Bill-to Customer No." THEN BEGIN
            IF Rec."Bill-to Customer No." <> '' THEN BEGIN
                Rec.VALIDATE("Ship-to Code");
            END;
        END;
        //+172
        Rec."Receivable Bank" := GetReceiveBank(Rec);
    END;

    procedure GetReceiveBank(Rec: Record "Sales Header") GetReceivBank: Code[20]
    var
        BankCLie: Record "Receivable Bank Account";
        Customer: Record Customer;
        PaymentMethod: Record "Payment Method";
        CustomerBankAccount: Record "Customer Bank Account";
    begin
        GetReceivBank := '';
        Customer.Reset();
        Customer.SetRange("No.", Rec."Bill-to Customer No.");
        if Customer.FindFirst() then begin
            PaymentMethod.Reset();
            if PaymentMethod.get(Customer."Payment Method Code") then begin
                if PaymentMethod."Bill Type" = PaymentMethod."Bill Type"::Receipt then begin
                    //SI EL MÉTODO DE PAGO DEL CLIENTE ES GIRO EL BANCO SE TIENE QUE COGER DE LA TABLA CUSTOMER BAN ACCOUNT
                    CustomerBankAccount.Reset();
                    CustomerBankAccount.SetRange("Customer No.", Customer."No.");
                    if CustomerBankAccount.FindFirst() then
                        GetReceivBank := CustomerBankAccount.Code;
                end
                else begin
                    IF BankCLie.GET(BankCLie."Option Type"::Customer, Rec."Bill-to Customer No.", Rec."Currency Code") THEN BEGIN
                        GetReceivBank := BankCLie."Receivable bank";
                    END
                    else begin
                        IF BankCLie.GET(BankCLie."Option Type"::Country, Rec."Bill-to Country/Region Code", Rec."Currency Code") THEN BEGIN
                            GetReceivBank := BankCLie."Receivable bank";
                        END;
                    end;
                end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnAfterValidateEvent', 'Currency Code', false, false)]
    LOCAL PROCEDURE Table36_OnAfterValidate_CurrencyCode(VAR Rec: Record 36; VAR xRec: Record 36; CurrFieldNo: Integer);
    VAR
        Cust: Record 18;
        blnChanged: Boolean;
    BEGIN
        Rec."Receivable Bank" := GetReceiveBank(Rec);
    END;

    //-LOG021
    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure Table37_OnAfterValidate_LocationCode(VAR Rec: Record 37; VAR xRec: Record 37; CurrFieldNo: Integer);
    begin
        if Rec.Type = Rec.Type::Item then
            TestInventoryPostingSetup(Rec."Location Code", Rec."Posting Group");
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure Table37_OnAfterValidate_No(VAR Rec: Record 37; VAR xRec: Record 37; CurrFieldNo: Integer);
    var
        SalesHeader: record "Sales Header";
    begin
        if Rec.Type = Rec.Type::Item then begin
            TestInventoryPostingSetup(Rec."Location Code", Rec."Posting Group");
            //-127
            SalesHeader.GET(Rec."Document Type", Rec."Document No.");
            IF (SalesHeader."Customer Posting Group" = 'NACIONAL') AND (Rec."Gen. Prod. Posting Group" = 'MATPR/PA-X') THEN begin
                Rec.VALIDATE("Gen. Prod. Posting Group", 'MATPR/PA-L');
                Rec.VALIDATE("VAT Prod. Posting Group", 'NORMAL21');
            end;
            //+127 
        end;

    end;

    //OnBeforeCode(ItemJnlLine, HideDialog, SuppressCommit, IsHandled);
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post", 'OnBeforeCode', '', false, false)]
    local procedure Cdu241_OnBeforeCode(var HideDialog: Boolean; var IsHandled: Boolean; var ItemJournalLine: Record "Item Journal Line"; var SuppressCommit: Boolean)
    var
        recCustomerFact: Record "Customer";
        recCustomerVenta: Record "Customer";
        Text50000: Label 'Client %1 is blocked by the Administration Department.';
        OM: Record "Maintenance Order";
    begin
        OM.Reset();
        OM.SetRange("Document No.", ItemJournalLine."Document No.");
        if OM.FindFirst() then
            HideDialog := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, 12, 'OnAfterInitGLEntry', '', false, false)]
    local procedure cdu12_OnAfterInitGLEntry(var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line"; Amount: Decimal; AddCurrAmount: Decimal; UseAddCurrAmount: Boolean; var CurrencyFactor: Decimal)
    begin
        GLEntry."Due date" := GenJournalLine."Due Date";
    end;

    [EventSubscriber(ObjectType::Table, 81, 'OnAfterCopyGenJnlLineFromPurchHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine."Due Date" := PurchaseHeader."Due Date";
    end;



    [EventSubscriber(ObjectType::Table, 38, 'OnAfterInitRecord', '', false, false)]
    local procedure T38_OnAfterInitRecord(var PurchHeader: Record "Purchase Header")
    begin
        if PurchHeader."Document Type" = PurchHeader."Document Type"::Order then
            PurchHeader."Transaction Type" := '11';
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnInitOutstandingOnBeforeInitOutstandingAmount', '', false, false)]
    local procedure OnInitOutstandingOnBeforeInitOutstandingAmount(var PurchaseLine: Record "Purchase Line")
    var
        recItem: record Item;
        decTolerancia: decimal;
    begin

        if PurchaseLine.type = PurchaseLine.type::Item then begin
            if recItem.get(PurchaseLine."No.") then begin
                if recItem.Tolerance <> 0 then begin
                    decTolerancia := (PurchaseLine.Quantity * recItem.Tolerance) / 100;
                    PurchaseLine."Completely Received" := (PurchaseLine.Quantity <> 0) and (PurchaseLine."Outstanding Quantity" <= decTolerancia);
                end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnAfterInitRecord', '', false, false)]
    local procedure T36_OnAfterInitRecord(var SalesHeader: Record "Sales Header")
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order" then
            SalesHeader."Transaction Type" := '21';
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure Table39_OnAfterValidate_LocationCode(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    begin
        if Rec.Type = Rec.Type::Item then
            TestInventoryPostingSetup(Rec."Location Code", Rec."Posting Group");
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure Table39_OnAfterValidate_No(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    var
        Item: Record Item;
        Variante: Record "Item Variant";
    begin
        if Rec.Type = Rec.Type::Item then begin
            TestInventoryPostingSetup(Rec."Location Code", Rec."Posting Group");
            Item.get(Rec."No.");
            Rec."Nº CAS" := Item."Nº CAS";
            if Rec."Nº CAS" = '' then begin
                if Variante.get(Rec."No.", Rec."Variant Code") then
                    Rec."Nº CAS" := Variante."Nº CAS";
            end;
        end;
    end;

    //-COM006
    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Direct Unit Cost', false, false)]
    LOCAL PROCEDURE Table39_OnAfterValidate_DirectUnitCost(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    BEGIN
        IF CurrFieldNo = Rec.FieldNo(Rec."Direct Unit Cost") then begin
            Rec."Precio manual" := Rec."Direct Unit Cost";
        END;
    END;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeUpdateDirectUnitCost', '', false, false)]
    local procedure OnBeforeUpdateDirectUnitCost(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; CalledByFieldNo: Integer; CurrFieldNo: Integer; var Handled: Boolean)
    begin
        if CalledByFieldNo = PurchLine.FieldNo("Location Code") then begin
            if PurchLine."Precio manual" <> 0 then
                Handled := true;
        end;

    end;

    //+COM006

    //-INTRASTAT
    [EventSubscriber(ObjectType::Report, 4810, 'OnBeforeInsertItemLedgerLine', '', false, false)]

    LOCAL PROCEDURE Report4810_OnBeforeInsertItemLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record 32);
    BEGIN
        IF ItemLedgerEntry."Transaction Type" = '' THEN
            ItemLedgerEntry."Transaction Type" := '11';
    END;

    [EventSubscriber(ObjectType::Report, 4810, 'OnBeforeInsertJobLedgerLine', '', false, false)]

    LOCAL PROCEDURE Report4810_OnBeforeInsertJobLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; JobLedgerEntry: Record 169);
    BEGIN
        IF JobLedgerEntry."Transaction Type" = '' THEN
            JobLedgerEntry."Transaction Type" := '11';
    END;

    [EventSubscriber(ObjectType::Report, 4810, 'OnBeforeInsertValueEntryLine', '', false, false)]

    LOCAL PROCEDURE Report4810_OnBeforeInsertValueEntryLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record 32);
    BEGIN
        IF ItemLedgerEntry."Transaction Type" = '' THEN
            ItemLedgerEntry."Transaction Type" := '11';
    END;

    [EventSubscriber(ObjectType::Report, 50086, 'OnBeforeInsertItemLedgerLine', '', false, false)]

    LOCAL PROCEDURE Report50086_OnBeforeInsertItemLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record 32);
    BEGIN
        IF ItemLedgerEntry."Transaction Type" = '' THEN
            ItemLedgerEntry."Transaction Type" := '11';
    END;

    [EventSubscriber(ObjectType::Report, 50086, 'OnBeforeInsertJobLedgerLine', '', false, false)]

    LOCAL PROCEDURE Report50086_OnBeforeInsertJobLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; JobLedgerEntry: Record 169);
    BEGIN
        IF JobLedgerEntry."Transaction Type" = '' THEN
            JobLedgerEntry."Transaction Type" := '11';
    END;

    [EventSubscriber(ObjectType::Report, 50086, 'OnBeforeInsertValueEntryLine', '', false, false)]

    LOCAL PROCEDURE Report50086_OnBeforeInsertValueEntryLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record 32);
    BEGIN
        IF ItemLedgerEntry."Transaction Type" = '' THEN
            ItemLedgerEntry."Transaction Type" := '11';
    END;
    //+INTRASTAT



    //-ALM001
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    local procedure Cdu414_OnBeforeReleaseSalesDoc(VAR SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        recCustomerFact: Record "Customer";
        recCustomerVenta: Record "Customer";
        Text50000: Label 'Client %1 is blocked by the Administration Department.';
    begin
        recCustomerFact.GET(SalesHeader."Bill-to Customer No.");
        recCustomerVenta.GET(SalesHeader."Sell-to Customer No.");
        IF recCustomerVenta."Bloqueado Lanzar" THEN
            ERROR(Text50000, recCustomerVenta."No.");
        IF recCustomerFact."Bloqueado Lanzar" THEN
            ERROR(Text50000, recCustomerFact."No.");
    end;

    //<LOG019
    // 
    // 
    // 
    // 
    // 

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeManualReleasePurchaseDoc', '', false, false)]
    local procedure Cdu415_OnBeforeReleasePruchaseDoc(var PurchaseHeader: Record "Purchase Header"; Previewmode: Boolean)
    var
        RecLines: Record "Purchase Line";
        RecLines2: Record "Purchase Line";
        RecItem: Record Item;
        Text50000: Label 'The product ';
        Text50001: Label ' does not have an approved supplier';
        Text50002: Label 'Date of issue of the document is not informed';
        Text50003: Label 'Variant is not reported on line %1 for warehouse %2';
        auxCodeVendor: Code[20];
        auxRecItemVendorMoehs: Record "Item Vendor Moehs";
        Location: Record Location;
        VarianteRec: Record "Item Variant";
    begin
        if PurchaseHeader."Document Date" = 0D then
            Error(Text50002);
        RecLines.SETRANGE("Document Type", PurchaseHeader."Document Type");
        RecLines.SETRANGE("Document No.", PurchaseHeader."No.");
        RecLines.SETRANGE(Type, RecLines.Type::Item);
        auxCodeVendor := PurchaseHeader."Buy-from Vendor No.";
        IF RecLines.FINDSET THEN BEGIN
            REPEAT
                if RecItem.Get(RecLines."No.") then begin
                    if RecItem."Use Only Approved Manufact" = true then begin
                        auxRecItemVendorMoehs.SETRANGE("Vendor No.", auxCodeVendor);
                        auxRecItemVendorMoehs.SETRANGE("Item No.", RecLines."No.");
                        auxRecItemVendorMoehs.SETRANGE("Manufacturer Code", RecLines."Manufacturer Code");
                        if auxRecItemVendorMoehs.FindSet then begin
                            if auxRecItemVendorMoehs.Approved <> true then
                                ERROR(Text50000 + RecLines."No." + Text50001);
                        end
                        else
                            ERROR(Text50000 + RecLines."No." + Text50001);
                    end;
                end;
                if Location.get(RecLines."Location Code") then begin
                    if Location."Control variante" then begin
                        VarianteRec.SetRange("Item No.", RecLines."No.");
                        if VarianteRec.FindFirst() then begin
                            if RecLines."Variant Code" = '' then
                                Error(Text50003, RecLines."Line No.", RecLines."Location Code");
                        end;
                    end;
                end;

            UNTIL RecLines.NEXT = 0;
        END;
    end;

    //LOG019>

    [EventSubscriber(ObjectType::Table, 18, 'OnAfterInsertEvent', '', false, false)]
    LOCAL PROCEDURE Table18_OnAfterInsertEvent(VAR Rec: Record Customer; RunTrigger: Boolean);
    VAR
    begin
        Rec."Bloqueado Lanzar" := true;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnAfterInsertEvent', '', false, false)]
    LOCAL PROCEDURE Table27_OnAfterInsertEvent(VAR Rec: Record Item; RunTrigger: Boolean);
    VAR
    begin
        Rec.Blocked := true;
    end;

    //+ALM001

    [EventSubscriber(ObjectType::Page, 99000831, 'OnAfterActionEvent', 'AsignarLote', false, false)]

    LOCAL PROCEDURE Page99000831_OnAfterActionEvent_AsignarLote(VAR Rec: Record 5405);
    var
        Text001: Label 'You already have a lot assigned';
    BEGIN
        if Rec."Lot No." = '' then
            AsignarLote(Rec, false)
        else
            Error(Text001);
    END;

    [EventSubscriber(ObjectType::Page, 99000831, 'OnAfterActionEvent', 'OrdenEnvasado', false, false)]

    LOCAL PROCEDURE Page99000831_OnAfterActionEvent_OrdenEnvasado(VAR Rec: Record 5405);
    var
        lProductionStructureHeader: record "Production Structure Header M";
        codPSHEnvasado: code[20];
        ProductionStructureMgt: Codeunit "Production Structure Mgt.";
        lProdOrderBottling: Record "Production Order";
        lProdOrderBottling2: Record "Production Order";
        intContador: Integer;
        pagListaEstructurasEnvasado: page "Production Structure List";
        decCdad: decimal;
        txtError: Label 'The total quantity of packaging orders cannot exceed the quantity of the manufacturing order';
        CantidadInicial: Decimal;
        BoolPrimera: Boolean;
        Cantidad: Page CantidadOrdenEnvasado;
        ProdOrderOrig: Record "Production Order";
        MovReservaEl: Record "Reservation Entry";
        ReserveProdOrderLine: Codeunit "Prod. Order Line-Reserve";
        Calculate: Codeunit "Calculate Prod. Order";
        Rep: Report "Refresh Production Order";
        ProdOrderLine: Record "Prod. Order Line";
        AuxProductionOrder: Record "Production Order";
        AuxBool: Boolean;
        recProdOrderLine: Record 5406;
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        ProdOrderLine2: Record "Prod. Order Line";
        ItemNo: Code[20];
        RecItem: Record Item;
        Text001: Label 'Cannot generate a packaging order for a product that is not finish (PA)';
        Text002: Label 'Insufficient quantity to create a packaging order';
    BEGIN

        //testear que Estructura producción de esta Orden es de tipo Manufacturing
        lProductionStructureHeader.GET(Rec."Production Structure No.");
        lProductionStructureHeader.TESTFIELD("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Manufacturing Structure");

        //testear que la OP tiene lote asigando
        Rec.TESTFIELD("Lot No.");

        //mostrar pantalla de seleccion  de estructuras de envasado relacionadas al producto
        lProductionStructureHeader.RESET;
        lProductionStructureHeader.SETRANGE("Item No.", Rec."Source No.");
        lProductionStructureHeader.SETRANGE("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Bottling Structure");


        if PAGE.RunModal(50222, lProductionStructureHeader) = ACTION::LookupOK then begin
            codPSHEnvasado := lProductionStructureHeader."No.";
            if RecItem.get(lProductionStructureHeader."Item No.") then begin
                if RecItem."Clasificación" <> RecItem."Clasificación"::PA then
                    Error(Text001);
            end;


            //TESTEAR QUE EL PRODUCTO SELECCIONADO ES DE TIPO INTERMEDIO


            // IF lProductionStructureHeader.FINDSET THEN
            //     codPSHEnvasado := lProductionStructureHeader."No.";

            //TESTEAR SI ES LA PRIMERA ORDEN DE ENVASADO
            //SI ES LA PRIMERA --> DEBE TRAER TODA LA CANTIDAD DE LA ORDEN DE FABRICACIÓN
            //SI ES CUALQUIER OTRA --> LA CANTIDAD DEBE SER 0 Y CUANDO SE ACTUALICE RESTARÁ DE LA CANTIDAD DE ORDEN DE ENVASADO ORIGINAL
            lProdOrderBottling2.Reset();
            lProdOrderBottling2.SetRange("Origin Production Order", Rec."No.");
            if lProdOrderBottling2.FindSet() then begin
                //STANDARD DIALOG PARA PODER PONER LA CANTIDAD
                if Cantidad.RunModal() = Action::OK then begin
                    CantidadInicial := Cantidad.GetComment();
                    //Controles que verifiquen que hay la cantidad necesaria
                    ProdOrderOrig.Reset();
                    ProdOrderOrig.SetRange("Origin Production Order", Rec."No.");
                    if ProdOrderOrig.FindFirst() then begin
                        if ProdOrderOrig.Quantity - CantidadInicial < 0 then
                            Error(Text002)
                        else begin
                            ProdOrderOrig.Quantity := ProdOrderOrig.Quantity - CantidadInicial;
                            ProdOrderOrig.Modify();
                            //RECALCULAR CANTIDAD LINEA
                            AuxBool := true;
                        end;
                    end;
                end;
                BoolPrimera := false;
            end
            else begin
                CantidadInicial := Rec.Quantity;
                BoolPrimera := true;
            end;

            //PARCHEADO DE MOMENTO
            // //testear cantidades antes de crear
            // lProdOrderBottling.reset;
            // lProdOrderBottling.SetRange("Origin Production Order", Rec."No.");
            // if lProdOrderBottling.FindSet() then begin
            //     repeat
            //         decCdad += lProdOrderBottling.Quantity;
            //     until lProdOrderBottling.next = 0;
            // end;

            // if decCdad + lProductionStructureHeader."Lot Size" > Rec.Quantity then
            //     Error(txtError);

            //crear OP
            ProductionStructureMgt.CreateBottlingProductionOrder(lProductionStructureHeader, Rec."No.", false, true, CantidadInicial);

            //asignar lote envasado
            lProdOrderBottling.reset;
            lProdOrderBottling.SetRange("Origin Production Order", Rec."No.");
            intContador := lProdOrderBottling.Count;
            lProdOrderBottling.FindLast();

            AsignarLoteEnvasado(lProdOrderBottling, Rec."Lot No.", intContador - 1);

            if AuxBool then begin
                //CAMBIO LÍNEA DE SEGUIMIENTO DE LA ORDEN DE ENVASADO ORIGINAL
                ProdOrderLine.Get(Rec.Status, ProdOrderOrig."No.", 10000);
                BorrarSeguimientoOPLine(ProdOrderOrig."No.", 10000);

                Commit();

                AuxProductionOrder.Reset();
                AuxProductionOrder.SetRange(Status, ProdOrderOrig.Status);
                AuxProductionOrder.SetRange("No.", ProdOrderOrig."No.");
                Report.RunModal(99001025, false, false, AuxProductionOrder);


                //PONER NUEVA LÍNEA DE SEGUIMIENTO PARA LA ORDEN DE ENVASADO ORIGINAL
                MovReserva.RESET;
                IF MovReserva.FINDLAST THEN
                    NumMov := MovReserva."Entry No." + 1;

                MovReserva.INIT;
                MovReserva."Entry No." := NumMov;
                MovReserva.Positive := TRUE;
                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
                MovReserva.VALIDATE("Source Type", 5406);
                MovReserva.VALIDATE("Source Subtype", 3);
                MovReserva.VALIDATE("Source ID", ProdOrderLine."Prod. Order No.");
                MovReserva.VALIDATE("Source Prod. Order Line", ProdOrderLine."Line No.");
                MovReserva.VALIDATE("Item No.", ProdOrderLine."Item No.");
                MovReserva.VALIDATE("Variant Code", ProdOrderLine."Variant Code");
                MovReserva.VALIDATE("Location Code", ProdOrderLine."Location Code");
                MovReserva.VALIDATE("Quantity (Base)", (ROUND(ProdOrderOrig.Quantity * ProdOrderLine."Qty. per Unit of Measure", 0.00001)));
                MovReserva.VALIDATE("Lot No.", ProdOrderOrig."Lot No.");
                MovReserva."Creation Date" := WORKDATE;
                MovReserva."Expected Receipt Date" := WORKDATE;
                MovReserva."Created By" := USERID;
                MovReserva.INSERT;
            end;


            // AuxProductionOrder.Reset();
            // AuxProductionOrder.SetRange(Status, ProdOrderOrig.Status);
            // AuxProductionOrder.SetRange("No.", ProdOrderOrig."No.");
            // Report.RunModal(99001025, false, false, AuxProductionOrder);
        END;

    END;

    procedure BorrarSeguimientoOPLine(NoOP: Code[20]; intLineNo: Integer)
    var
        ReservationEntry: Record 337;
    begin
        ReservationEntry.SETCURRENTKEY("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");
        ReservationEntry.SETRANGE("Source ID", NoOP);
        ReservationEntry.VALIDATE("Source Prod. Order Line", intLineNo);
        ReservationEntry.SETRANGE("Source Type", 5406);
        ReservationEntry.SETRANGE("Source Subtype", 3);
        ReservationEntry.DELETEALL(FALSE);
    end;


    [EventSubscriber(ObjectType::Page, 99000831, 'OnAfterActionEvent', 'OrdenReEnvasado', false, false)]

    LOCAL PROCEDURE Page99000831_OnAfterActionEvent_OrdenReEnvasado(VAR Rec: Record 5405);
    var
        lProductionStructureHeader: record "Production Structure Header M";
        codPSHEnvasado: code[20];
        ProductionStructureMgt: Codeunit "Production Structure Mgt.";
        lProdOrderBottling: Record "Production Order";
        lProdOrderBottling2: Record "Production Order";
        intContador: Integer;
        pagListaEstructurasEnvasado: page "Production Structure List";
        decCdad: decimal;
        txtError: Label 'The total quantity of packaging orders cannot exceed the quantity of the manufacturing order';
        CantidadInicial: Decimal;
        BoolPrimera: Boolean;
        Text001: Label 'You cannot place a re-bottling order from an order with a type other than bottling or external work.';
    BEGIN

        //testear que Estructura producción de esta Orden es de tipo Bottling
        lProductionStructureHeader.GET(Rec."Production Structure No.");
        if lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Bottling Structure" then begin
            if lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"External Work Structure" then
                Error(Text001);
        end;


        //testear que la OP tiene lote asigando
        Rec.TESTFIELD("Lot No.");

        //mostrar pantalla de seleccion  de estructuras de envasado relacionadas al producto
        lProductionStructureHeader.RESET;
        lProductionStructureHeader.SETRANGE("Item No.", Rec."Source No.");
        lProductionStructureHeader.SETRANGE("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure");


        if PAGE.RunModal(50222, lProductionStructureHeader) = ACTION::LookupOK then begin
            codPSHEnvasado := lProductionStructureHeader."No.";


            //crear OP
            ProductionStructureMgt.CreateReBottlingProductionOrder(lProductionStructureHeader, Rec."No.", false, true);

            //asignar lote envasado
            lProdOrderBottling.reset;
            lProdOrderBottling.SetRange("Origin Production Order", Rec."No.");
            intContador := lProdOrderBottling.Count;
            lProdOrderBottling.FindLast();

            lProdOrderBottling."Lot No." := Rec."Lot No.";
            lProdOrderBottling.MODIFY;
        END;

    END;

    // [EventSubscriber(ObjectType::Page, 50004, 'OnOpenPageEvent', '', false, false)]
    // LOCAL PROCEDURE Page50004_OnOpenPageEvent(VAR Rec: Record "Inventory Overview");
    // begin
    //     ActualizarInfoAlmacenes;
    // end;

    // [EventSubscriber(ObjectType::Page, 6505, 'OnOpenPageEvent', '', false, false)]
    // LOCAL PROCEDURE Page6505_OnOpenPageEvent(VAR Rec: Record "Lot No. Information");
    // begin
    //     ActualizarInfoAlmacenes;
    // end;

    // local procedure ActualizarInfoAlmacenes()
    // var
    //     recInfoxAlmacen: record "InfoLoteAlmacen";
    //     ItemLedgerEntry: record "Item ledger Entry";
    // begin

    //     recInfoxAlmacen.RESET;
    //     recInfoxAlmacen.DELETEALL;

    //     ItemLedgerEntry.RESET;
    //     ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
    //     ItemLedgerEntry.SETRANGE(Open, TRUE);
    //     IF ItemLedgerEntry.FINDFIRST THEN BEGIN
    //         REPEAT
    //             IF NOT recInfoxAlmacen.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.", ItemLedgerEntry."Location Code") THEN BEGIN
    //                 recInfoxAlmacen.INIT;
    //                 recInfoxAlmacen."Item No." := ItemLedgerEntry."Item No.";
    //                 recInfoxAlmacen."Variant Code" := ItemLedgerEntry."Variant Code";
    //                 recInfoxAlmacen."Lot No." := ItemLedgerEntry."Lot No.";
    //                 recInfoxAlmacen.Location := ItemLedgerEntry."Location Code";
    //                 recInfoxAlmacen.Quantity := ItemLedgerEntry."Remaining Quantity";
    //                 recInfoxAlmacen.INSERT;
    //             END ELSE BEGIN
    //                 recInfoxAlmacen.Quantity += ItemLedgerEntry."Remaining Quantity";
    //                 recInfoxAlmacen.MODIFY;
    //             END;
    //         UNTIL ItemLedgerEntry.NEXT = 0
    //     END;
    // end;



    [EventSubscriber(ObjectType::Table, 5405, 'OnAfterValidateEvent', 'Type of finish', false, false)]
    LOCAL PROCEDURE Table5405_OnAfterValidate_TypeOfFinish(VAR Rec: Record 5405; VAR xRec: Record 5405; CurrFieldNo: Integer);
    var
        ItemEntry: record "Item Ledger Entry";
        Text001: Label 'It is not possible to modify the finish since there are registered movements.';
        Text002: Label 'The lot number in the production order is going to be modified. do you wish to continue?';
        QtyTotal: Decimal;
    BEGIN
        QtyTotal := 0;
        IF CurrFieldNo = Rec.FieldNo(Rec."Type of finish") then begin
            if Rec."Lot No." <> '' then begin
                //comprobar si hay movimientos
                ItemEntry.reset;
                ItemEntry.SetRange("Order Type", ItemEntry."Order Type"::Production);
                ItemEntry.SetRange("Order No.", Rec."No.");
                if ItemEntry.IsEmpty then begin
                    if confirm(Text002, true) then begin
                        ModificarLote(Rec);
                    end;
                end else begin
                    if ItemEntry.FindSet() then begin
                        repeat
                            QtyTotal += QtyTotal;
                        until ItemEntry.Next() = 0;
                    end;
                    if QtyTotal > 0 then
                        error(Text001);
                end;
            END;
        END;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod. Order Status Management", 'OnAfterTransProdOrder', '', false, false)]
    local procedure cdu5407_OnAfterTransProdOrder(var FromProdOrder: Record "Production Order"; var ToProdOrder: Record "Production Order");
    begin
        FromProdOrder."Aprobado para eliminar" := true;
        FromProdOrder."Cambio estado" := true;
    end;

    [EventSubscriber(ObjectType::Table, 5405, 'OnBeforeDeleteEvent', '', false, false)]
    LOCAL PROCEDURE Table5405_OnBeforeDeleteEvent(VAR Rec: Record 5405; RunTrigger: Boolean);
    VAR
        recItem: record Item;
        recSeriesNo: record "No. Series Line";
        codLastSerie: code[20];
        Text001: Label 'It cannot be deleted. Batch number is not the last in the series.';
        intSerieNo: Integer;
        ProdOrderLast: Record "Production Order";
        ProdOrderFirst: Record "Production Order";
        AuxProductionOrder: Record "Production Order";
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        ProdOrderLine: Record "Prod. Order Line";
        Cod50001: Codeunit 50001;
        intCount: integer;
        OPTerminada: Record "Production Order";
        Text002: Label 'You cannot delete a packaging order that is not the last one';
        Text003: Label 'You must submit a deletion request to QA in order to delete';
    begin
        //Bottling --> Eliminar
        if Rec.Status = Rec.Status::Released then begin
            OPTerminada.Reset();
            OPTerminada.SetRange(status, ProdOrderLast.status::Finished);
            OPTerminada.SetRange("No.", Rec."No.");
            if not OPTerminada.FindFirst() then begin
                if Rec."Order Structure Type" = Rec."Order Structure Type"::"Bottling Structure" then begin
                    ProdOrderLast.Reset();
                    ProdOrderLast.setrange(status, ProdOrderLast.status::Released);
                    ProdOrderLast.SetRange("Origin Production Order", Rec."Origin Production Order");
                    if ProdOrderLast.FindLast() then begin
                        if ProdOrderLast."No." <> Rec."No." then
                            Error(Text002)
                        else begin
                            intCount := ProdOrderLast.Count;
                            if ProdOrderLast.Count <> 1 then begin
                                if Rec."Aprobado para eliminar" then begin
                                    ProdOrderFirst.Reset();
                                    ProdOrderFirst.setrange(status, ProdOrderFirst.status::released);
                                    ProdOrderFirst.SetRange("Origin Production Order", Rec."Origin Production Order");
                                    if ProdOrderFirst.FindFirst() then begin

                                        ProdOrderFirst.Quantity := ProdOrderFirst.Quantity + Rec.Quantity;
                                        ProdOrderFirst.Modify();
                                        //CONTROL DE Nº DE LOTE POR SI SE ASIGNA UNA NUEVA --> YA LO HACE EN ASIGNAR LOTE (CUENTA LA CANTIDAD DE BOOTLING STRUCTURE QUE HAY)
                                        ProdOrderLine.Get(ProdOrderFirst.Status, ProdOrderFirst."No.", 10000);
                                        BorrarSeguimientoOPLine(ProdOrderFirst."No.", 10000);

                                        Commit();

                                        AuxProductionOrder.Reset();
                                        AuxProductionOrder.SetRange(Status, ProdOrderFirst.Status);
                                        AuxProductionOrder.SetRange("No.", ProdOrderFirst."No.");
                                        Report.RunModal(99001025, false, false, AuxProductionOrder);

                                        //PONER NUEVA LÍNEA DE SEGUIMIENTO PARA LA ORDEN DE ENVASADO ORIGINAL
                                        MovReserva.RESET;
                                        IF MovReserva.FINDLAST THEN
                                            NumMov := MovReserva."Entry No." + 1;

                                        MovReserva.INIT;
                                        MovReserva."Entry No." := NumMov;
                                        MovReserva.Positive := TRUE;
                                        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
                                        MovReserva.VALIDATE("Source Type", 5406);
                                        MovReserva.VALIDATE("Source Subtype", 3);
                                        MovReserva.VALIDATE("Source ID", ProdOrderLine."Prod. Order No.");
                                        MovReserva.VALIDATE("Source Prod. Order Line", ProdOrderLine."Line No.");
                                        MovReserva.VALIDATE("Item No.", ProdOrderLine."Item No.");
                                        MovReserva.VALIDATE("Variant Code", ProdOrderLine."Variant Code");
                                        MovReserva.VALIDATE("Location Code", ProdOrderLine."Location Code");
                                        MovReserva.VALIDATE("Quantity (Base)", (ROUND(ProdOrderFirst.Quantity * ProdOrderLine."Qty. per Unit of Measure", 0.00001)));
                                        MovReserva.VALIDATE("Lot No.", ProdOrderFirst."Lot No.");
                                        MovReserva."Creation Date" := WORKDATE;
                                        MovReserva."Expected Receipt Date" := WORKDATE;
                                        MovReserva."Created By" := USERID;
                                        MovReserva.INSERT;

                                        MotivoEliminacion(Rec);

                                    end;
                                end
                                else
                                    Error(Text003);
                            end;
                        end;

                    end;
                end
                else begin
                    if Rec."Aprobado para eliminar" <> true then
                        Error(Text003);
                    if Rec."Cambio estado" <> true then
                        MotivoEliminacion(Rec);
                end;
            end;

        end;

        // Rec.TestField("Deletion Reason");

    end;

    [EventSubscriber(ObjectType::Table, 5405, 'OnAfterDeleteEvent', '', false, false)]
    LOCAL PROCEDURE Table5405_OnAfterDeleteEvent(VAR Rec: Record 5405; RunTrigger: Boolean);
    VAR
        recItem: record Item;
        recSeriesNo: record "No. Series Line";
        codLastSerie: code[20];
        Text001: Label 'It cannot be deleted. Batch number is not the last in the series.';
        intSerieNo: Integer;
        ProdOrderLast: Record "Production Order";
        ProdOrderFirst: Record "Production Order";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Recipients1: List of [Text];
        Recipients2: List of [Text];
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        Body: Text;
    begin
        if Rec."Lot No." <> '' then begin
            if recItem.GET(Rec."Source No.") then begin
                recSeriesNo.reset;
                recSeriesNo.SETRANGE("Series Code", recItem."Lot Nos.");
                IF recSeriesNo."Last No. Used" <> Rec."Lot No." then begin//comparar solo con la raíz
                                                                          //se puede elimiar pero obligado a poner Motivo de eliminación

                end else begin
                    //no necesita motivo de eliminación                
                    //modificar serie (solo puedo restar si es serie numérica)
                    Evaluate(intSerieNo, recSeriesNo."Last No. Used");
                    intSerieNo -= 1;
                    recSeriesNo."Last No. Used" := FORMAT(intSerieNo);
                    recSeriesNo.Modify();
                end;

            end;
        end;

        //ENVIAR MAIL A QA
        ManufSetup.Get();
        UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
        if UserSetup2.FindSet() then begin
            repeat
                Recipients1.Add(UserSetup2."E-Mail");
            until UserSetup2.next = 0;
        end;
        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La OP </strong><span style="color:#04D939">' + Rec."No." + '</span> ha sido eliminada</h2></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        ;
        EmailMessage.Create(Recipients1, 'Eliminación de OP', Body, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);



    end;


    [EventSubscriber(ObjectType::Table, 83, 'OnBeforePostingItemJnlFromProduction', '', false, false)]
    local procedure T83_OnBeforePostingItemJnlFromProduction(var ItemJournalLine: Record "Item Journal Line"; Print: Boolean; var IsHandled: Boolean)
    var
        lProductionStructureHeader: record "Production Structure Header M";
        lProdOrder: record "Production Order";
        lProdOrderFab: record "Production Order";
        ItemEntry: record "Item Ledger Entry";
        MSG00002: Label 'Lot %1 for Product %2 has already been manufactured in OP %3';
        Text50013: Label 'Lot %1 for Product %2 was already purchased previously. Do you confirm that you want to continue?';
        Text50009: Label 'Canceled process.';
        InfoLote: record "Lot No. Information";
        Item: record Item;
        RecComponentes: Record "Prod. Order Component";
        PagComponentes: Page "Prod. Order Components";
        CompanyInfo: Record "Company Information";
        Text001: Label 'Components have been found in the production order unconsumed. Mark the checks to omit components if you wish.';
        Text002: Label 'Are you sure you want to check out without having consumed the components?';
        Text003: Label 'Component %1 has not been marked to skip';
        Text004: Label 'Operation cancelled';

        lc_Item: Record Item;
        ImpresionEtiquetas: Record "Impresion etiquetas";
        Text006: Label 'No sample label has been generated for product %1 and batch %2. The LIMS record will be created with 1 container delivered to QC. Do you wish to continue?';
        Text007: Label 'Process cancelled';
        BoolLIMS: Boolean;

        Text008: Label 'The In Homologation field on the production order and bottling order does not show the same value. Please check this before you can post the output.';

    begin
        BoolLIMS := false;
        CompanyInfo.get();
        IF (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) AND NOT ItemJournalLine."Omitir consumo" THEN BEGIN
            IF lProdOrder.GET(lProdOrder.Status::Released, ItemJournalLine."Order No.") THEN BEGIN
                //COMPROBACIÓN DE QUE TENGA ETIQUETAS TIPO MUESTRA SI SE VA A HACER LA SALIDA DE UN PA, SI NO TIENE ETIQUETA DE MUESTRA MOSTRAR AVISO E INFORMAR EL CAMPO A 1
                if CompanyInfo.EtiquetasMuestra then begin
                    lc_Item.GET(lProdOrder."Source No.");
                    if lc_Item."Clasificación" = lc_Item."Clasificación"::PA then begin
                        Impresionetiquetas.Reset();
                        Impresionetiquetas.SetRange("No. producto", lc_Item."No.");
                        //Impresionetiquetas.SetRange(Variante,ItemLedgerEntry."Variant Code");
                        Impresionetiquetas.SetRange(Lote, lProdOrder."Lot No.");
                        Impresionetiquetas.SetFilter(Formato, '%1', 'MUESTRA_*');
                        if Impresionetiquetas.IsEmpty then begin
                            IF CONFIRM(Text006, TRUE, lc_Item."No.", lProdOrder."Lot No.") THEN
                                BoolLIMS := true
                            else
                                Error(Text007);
                        end
                        else
                            BoolLIMS := true;
                    end;
                end
                else
                    BoolLIMS := true;

                if BoolLIMS then begin
                    IF lProductionStructureHeader.GET(lProdOrder."Production Structure No.") THEN BEGIN
                        IF lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure" THEN BEGIN
                            //es una salida de una orden de envasado
                            //buscar la orden de fabricación
                            IF lProdOrderFab.GET(lProdOrderFab.Status::Released, lProdOrder."Origin Production Order") THEN BEGIN
                                //-->INC0000133
                                //AÑADIR CONTROL DE COMPONENTES SI TIENE CHECK DE GESTIÓN CON CÓDIGO DE BARRAS MARCADO

                                if CompanyInfo."Gestión con código de barras" then begin
                                    RecComponentes.reset();
                                    RecComponentes.SetRange("Prod. Order No.", lProdOrderFab."No.");
                                    RecComponentes.SetRange("Omitir componente", false);
                                    RecComponentes.SetFilter("Remaining Quantity", '>%1', 1);
                                    if RecComponentes.FindFirst() then begin
                                        Message(Text001);
                                        Commit();
                                        if Page.RunModal(Page::"Prod. Order Components", RecComponentes) = Action::LookupOK then begin
                                            IF CONFIRM(Text002, TRUE) then begin
                                                if RecComponentes.FindSet() then begin
                                                    repeat
                                                        if not RecComponentes."Omitir componente" then
                                                            Error(Text003, RecComponentes."Item No.")
                                                    until RecComponentes.Next() = 0;
                                                end;
                                            end
                                            else
                                                Error(Text004);
                                        end
                                        else
                                            Error(Text004);
                                    end;
                                end;
                                //<--INC0000133
                                // ToleranciaSalida(lProdOrderFab, lProdOrderFab.Quantity, ItemJournalLine.Quantity);
                                //registrar salida/consuo lPrmodOrderFab
                                if lProdOrderFab."Homologación" = lProdOrder."Homologación" then
                                    CreateOutputJnlLineMOEHS(lProdOrderFab, ItemJournalLine.Quantity, lProdOrder)
                                else
                                    Error(Text008);
                                //registrar consumo de los materiales de envasado
                                //CreateConsumEnvases(lProdOrder, lProdOrderFab."Source No.", ItemJournalLine.Quantity);
                                if CompanyInfo."Consumos Automaticos Envasado" then begin
                                    RegistrarConsumEnvases(lProdOrder, lProdOrderFab."Source No.", ItemJournalLine.Quantity);
                                end;
                            END;
                        END
                    END;
                end;
            END;
        END;


    end;

    procedure ToleranciaSalida(VAR ProdOrder: record "Production Order"; Qty: Decimal; Qty_salida: Decimal)
    var
        Item: Record Item;
        Porcentaje: Decimal;
        CantMax: Decimal;
        CantTotal: Decimal;
        Text001: Label 'Departure cannot be registered because it exceeds the maximum amount allowed';
        ItemEntry: Record "Item Ledger Entry";
    begin
        //COMPROBAR QUE SE PUEDE HACER SALIDA DE MÁS CANTIDAD SEGÚN TOLERANCIA
        //1) CALCULAR EL TOTAL DE SALIDAS QUE SE PUEDE HACER CON EL PORCENTAJE

        if Item.GET(ProdOrder."Source No.") then begin
            if Item.Tolerance > 0 then begin
                Porcentaje := (Item.Tolerance / 100) * Qty;
                CantMax := Qty + Porcentaje;

                //2) ENCONTRAR TODAS LAS SALIDAS RELACIONADAS CON LA ORDEN DE FABRICACIÓN (ORIGIN OP)
                ItemEntry.Reset();
                ItemEntry.SETRANGE("Entry Type", ItemEntry."Entry Type"::Output);
                ItemEntry.SetRange("Order No.", ProdOrder."No.");
                if ItemEntry.FindSet() then begin
                    repeat
                        CantTotal += ItemEntry.Quantity;
                    until ItemEntry.Next() = 0;
                end;
                //3) COMPROBAR QUE LA CANTIDAD QUE SUMAN MÁS LA QUE SE QUIERE INSERTAR NO SUPERE EL MÁXIMO + LA TOLERANCIA
                if CantTotal + Qty_salida > CantMax then
                    Error(Text001);
            end;
        end;
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforePostItemJnlLine', '', false, false)]
    local procedure Cdu22_OnBeforePostItemJnlLine(VAR ItemJournalLine: Record "Item Journal Line")
    var
        lProductionStructureHeader: record "Production Structure Header M";
        lProdOrder: record "Production Order";
        lProdOrderFabr: record "Production Order";
        lProdOrderFab: record "Production Order";
        ItemEntry: record "Item Ledger Entry";
        MSG00002: Label 'Lot %1 for Product %2 has already been manufactured in OP %3';
        Text50013: Label 'Lot %1 for Product %2 was already purchased previously. Do you confirm that you want to continue?';
        Text50009: Label 'Canceled process.';
        InfoLote: record "Lot No. Information";
        Item: record Item;
        Porcentaje: Decimal;
        CantMax: Decimal;
        CantTotal: Decimal;
        Text001: Label 'You cant consume that much';
        Qty: Decimal;
        InfoLote2: Record "Lot No. Information";
    begin
        //CAL009 (control +- producción)
        IF ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output THEN BEGIN
            if ItemJournalLine."Lot No." <> '' then begin
                if ItemJournalLine.Quantity > 0 then begin
                    //si ya se ha realizado una salida previa
                    ItemEntry.RESET;
                    ItemEntry.SETCURRENTKEY("Item No.", "Variant Code", "Lot No.");
                    ItemEntry.SETRANGE("Item No.", ItemJournalLine."Item No.");
                    ItemEntry.SETRANGE("Variant Code", ItemJournalLine."Variant Code");
                    ItemEntry.SETRANGE("Lot No.", ItemJournalLine."Lot No.");
                    ItemEntry.SETFILTER("Document No.", '<>%1', ItemJournalLine."Document No.");
                    ItemEntry.SETRANGE("Entry Type", ItemEntry."Entry Type"::Output);
                    Qty := 0;
                    IF ItemEntry.FINDSET THEN begin
                        repeat
                            Qty := Qty + ItemEntry.Quantity;
                        until ItemEntry.Next() = 0;
                        if Qty <> 0 then
                            ERROR(STRSUBSTNO(MSG00002, ItemJournalLine."Lot No.", ItemJournalLine."Item No.", ItemEntry."Document No."));
                    end;
                end;
            end;

        END;

        //control lote recepciones
        IF ItemJournalLine."Document Type" <> ItemJournalLine."Document Type"::"Purchase Receipt" THEN BEGIN
            if ItemJournalLine."Lot No." <> '' then begin
                IF ProductoEsMP(ItemJournalLine."Item No.") AND (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Purchase) THEN BEGIN
                    ItemEntry.RESET;
                    ItemEntry.SETCURRENTKEY("Item No.", "Variant Code", "Lot No.");
                    ItemEntry.SETRANGE("Item No.", ItemJournalLine."Item No.");
                    ItemEntry.SETRANGE("Variant Code", ItemJournalLine."Variant Code");
                    ItemEntry.SETRANGE("Lot No.", ItemJournalLine."Lot No.");
                    ItemEntry.SETRANGE("Entry Type", ItemEntry."Entry Type"::Purchase);
                    IF ItemEntry.FINDSET THEN
                        IF NOT CONFIRM(STRSUBSTNO(Text50013, ItemJournalLine."Lot No.", ItemJournalLine."Item No."), TRUE) THEN
                            ERROR(Text50009);
                END;
            end;

        END;

        //Actualizar info lote
        // IF InfoLote.GET(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Lot No.") THEN BEGIN
        //     Item.GET(ItemJournalLine."Item No.");
        //     IF Item."NO Muestreable" = TRUE THEN BEGIN
        //         // InfoLote.Muestra := TRUE;
        //         // InfoLote.MODIFY;
        //     END ELSE BEGIN
        //         IF COPYSTR(ItemJournalLine."Gen. Prod. Posting Group", 1, 2) = 'IC' THEN BEGIN //--> Debe ser el Grupo contable de la linea del pedido de compra
        //             InfoLote.Muestra := TRUE;
        //             InfoLote.MODIFY;
        //         END;
        //     END;
        // END;






    end;

    local procedure ProductoEsMP(codProducto: Code[20]) blnMP: Boolean;
    var
        Item: record Item;
    begin
        blnMP := FALSE;
        IF Item.GET(codProducto) THEN BEGIN
            IF Item."Inventory Posting Group" = 'MP' THEN
                blnMP := TRUE;
        END;
        EXIT(blnMP);
    end;

    local procedure CreateOutputJnlLineMOEHS(VAR ProdOrder: record "Production Order"; Qty: Decimal; var ProdOrder2: Record "Production Order");
    var
        ItemJnlLine: record "Item Journal Line";
        ProductionJrnlMgt: Codeunit "Production Journal Mgt";
        NextLineNo: Integer;
        ProductionOrderLine: Record "Prod. Order Line";
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        lProdOrderRtngLine: Record "Prod. Order Routing Line";
        ItemLedgEntry: Record "Item Ledger Entry";
        ItemLedgEntry2: Record "Item Ledger Entry";
        ItemLedgEntryEnvasado: Record "Item Ledger Entry";
        ItemLedgEntryConsumo: Record "Item Ledger Entry";
        Qty2: Decimal;
        BoolIgualado: Boolean;
        SalidaFab: Decimal;
        SalidaEnv: Decimal;
        SalidaConsEnv: Decimal;
        VarText: Text;
        Text001: Label 'You are recording a packaging issue that does not match the production order quantity already recorded';

    begin
        ItemLedgEntry2.Reset();
        ItemLedgEntry2.Reset();
        ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry2.SetRange("Document No.", ProdOrder."No.");
        if ItemLedgEntry2.FindSet() then begin
            repeat
                Qty2 := Qty2 + ItemLedgEntry2.Quantity;
            until ItemLedgEntry2.Next() = 0;
        end;
        if Qty2 = 0 then begin
            BoolIgualado := true;
        end;
        //APUNTA A LA OP DE FABRICACIÓN
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Document No.", ProdOrder."No.");
        ItemLedgEntry.SetRange("Orden Envasado Relacionada", ProdOrder2."No.");
        if not ItemLedgEntry.FindLast() or BoolIgualado then begin
            //CONTROL DE TOLERANCIA
            ToleranciaSalida(ProdOrder, ProdOrder.Quantity, Qty);
            //1) ABRIR DIARIO DE PRODUCCIÓN
            ItemJnlLine.LOCKTABLE;
            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
            IF ItemJnlLine.FINDLAST THEN
                NextLineNo := ItemJnlLine."Line No." + 10000
            ELSE
                NextLineNo := 10000;
            //GET LINE PROD ORDER
            ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := 'SALIDA';
            ItemJnlLine."Journal Batch Name" := 'GENERICO';
            ItemJnlLine."Line No." := NextLineNo;
            ItemJnlLine."Orden Envasado Relacionada" := ProdOrder2."No.";

            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
            ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
            IF ProductionOrderLine."Bin Code" <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
            ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
            ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
            lProdOrderRtngLine.Reset();
            lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
            if lProdOrderRtngLine.FindLast() then begin
                IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                    ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
            end;
            ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Setup Time", 0);
            ItemJnlLine.VALIDATE("Run Time", 0);

            ItemJnlLine.VALIDATE("Output Quantity", Qty);

            // ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
            // ItemJnlLine."Source Code" := ItemJnlTemplate."Source Code";
            // ItemJnlLine."Reason Code" := ItemJnlBatch."Reason Code";
            // ItemJnlLine."Posting No. Series" := ItemJnlBatch."Posting No. Series";

            // // >> #PMW110.00.02:T101
            // IF AdditionalProdOrderLineExists(ProdOrderLine) THEN BEGIN
            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Line No.";
            // END ELSE BEGIN
            //     IF "Additional Line Type" <> "Additional Line Type"::" " THEN BEGIN
            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Add. Line attached to Line No.";
            //     END;
            // END;
            // // << #PMW110.00.02:T101
            //-001
            ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
            ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
            ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
            ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
            //+001

            //2) REGISTRAR
            //insertar mov. reserva
            MovReserva.LOCKTABLE;
            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;

            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := FALSE;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.VALIDATE("Source Type", 83);
            MovReserva.VALIDATE("Source Subtype", 6);
            MovReserva.VALIDATE("Source ID", 'SALIDA');
            MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
            MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
            MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
            MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
            MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", (ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
            IF Qty < 0 THEN
                MovReserva."Appl.-to Item Entry" := ItemLedgEntry."Entry No.";
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."No. of Units" := 1;
            MovReserva.INSERT;

            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
            // ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
            ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
            ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.FindSet();
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
            COMMIT;
        end
        else begin
            if Qty > 0 then begin
                ItemLedgEntryEnvasado.Reset();
                ItemLedgEntryEnvasado.SetRange("Document No.", ItemLedgEntry."Orden Envasado Relacionada");
                ItemLedgEntryEnvasado.SetRange("Entry Type", ItemLedgEntryEnvasado."Entry Type"::Output);
                if ItemLedgEntryEnvasado.FindSet() then begin
                    //COMPROBACIÓN DE QUE NO SEA LOTE RT
                    VarText := ItemLedgEntryEnvasado."Lot No.";
                    if not VarText.StartsWith('RT') then begin
                        //HACER SALIDA FAB
                        //SUMATORIO DE TODAS LAS SALIDAS DE FABRICACIÓN COINCIDA CON LAS DE ENVASADO

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                SalidaFab += ItemLedgEntry.Quantity;
                            until ItemLedgEntry.Next() = 0;
                        end;
                        if ItemLedgEntryEnvasado.FindSet() then begin
                            repeat
                                SalidaEnv += ItemLedgEntryEnvasado.Quantity;
                            until ItemLedgEntryEnvasado.Next() = 0;
                        end;

                        if SalidaFab = SalidaEnv then begin

                            //HACER SALIDA FAB
                            //1) ABRIR DIARIO DE PRODUCCIÓN
                            ItemJnlLine.LOCKTABLE;
                            ItemJnlLine.RESET;
                            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
                            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
                            IF ItemJnlLine.FINDLAST THEN
                                NextLineNo := ItemJnlLine."Line No." + 10000
                            ELSE
                                NextLineNo := 10000;
                            //GET LINE PROD ORDER
                            ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
                            ItemJnlLine.INIT;
                            ItemJnlLine."Journal Template Name" := 'SALIDA';
                            ItemJnlLine."Journal Batch Name" := 'GENERICO';
                            ItemJnlLine."Line No." := NextLineNo;
                            ItemJnlLine."Orden Envasado Relacionada" := ProdOrder2."No.";

                            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
                            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
                            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
                            ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
                            ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
                            ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
                            ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
                            ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
                            ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
                            ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
                            IF ProductionOrderLine."Bin Code" <> '' THEN
                                ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
                            ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
                            ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
                            lProdOrderRtngLine.Reset();
                            lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
                            lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
                            lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
                            lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
                            if lProdOrderRtngLine.FindLast() then begin
                                IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                                    ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
                            end;
                            ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
                            ItemJnlLine.VALIDATE("Setup Time", 0);
                            ItemJnlLine.VALIDATE("Run Time", 0);

                            ItemJnlLine.VALIDATE("Output Quantity", Qty);

                            // ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
                            // ItemJnlLine."Source Code" := ItemJnlTemplate."Source Code";
                            // ItemJnlLine."Reason Code" := ItemJnlBatch."Reason Code";
                            // ItemJnlLine."Posting No. Series" := ItemJnlBatch."Posting No. Series";

                            // // >> #PMW110.00.02:T101
                            // IF AdditionalProdOrderLineExists(ProdOrderLine) THEN BEGIN
                            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Line No.";
                            // END ELSE BEGIN
                            //     IF "Additional Line Type" <> "Additional Line Type"::" " THEN BEGIN
                            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Add. Line attached to Line No.";
                            //     END;
                            // END;
                            // // << #PMW110.00.02:T101
                            //-001
                            ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
                            ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
                            ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
                            ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
                            //+001

                            //2) REGISTRAR
                            //insertar mov. reserva
                            MovReserva.LOCKTABLE;
                            MovReserva.RESET;
                            IF MovReserva.FINDLAST THEN
                                NumMov := MovReserva."Entry No." + 1;

                            MovReserva.INIT;
                            MovReserva."Entry No." := NumMov;
                            MovReserva.Positive := FALSE;
                            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                            MovReserva.VALIDATE("Source Type", 83);
                            MovReserva.VALIDATE("Source Subtype", 6);
                            MovReserva.VALIDATE("Source ID", 'SALIDA');
                            MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
                            MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
                            MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
                            MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
                            MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
                            MovReserva.VALIDATE("Quantity (Base)", (ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                            MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
                            IF Qty < 0 THEN
                                MovReserva."Appl.-to Item Entry" := ItemLedgEntry."Entry No.";
                            MovReserva."Creation Date" := WORKDATE;
                            MovReserva."No. of Units" := 1;
                            MovReserva.INSERT;

                            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
                            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
                            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
                            // ItemJnlLine."Bin Code" := BinCode;
                            ItemJnlLine.INSERT;

                            ItemJnlLine.RESET;
                            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
                            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
                            ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
                            ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
                            ItemJnlLine.FindSet();
                            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
                            COMMIT;

                        end
                        else begin
                            if SalidaEnv + Qty <> SalidaFab then
                                Error(Text001);
                        end;
                    end;

                end
                else begin
                    //NO HAY DE ENVASADO
                    if ItemLedgEntry.Quantity <> Qty then begin
                        Error(Text001);
                    end;

                end;
            end;
        end;


        // Error('VANESSA');
        //CONTROL LIMPIAR DIARIO
        ItemJnlLine.Reset();
        ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        ItemJnlLine.SETRANGE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.DeleteAll();

        //NUEVA PARTE
        //1) ABRIR DIARIO DE CONSUMOS
        ItemJnlLine.LOCKTABLE;
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        IF ItemJnlLine.FINDLAST THEN
            NextLineNo := ItemJnlLine."Line No." + 10000
        ELSE
            NextLineNo := 10000;

        //GET LINE PROD ORDER
        ProductionOrderLine.get(ProdOrder2.Status, ProdOrder2."No.", 10000);

        //COMPROBACIONES PARCIAL/COLGADAS
        ItemLedgEntryConsumo.Reset();
        ItemLedgEntryConsumo.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
        ItemLedgEntryConsumo.SetRange("Document No.", ProdOrder2."No.");
        ItemLedgEntryConsumo.SetRange("Item No.", ProductionOrderLine."Item No.");

        if not ItemLedgEntryConsumo.FindLast() then begin

            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := 'CONSUMO';
            ItemJnlLine."Journal Batch Name" := 'GENERICO';
            ItemJnlLine."Line No." := NextLineNo;
            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
            //ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
            ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
            IF ProductionOrderLine."Bin Code" <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");


            ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Setup Time", 0);
            ItemJnlLine.VALIDATE("Run Time", 0);

            ItemJnlLine.VALIDATE(Quantity, Qty);

            //-001
            ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
            ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
            ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
            ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
            //+001


            //2) REGISTRAR
            //insertar mov. reserva
            MovReserva.LOCKTABLE;
            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;

            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := FALSE;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.VALIDATE("Source Type", 83);
            MovReserva.VALIDATE("Source Subtype", 5);
            MovReserva.VALIDATE("Source ID", 'CONSUMO');
            MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
            MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
            MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
            //MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
            MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."No. of Units" := 1;
            MovReserva.INSERT;

            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
            // ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            Commit();

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
            ItemJnlLine.SETRANGE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.FindSet();
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        end
        else begin
            SalidaEnv := 0;
            SalidaConsEnv := 0;

            ItemLedgEntryEnvasado.Reset();
            ItemLedgEntryEnvasado.SetRange("Document No.", ItemLedgEntryConsumo."Document No.");
            ItemLedgEntryEnvasado.SetRange("Entry Type", ItemLedgEntryEnvasado."Entry Type"::Output);
            if ItemLedgEntryEnvasado.FindLast() then begin
                //HACER SALIDA FAB
                //SUMATORIO DE TODAS LAS SALIDAS DE FABRICACIÓN COINCIDA CON LAS DE ENVASADO

                if ItemLedgEntryConsumo.FindSet() then begin
                    repeat
                        SalidaConsEnv += -(ItemLedgEntryConsumo.Quantity);
                    until ItemLedgEntryConsumo.Next() = 0;
                end;
                if ItemLedgEntryEnvasado.FindSet() then begin
                    repeat
                        VarText := ItemLedgEntryEnvasado."Lot No.";
                        if not VarText.StartsWith('RT') then begin
                            SalidaEnv += ItemLedgEntryEnvasado.Quantity;
                        end;
                    until ItemLedgEntryEnvasado.Next() = 0;
                end;

                if SalidaConsEnv = SalidaEnv then begin
                    //SALIDA CONS ENV
                    ItemJnlLine.INIT;
                    ItemJnlLine."Journal Template Name" := 'CONSUMO';
                    ItemJnlLine."Journal Batch Name" := 'GENERICO';
                    ItemJnlLine."Line No." := NextLineNo;
                    ItemJnlLine.VALIDATE("Posting Date", WorkDate());
                    ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
                    ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
                    ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
                    ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
                    ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
                    ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
                    ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
                    //ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
                    ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
                    IF ProductionOrderLine."Bin Code" <> '' THEN
                        ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");


                    ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
                    ItemJnlLine.VALIDATE("Setup Time", 0);
                    ItemJnlLine.VALIDATE("Run Time", 0);

                    ItemJnlLine.VALIDATE(Quantity, Qty);

                    //-001
                    ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
                    ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
                    ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
                    ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
                    //+001


                    //2) REGISTRAR
                    //insertar mov. reserva
                    MovReserva.LOCKTABLE;
                    MovReserva.RESET;
                    IF MovReserva.FINDLAST THEN
                        NumMov := MovReserva."Entry No." + 1;

                    MovReserva.INIT;
                    MovReserva."Entry No." := NumMov;
                    MovReserva.Positive := FALSE;
                    MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                    MovReserva.VALIDATE("Source Type", 83);
                    MovReserva.VALIDATE("Source Subtype", 5);
                    MovReserva.VALIDATE("Source ID", 'CONSUMO');
                    MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
                    MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
                    MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
                    //MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
                    MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
                    MovReserva.VALIDATE("Quantity (Base)", -(ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
                    MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
                    MovReserva."Creation Date" := WORKDATE;
                    MovReserva."No. of Units" := 1;
                    MovReserva.INSERT;

                    ItemJnlLine."Num Lote" := MovReserva."Lot No.";
                    ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
                    ItemJnlLine."Retest Date" := MovReserva."Retest Date";
                    // ItemJnlLine."Bin Code" := BinCode;
                    ItemJnlLine.INSERT;

                    Commit();

                    ItemJnlLine.RESET;
                    ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
                    ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
                    ItemJnlLine.SETRANGE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
                    ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
                    ItemJnlLine.FindSet();
                    CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);

                end
                else begin
                    if SalidaConsEnv <> SalidaEnv + Qty then
                        Error(Text001);

                end;
            end
            else begin
                if ItemLedgEntryConsumo.FindSet() then begin
                    repeat
                        SalidaConsEnv += -(ItemLedgEntryConsumo.Quantity);
                    until ItemLedgEntryConsumo.Next() = 0;
                end;
                if SalidaConsEnv <> Qty then
                    Error(Text001);
            end;

        end;

        //código para cuando es una menos producción de envasado
        //APUNTA A LA OP DE FABRICACIÓN
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Document No.", ProdOrder."No.");
        ItemLedgEntry.SetRange("Orden Envasado Relacionada", ProdOrder2."No.");
        if ItemLedgEntry.FindFirst and (Qty < 0) then begin
            //1) ABRIR DIARIO DE PRODUCCIÓN
            ItemJnlLine.LOCKTABLE;
            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
            IF ItemJnlLine.FINDLAST THEN
                NextLineNo := ItemJnlLine."Line No." + 10000
            ELSE
                NextLineNo := 10000;
            //GET LINE PROD ORDER
            ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := 'SALIDA';
            ItemJnlLine."Journal Batch Name" := 'GENERICO';
            ItemJnlLine."Line No." := NextLineNo;
            ItemJnlLine."Orden Envasado Relacionada" := ProdOrder2."No.";

            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
            ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
            ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
            IF ProductionOrderLine."Bin Code" <> '' THEN
                ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
            ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
            ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
            lProdOrderRtngLine.Reset();
            lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
            if lProdOrderRtngLine.FindLast() then begin
                IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                    ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
            end;
            ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Setup Time", 0);
            ItemJnlLine.VALIDATE("Run Time", 0);

            ItemJnlLine.VALIDATE("Output Quantity", Qty);

            // ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
            // ItemJnlLine."Source Code" := ItemJnlTemplate."Source Code";
            // ItemJnlLine."Reason Code" := ItemJnlBatch."Reason Code";
            // ItemJnlLine."Posting No. Series" := ItemJnlBatch."Posting No. Series";

            // // >> #PMW110.00.02:T101
            // IF AdditionalProdOrderLineExists(ProdOrderLine) THEN BEGIN
            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Line No.";
            // END ELSE BEGIN
            //     IF "Additional Line Type" <> "Additional Line Type"::" " THEN BEGIN
            //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Add. Line attached to Line No.";
            //     END;
            // END;
            // // << #PMW110.00.02:T101
            //-001
            ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
            ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
            ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
            ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
            //+001

            //2) REGISTRAR
            //insertar mov. reserva
            MovReserva.LOCKTABLE;
            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;

            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := FALSE;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.VALIDATE("Source Type", 83);
            MovReserva.VALIDATE("Source Subtype", 6);
            MovReserva.VALIDATE("Source ID", 'SALIDA');
            MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
            MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
            MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
            MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
            MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", (ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
            IF Qty < 0 THEN
                MovReserva."Appl.-to Item Entry" := ItemLedgEntry."Entry No.";
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."No. of Units" := 1;
            MovReserva.INSERT;

            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
            // ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
            ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
            ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
            ItemJnlLine.FindSet();
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
            COMMIT;
        end;

        // Error('VANESSA');


    end;

    local procedure CreateOutputJnlLineMOEHSFabricacion(VAR ProdOrder: record "Production Order"; Qty: Decimal);
    var
        ItemJnlLine: record "Item Journal Line";
        ProductionJrnlMgt: Codeunit "Production Journal Mgt";
        NextLineNo: Integer;
        ProductionOrderLine: Record "Prod. Order Line";
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        lProdOrderRtngLine: Record "Prod. Order Routing Line";
        ItemLedgEntry: Record "Item Ledger Entry";
        ItemLedgEntry2: Record "Item Ledger Entry";
        ItemLedgEntryEnvasado: Record "Item Ledger Entry";
        ItemLedgEntryConsumo: Record "Item Ledger Entry";
        Qty2: Decimal;
        BoolIgualado: Boolean;
        SalidaFab: Decimal;
        SalidaEnv: Decimal;
        SalidaConsEnv: Decimal;
        VarText: Text;
        Text001: Label 'You are recording a packaging issue that does not match the production order quantity already recorded';
    begin
        // ItemLedgEntry2.Reset();
        // ItemLedgEntry2.Reset();
        // ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        // ItemLedgEntry2.SetRange("Document No.", ProdOrder."No.");
        // if ItemLedgEntry2.FindSet() then begin
        //     repeat
        //         Qty2 := Qty2 + ItemLedgEntry2.Quantity;
        //     until ItemLedgEntry2.Next() = 0;
        // end;
        // if Qty2 = 0 then begin
        //     BoolIgualado := true;
        // end;
        //APUNTA A LA OP DE FABRICACIÓN
        // ItemLedgEntry.Reset();
        // ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        // ItemLedgEntry.SetRange("Document No.", ProdOrder."No.");
        //ItemLedgEntry.SetRange("Orden Envasado Relacionada", ProdOrder2."No.");

        //CONTROL DE TOLERANCIA
        ToleranciaSalida(ProdOrder, ProdOrder.Quantity, Qty);
        //1) ABRIR DIARIO DE PRODUCCIÓN
        ItemJnlLine.LOCKTABLE;
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        IF ItemJnlLine.FINDLAST THEN
            NextLineNo := ItemJnlLine."Line No." + 10000
        ELSE
            NextLineNo := 10000;
        //GET LINE PROD ORDER
        ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'SALIDA';
        ItemJnlLine."Journal Batch Name" := 'GENERICO';
        ItemJnlLine."Line No." := NextLineNo;
        //ItemJnlLine."Orden Envasado Relacionada" := ProdOrder2."No.";

        ItemJnlLine.VALIDATE("Posting Date", WorkDate());
        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
        ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
        IF ProductionOrderLine."Bin Code" <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
        ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
        ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.Reset();
        lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
        lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
        if lProdOrderRtngLine.FindLast() then begin
            IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
        end;
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Setup Time", 0);
        ItemJnlLine.VALIDATE("Run Time", 0);

        ItemJnlLine.VALIDATE("Output Quantity", Qty);

        // ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
        // ItemJnlLine."Source Code" := ItemJnlTemplate."Source Code";
        // ItemJnlLine."Reason Code" := ItemJnlBatch."Reason Code";
        // ItemJnlLine."Posting No. Series" := ItemJnlBatch."Posting No. Series";

        // // >> #PMW110.00.02:T101
        // IF AdditionalProdOrderLineExists(ProdOrderLine) THEN BEGIN
        //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Line No.";
        // END ELSE BEGIN
        //     IF "Additional Line Type" <> "Additional Line Type"::" " THEN BEGIN
        //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Add. Line attached to Line No.";
        //     END;
        // END;
        // // << #PMW110.00.02:T101
        //-001
        ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
        ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
        ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
        ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
        //+001

        //2) REGISTRAR
        //insertar mov. reserva
        MovReserva.LOCKTABLE;
        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        MovReserva.INIT;
        MovReserva."Entry No." := NumMov;
        MovReserva.Positive := FALSE;
        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        MovReserva.VALIDATE("Source Type", 83);
        MovReserva.VALIDATE("Source Subtype", 6);
        MovReserva.VALIDATE("Source ID", 'SALIDA');
        MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
        MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
        MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
        MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
        MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
        MovReserva.VALIDATE("Quantity (Base)", (ROUND(Qty * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
        MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
        IF Qty < 0 THEN
            MovReserva."Appl.-to Item Entry" := ItemLedgEntry."Entry No.";
        MovReserva."Creation Date" := WORKDATE;
        MovReserva."No. of Units" := 1;
        MovReserva.INSERT;

        ItemJnlLine."Num Lote" := MovReserva."Lot No.";
        ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
        ItemJnlLine."Retest Date" := MovReserva."Retest Date";
        // ItemJnlLine."Bin Code" := BinCode;
        ItemJnlLine.INSERT;

        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.FindSet();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        COMMIT;
    end;



    local procedure RegistrarConsumEnvases(VAR ProdOrderEnvasado: record "Production Order"; codProductoPrincipal: code[20]; Qty: Decimal);
    var
        ItemJnlLine: record "Item Journal Line";
        ProdOrderLine: Record "Prod. Order Line";
        ConfFabri: record "Manufacturing Setup";
        TMovReser: record "Reservation Entry";
        TMovProd: record "Item Ledger Entry";
        PostConsumption: report "Registrar consumos pesadas";
        Text001: Label 'You must specify Batch on the PO finished product line.';

    begin

        ProdOrderLine.GET(ProdOrderLine.Status::Released, ProdOrderEnvasado."No.", 10000);
        ConfFabri.GET;
        //-285
        //borrar las posibles líneas
        DeleteJnlLines(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProdOrderEnvasado."No.", ProdOrderLine."Line No.");
        COMMIT;
        //+285
        //calcular los consumos
        CLEAR(PostConsumption);
        PostConsumption.InitializeRequestTABLETS(WORKDATE, 1, ConfFabri."Components at Location", ProdOrderEnvasado."No.");
        PostConsumption.SetTemplateAndBatchNameComsuption(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProdOrderLine."Line No.", ProdOrderEnvasado."No.", codProductoPrincipal);
        PostConsumption.USEREQUESTPAGE(FALSE);
        PostConsumption.RUNMODAL;
        COMMIT;

        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
        ItemJnlLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos");
        ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrderEnvasado."No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
        IF ItemJnlLine.FINDSET THEN BEGIN
            TMovReser.RESET;
            TMovReser.SETRANGE("Source ID", ProdOrderEnvasado."No.");
            TMovReser.SETRANGE("Source Prod. Order Line", ProdOrderLine."Line No.");
            TMovReser.SETRANGE("Source Type", 5406);
            TMovReser.SETRANGE("Source Subtype", 3);
            TMovReser.SETFILTER("Lot No.", '<>%1', '');
            IF NOT TMovReser.FINDFIRST THEN BEGIN
                TMovProd.RESET;
                TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                TMovProd.SETRANGE("Order No.", ProdOrderEnvasado."No.");
                TMovProd.SETRANGE("Order Line No.", ProdOrderLine."Line No.");
                TMovProd.SETFILTER("Lot No.", '<>%1', '');
                IF NOT TMovProd.FINDFIRST THEN
                    ERROR(Text001);
            END;

            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
            COMMIT;

        END;
    end;

    local procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer);
    var
        ItemJnlLine2: record "Item Journal Line";
        ReservEntry: record "Reservation Entry";
    begin
        //-285
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", ProdOrderNo);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //+285
    end;

    local procedure ReservEntryExist(ItemJnlLine2: Record "Item Journal Line"; VAR ReservEntry: Record "Reservation Entry"): Boolean;
    var
    begin
        //-285
        WITH ItemJnlLine2 DO BEGIN
            ReservEntry.RESET;
            ReservEntry.SETCURRENTKEY(
                "Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line");
            ReservEntry.SETRANGE("Source ID", "Journal Template Name");
            ReservEntry.SETRANGE("Source Ref. No.", "Line No.");
            ReservEntry.SETRANGE("Source Type", DATABASE::"Item Journal Line");
            ReservEntry.SETRANGE("Source Subtype", "Entry Type");
            ReservEntry.SETRANGE("Source Batch Name", "Journal Batch Name");
            ReservEntry.SETRANGE("Source Prod. Order Line", 0);
            IF NOT ReservEntry.ISEMPTY THEN
                EXIT(TRUE);

            EXIT(FALSE);
        END;
        //+285
    end;

    LOCAL PROCEDURE AsignarLote(VAR ProductionOrder: Record 5405; BoolTypeOfFinish: Boolean);
    VAR
        Text001: Label 'Lot already assigned';
        LotNo: Code[20];
        recProdOrderLine: Record 5406;
        MovReserva: record 337;
        NumMov: Integer;
        NoSeriesMgt: codeunit NoSeriesManagement;
        recItem: record Item;
        CurrentStructure: Code[20];
        ProdStructure: Record "Production Structure Header M";
        ProdOrder: Record "Production Order";
        BusqEstrOrder: Record "Production Structure Header M";
        BusqProdOrder: Record "Production Order";
        Company: record "Company Information";
        Item: Record Item;
        Question: Label 'Do you want to change the batch of the re-bottling order?';
        ReserveProdOrderLine: Codeunit "Prod. Order Line-Reserve";
        Text002: Label 'Process canceled by user';
    BEGIN
        //control ya asignado
        //CONTROL DE SI ES ORDEN DE RE-ENVASADO SE PUEDE CAMBIAR EL LOTE Y SE LE AÑADE UN NUEVO SEGUIMIENTO

        if (ProductionOrder."Lot No." <> '') and (ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"Manufacturing Structure") then
            error(Text001);
        if ProductionOrder."Order Structure Type" = ProductionOrder."Order Structure Type"::"Re-Bottling Structure" then begin
            if not Dialog.Confirm(Question) then
                Error(Text002);
        end;


        recItem.GET(ProductionOrder."Source No.");
        recItem.TestField("Lot Nos.");


        recProdOrderLine.RESET();
        recProdOrderLine.SetRange(Status, ProductionOrder.Status);
        recProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
        recProdOrderLine.FindFirst(); //error si no existe

        MovReserva.RESET;
        MovReserva.SETRANGE("Source Type", 5406);
        MovReserva.SETRANGE("Source Subtype", 3);
        MovReserva.SETRANGE("Source ID", ProductionOrder."No.");
        MovReserva.SETRANGE("Item No.", ProductionOrder."Source No.");
        MovReserva.setrange("Lot No.", ProductionOrder."Lot No.");
        MovReserva.DeleteAll();

        //VER SI VIENE POR LA PARTE DE CAMBIO TYPE OF FINISH
        if BoolTypeOfFinish then begin
            LotNo := ProductionOrder."Lot No. Recap";
            LotNo += '-' + FORMAT(ProductionOrder."Type of finish");
        end
        else
            LotNo := NoSeriesMgt.GetNextNo(recItem."Lot Nos.", WORKDATE, TRUE);

        ProductionOrder."Lot No." := LotNo;

        ProductionOrder.MODIFY;



        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        MovReserva.INIT;
        MovReserva."Entry No." := NumMov;
        MovReserva.Positive := TRUE;
        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
        MovReserva.VALIDATE("Source Type", 5406);
        MovReserva.VALIDATE("Source Subtype", 3);
        MovReserva.VALIDATE("Source ID", recProdOrderLine."Prod. Order No.");
        MovReserva.VALIDATE("Source Prod. Order Line", recProdOrderLine."Line No.");
        MovReserva.VALIDATE("Item No.", recProdOrderLine."Item No.");
        MovReserva.VALIDATE("Variant Code", recProdOrderLine."Variant Code");
        MovReserva.VALIDATE("Location Code", recProdOrderLine."Location Code");
        MovReserva.VALIDATE("Quantity (Base)", (ROUND(recProdOrderLine.Quantity * recProdOrderLine."Qty. per Unit of Measure", 0.00001)));
        MovReserva.VALIDATE("Lot No.", LotNo);
        MovReserva."Creation Date" := WORKDATE;
        MovReserva."Expected Receipt Date" := WORKDATE;
        MovReserva."Created By" := USERID;
        MovReserva.INSERT;


    END;

    LOCAL PROCEDURE ModificarLote(VAR ProductionOrder: Record 5405);
    VAR
        MovReserva: record 337;
        recProdOrderLine: Record 5406;
    BEGIN
        //eliminar reservas
        recProdOrderLine.RESET();
        recProdOrderLine.SetRange(Status, ProductionOrder.Status);
        recProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
        recProdOrderLine.FindFirst();

        MovReserva.RESET;
        MovReserva.SETRANGE("Source Type", 5406);
        MovReserva.SETRANGE("Source Subtype", 3);
        MovReserva.SETRANGE("Source ID", ProductionOrder."No.");
        MovReserva.SETRANGE("Item No.", ProductionOrder."Source No.");
        MovReserva.setrange("Lot No.", ProductionOrder."Lot No.");
        MovReserva.DeleteAll();

        //LLAMAR A LA FUNCIÓN CON FLAG ACTIVADO DE QUE VIENE DE CAMBIO DE TYPE FINISH
        AsignarLote(ProductionOrder, true);
    END;

    LOCAL PROCEDURE ModificarLote2(VAR ProductionOrder: Record 5405);
    VAR
        MovReserva: record 337;
        recProdOrderLine: Record 5406;
    BEGIN
        //eliminar reservas
        recProdOrderLine.RESET();
        recProdOrderLine.SetRange(Status, ProductionOrder.Status);
        recProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
        recProdOrderLine.FindFirst();

        MovReserva.RESET;
        MovReserva.SETRANGE("Source Type", 5406);
        MovReserva.SETRANGE("Source Subtype", 3);
        MovReserva.SETRANGE("Source ID", ProductionOrder."No.");
        MovReserva.SETRANGE("Item No.", ProductionOrder."Source No.");
        MovReserva.setrange("Lot No.", ProductionOrder."Lot No.");
        MovReserva.DeleteAll();

        //LLAMAR A LA FUNCIÓN CON FLAG ACTIVADO DE QUE VIENE DE CAMBIO DE TYPE FINISH
        AsignarLote(ProductionOrder, false);
    END;

    LOCAL PROCEDURE MotivoEliminacion(VAR ProductionOrder: Record 5405);
    VAR
        recAuditoriaOP: record 50082;
        intNoMov: Integer;
    BEGIN
        //insertar en tabla            
        recAuditoriaOP.RESET;
        if recAuditoriaOP.FINDLAST THEN
            intNoMov := recAuditoriaOP."Entry No." + 1
        ELSE
            intNoMov := 1;
        recAuditoriaOP.INIT;
        recAuditoriaOP."Entry No." := intNoMov;
        recAuditoriaOP."User ID" := USERID;
        recAuditoriaOP."Deletion Date" := CURRENTDATETIME;
        recAuditoriaOP."OP No." := ProductionOrder."No.";
        recAuditoriaOP."Deletion Reason" := ProductionOrder."Deletion Reason";
        recAuditoriaOP."Item No" := ProductionOrder."Source No.";
        recAuditoriaOP."Lot No" := ProductionOrder."Lot No.";
        recAuditoriaOP."Item Name" := ProductionOrder.Description;
        recAuditoriaOP.INSERT;
    END;

    LOCAL PROCEDURE AsignarLoteEnvasado(VAR ProductionOrder: Record 5405; LotNo: Code[20]; intContador: Integer);
    VAR

        recProdOrderLine: Record 5406;
        MovReserva: record 337;
        NumMov: Integer;
        ProdStruct: Record "Production Structure Header M";
        NoSeriesMgt: codeunit NoSeriesManagement;
        BottlingLotNo: code[20];
    BEGIN


        recProdOrderLine.RESET();
        recProdOrderLine.SetRange(Status, ProductionOrder.Status);
        recProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
        recProdOrderLine.FindFirst(); //error si no existe

        if intContador = 0 then
            BottlingLotNo := LotNo
        else
            BottlingLotNo := LotNo + '/' + FORMAT(intContador);

        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        MovReserva.INIT;
        MovReserva."Entry No." := NumMov;
        MovReserva.Positive := TRUE;
        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
        MovReserva.VALIDATE("Source Type", 5406);
        MovReserva.VALIDATE("Source Subtype", 3);
        MovReserva.VALIDATE("Source ID", recProdOrderLine."Prod. Order No.");
        MovReserva.VALIDATE("Source Prod. Order Line", recProdOrderLine."Line No.");
        MovReserva.VALIDATE("Item No.", recProdOrderLine."Item No.");
        MovReserva.VALIDATE("Variant Code", recProdOrderLine."Variant Code");
        MovReserva.VALIDATE("Location Code", recProdOrderLine."Location Code");
        MovReserva.VALIDATE("Quantity (Base)", (ROUND(recProdOrderLine.Quantity * recProdOrderLine."Qty. per Unit of Measure", 0.00001)));
        MovReserva.VALIDATE("Lot No.", BottlingLotNo);
        MovReserva."Creation Date" := WORKDATE;
        MovReserva."Expected Receipt Date" := WORKDATE;
        MovReserva."Created By" := USERID;
        MovReserva.INSERT;

        ProductionOrder."Lot No." := BottlingLotNo;
        ProductionOrder.MODIFY;
    END;

    LOCAL PROCEDURE CalcularFlete(SalesHeader: Record 36);
    VAR
        SalesLine: Record 37;
        TCabPackList: Record 50036;
        RelacionVolumenPeso: Decimal;
        PesoTasable: Decimal;
        TotalFRA: Decimal;
        TarifasFlete: Record 50034;
        PorcentajePeaje: Decimal;
        PorcentajeFuel: Decimal;
        ConfVentas: Record 311;
        ImporteFleteKG: Decimal;
        ImporteFletePed: Decimal;
        TarifaSeguro: Record 50035;
        ImporteSeguro: Decimal;
        ImporteADR: Decimal;
        ImporteFSCH: Decimal;
        ImportePeaje: Decimal;
        ImporteFuel: Decimal;
        Item: Record 27;
        blnEncontrado: Boolean;
        TarifasFleteEscalado: Record 50034;
        MaximoEscalado: Decimal;
        KGAplicados: Decimal;
        FiltroCPAplicado: Text[250];
        PrecioAplicado: Decimal;
        Albaran: Record "Sales Shipment Header";
    BEGIN
        //-047
        //-001
        //calcular flete
        COMMIT;


        SalesLine.SETRANGE(SalesLine."Document Type", SalesHeader."Document Type");
        SalesLine.SETRANGE(SalesLine."Document No.", SalesHeader."No.");
        SalesLine.SETRANGE(SalesLine.Type, SalesLine.Type::Item);
        IF SalesLine.FINDFIRST THEN BEGIN
            //Packing List: obter peso bruto y volumen
            Albaran.get(SalesLine."Shipment No.");
            TCabPackList.SetRange("Tipo Registro", 0);
            TCabPackList.SetRange("Nº Pedido", Albaran."Order No.");
            TCabPackList.FindFirst();
            TCabPackList.CALCFIELDS("Total Peso Bruto (Kg)");
            TCabPackList.CALCFIELDS("Total Vol. Real (m3)");
            RelacionVolumenPeso := TCabPackList."Total Vol. Real (m3)" * 333;
            IF TCabPackList."Total Peso Bruto (Kg)" >= RelacionVolumenPeso THEN
                PesoTasable := ROUND(TCabPackList."Total Peso Bruto (Kg)", 100, '>')
            ELSE
                PesoTasable := ROUND(RelacionVolumenPeso, 100, '>');

            //los KG son hasta...
            blnEncontrado := FALSE;
            //-305
            KGAplicados := 0;
            FiltroCPAplicado := '';
            PrecioAplicado := 0;
            //+305
            TarifasFlete.RESET;
            TarifasFlete.SETRANGE(Destino, SalesHeader."Ship-to Country/Region Code");
            TarifasFlete.SETRANGE(Transporte, SalesHeader."Shipping Agent Code");
            TarifasFlete.SETFILTER(KG, '>=%1', PesoTasable);
            IF TarifasFlete.FINDFIRST THEN BEGIN
                REPEAT
                    IF CumpleFiltroCP(TarifasFlete."Filtro código", SalesHeader."Ship-to Post Code", SalesHeader."Ship-to Country/Region Code") THEN
                        blnEncontrado := TRUE;
                    IF blnEncontrado THEN BEGIN
                        TotalFRA := TarifasFlete.Precio * PesoTasable;
                        PorcentajePeaje := TarifasFlete."% Peaje";
                        PorcentajeFuel := TarifasFlete."% Fuel";
                        //-305
                        KGAplicados := TarifasFlete.KG;
                        FiltroCPAplicado := TarifasFlete."Filtro código";
                        PrecioAplicado := TarifasFlete.Precio;
                        //+305
                    END;
                UNTIL (TarifasFlete.NEXT = 0) OR blnEncontrado = TRUE;
            END ELSE BEGIN
                TotalFRA := 0;
                PorcentajePeaje := 0;
                PorcentajeFuel := 0;
            END;

            //-046
            // m ximo escalado
            IF blnEncontrado THEN BEGIN
                TarifasFleteEscalado.RESET;
                //-305
                //TarifasFleteEscalado.SETRANGE(Destino,TarifasFlete.Destino);
                //TarifasFleteEscalado.SETRANGE(Transporte,TarifasFlete.Transporte);
                //TarifasFleteEscalado.SETFILTER(KG,'<%1',TarifasFlete.KG);
                //TarifasFleteEscalado.SETRANGE("Filtro c¢digo",TarifasFlete."Filtro c¢digo");
                TarifasFleteEscalado.SETRANGE(Destino, SalesHeader."Ship-to Country/Region Code");
                TarifasFleteEscalado.SETRANGE(Transporte, SalesHeader."Shipping Agent Code");
                TarifasFleteEscalado.SETFILTER(KG, '<%1', KGAplicados);
                TarifasFleteEscalado.SETRANGE("Filtro código", FiltroCPAplicado);
                //+305
                IF TarifasFleteEscalado.FINDLAST THEN BEGIN
                    MaximoEscalado := TarifasFleteEscalado.KG * TarifasFleteEscalado.Precio;
                    IF MaximoEscalado > TotalFRA THEN BEGIN
                        TotalFRA := MaximoEscalado;
                    END;
                END;
            END;
            //+046

            //FSCH
            ConfVentas.GET;
            ImporteFSCH := TotalFRA * (ConfVentas.FSCH / 100);

            //ADR
            Item.GET(SalesLine."No.");
            IF Item.ADR <> Item.ADR::" " THEN
                ImporteADR := TotalFRA * (ConfVentas.ADR / 100)
            ELSE
                ImporteADR := 0;

            //Peaje
            ImportePeaje := TotalFRA * (PorcentajePeaje / 100);

            //Fuel
            ImporteFuel := TotalFRA * (PorcentajeFuel / 100);

            //Seguro
            TarifaSeguro.RESET;
            TarifaSeguro.SETRANGE(Transporte, SalesHeader."Shipping Agent Code");
            TarifaSeguro.SETFILTER(KG, '>=%1', PesoTasable);
            IF TarifaSeguro.FINDFIRST THEN
                ImporteSeguro := TarifaSeguro.Precio
            ELSE
                ImporteSeguro := 0;


            //TotalBase
            TotalFRA := TotalFRA + ImporteFSCH + ImporteADR + ImportePeaje + ImporteFuel + ImporteSeguro;

            //Flete por KG
            IF TCabPackList."Total Peso Bruto (Kg)" > 0 THEN
                ImporteFleteKG := TotalFRA / TCabPackList."Total Peso Bruto (Kg)"
            ELSE
                ImporteFleteKG := 0;

            IF ImporteFleteKG > 0 THEN BEGIN
                SalesHeader.VALIDATE("Flete - Precio/Kg (Euros)", ImporteFleteKG);
                SalesHeader.MODIFY;
            END ELSE BEGIN
                SalesHeader.VALIDATE("Flete - Precio/Kg (Euros)", 0);
                SalesHeader.MODIFY;
            END;
        END ELSE BEGIN
            SalesHeader.VALIDATE("Flete - Precio/Kg (Euros)", 0);
            SalesHeader.MODIFY;
        END;
        //+001

        //CÁLCULO IMPORTE FLETE
        ImporteFletePed := SalesHeader."Flete - Precio/Kg (Euros)" * TCabPackList."Total Peso Bruto (Kg)";
        SalesHeader.VALIDATE("Importe Flete", ImporteFletePed);
        SalesHeader.MODIFY;
        //+047
    END;

    LOCAL PROCEDURE CumpleFiltroCP(txtFiltroCP: Text[250]; codCP: Code[20]; codPais: Code[10]) blnEncontrado: Boolean;
    VAR
        PostCode: Record 225;
    BEGIN
        //-001
        blnEncontrado := FALSE;

        PostCode.RESET;
        PostCode.SETFILTER(Code, txtFiltroCP);
        PostCode.SETRANGE("Country/Region Code", codPais);
        IF PostCode.FINDFIRST THEN BEGIN
            REPEAT
                IF PostCode.Code = codCP THEN
                    blnEncontrado := TRUE;
            UNTIL (PostCode.NEXT = 0) OR blnEncontrado;
        END;
        //+001
    END;

    LOCAL PROCEDURE Prueba();
    VAR

    BEGIN
        //-001
        message('prueba');
        //+001
    END;

    //procedimiento estándar registrar diario producto
    local procedure RegistroDiarioProducto(LotNoInformation: Record "Lot No. Information"; EntryType: Boolean);
    var
        ItemJnlLine: record "Item Journal Line";
        ReservEntry: record "Reservation Entry";
        CreateReservEntry: codeunit "Create Reserv. Entry";
        ItemJnlPostLine: codeunit "Item Jnl.-Post Line";
        CurrentEntryStatus: enum "Reservation Status";
        ReservEntryFor: record "Reservation Entry";
        Lot: record "Lot No. Information";
    begin
        //SI ENTRYTYPE ES TRUE --> AJUSTE POSITIVO; SI ES FALSE --> AJUSTE NEGATIVO
        //datos en la línea de diario de producto
        ItemJnlLine.INIT;
        ItemJnlLine."Document No." := 'TT';
        ItemJnlLine."Posting Date" := WORKDATE;
        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
        ItemJnlLine."Location Code" := 'MOEHS';
        ItemJnlLine.VALIDATE("Item No.", 'M0674');
        ItemJnlLine.VALIDATE(Quantity, 1);
        ItemJnlLine."Lot No." := '3315';

        //Crear reserva (esto hay que adaptarlo)
        CLEAR(ReservEntry);
        ReservEntry.INIT;
        CLEAR(ReservEntryFor);
        CLEAR(CreateReservEntry);

        ReservEntryFor.INIT;
        ReservEntryFor."Lot No." := ItemJnlLine."Lot No.";


        CreateReservEntry.CreateReservEntryFor(
        DATABASE::"Item Journal Line",
        3,
        ItemJnlLine."Journal Template Name", //'',
        ItemJnlLine."Journal Batch Name", //'',
        0,
        ItemJnlLine."Line No.", //0,
        1,
        ItemJnlLine.Quantity,
        ItemJnlLine."Quantity (Base)",
        ReservEntryFor);

        IF ((ItemJnlLine.Quantity > 0) AND (ItemJnlLine."Entry Type" IN
        [ItemJnlLine."Entry Type"::Purchase, ItemJnlLine."Entry Type"::"Positive Adjmt.", ItemJnlLine."Entry Type"::Transfer])) OR
        ((ItemJnlLine.Quantity < 0) AND (ItemJnlLine."Entry Type" IN
        [ItemJnlLine."Entry Type"::Sale, ItemJnlLine."Entry Type"::"Negative Adjmt."])) THEN
            CreateReservEntry.CreateEntry(ItemJnlLine."Item No.",
                ItemJnlLine."Variant Code",
                ItemJnlLine."Location Code",
                ItemJnlLine.Description,
                WORKDATE,
                WORKDATE, 0, CurrentEntryStatus::Surplus)
        ELSE
            CreateReservEntry.CreateEntry(ItemJnlLine."Item No.",
                ItemJnlLine."Variant Code",
                ItemJnlLine."Location Code",
                ItemJnlLine.Description,
                WORKDATE,
                WORKDATE, 0, CurrentEntryStatus::Prospect);

        ReservEntry.FINDLAST;

        CreateReservEntry.GetLastEntry(ReservEntry);

        IF ItemJnlLine."Expiration Date" <> 0D THEN BEGIN
            ReservEntry."Expiration Date" := ItemJnlLine."Expiration Date";
            ReservEntry.MODIFY;
        END;

        IF Lot.GET(ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ItemJnlLine."Lot No.") THEN BEGIN
            ReservEntry."Expiration Date" := Lot."Expiration Date";
            ReservEntry.MODIFY;
        END;


        //una vez insertado el seguimiento hay que dejarlo en blanco en la línea del diario
        ItemJnlLine."Lot No." := '';
        //llamada a función que registra
        ItemJnlPostLine.RunWithCheck(ItemJnlLine);


    end;

    procedure RegistroDiarioProducto_2(ValProducto: Code[20]; ValVariante: Code[20]; ValLote: Code[20]; ValQty: Decimal; ValAlm: Code[10]; Pos: Boolean; UsuarioRFID: Code[50]; ValBin: Code[20]);
    var
        ItemJnlLine: record "Item Journal Line";
        ReservationEntry: record "Reservation Entry";
        CreateReservEntry: codeunit "Create Reserv. Entry";
        ItemJnlPostLine: codeunit "Item Jnl.-Post Line";
        CurrentEntryStatus: enum "Reservation Status";
        ReservEntryFor: record "Reservation Entry";
        Lot: record "Lot No. Information";
        LineNo: Integer;
        recItem: Record Item;
        intEntry: Integer;
    begin
        //SI POS ES TRUE --> AJUSTE POSITIVO; SI ES FALSE --> AJUSTE NEGATIVO
        //SE HACE GEENÉRICO PARA QUE SE PUEDA UTILIZAR EN MÁS DE UN SITIO
        //datos en la línea de diario de producto

        ItemJnlLine.reset;
        ItemJnlLine.setrange("Journal Template Name", 'PRODUCTO');
        itemJnlLine.SETRANGE("Journal Batch Name", 'CUBAS');
        ItemJnlLine.DELETEALL;



        ItemJnlLine.INIT;


        if Pos = true then begin
            ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Positive Adjmt.";
        end
        else begin
            ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
        end;

        ItemJnlLine."Journal Template Name" := 'PRODUCTO';
        ItemJnlLine."Journal Batch Name" := 'CUBAS';
        ItemJnlLine."Document No." := 'Unificar';
        ItemJnlLine."Posting Date" := WorkDate();
        ItemJnlLine."Line No." := LineNo;
        ItemJnlLine.VALIDATE("Item No.", ValProducto);
        ItemJnlLine."Location Code" := ValAlm;
        ItemJnlLine."Bin Code" := ValBin;
        ItemJnlLine.VALIDATE(Quantity, ValQty);
        recItem.GET(ItemJnlLine."Item No.");
        ItemJnlLine."Unit Cost" := recItem."Unit Cost";
        ItemJnlLine."Variant Code" := ValVariante;
        ItemJnlLine.INSERT;

        IF ValLote <> '' THEN BEGIN
            if Pos then begin
                ReservationEntry.reset;
                ReservationEntry.FindLast();
                intEntry := ReservationEntry."Entry No." + 1;

                ReservationEntry.INIT;
                ReservationEntry."Entry No." := intEntry;
                ReservationEntry.Positive := TRUE;
                ReservationEntry."Item No." := ValProducto;
                ReservationEntry."Location Code" := ItemJnlLine."Location Code";
                ReservationEntry."Quantity (Base)" := ValQty;
                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                ReservationEntry.Description := recItem.Description;
                ReservationEntry."Creation Date" := WORKDATE;
                ReservationEntry."Source Type" := 83;
                ReservationEntry."Source Subtype" := 2;
                ReservationEntry."Source ID" := 'PRODUCTO';
                ReservationEntry."Source Batch Name" := 'CUBAS';
                ReservationEntry."Source Ref. No." := LineNo;
                ReservationEntry."Expected Receipt Date" := WORKDATE;
                ReservationEntry."Qty. per Unit of Measure" := 1;
                ReservationEntry.Quantity := ValQty;
                ReservationEntry."Qty. to Handle (Base)" := ValQty;
                ;
                ReservationEntry."Qty. to Invoice (Base)" := ValQty;
                ;
                ReservationEntry."Quantity Invoiced (Base)" := 0;
                ReservationEntry."Lot No." := ValLote;
                ReservationEntry."Variant Code" := ValVariante;
                ReservationEntry.Correction := FALSE;
                ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                ReservationEntry.INSERT;
            end
            else begin
                ReservationEntry.Positive := false;
                ReservationEntry."Item No." := ValProducto;
                ReservationEntry."Location Code" := ValAlm;
                ReservationEntry."Quantity (Base)" := -ValQty;
                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                ReservationEntry.Description := recItem.Description;
                ReservationEntry."Creation Date" := WORKDATE;
                ReservationEntry."Source Type" := 83;
                ReservationEntry."Source Subtype" := 3;
                ReservationEntry."Source ID" := 'PRODUCTO';
                ReservationEntry."Source Batch Name" := 'CUBAS';
                ReservationEntry."Source Ref. No." := LineNo;
                ReservationEntry."Expected Receipt Date" := WORKDATE;
                ReservationEntry."Qty. per Unit of Measure" := 1;
                ReservationEntry.Quantity := -ValQty;
                ReservationEntry."Qty. to Handle (Base)" := -ValQty;
                ReservationEntry."Qty. to Invoice (Base)" := -ValQty;
                ReservationEntry."Quantity Invoiced (Base)" := 0;
                ReservationEntry."Lot No." := ValLote;
                ReservationEntry."Variant Code" := '';
                ReservationEntry.Correction := FALSE;
                ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                ReservationEntry.INSERT;
            end;
        end;

        //Registrar diario
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'PRODUCTO');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'CUBAS');

        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);



        // //SOLO SE VA A PODER 
        // ItemJnlLine."Location Code" := ValAlm;
        // ItemJnlLine.VALIDATE("Item No.", ValProducto);
        // ItemJnlLine.VALIDATE(Quantity, ValQty);
        // ItemJnlLine.VALIDATE("Variant Code", ValVariante);
        // ItemJnlLine."Lot No." := ValLote;
        // ItemJnlLine."Usuario RFID" := UsuarioRFID;


        // //Crear reserva (esto hay que adaptarlo)
        // CLEAR(ReservEntry);
        // ReservEntry.INIT;
        // CLEAR(ReservEntryFor);
        // CLEAR(CreateReservEntry);

        // ReservEntryFor.INIT;
        // ReservEntryFor."Lot No." := ItemJnlLine."Lot No.";


        // CreateReservEntry.CreateReservEntryFor(
        // DATABASE::"Item Journal Line",
        // ItemJnlLine."Entry Type",
        // ItemJnlLine."Journal Template Name", //'',
        // ItemJnlLine."Journal Batch Name", //'',
        // 0,
        // ItemJnlLine."Line No.", //0,
        // 1,
        // ItemJnlLine.Quantity,
        // ItemJnlLine."Quantity (Base)",
        // ReservEntryFor);

        // IF ((ItemJnlLine.Quantity > 0) AND (ItemJnlLine."Entry Type" IN
        // [ItemJnlLine."Entry Type"::Purchase, ItemJnlLine."Entry Type"::"Positive Adjmt.", ItemJnlLine."Entry Type"::Transfer])) OR
        // ((ItemJnlLine.Quantity < 0) AND (ItemJnlLine."Entry Type" IN
        // [ItemJnlLine."Entry Type"::Sale, ItemJnlLine."Entry Type"::"Negative Adjmt."])) THEN
        //     CreateReservEntry.CreateEntry(ItemJnlLine."Item No.",
        //         ItemJnlLine."Variant Code",
        //         ItemJnlLine."Location Code",
        //         ItemJnlLine.Description,
        //         WORKDATE,
        //         WORKDATE, 0, CurrentEntryStatus::Surplus)
        // ELSE
        //     CreateReservEntry.CreateEntry(ItemJnlLine."Item No.",
        //         ItemJnlLine."Variant Code",
        //         ItemJnlLine."Location Code",
        //         ItemJnlLine.Description,
        //         WORKDATE,
        //         WORKDATE, 0, CurrentEntryStatus::Prospect);

        // ReservEntry.FINDLAST;

        // CreateReservEntry.GetLastEntry(ReservEntry);

        // IF ItemJnlLine."Expiration Date" <> 0D THEN BEGIN
        //     ReservEntry."Expiration Date" := ItemJnlLine."Expiration Date";
        //     ReservEntry.MODIFY;
        // END;

        // IF Lot.GET(ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ItemJnlLine."Lot No.") THEN BEGIN
        //     ReservEntry."No. of Units" := Lot."No. of Units";
        //     ReservEntry."External Lot No." := Lot."External Lot No.";
        //     ReservEntry."Quarantine Date" := Lot."Quarantine Date";
        //     ReservEntry."Retest Date" := Lot."Retest Date";
        //     ReservEntry."Entry Date" := Lot."Entry Date";
        //     ReservEntry.Status := Lot.Status;
        //     ReservEntry."Warranty Date" := Lot."Warranty Date";
        //     ReservEntry."Expiration Date" := Lot."Expiration Date";
        //     ReservEntry.MODIFY;
        // END;


        // //una vez insertado el seguimiento hay que dejarlo en blanco en la línea del diario
        // ItemJnlLine."Lot No." := '';
        // //llamada a función que registra
        // ItemJnlPostLine.RunWithCheck(ItemJnlLine);


    end;

    [EventSubscriber(ObjectType::Page, 50, 'OnBeforeActionEvent', 'Release', false, false)]
    local procedure OnBeforeReleaseActionPurchaseOrder(var Rec: Record "Purchase Header")
    var
        RecLines: Record "Purchase Line";
        RecItem: Record Item;
        Text50000: Label 'The product ';
        Text50001: Label ' does not have an approved supplier';
        auxCodeVendor: Code[20];
        auxRecItemVendorMoehs: Record "Item Vendor Moehs";
    begin
        RecLines.SETRANGE("Document Type", Rec."Document Type");
        RecLines.SETRANGE("Document No.", Rec."No.");
        auxCodeVendor := Rec."Buy-from Vendor No.";
        IF RecLines.FINDSET THEN BEGIN
            REPEAT
                if RecItem.Get(RecLines."No.") then
                    if RecItem."Use Only Approved Manufact" = true then begin
                        auxRecItemVendorMoehs.SETRANGE("Vendor No.", auxCodeVendor);
                        auxRecItemVendorMoehs.SETRANGE("Item No.", RecLines."No.");
                        auxRecItemVendorMoehs.SETRANGE("Manufacturer Code", RecLines."Manufacturer Code");
                        if auxRecItemVendorMoehs.FindSet then begin
                            if auxRecItemVendorMoehs.Approved <> true then
                                ERROR(Text50000 + RecLines."No." + Text50001);
                        end
                        else
                            ERROR(Text50000 + RecLines."No." + Text50001);
                    end;
            UNTIL RecLines.NEXT = 0;
        END;

    end;


    PROCEDURE AsignarLoteLineaOP(ProductionOrder: Record 5405; Almacen: Boolean);
    VAR
        Text001: Label 'Lot already assigned';
        LotNo: Code[20];
        recProdOrderLine: Record 5406;
        MovReserva: record 337;
        NumMov: Integer;
        NoSeriesMgt: codeunit NoSeriesManagement;
        recItem: record Item;
    BEGIN

        if Almacen = true then
            LotNo := ProductionOrder."Lot No.";
        if Almacen = false then
            LotNo := 'RT' + ProductionOrder."Lot No.";

        recProdOrderLine.RESET();
        recProdOrderLine.SetRange(Status, ProductionOrder.Status);
        recProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
        recProdOrderLine.FindLast(); //error si no existe

        if recItem.Get(recProdOrderLine."Item No.") then begin
            if recItem."Item Tracking Code" <> '' then begin
                MovReserva.RESET;
                IF MovReserva.FINDLAST THEN
                    NumMov := MovReserva."Entry No." + 1;

                MovReserva.INIT;
                MovReserva."Entry No." := NumMov;
                MovReserva.Positive := TRUE;
                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
                MovReserva.VALIDATE("Source Type", 5406);
                MovReserva.VALIDATE("Source Subtype", 3);
                MovReserva.VALIDATE("Source ID", recProdOrderLine."Prod. Order No.");
                MovReserva.VALIDATE("Source Prod. Order Line", recProdOrderLine."Line No.");
                MovReserva.VALIDATE("Item No.", recProdOrderLine."Item No.");
                MovReserva.VALIDATE("Variant Code", recProdOrderLine."Variant Code");
                MovReserva.VALIDATE("Location Code", recProdOrderLine."Location Code");
                MovReserva.VALIDATE("Quantity (Base)", recProdOrderLine.Quantity);
                MovReserva.VALIDATE("Lot No.", LotNo);
                MovReserva."Creation Date" := WORKDATE;
                MovReserva."Expected Receipt Date" := WORKDATE;
                MovReserva."Created By" := USERID;
                MovReserva.INSERT;
            end;
        end;
    END;

    PROCEDURE AsignarLoteYRegistrar(ProdOrder: Record 5405; Almacen: Boolean)
    var
        ItemJnlLine: Record "Item Journal Line";
        NextLineNo: Integer;
        ProductionOrderLine: Record "Prod. Order Line";
        lProdOrderRtngLine: Record "Prod. Order Routing Line";
        MovReserva: Record 337;
        NumMov: Integer;
        LotNo: Code[20];
    begin
        if Almacen = true then
            LotNo := ProdOrder."Lot No.";
        if Almacen = false then
            LotNo := 'RT' + ProdOrder."Lot No.";

        //1) ABRIR DIARIO DE PRODUCCIÓN
        ItemJnlLine.LOCKTABLE;
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        IF ItemJnlLine.FINDLAST THEN
            NextLineNo := ItemJnlLine."Line No." + 10000
        ELSE
            NextLineNo := 10000;
        //GET LINE PROD ORDER
        //ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
        ProductionOrderLine.SetRange(Status, ProdOrder.Status);
        ProductionOrderLine.SetRange("Prod. Order No.", ProdOrder."No.");
        ProductionOrderLine.FindLast();
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'SALIDA';
        ItemJnlLine."Journal Batch Name" := 'GENERICO';
        ItemJnlLine."Line No." := NextLineNo;

        ItemJnlLine.VALIDATE("Posting Date", WorkDate());
        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
        ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
        IF ProductionOrderLine."Bin Code" <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
        ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
        ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.Reset();
        lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
        lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
        if lProdOrderRtngLine.FindLast() then begin
            IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
        end;
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Setup Time", 0);
        ItemJnlLine.VALIDATE("Run Time", 0);

        ItemJnlLine.VALIDATE("Output Quantity", ProductionOrderLine.Quantity);

        // ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
        // ItemJnlLine."Source Code" := ItemJnlTemplate."Source Code";
        // ItemJnlLine."Reason Code" := ItemJnlBatch."Reason Code";
        // ItemJnlLine."Posting No. Series" := ItemJnlBatch."Posting No. Series";

        // // >> #PMW110.00.02:T101
        // IF AdditionalProdOrderLineExists(ProdOrderLine) THEN BEGIN
        //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Line No.";
        // END ELSE BEGIN
        //     IF "Additional Line Type" <> "Additional Line Type"::" " THEN BEGIN
        //     ItemJnlLine."Add. Prod. Order Line No. Link" := "Add. Line attached to Line No.";
        //     END;
        // END;
        // // << #PMW110.00.02:T101
        //-001
        ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
        ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
        ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
        ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";
        //+001

        //2) REGISTRAR
        //insertar mov. reserva
        MovReserva.LOCKTABLE;
        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        MovReserva.INIT;
        MovReserva."Entry No." := NumMov;
        MovReserva.Positive := FALSE;
        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        MovReserva.VALIDATE("Source Type", 83);
        MovReserva.VALIDATE("Source Subtype", 6);
        MovReserva.VALIDATE("Source ID", 'SALIDA');
        MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
        MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
        MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
        MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
        MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
        MovReserva.VALIDATE("Quantity (Base)", (ROUND(ProductionOrderLine.Quantity * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
        MovReserva.VALIDATE("Lot No.", LotNo);
        MovReserva."Creation Date" := WORKDATE;
        MovReserva."No. of Units" := 1;
        MovReserva.INSERT;

        ItemJnlLine."Num Lote" := MovReserva."Lot No.";
        ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
        ItemJnlLine."Retest Date" := MovReserva."Retest Date";
        // ItemJnlLine."Bin Code" := BinCode;
        ItemJnlLine.INSERT;

        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.FindSet();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        COMMIT;
    end;

    PROCEDURE AsignarLoteYRegistrarDisolvent(ProdOrder: Record 5405; RecLote: Code[20]; VarDate: Date)
    var
        ItemJnlLine: Record "Item Journal Line";
        NextLineNo: Integer;
        ProductionOrderLine: Record "Prod. Order Line";
        lProdOrderRtngLine: Record "Prod. Order Routing Line";
        MovReserva: Record 337;
        NumMov: Integer;
        LotNo: Code[20];
    begin

        //1) ABRIR DIARIO DE PRODUCCIÓN
        ItemJnlLine.LOCKTABLE;
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        IF ItemJnlLine.FINDLAST THEN
            NextLineNo := ItemJnlLine."Line No." + 10000
        ELSE
            NextLineNo := 10000;
        //GET LINE PROD ORDER
        //ProductionOrderLine.get(ProdOrder.Status, ProdOrder."No.", 10000);
        ProductionOrderLine.SetRange(Status, ProdOrder.Status);
        ProductionOrderLine.SetRange("Prod. Order No.", ProdOrder."No.");
        ProductionOrderLine.FindLast();
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'SALIDA';
        ItemJnlLine."Journal Batch Name" := 'GENERICO';
        ItemJnlLine."Line No." := NextLineNo;

        ItemJnlLine.VALIDATE("Posting Date", VarDate);
        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.VALIDATE("Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Prod. Order No.", ProductionOrderLine."Prod. Order No.");
        ItemJnlLine.VALIDATE("Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.VALIDATE("Item No.", ProductionOrderLine."Item No.");
        ItemJnlLine.VALIDATE("Variant Code", ProductionOrderLine."Variant Code");
        ItemJnlLine.VALIDATE("Location Code", ProductionOrderLine."Location Code");
        IF ProductionOrderLine."Bin Code" <> '' THEN
            ItemJnlLine.VALIDATE("Bin Code", ProductionOrderLine."Bin Code");
        ItemJnlLine.VALIDATE("Routing No.", ProductionOrderLine."Routing No.");
        ItemJnlLine.VALIDATE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.Reset();
        lProdOrderRtngLine.SETRANGE(Status, ProdOrder.Status);
        lProdOrderRtngLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        lProdOrderRtngLine.SETRANGE("Routing Reference No.", ProductionOrderLine."Routing Reference No.");
        lProdOrderRtngLine.SETRANGE("Routing No.", ProductionOrderLine."Routing No.");
        if lProdOrderRtngLine.FindLast() then begin
            IF lProdOrderRtngLine."Prod. Order No." <> '' THEN
                ItemJnlLine.VALIDATE("Operation No.", lProdOrderRtngLine."Operation No.");
        end;
        ItemJnlLine.VALIDATE("Unit of Measure Code", ProductionOrderLine."Unit of Measure Code");
        ItemJnlLine.VALIDATE("Setup Time", 0);
        ItemJnlLine.VALIDATE("Run Time", 0);

        ItemJnlLine.VALIDATE("Output Quantity", ProductionOrderLine.Quantity);

        // ItemJnlLine."Net Weight Container" := ProductionOrderLine."Net Weight Container";
        // ItemJnlLine."Gross Weight Container" := ProductionOrderLine."Gross Weight Container";
        // ItemJnlLine."Net Weight Rest" := ProductionOrderLine."Net Weight Rest";
        // ItemJnlLine."Gross Weight Rest" := ProductionOrderLine."Gross Weight Rest";

        //2) REGISTRAR
        //insertar mov. reserva
        MovReserva.LOCKTABLE;
        MovReserva.RESET;
        IF MovReserva.FINDLAST THEN
            NumMov := MovReserva."Entry No." + 1;

        MovReserva.INIT;
        MovReserva."Entry No." := NumMov;
        MovReserva.Positive := FALSE;
        MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
        MovReserva.VALIDATE("Source Type", 83);
        MovReserva.VALIDATE("Source Subtype", 6);
        MovReserva.VALIDATE("Source ID", 'SALIDA');
        MovReserva.VALIDATE("Source Batch Name", 'GENERICO');
        MovReserva.VALIDATE("Source Ref. No.", ItemJnlLine."Line No.");
        MovReserva.VALIDATE("Item No.", ItemJnlLine."Item No.");
        MovReserva.VALIDATE("Variant Code", ItemJnlLine."Variant Code");
        MovReserva.VALIDATE("Location Code", ItemJnlLine."Location Code");
        MovReserva.VALIDATE("Quantity (Base)", (ROUND(ProductionOrderLine.Quantity * ItemJnlLine."Qty. per Unit of Measure", 0.00001)));
        MovReserva.VALIDATE("Lot No.", RecLote);
        MovReserva."Creation Date" := VarDate;
        MovReserva."No. of Units" := 1;
        MovReserva.INSERT;

        ItemJnlLine."Num Lote" := MovReserva."Lot No.";
        ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
        ItemJnlLine."Retest Date" := MovReserva."Retest Date";
        // ItemJnlLine."Bin Code" := BinCode;
        ItemJnlLine.INSERT;

        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'SALIDA');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'GENERICO');
        ItemJnlLine.SETRANGE("Prod. Order No.", ProdOrder."No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProductionOrderLine."Line No.");
        ItemJnlLine.FindSet();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        COMMIT;
    end;

    PROCEDURE CopyItemTrackingTABLETS(FromRowID: Text[250]; ToRowID: Text[250]; SwapSign: Boolean);
    VAR
        ReservEntry: Record 337;
        ReservMgt: Codeunit 99000845;
    BEGIN
        //-058
        ReservEntry.SetPointer(FromRowID);
        ReservEntry.SetPointerFilter;
        CopyItemTrackingTABLETS2(ReservEntry, ToRowID, SwapSign, FALSE);
        //+058
    END;

    PROCEDURE CopyItemTrackingTABLETS2(VAR ReservEntry: Record 337; ToRowID: Text[250]; SwapSign: Boolean; SkipReservation: Boolean);
    VAR
        ReservEntry1: Record 337;
        TempReservEntry: Record 337 temporary;
        LotNoInformation: Record 6505;
    BEGIN
        //-058
        IF SkipReservation THEN
            ReservEntry.SETFILTER("Reservation Status", '<>%1', ReservEntry."Reservation Status"::Reservation);
        IF ReservEntry.FINDSET THEN BEGIN
            REPEAT
                IF ReservEntry.TrackingExists THEN BEGIN
                    TempReservEntry := ReservEntry;
                    TempReservEntry."Reservation Status" := TempReservEntry."Reservation Status"::Prospect;
                    TempReservEntry.SetPointer(ToRowID);
                    IF SwapSign THEN BEGIN
                        TempReservEntry."Quantity (Base)" := -TempReservEntry."Quantity (Base)";
                        TempReservEntry.Quantity := -TempReservEntry.Quantity;
                        TempReservEntry."Qty. to Handle (Base)" := -TempReservEntry."Qty. to Handle (Base)";
                        TempReservEntry."Qty. to Invoice (Base)" := -TempReservEntry."Qty. to Invoice (Base)";
                        TempReservEntry."Quantity Invoiced (Base)" := -TempReservEntry."Quantity Invoiced (Base)";
                        TempReservEntry.Positive := TempReservEntry."Quantity (Base)" > 0;
                        TempReservEntry.ClearApplFromToItemEntry;
                    END;
                    TempReservEntry.INSERT;
                END;
            UNTIL ReservEntry.NEXT = 0;

            ModifyTempReservEntrySetIfTransfer(TempReservEntry);

            IF TempReservEntry.FINDSET THEN BEGIN
                ReservEntry1.RESET;
                REPEAT
                    ReservEntry1 := TempReservEntry;
                    ReservEntry1."Entry No." := 0;
                    ReservEntry1."New Lot No." := ReservEntry1."Lot No.";
                    IF LotNoInformation.GET(ReservEntry1."Item No.", ReservEntry1."Variant Code", ReservEntry1."Lot No.") THEN
                        ReservEntry1."New Expiration Date" := LotNoInformation."Expiration Date";
                    ReservEntry1.INSERT;
                UNTIL TempReservEntry.NEXT = 0;
            END;
        END;
        //+058
    END;

    local procedure ModifyTempReservEntrySetIfTransfer(var TempReservEntry: Record "Reservation Entry" temporary)
    var
        TransLine: Record "Transfer Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        if TempReservEntry."Source Type" = DATABASE::"Transfer Line" then begin
            TransLine.Get(TempReservEntry."Source ID", TempReservEntry."Source Ref. No.");
            TempReservEntry.ModifyAll("Reservation Status", TempReservEntry."Reservation Status"::Surplus);
            if TempReservEntry."Source Subtype" = 0 then begin
                TempReservEntry.ModifyAll("Location Code", TransLine."Transfer-from Code");
                TempReservEntry.ModifyAll("Expected Receipt Date", 0D);
                TempReservEntry.ModifyAll("Shipment Date", TransLine."Shipment Date");
            end else begin
                TempReservEntry.ModifyAll("Location Code", TransLine."Transfer-to Code");
                TempReservEntry.ModifyAll("Expected Receipt Date", TransLine."Receipt Date");
                TempReservEntry.ModifyAll("Shipment Date", 0D);
            end;
        end;
    end;

    //-------------------Eventos Contratos Compra----------------------------


    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeDeleteEvent', '', false, false)]
    LOCAL PROCEDURE E_DeletePurchaseOrderLine(VAR Rec: Record 39; RunTrigger: Boolean);
    BEGIN
        IF RunTrigger THEN
            DeletePurchaseOrderLine(Rec);
    END;

    LOCAL PROCEDURE DeletePurchaseOrderLine(PurchLine: Record 39);
    VAR
        Text_MOEHS001: Label 'At least one order line is related to a contract. do you wish to continue?.';
        Text_MOEHS002: Label 'Process canceled by user';

    BEGIN
        IF PurchLine."Nº contrato compra" <> '' THEN BEGIN
            IF (PurchLine."Quantity Received" = 0) THEN BEGIN
                IF NOT CONFIRM(Text_MOEHS001, TRUE) THEN
                    Error(Text_MOEHS002);
                ModifyLinContrato(PurchLine);
            END;
        end;
    END;

    [EventSubscriber(ObjectType::Table, 50085, 'OnBeforeDeleteEvent', '', false, false)]
    LOCAL PROCEDURE T50085_DeleteContractLine(VAR Rec: Record 50085; RunTrigger: Boolean);
    var
        Text50006: Label 'It is not possible to delete the document since there are related orders.';
    begin
        if Rec."Outstanding Quantity" <> Rec.Quantity then begin  //hay relaciones 
            ERROR(Text50006);
        END;
    END;

    LOCAL PROCEDURE ModifyLinContrato(l_PurchOrderLine: Record 39);
    VAR
        recLineaContrato: record "Líneas contrato";

    BEGIN

        IF recLineaContrato.GET(l_PurchOrderLine."Nº contrato compra", l_PurchOrderLine."Nº lín. contrato compra") THEN BEGIN
            recLineaContrato."Outstanding Quantity" += l_PurchOrderLine.Quantity;
            IF recLineaContrato."Outstanding Quantity" <= 0 THEN
                recLineaContrato.Cerrado := TRUE
            ELSE
                recLineaContrato.Cerrado := FALSE;
            recLineaContrato.MODIFY;
        END;

    END;


    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'No.', false, false)]
    LOCAL PROCEDURE Table39_OnAfterValidateEvent_Producto(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    VAR
        recLinContrato: Record "Líneas contrato";
    BEGIN
        //controles  
    END;

    [EventSubscriber(ObjectType::Table, 50085, 'OnAfterValidateEvent', 'No.', false, false)]
    LOCAL PROCEDURE Table50085_OnAfterValidateEvent_Producto(VAR Rec: Record 50085; VAR xRec: Record 50085; CurrFieldNo: Integer);
    BEGIN
        Rec.TestField("Outstanding Quantity", Rec.Quantity);
    END;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Manufacturer Code', false, false)]
    LOCAL PROCEDURE Table39_OnAfterValidateEvent_CodFabricante(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    VAR
        recLinContrato: Record "Líneas contrato";
    BEGIN
        //controles         
    END;

    [EventSubscriber(ObjectType::Table, 50085, 'OnAfterValidateEvent', 'Manufacturer Code', false, false)]
    LOCAL PROCEDURE Table50085_OnAfterValidateEvent_CodFabricante(VAR Rec: Record 50085; VAR xRec: Record 50085; CurrFieldNo: Integer);
    BEGIN
        Rec.TestField("Outstanding Quantity", Rec.Quantity);
    END;


    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Quantity', false, false)]
    LOCAL PROCEDURE Table39_OnAfterValidateEvent_Quantity(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    VAR
        recLinContrato: Record "Líneas contrato";
        Text50005: Label 'Amount outstanding on the contract is insufficient.';
        Variante: Record "Item Variant";
    BEGIN

        IF Rec.Quantity <> xRec.Quantity THEN BEGIN
            IF (Rec."Nº contrato compra" <> '') and (Rec."Receipt No." = '') THEN BEGIN
                if recLinContrato.GET(Rec."Nº contrato compra", Rec."Nº lín. contrato compra") THEN BEGIN
                    if Rec.Quantity < xRec.Quantity then
                        recLinContrato."Outstanding Quantity" := recLinContrato."Outstanding Quantity" - Abs(Rec.Quantity - xRec.Quantity)
                    else
                        recLinContrato."Outstanding Quantity" := recLinContrato."Outstanding Quantity" - Abs(Rec.Quantity - xRec.Quantity);
                    recLinContrato."Quantity Difference" := recLinContrato.Quantity;
                    IF recLinContrato."Outstanding Quantity" < 0 THEN
                        ERROR(Text50005);
                    IF recLinContrato."Outstanding Quantity" = 0 THEN
                        recLinContrato.Cerrado := TRUE
                    ELSE
                        recLinContrato.Cerrado := FALSE;
                    recLinContrato.MODIFY;
                END;
            END;
        END;

        if Rec.Type = Rec.Type::Item then begin
            if Rec."Variant Code" <> '' then begin
                if Variante.get(Rec."No.", Rec."Variant Code") then begin
                    if Variante."Cdad. por envase" <> 0 then
                        Rec."No. de Unidades" := Round(Rec.Quantity / Variante."Cdad. por envase", 1, '>');
                end;
            end;
            if Rec."No. de Unidades" = 0 then
                Rec."No. de Unidades" := 1;
        end;
    END;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeValidatePromisedReceiptDate', '', false, false)]
    local procedure OnBeforeValidatePromisedReceiptDate(var PurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; var IsHandled: Boolean; xPurchaseLine: Record "Purchase Line")
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeValidatePlannedReceiptDate', '', false, false)]
    local procedure OnBeforeValidatePlannedReceiptDate(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; TrackingBlocked: Boolean; var InHandled: Boolean);
    begin
        InHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeValidatePlannedReceiptDateWithCustomCalendarChange', '', false, false)]
    local procedure OnBeforeValidatePlannedReceiptDateWithCustomCalendarChange(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; var InHandled: Boolean);
    begin
        InHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, 7317, 'OnAfterValidateEvent', 'Qty. to Receive', false, false)]
    LOCAL PROCEDURE Table7317_OnAfterValidateEvent_Quantity(VAR Rec: Record 7317; VAR xRec: Record 7317; CurrFieldNo: Integer);
    var
        Variante: Record "Item Variant";
    begin
        if Rec."Variant Code" <> '' then begin
            if Variante.get(Rec."Item No.", Rec."Variant Code") then begin
                if Variante."Cdad. por envase" <> 0 then
                    Rec.Validate("No. de Unidades", Round(Rec."Qty. to Receive" / Variante."Cdad. por envase", 1, '>'));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 50085, 'OnAfterValidateEvent', 'Quantity', false, false)]
    LOCAL PROCEDURE Table50085_OnAfterValidateEvent_Quantity(VAR Rec: Record 50085; VAR xRec: Record 50085; CurrFieldNo: Integer);
    BEGIN
        // Rec."Quantity Difference" := Rec.Quantity - Rec."Outstanding Quantity";
        // xRec."Quantity Difference" := xRec.Quantity - xRec."Outstanding Quantity";
        IF Rec.Quantity <> xRec.Quantity THEN BEGIN
            //Rec."Outstanding Quantity" := 
            // Rec."Outstanding Quantity" := Rec."Quantity Difference";
            IF Rec."Outstanding Quantity" <= 0 THEN
                Rec.Cerrado := TRUE
            ELSE
                Rec.Cerrado := FALSE;

        END;

    END;


    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Variant Code', FALSE, FALSE)]
    LOCAL PROCEDURE Table39_OnAfterValidateEvent_Variante(VAR Rec: Record 39; VAR xRec: Record 39; CurrFieldNo: Integer);
    VAR
        recLinContrato: Record "Líneas contrato";
        Variante: Record "Item Variant";
        Item: Record Item;
    BEGIN
        if Rec.Type = Rec.Type::Item then begin
            if Rec."Variant Code" <> '' then begin
                if Variante.get(Rec."No.", Rec."Variant Code") then begin
                    if Variante."Cdad. por envase" <> 0 then
                        Rec."No. de Unidades" := Round(Rec.Quantity / Variante."Cdad. por envase", 1, '>');
                end;
            end;
            if Rec."No. de Unidades" = 0 then
                Rec."No. de Unidades" := 1;

            Rec."Nº CAS" := '';
            Item.get(Rec."No.");
            if Item."Nº CAS" <> '' then
                Rec."Nº CAS" := Item."Nº CAS"
            else begin
                if Variante.get(Rec."No.", Rec."Variant Code") then
                    Rec."Nº CAS" := Variante."Nº CAS";
            end;
        end;

        if xRec."Variant Code" <> Rec."Variant Code" then
            Rec.Validate("Manufacturer Code", '');
    END;

    [EventSubscriber(ObjectType::Table, 50085, 'OnAfterValidateEvent', 'Variant Code', false, false)]
    LOCAL PROCEDURE Table50085_OnAfterValidateEvent_Variante(VAR Rec: Record 50085; VAR xRec: Record 50085; CurrFieldNo: Integer);
    BEGIN
        Rec.TestField("Outstanding Quantity", Rec.Quantity);
    END;





    [EventSubscriber(ObjectType::Page, 54, 'OnAfterActionEvent', 'AsignarContrato', false, false)]
    LOCAL PROCEDURE Page54_OnAfterActionEvent_AsignarContrato(VAR Rec: Record 39);
    var
        Text50001: Label 'It has been linked to contract %1 line %2.';
        Text50002: Label 'No relationship has been created with any contract.';

    BEGIN
        //-020
        Rec.TESTFIELD(Rec."Nº contrato compra", '');
        Rec.TESTFIELD(Rec.Type, Rec.Type::Item);
        Rec.TESTFIELD(Rec."Quantity Received", 0);
        IF CheckContrato(Rec) THEN BEGIN
            Rec.MODIFY;
            MESSAGE(Text50001, Rec."Nº contrato compra", Rec."Nº lín. contrato compra");
        END ELSE
            MESSAGE(Text50002);
        //+020
    END;




    local procedure TestInventoryPostingSetup(VAR CodAlmacen: Code[20]; GrInv: code[20]);
    var
        InvPostSetup: Record "Inventory Posting Setup";
        Text50000: Label 'Create inventory accounting groups for the product and warehouse of the line';
    begin

        IF (GrInv <> '') AND (CodAlmacen <> '') THEN begin
            IF NOT InvPostSetup.GET(CodAlmacen, GrInv) then
                ERROR(Text50000);
        end;

    end;


    LOCAL PROCEDURE CheckContrato(VAR Rec: Record 39) Relacionado: Boolean;
    VAR
        PageListaContratosAbiertos: Page 50145;
        recLineasContrato: Record 50085;
        recCabeceraContrato: Record 50084;
        PurchHeader: record 38;
        Text50005: Label 'Amount outstanding on the contract is insufficient.';
        Text50006: Label 'Finalized contract';
    begin
        recLineasContrato.RESET;
        recLineasContrato.SETRANGE("No.", Rec."No.");
        if Rec."Variant Code" <> '' then
            recLineasContrato.SETRANGE("Variant Code", Rec."Variant Code");
        if Rec."Manufacturer Code" <> '' then
            recLineasContrato.SETRANGE("Manufacturer Code", Rec."Manufacturer Code");
        recLineasContrato.SETRANGE("Buy-from Vendor No.", Rec."Buy-from Vendor No.");

        //Comprobación de fecha
        recLineasContrato.SETFILTER("Fecha de vencimiento", '>%1', WORKDATE);

        recLineasContrato.SETRANGE(Cerrado, FALSE);
        IF NOT recLineasContrato.IsEmpty then begin
            CLEAR(PageListaContratosAbiertos);
            PageListaContratosAbiertos.SETTABLEVIEW(recLineasContrato);
            PageListaContratosAbiertos.LOOKUPMODE(TRUE);
            PageListaContratosAbiertos.EDITABLE(FALSE);
            IF PageListaContratosAbiertos.RUNMODAL = ACTION::LookupOK THEN BEGIN
                PageListaContratosAbiertos.GETRECORD(recLineasContrato);
                IF recLineasContrato."Outstanding Quantity" < Rec.Quantity THEN
                    ERROR(Text50005);
                if recLineasContrato.Cerrado then
                    ERROR(Text50006);
                Rec."Nº contrato compra" := recLineasContrato."Document No.";
                Rec."Nº lín. contrato compra" := recLineasContrato."Line No.";
                //Nuevos campos añadidos
                Rec."Manufacturer Code" := recLineasContrato."Manufacturer Code";
                Rec."Manufacturer Name" := recLineasContrato."Manufacturer Name";
                Rec."Variant Code" := recLineasContrato."Variant Code";
                Rec."Location Code" := recLineasContrato."Location Code";
                Rec."Direct Unit Cost" := recLineasContrato."Direct Unit Cost";
                Rec.Amount := recLineasContrato."Line Amount";
                Rec."Currency Code" := recLineasContrato."Currency Code";
                //Nuevos campos añadidos
                Rec.VALIDATE("Direct Unit Cost", recLineasContrato."Direct Unit Cost");

                //traspaso de campos de la cabecera

                recCabeceraContrato.GET(Rec."Nº contrato compra");
                PurchHeader.GET(Rec."Document Type", Rec."Document No.");
                PurchHeader.TESTFIELD(PurchHeader.Status, PurchHeader.Status::Open);
                IF recCabeceraContrato."Payment Terms Code" <> PurchHeader."Payment Terms Code" THEN
                    PurchHeader.VALIDATE("Payment Terms Code", recCabeceraContrato."Payment Terms Code");
                IF recCabeceraContrato."Shipment Method Code" <> PurchHeader."Shipment Method Code" THEN
                    PurchHeader.VALIDATE("Shipment Method Code", recCabeceraContrato."Shipment Method Code");
                PurchHeader."Currency Code" := recLineasContrato."Currency Code";
                PurchHeader.MODIFY;
                //actualizar contrato
                recLineasContrato."Outstanding Quantity" := recLineasContrato."Outstanding Quantity" - Rec.Quantity;
                IF recLineasContrato."Outstanding Quantity" <= 0 THEN
                    recLineasContrato.Cerrado := TRUE;
                recLineasContrato.MODIFY;
                Relacionado := TRUE;
            end;
        END;
    END;


    /*LOCAL PROCEDURE ModifyBlanketOrderxDevolucion@1100270055(l_PurchOrderLine@1100270002 : Record 39;decCantidad@1100270001 : Decimal);
    VAR
      l_PurchSetup@1100270006 : Record 312;
      g_TCompany@1100270000 : Record 2000000006;
      recPedidosIntercompany@1100270008 : Record 50030;
    BEGIN
      //-034
      l_PurchSetup.GET;
      l_PurchSetup.TESTFIELD("Consolidated Company");
      IF recPedidosIntercompany.GET(recPedidosIntercompany."Document Type"::"Blanket Order",l_PurchOrderLine."Blanket Order No.",l_PurchOrderLine."Blanket Order Line No.",'',0,l_PurchSetup."Consolidated Company") THEN BEGIN
        recPedidosIntercompany."Outstanding Quantity"+=decCantidad;
        recPedidosIntercompany."Cantidad devoluciones" += decCantidad;
        IF recPedidosIntercompany."Outstanding Quantity" <= 0 THEN
          recPedidosIntercompany.Cerrado := TRUE
        ELSE
          recPedidosIntercompany.Cerrado := FALSE;
        recPedidosIntercompany.MODIFY;
      END;
    END;*/


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertItemLedgEntry', '', false, false)]
    local procedure Cdu22_OnBeforeInsertItemLedgEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; TransferItem: Boolean; OldItemLedgEntry: Record "Item Ledger Entry")
    var
        ProdOrder: Record "Production Order";
        ProdOrderLine: record "Prod. Order Line";
        InfoLote: Record "Lot No. Information";
        ItemLedgerEntryOld: Record "Item Ledger Entry";
        Item: record "Item";
        ItemTrackingCode: record "Item Tracking Code";
        Variante: record "Item Variant";
        Lot: Record "Lot No. Information";
        Status: Record "Lot-/ Serial No. Status";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        Text001: Label 'Can''t post because the batch is not available';
        Text002: Label 'Can''t register due to retest date';
        Text004: Label 'Cannot consume batch %1 in the state it is in (%2)';
        Text005: Label 'Cannot consume batch %1 since the retest date has expired';
        Estado: Record "Lot-/ Serial No. Status";
        Text006: Label 'Cannot consume batch %1 since the retest date has expired';
        Text007: Label 'Lot %1 is not available';
        Location: Record Location;
        LotInfo: Record "Lot No. Information";
        MaintOrder: Record "Maintenance Order";
        ManufSetup: Record "Manufacturing Setup";
        Text008: Label 'It cannot be consumed if the warehouse does not allow consumption';
    begin
        ManufSetup.Get();
        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin
            ProdOrder.Get(ProdOrder.Status::Released, ItemJournalLine."Order No.");
            if ProdOrder."Homologación" = false then begin
                if InfoLote.Get(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Lot No.") then begin
                    InfoLote.TestField("En Homologación", false);
                    // Estado.Reset();
                    // Estado.SetRange(Code, InfoLote.Status);
                    // if Estado.FindFirst() then begin
                    //     if not Estado."Consumo Manufacturing" then
                    //         Error(Text006, InfoLote."Lot No.");
                    // end;
                end;
            end;

            //-->INTERNA002
            // SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
            // SETRANGE("Journal Batch Name", ConfFabri."Sección diario Devolución");
            if ItemJournalLine."Journal Batch Name" <> ManufSetup."Sección diario Devolución" then begin
                ProdOrder.CalcFields("Order Structure Type");
                if ProdOrder."Order Structure Type" <> ProdOrder."Order Structure Type"::"Bottling Structure" then begin
                    if InfoLote.Get(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Lot No.") then begin
                        Estado.Reset();
                        Estado.SetRange(Code, InfoLote.Status);
                        if Estado.FindFirst() then begin
                            if not Estado."Consumo Manufacturing" then
                                Error(Text006, InfoLote."Lot No.");
                        end;
                    end;
                end;
            end;
            //<--INTERNA002


            Location.GET(ItemJournalLine."Location Code");
            if Location."Control consumo" then
                Error(Text008);


        end;

        //traspaso de campos nuevos
        // ItemLedgerEntry."Lot No. Trading Unit" := ItemJournalLine."Lot No. Trading Unit";
        ItemLedgerEntry."No. of Units" := ItemJournalLine."No. of Units";
        ItemLedgerEntry."Manufacturer Code" := ItemJournalLine."Manufacturer Code";
        ItemLedgerEntry."Producto en homologación" := ItemJournalLine."Producto en homologación";
        ItemLedgerEntry."Retest Date" := ItemJournalLine."Retest Date";
        ItemLedgerEntry."External Lot No." := ItemJournalLine."External Lot No.";
        ItemLedgerEntry."Warranty Date" := ItemJournalLine."Warranty Date";
        ItemLedgerEntry."Expiration Date" := ItemJournalLine."Expiration Date";
        ItemLedgerEntry.Validate("Quarantine Date", ItemJournalLine."Quarantine Date");
        ItemLedgerEntry."Entry Date" := ItemJournalLine."Entry Date";
        ItemLedgerEntry."Orden Envasado Relacionada" := ItemJournalLine."Orden Envasado Relacionada";
        ItemLedgerEntry."Usuario RFID" := ItemJournalLine."Usuario RFID";

        // //-001
        ItemLedgerEntry."Net Weight Container" := ItemJournalLine."Net Weight Container";
        ItemLedgerEntry."Gross Weight Container" := ItemJournalLine."Gross Weight Container";
        ItemLedgerEntry."Net Weight Rest" := ItemJournalLine."Net Weight Rest";
        ItemLedgerEntry."Gross Weight Rest" := ItemJournalLine."Gross Weight Rest";
        //+001        
        //-006
        ItemLedgerEntry."LIMS Labels Number" := ItemJournalLine."LIMS Labels Number";
        //+006
        ItemLedgerEntry."Observaciones internas" := ItemJournalLine."Observaciones internas";


        IF ItemLedgerEntry."Lot No." <> '' THEN BEGIN
            IF InfoLote.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") THEN BEGIN
                InfoLote."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
                InfoLote."Gross Weight Container" := ItemLedgerEntry."Gross Weight Container";
                InfoLote."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
                InfoLote."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";
                InfoLote.MODIFY;
            END;
        END;


        //asignar estado inicial segun cód. seguimieto
        //si es primer movimiento del lote entra en el estado que indique el seguimiento
        IF ItemLedgerEntry."Lot No." <> '' THEN BEGIN
            ItemLedgerEntryOld.RESET;
            ItemLedgerEntryOld.SetCurrentKey("Item No.", "Variant Code", "Lot No.");
            ItemLedgerEntryOld.SETRANGE("Item No.", ItemLedgerEntry."Item No.");
            ItemLedgerEntryOld.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
            ItemLedgerEntryOld.SetRange("Variant Code", ItemLedgerEntry."Variant Code");
            IF ItemLedgerEntryOld.IsEmpty THEN begin
                Item.GET(ItemJournalLine."Item No.");
                ItemTrackingCode.get(item."Item Tracking Code");
                ItemLedgerEntry.Status := ItemTrackingCode."Estado inicial";
            end else begin
                if ItemLedgerEntryOld.findlast then begin
                    ItemLedgerEntry.Status := ItemLedgerEntryOld.Status;
                end;
            end;
        END;

        ItemLedgerEntry."Manufacturer Code" := ItemJournalLine."Manufacturer Code";
        ItemLedgerEntry."Producto en homologación" := ItemJournalLine."Producto en homologación";

        //Calcular valore reales de envases y etiquetas     
        // if ItemLedgerEntry."Variant Code" <> '' then begin
        //     if Variante.get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") then begin
        //         if Variante."Cdad. por envase" <> 0 then
        //             ItemLedgerEntry."No. of Units" := Round(ItemLedgerEntry.Quantity / Variante."Cdad. por envase", 1, '>');
        //     end;
        // end;
        if ItemLedgerEntry."No. of Units" = 0 then
            ItemLedgerEntry."No. of Units" := 1;

        ItemLedgerEntry."LIMS Labels Number" := ItemLedgerEntry."No. of Units";

        //NUEVA IMPLEMENTACIÓN
        //WarehouseReceiptLine.SetRange("Source No.", ItemLedgerEntry."Source ID");

        //CONTROL ORDEN MANTENIMIENTO ESTADOS
        if ItemJournalLine."Nº Orden" <> '' then begin
            MaintOrder.Reset();
            MaintOrder.SetRange("Document No.", ItemJournalLine."Nº Orden");
            if MaintOrder.FindFirst() then begin
                if MaintOrder."Order Type" <> MaintOrder."Order Type"::Destruccion then begin
                    LotInfo.Reset();
                    LotInfo.SetRange("Item No.", ItemLedgerEntry."Item No.");
                    LotInfo.SetRange("Variant Code", ItemLedgerEntry."Variant Code");
                    LotInfo.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
                    if LotInfo.FindFirst() then begin
                        Estado.Reset();
                        Estado.SetRange(Code, LotInfo.Status);
                        if Estado.FindFirst() then begin
                            if not Estado."Consumo Manufacturing" then
                                Error(Text006, InfoLote."Lot No.");
                        end;
                    end
                end;
            end;
        end;

        //CONTROL ESTADO
        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then begin
            LotInfo.Reset();
            LotInfo.SetRange("Item No.", ItemLedgerEntry."Item No.");
            LotInfo.SetRange("Variant Code", ItemLedgerEntry."Variant Code");
            LotInfo.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
            if LotInfo.FindFirst() then begin
                Estado.Reset();
                Estado.SetRange(Code, LotInfo.Status);
                if Estado.FindFirst() then begin
                    if not Estado."Consumo Manufacturing" then
                        Error(Text006, InfoLote."Lot No.");
                end;
            end
        end;




    end;


    procedure CheckOrderWithBoottling(ProdOrder: Code[20]): Boolean
    var
        ProdOrderManuf: Record "Production Order";
        ProdOrderBoottling: Record "Production Order";
    begin
        ProdOrderBoottling.Reset();
        ProdOrderBoottling.SetRange(Status, ProdOrderBoottling.Status::Released);
        ProdOrderBoottling.SetRange("Order Structure Type", ProdOrderBoottling."Order Structure Type"::"Bottling Structure");
        ProdOrderBoottling.SetRange("Origin Production Order", ProdOrder);
        if ProdOrderBoottling.FindFirst() then
            exit(true)
        else
            exit(false);
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertItemLedgEntry', '', false, false)]
    //Asigancion item ledg entry y modify --> luego meter lo de handlelotserialInfo
    local procedure Cdu22_OnAfterInsertItemLedgEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer; var ValueEntryNo: Integer; var ItemApplnEntryNo: Integer; GlobalValueEntry: Record "Value Entry"; TransferItem: Boolean; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; var OldItemLedgerEntry: Record "Item Ledger Entry")
    var
        Logistica: Record "Logística";
        ChangeLogManagement: Codeunit "Change Log Management";
        LotNoInfo: Record "Lot No. Information";
        LotNoInfo2: Record "Lot No. Information";
        lc_Raiz: Decimal;
        lc_RaizRedondeo: Decimal;
        lc_RaizInteger: Integer;
        LicPermission: Record "License Permission";
        SerialNoInfo: Record "Serial No. Information";
        Impresionetiquetas: Record "Impresion etiquetas";
        intMov: Integer;
        ProductionOrder: Record 5405;
        ProdOrderLine: Record 5406;
        Solicitarcantidad: Page 50196;
        intQty: Integer;
        intEtiquetas: Integer;
        inti: Integer;
        lc_EntradaLote: Record "Entrada Lote Interface LIMS";
        lc_NumMov: Integer;
        lc_CompanyInf: Record "Company Information";
        lc_Item: Record Item;
        Bin: Record 7354;
        PurchRcptHeader: Record 120;
        RecordURL: Record "Purchase Header";
        URLText: Text;
        ItemVariant: record "Item Variant";
        intPallets: integer;
        lc_Location: record Location;
        WareHouseSetup: Record "Warehouse Setup";
        ItemVendor: Record "Item Vendor Moehs";
        SamplingRules: Code[50];
        Tiposdeenvase: record "Tipos de envase";
        intEnvases: Integer;
        Status: Record "Lot-/ Serial No. Status";
        ProdOrder: Record "Production Order";
        tieneboottling: Boolean;
        Text001: Label 'Can''t post because the batch is not available';
        Text002: Label 'Can''t register due to retest date';
        Text004: Label 'Cannot consume batch %1 in the state it is in (%2)';
        Text005: Label 'Cannot consume batch %1 since the retest date has expired';
        MovProductoRelacionado: record "Item Ledger Entry";
        ItemRegister: record "Item Register";
        ItemRegisterRelacionado: record "Item Register";
        blnAsociado: boolean;
        decCantidadTotal: decimal;
        intUnitsTotal: integer;
        intLIMSLabels: integer;
        ImprEtiquetas: Record "Impresion etiquetas";
    begin

        WareHouseSetup.get();
        lc_CompanyInf.GET;
        lc_Item.GET(ItemLedgerEntry."Item No.");
        lc_Location.GET(ItemLedgerEntry."Location Code");
        tieneboottling := false;

        //VCC - CALCULAR AQUÍ BIEN N. UNITS Y ETIQUETAS
        if ItemLedgerEntry."Variant Code" <> '' then begin
            if ItemVariant.get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") then begin
                if ItemVariant."Cdad. por envase" <> 0 then
                    ItemLedgerEntry."No. of Units" := Round(ItemLedgerEntry.Quantity / ItemVariant."Cdad. por envase", 1, '>');
            end;
        end;
        if ItemLedgerEntry."No. of Units" = 0 then
            ItemLedgerEntry."No. of Units" := 1;

        ItemLedgerEntry."LIMS Labels Number" := ItemLedgerEntry."No. of Units";

        //SI LOS PESOS ESTÁN VACÍO, RECALCUAR BIEN AQUÍ                 
        // IF (ItemLedgerEntry."Net Weight Container" = 0) AND
        //    (ItemLedgerEntry."Gross Weight Container" = 0) AND
        //    (ItemLedgerEntry."Net Weight Rest" = 0) AND
        //    (ItemLedgerEntry."Gross Weight Rest" = 0) THEN BEGIN
        //     IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
        //         IF ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") THEN BEGIN
        //              //cálculo envases

        //             intEnvases := 0;
        //             IF ItemVariant."Cdad. por envase" <> 0 THEN

        //     IF intEnvases = 0 THEN
        //         intEnvases := 1;
        //             netos
        //             // LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
        //         //pesos brutos
        //         // LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
        //             LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";

        //             Itemtry."Net Weight Container" := ItemVariant."Cdad. por envase" * intEnvases;
        //             IF Tipos.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
        //                 ELSE

        //             END;
        //     IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= ItemLedgerEntry.Quantity) THEN BEGIN
        //                 ItemLedgerEntry."Net Weight Rest" := ItemLedgerEntry.Quantity MOD ItemVariant."Cdad. por envase";
        //                 IF ItemLedgerEntry."Net Weight Rest" <> 0 THEN BEGIN
        //                     IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
        //                         ItemLedgerEntry."Gross Weight Rest" := ItemLedgerEntry."Net Weight Rest" + (Tiposdeenvase."Tara (Kg)" * intEnvases)
        //                     ELSE
        //                         ItemLedgerEntry."Gross Weight Rest" := ItemLedgerEntry."Net Weight Rest";
        //                 END;
        //             end;

        //         END;
        //     END;
        // END;
        //VCC

        //Entrada datos tabla Starlims
        IF (ItemJournalLine.Quantity >= 0) AND
           (lc_CompanyInf."Alias LIMS" <> '') AND
           (lc_Item."Gestionar con LIMS") AND
           (lc_Location."Gestionar con LIMS") AND
           //((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
           (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output)
        THEN BEGIN
            //MIRAR SI TIENE ENVASADO ASOCIADO
            ProdOrder.Reset();
            ProdOrder.SetRange(Status, ProdOrder.Status::Released);
            ProdOrder.SetRange("No.", ItemLedgerEntry."Document No.");
            if ProdOrder.FindFirst() then begin
                ProdOrder.CalcFields("Order Structure Type");
                if ProdOrder."Order Structure Type" = ProdOrder."Order Structure Type"::"Manufacturing Structure" then
                    tieneboottling := CheckOrderWithBoottling(ItemLedgerEntry."Document No.");
            end;

            if not tieneboottling then begin


                //antes de crear entrada LIMS hay que comprobar si el mov de producto está asociado a otro y sumar la cantidad al movimiento de LIMS ya existente
                //1.buscar en Item Ledger entry otro movimiento (-1) para la misma OP, producto y lote.
                //2.mirar si pertencen al mismo Item Register
                //3.si las dos premisas son afirmativas, buscamos el EntradaLote del primer mov. de producto y agregamos ahí la cantidad. 

                blnAsociado := false;

                MovProductoRelacionado.reset;
                MovProductoRelacionado.setrange("Entry No.", ItemLedgerEntry."Entry No." - 1);
                MovProductoRelacionado.setrange("Item No.", ItemLedgerEntry."Item No.");
                MovProductoRelacionado.setrange("Lot No.", ItemLedgerEntry."Lot No.");
                MovProductoRelacionado.setrange("Document No.", ItemLedgerEntry."Document No.");
                MovProductoRelacionado.setrange("Variant Code", ItemLedgerEntry."Variant Code");
                MovProductoRelacionado.setrange("Entry Type", ItemLedgerEntry."Entry Type");
                if MovProductoRelacionado.findset then begin
                    // ItemRegister.reset;
                    // ItemRegister.setfilter("From Entry No.", '<=%1', ItemLedgerEntry."Entry No.");
                    // ItemRegister.setfilter("To Entry No.", '>=%1', ItemLedgerEntry."Entry No.");
                    // if ItemRegister.findlast then begin
                    //     ItemRegisterRelacionado.reset;
                    //     ItemRegisterRelacionado.setfilter("From Entry No.", '<=%1', MovProductoRelacionado."Entry No.");
                    //     ItemRegisterRelacionado.setfilter("To Entry No.", '>=%1', MovProductoRelacionado."Entry No.");
                    //     if ItemRegisterRelacionado.findlast then begin
                    //         if ItemRegister."No." = ItemRegisterRelacionado."No." then begin
                    //             blnAsociado := true;
                    //         end;
                    //     end;
                    // end;
                    blnAsociado := true;

                end;


                IF blnAsociado then begin
                    decCantidadTotal := MovProductoRelacionado.quantity + ItemLedgerEntry.quantity;
                    if ItemLedgerEntry."Variant Code" <> '' then begin
                        if ItemVariant.get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") then begin
                            if ItemVariant."Cdad. por envase" <> 0 then
                                intUnitsTotal := Round(decCantidadTotal / ItemVariant."Cdad. por envase", 1, '>');
                        end;
                    end;
                    if intUnitsTotal = 0 then
                        intUnitsTotal := ItemLedgerEntry."No. of Units";
                    intLIMSLabels := intUnitsTotal;


                    lc_EntradaLote.GET(MovProductoRelacionado."No mov LIMS");
                    lc_EntradaLote.ESTIMATED_VOL := decCantidadTotal;
                    IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output THEN
                        lc_EntradaLote.X_NET_WEIGHT := decCantidadTotal;
                    //-006
                    IF intLIMSLabels = 0 THEN
                        lc_EntradaLote.NUM_LABELS := FORMAT(intUnitsTotal)
                    ELSE
                        lc_EntradaLote.NUM_LABELS := FORMAT(intLIMSLabels);

                    lc_EntradaLote.X_ENVASEALMACEN := FORMAT(intUnitsTotal);

                    IF (intUnitsTotal = 1) OR (lc_Item."Inventory Posting Group" = 'PI') THEN
                        lc_RaizInteger := 1
                    ELSE BEGIN
                        // lc_Raiz := POWER(intUnitsTotal, 1 / 2);
                        // lc_RaizRedondeo := ROUND(lc_Raiz, 0.01, '=');
                        // IF (lc_RaizRedondeo MOD 1) <= 0.44 THEN
                        //     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '<')) + 1
                        // ELSE
                        //     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '>')) + 1;

                        //NUEVO CÁLCULO DE Nº MUESTRAS BASADO EN LA CANTIDAD DE ETIQUETAS DE MUESTRA EN IMPRESIÓN ETIQUETAS
                        lc_RaizInteger := 1;
                        Impresionetiquetas.Reset();
                        Impresionetiquetas.SetRange("No. producto", ItemLedgerEntry."Item No.");
                        //Impresionetiquetas.SetRange(Variante,ItemLedgerEntry."Variant Code");
                        Impresionetiquetas.SetRange(Lote, ItemLedgerEntry."Lot No.");
                        Impresionetiquetas.SetFilter(Formato, '%1', 'MUESTRA_*');
                        if Impresionetiquetas.FindFirst() then
                            lc_RaizInteger := Impresionetiquetas.Count
                        else
                            lc_RaizInteger := 1;
                    END;
                    lc_EntradaLote.NUM_CONTAINERS := lc_RaizInteger;

                    //-328 QUITAR DESARROLLO 2358. 28.09.22 se vuelve a activar para pruebas.(estaba funcionando mal)
                    //-238
                    //Si hay variante, el cálculo de etiquetas se hace con parámetroc onfigurado en la tabla de variantes.
                    IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
                        ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code");
                        if ItemVariant."Num. Env Pallet" <> 0 then
                            intPallets := ROUND(intUnitsTotal / ItemVariant."Num. Env Pallet", 1, '>')
                        else
                            intPallets := 1;
                        lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por embalaje" * intPallets);
                    END;

                    //20/04/23 --> ETIQUETAS BASADAS EN NO OF UNITS DEL LOTE

                    //+238
                    //+328


                    //calcular pesos
                    IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
                        IF ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") THEN BEGIN
                            //cálculo envases

                            intEnvases := 0;
                            IF ItemVariant."Cdad. por envase" <> 0 THEN
                                intEnvases := decCantidadTotal DIV ItemVariant."Cdad. por envase";
                            IF intEnvases = 0 THEN
                                intEnvases := 1;
                            //pesos netos
                            lc_EntradaLote.X_NET_WEIGHT := ItemVariant."Cdad. por envase";
                            IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                                lc_EntradaLote.X_GROSS_WEIGHT := lc_EntradaLote.X_NET_WEIGHT + Tiposdeenvase."Tara (Kg)";

                            //pesos brutos
                            IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= (decCantidadTotal)) THEN BEGIN
                                lc_EntradaLote.X_REMAINDER_NET_WEIGHT := (decCantidadTotal) MOD ItemVariant."Cdad. por envase";
                                IF lc_EntradaLote.X_REMAINDER_NET_WEIGHT <> 0 THEN BEGIN
                                    IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                                        lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT + (Tiposdeenvase."Tara (Kg)")
                                    ELSE
                                        lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT;
                                END;
                            end;

                        END;
                    END
                    else begin
                        //BASARSE EN LOS CAMPOS DE LA OP SI PRODUCTO ES PA
                        if lc_Item.Clasificación = lc_Item.Clasificación::PA then begin
                            // lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry."Net Weight Container";
                            lc_EntradaLote.X_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Container";
                            // lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
                            lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Rest";
                            lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
                        end;
                    end;

                    lc_EntradaLote.MODIFY;

                end else begin
                    IF lc_EntradaLote.FINDLAST THEN
                        lc_NumMov += lc_EntradaLote."Nº mov" + 1
                    ELSE
                        lc_NumMov := 1;

                    lc_EntradaLote.INIT;
                    lc_EntradaLote."Nº mov" := lc_NumMov;
                    lc_EntradaLote.PLANT := lc_CompanyInf."Alias LIMS";
                    //lc_EntradaLote.TYPE:=lc_Item."Inventory Posting Group";
                    lc_EntradaLote.TYPE := FORMAT(lc_Item.Clasificación);
                    lc_EntradaLote.MATCODE := ItemLedgerEntry."Item No.";
                    lc_EntradaLote.SAMPLEGROUPNAME := lc_Item.Description;
                    lc_EntradaLote.BATCHNO := ItemLedgerEntry."Lot No.";
                    lc_EntradaLote.OPENDATE := ItemLedgerEntry."Posting Date";
                    IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output THEN
                        lc_EntradaLote.ENDDATE := ItemLedgerEntry."Posting Date";

                    lc_EntradaLote.ESTIMATED_VOL := ItemLedgerEntry.Quantity;
                    lc_EntradaLote.ESTIMATEDVOL_UNITS := FORMAT(ItemLedgerEntry."Unit of Measure Code");
                    IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output THEN
                        lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry.Quantity;
                    //-006

                    lc_EntradaLote.NUM_LABELS := FORMAT(ItemLedgerEntry."LIMS Labels Number");
                    IF ItemLedgerEntry."LIMS Labels Number" = 0 THEN
                        lc_EntradaLote.NUM_LABELS := FORMAT(ItemLedgerEntry."No. of Units");
                    //+006
                    //[02]>>XGG 040219
                    lc_EntradaLote.VARIANT := ItemLedgerEntry."Variant Code";
                    //[02]<<XGG 040219



                    lc_EntradaLote.X_ENVASEALMACEN := FORMAT(ItemLedgerEntry."No. of Units");

                    IF (ItemLedgerEntry."No. of Units" = 1) OR (lc_Item."Inventory Posting Group" = 'PI') THEN
                        lc_RaizInteger := 1
                    ELSE BEGIN
                        // lc_Raiz := POWER(ItemLedgerEntry."No. of Units", 1 / 2);
                        // lc_RaizRedondeo := ROUND(lc_Raiz, 0.01, '=');
                        // IF (lc_RaizRedondeo MOD 1) <= 0.44 THEN
                        //     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '<')) + 1
                        // ELSE
                        //     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '>')) + 1;

                        Impresionetiquetas.Reset();
                        Impresionetiquetas.SetRange("No. producto", ItemLedgerEntry."Item No.");
                        //Impresionetiquetas.SetRange(Variante,ItemLedgerEntry."Variant Code");
                        Impresionetiquetas.SetRange(Lote, ItemLedgerEntry."Lot No.");
                        Impresionetiquetas.SetFilter(Formato, '%1', 'MUESTRA_*');
                        if Impresionetiquetas.FindFirst() then
                            lc_RaizInteger := Impresionetiquetas.Count
                        else
                            lc_RaizInteger := 1;
                    END;
                    lc_EntradaLote.NUM_CONTAINERS := lc_RaizInteger;

                    //-328 QUITAR DESARROLLO 2358. 28.09.22 se vuelve a activar para pruebas.(estaba funcionando mal)
                    //-238
                    //Si hay variante, el cálculo de etiquetas se hace con parámetroc onfigurado en la tabla de variantes.
                    IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
                        ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code");
                        if ItemVariant."Num. Env Pallet" <> 0 then
                            intPallets := ROUND(ItemLedgerEntry."No. of Units" / ItemVariant."Num. Env Pallet", 1, '>')
                        else
                            intPallets := 1;
                        lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por embalaje" * intPallets);
                    END;

                    //20/04/23 --> ETIQUETAS BASADAS EN NO OF UNITS DEL LOTE

                    //+238
                    //+328

                    IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase THEN BEGIN
                        lc_EntradaLote.SUPPBATCHNO := ItemLedgerEntry."External Lot No.";
                        //lc_EntradaLote.XMFBATCHNO:=ItemLedgerEntry."External Lot No.";
                        lc_EntradaLote.SUPPCODE := ItemLedgerEntry."Source No.";
                    END;
                    lc_EntradaLote.XMANUFACTURAR_SUPP := ItemLedgerEntry."Manufacturer Code";
                    lc_EntradaLote.X_FAB_HOMO := ItemLedgerEntry."Producto en homologación";
                    lc_EntradaLote.NAV_DATE := WORKDATE;
                    lc_EntradaLote."Estado Registro" := lc_EntradaLote."Estado Registro"::Pendiente;
                    IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase THEN
                        lc_EntradaLote."Tipo registro" := lc_EntradaLote."Tipo registro"::"Recep. Compra"
                    ELSE
                        lc_EntradaLote."Tipo registro" := lc_EntradaLote."Tipo registro"::"Salida Fabrica";
                    lc_EntradaLote.EXPDATE := ItemLedgerEntry."Retest Date"; //Añadido el 31 de Agosto de 2018
                    //-001
                    // lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry."Net Weight Container";
                    // lc_EntradaLote.X_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Container";
                    // lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
                    // lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Rest";
                    //+001
                    //>XGG 040218
                    lc_EntradaLote.VARIANT := ItemLedgerEntry."Variant Code";
                    //<XGG 040219
                    //-246
                    IF (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) THEN BEGIN
                        IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                            IF RecordURL.GET(RecordURL."Document Type"::Order, PurchRcptHeader."Order No.") THEN BEGIN
                                URLText := GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50, RecordURL);
                                lc_EntradaLote.COMMENTS := URLText;
                            END;
                        END;
                    END;
                    //+246
                    //calcular pesos

                    IF (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output) THEN
                        lc_EntradaLote.COMMENTS := ItemLedgerEntry."Observaciones internas";


                    IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
                        IF ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") THEN BEGIN
                            //cálculo envases

                            intEnvases := 0;
                            IF ItemVariant."Cdad. por envase" <> 0 THEN
                                intEnvases := ItemLedgerEntry.Quantity DIV ItemVariant."Cdad. por envase";
                            IF intEnvases = 0 THEN
                                intEnvases := 1;
                            //pesos netos
                            lc_EntradaLote.X_NET_WEIGHT := ItemVariant."Cdad. por envase";
                            IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                                lc_EntradaLote.X_GROSS_WEIGHT := lc_EntradaLote.X_NET_WEIGHT + Tiposdeenvase."Tara (Kg)";

                            //pesos brutos
                            IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= ItemLedgerEntry.Quantity) THEN BEGIN
                                lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry.Quantity MOD ItemVariant."Cdad. por envase";
                                IF lc_EntradaLote.X_REMAINDER_NET_WEIGHT <> 0 THEN BEGIN
                                    IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                                        lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT + (Tiposdeenvase."Tara (Kg)")
                                    ELSE
                                        lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT;
                                END;
                            end;

                        END;
                    END
                    else begin
                        //BASARSE EN LOS CAMPOS DE LA OP SI PRODUCTO ES PA
                        if lc_Item.Clasificación = lc_Item.Clasificación::PA then begin
                            // lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry."Net Weight Container";
                            lc_EntradaLote.X_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Container";
                            // lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
                            lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Rest";
                            lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
                        end;
                    end;

                    lc_EntradaLote.INSERT;
                end;
                //<< P0021
                ItemLedgerEntry."No mov LIMS" := lc_EntradaLote."Nº mov";
                ItemLedgerEntry.Modify();
            END;
        end;


        IF (ItemJournalLine.Quantity >= 0) AND
           ((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
        THEN BEGIN
            if ItemLedgerEntry."Lot No." <> '' then begin
                if not LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
                    LotNoInfo.Init();
                    LotNoInfo."Item No." := ItemLedgerEntry."Item No.";
                    LotNoInfo."Variant Code" := ItemLedgerEntry."Variant Code";
                    LotNoInfo."Lot No." := ItemLedgerEntry."Lot No.";
                    LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
                    LotNoInfo."Entry Date Const" := ItemLedgerEntry."Posting Date";
                    //FALTAN VARIABLES --> Trading Unit, Trading Unit No
                    if ItemLedgerEntry.Positive then begin
                        LotNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
                    end;

                    LotNoInfo."En Homologación" := ItemLedgerEntry."Producto en homologación";
                    LotNoInfo."Manufacturer Code" := ItemLedgerEntry."Manufacturer Code";

                    LotNoInfo."Nº Envases almacén" := ItemLedgerEntry."No. of Units";


                    //esto lo quitamos de aquí y se actualiza este valor al hacer muestras 

                    //CÁLCULO Nº ENVASES MUESTRA -->CAMBIO
                    // ItemVendor.SetRange("Item No.", ItemLedgerEntry."Item No.");
                    // ItemVendor.SetRange("Manufacturer Code", ItemLedgerEntry."Manufacturer Code");
                    // if ItemVendor.FindFirst() then begin
                    //     if ItemVendor."Sampling Rules" = '' then begin
                    //         SamplingRules := WareHouseSetup."Default Sampling Rules";
                    //     end
                    //     else
                    //         SamplingRules := ItemVendor."Sampling Rules";

                    //     if SamplingRules = 'ESTANDAR' then begin
                    //         lc_Raiz := ROUND(POWER(ItemLedgerEntry."No. of Units", 1 / 2)) + 1;
                    //         lc_RaizInteger := ROUND(lc_Raiz, 1, '<');
                    //         LotNoInfo."Nº Envases muestra" := lc_RaizInteger;
                    //     end;
                    //     if SamplingRules = 'TODOSENVASES' then begin
                    //         LotNoInfo."Nº Envases muestra" := ItemLedgerEntry."No. of Units";
                    //     end;
                    //     if SamplingRules = 'UNICOENVASE' then begin
                    //         LotNoInfo."Nº Envases muestra" := 1;
                    //     end;
                    // end;



                    LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
                    LotNoInfo."Gross Weight Container" := ItemLedgerEntry."Gross Weight Container";
                    LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
                    LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";
                    LotNoInfo.Status := ItemLedgerEntry.Status;
                    //15.06.23
                    //LotNoInfo."Fecha de creación" := Today;
                    //LotNoInfo."Hora de creación" := Time;
                    LotNoInfo."Fecha de creación" := ItemJournalLine."Posting Date";

                    //NUEVAS VARIABLES
                    LotNoInfo."Retest Date" := ItemLedgerEntry."Retest Date";
                    LotNoInfo."Quarantine Date" := ItemLedgerEntry."Quarantine Date";
                    LotNoInfo."Manufacturer Name" := ItemLedgerEntry."Manufacturer Name";
                    LotNoInfo."Entry Date" := ItemLedgerEntry."Entry Date";
                    if LotNoInfo."Entry Date" = 0D then
                        LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
                    LotNoInfo."Entry Date Const" := ItemLedgerEntry."Entry Date";
                    LotNoInfo."No. of Units" := ItemLedgerEntry."No. of Units";
                    LotNoInfo.Status := ItemLedgerEntry.Status;
                    LotNoInfo."External Lot No." := ItemLedgerEntry."External Lot No.";




                    LotNoInfo.Insert();


                end else begin
                    LotNoInfo."En Homologación" := ItemLedgerEntry."Producto en homologación";
                    LotNoInfo."Manufacturer Code" := ItemLedgerEntry."Manufacturer Code";

                    //LotNoInfo."Lot No. Trading Unit" := ItemLedgerEntry."Lot No. Trading Unit";
                    //LotNoInfo."Trading Unit No." := ItemLedgerEntry."Trading Unit No.";

                    if ItemLedgerEntry.Positive then begin
                        LotNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
                    end;
                    LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
                    LotNoInfo."Gross Weight Container" := ItemLedgerEntry."Gross Weight Container";
                    LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
                    LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";

                    //LotNoInfo."Fecha de creación" := Today;
                    //LotNoInfo."Hora de creación" := Time;
                    LotNoInfo."Fecha de creación" := ItemJournalLine."Posting Date";


                    //NUEVAS VARIABLES
                    LotNoInfo."Retest Date" := ItemLedgerEntry."Retest Date";
                    LotNoInfo."Quarantine Date" := ItemLedgerEntry."Quarantine Date";
                    LotNoInfo."Manufacturer Name" := ItemLedgerEntry."Manufacturer Name";
                    LotNoInfo."Entry Date" := ItemLedgerEntry."Entry Date";
                    if LotNoInfo."Entry Date" = 0D then
                        LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
                    LotNoInfo."Entry Date Const" := ItemLedgerEntry."Entry Date";
                    LotNoInfo."No. of Units" := ItemLedgerEntry."No. of Units";
                    LotNoInfo.Status := ItemLedgerEntry.Status;
                    LotNoInfo."External Lot No." := ItemLedgerEntry."External Lot No.";
                    LotNoInfo."Nº Envases almacén" := ItemLedgerEntry."No. of Units";

                    //CÁLCULO Nº ENVASES MUESTRA -->CAMBIO
                    // ItemVendor.SetRange("Item No.", ItemLedgerEntry."Item No.");
                    // ItemVendor.SetRange("Manufacturer Code", ItemLedgerEntry."Manufacturer Code");
                    // if ItemVendor.FindFirst() then begin
                    //     if ItemVendor."Sampling Rules" = '' then begin
                    //         SamplingRules := WareHouseSetup."Default Sampling Rules";
                    //     end
                    //     else
                    //         SamplingRules := ItemVendor."Sampling Rules";

                    //     if SamplingRules = 'ESTANDAR' then begin
                    //         lc_Raiz := ROUND(POWER(ItemLedgerEntry."No. of Units", 1 / 2)) + 1;
                    //         lc_RaizInteger := ROUND(lc_Raiz, 1, '<');
                    //         LotNoInfo."Nº Envases muestra" := lc_RaizInteger;
                    //     end;
                    //     if SamplingRules = 'TODOSENVASES' then begin
                    //         LotNoInfo."Nº Envases muestra" := ItemLedgerEntry."No. of Units";
                    //     end;
                    //     if SamplingRules = 'UNICOENVASE' then begin
                    //         LotNoInfo."Nº Envases muestra" := 1;
                    //     end;
                    // end;

                    if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output then
                        lotNoInfo.Observaciones := ItemLedgerEntry."Observaciones internas";

                    LotNoInfo.MODIFY;



                end;



            end;




            IF ItemLedgerEntry."Serial No." <> '' THEN BEGIN
                IF NOT SerialNoInfo.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Serial No.") THEN BEGIN
                    SerialNoInfo."Item No." := ItemLedgerEntry."Item No.";
                    SerialNoInfo."Variant Code" := ItemLedgerEntry."Variant Code";
                    SerialNoInfo."Serial No." := ItemLedgerEntry."Serial No.";
                    IF ItemLedgerEntry.Positive THEN BEGIN
                        SerialNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
                    END;
                    SerialNoInfo.INSERT;
                END ELSE BEGIN
                    IF ItemLedgerEntry.Positive THEN BEGIN
                        SerialNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
                        SerialNoInfo.Modify();
                    END;

                END;
            END;
        end;


        if ((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
        THEN BEGIN

            if ItemLedgerEntry."Lot No." <> '' then begin
                if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
                    LotNoInfo2.Reset();
                    LotNoInfo2.SetRange("Item No.", LotNoInfo."Item No.");
                    LotNoInfo2.SetRange("Lot No.", LotNoInfo."Lot No.");
                    LotNoInfo2.SetFilter("Variant Code", '<>%1', LotNoInfo."Variant Code");
                    if LotNoInfo2.FindFirst() then begin
                        LotNoInfo.Status := LotNoInfo2.Status;
                        LotNoInfo."Retest Date" := LotNoInfo2."Retest Date";
                        LotNoInfo.Modify();
                        ItemLedgerEntry.Status := LotNoInfo2.Status;
                        ItemLedgerEntry.Modify();

                        if copystr(ItemLedgerEntry."Lot No.", 1, 2) = 'RT' THEN BEGIN
                            LotNoInfo2.Reset();
                            LotNoInfo2.SetRange("Item No.", LotNoInfo."Item No.");
                            LotNoInfo2.SetRange("Lot No.", copystr(LotNoInfo."Lot No.", 3));
                            if LotNoInfo2.FindFirst() then begin
                                LotNoInfo.Status := LotNoInfo2.Status;
                                LotNoInfo."Retest Date" := LotNoInfo2."Retest Date";
                                LotNoInfo.Modify();
                                ItemLedgerEntry.Status := LotNoInfo2.Status;
                                ItemLedgerEntry.Modify();
                            end

                        END;

                    end;


                end;

            end;
        end
        else begin
            if ItemLedgerEntry."Lot No." <> '' then begin
                if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
                    ItemLedgerEntry.Status := LotNoInfo.Status;
                    ItemLedgerEntry.Modify();
                end;
            end;
        end;


        //si es salida de envasado hay que marcar muestra

        if (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output) and (ItemLedgerEntry."Lot No." <> '') THEN BEGIN
            //mirar si es de envasado
            ProdOrder.Reset();
            ProdOrder.SetRange(Status, ProdOrder.Status::Released);
            ProdOrder.SetRange("No.", ItemLedgerEntry."Document No.");
            if ProdOrder.FindFirst() then begin
                ProdOrder.CalcFields("Order Structure Type");
                if ProdOrder."Order Structure Type" = ProdOrder."Order Structure Type"::"Bottling Structure" then begin
                    if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
                        //SI LA SALIDA ES DE UN RECUPERADO NO TIENE QUE MARCAR EL CHECK DE MUESTREADO
                        if lc_Item."Inventory Posting Group" <> 'MR' then begin
                            LotNoInfo.Muestra := true;
                            LotNoInfo.modify;
                        end;
                    end;
                end;
            end;
        end;








        // if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin

        //     if LotNoInfo.Get(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Lot No.") then begin
        //         if LotNoInfo."Retest Date" < WorkDate() then
        //             Error(Text005, ItemJournalLine."Lot No.");
        //         Status.get(LotNoInfo.Status);
        //         if Status."Consumo Manufacturing" = false then
        //             Error(Text004, ItemJournalLine."Lot No.", Status.Description);
        //     END;



        // end;



        //Invetory Overview
        IOverviewOnInsertItemLedgEntry(ItemLedgerEntry);

        // if (ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Return Shipment") then begin

        //     //IMPRESIÓN DE LAS ETIQUETAS --> CÓDIGO DE BARRAS PROVISIONAL
        //     Solicitarcantidad.SetNItemNLote(ItemLedgerEntry."Item No.", ItemLedgerEntry."Lot No.");
        //     Solicitarcantidad.LOOKUPMODE := TRUE;
        //     COMMIT;
        //     IF Solicitarcantidad.RUNMODAL = ACTION::LookupOK THEN
        //         intEtiquetas := Solicitarcantidad.GetNewQty;

        //     Impresionetiquetas.RESET;
        //     IF Impresionetiquetas.FINDLAST THEN
        //         intMov := Impresionetiquetas."No. impresion" + 1
        //     ELSE
        //         intMov := 1;

        //     FOR inti := 1 TO intEtiquetas DO BEGIN
        //         Impresionetiquetas.INIT;
        //         Impresionetiquetas."No. impresion" := intMov;
        //         intMov += 1;
        //         Impresionetiquetas."No. producto" := ItemLedgerEntry."Item No.";
        //         Impresionetiquetas.Fecha := WORKDATE;
        //         Impresionetiquetas.Lote := ItemLedgerEntry."Lot No.";
        //         Impresionetiquetas.Formato := 'DEVOL';
        //         Impresionetiquetas.Descripcion := ItemJournalLine.Description;
        //         Impresionetiquetas."User ID" := USERID;
        //         Impresionetiquetas.Variante := ItemLedgerEntry."Variant Code";
        //         Impresionetiquetas."Código barras" := ItemLedgerEntry."Item No." + '$' + ItemLedgerEntry."Variant Code" + '$' + ItemLedgerEntry."Lot No.";
        //         Impresionetiquetas."Nº pedido venta" := ItemLedgerEntry."Document No.";
        //         Impresionetiquetas."Total etiquetas" := intEtiquetas;
        //         Impresionetiquetas.INSERT;
        //     end;


        // end;



    end;


    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertItemLedgEntry', '', false, false)]
    // //Asigancion item ledg entry y modify --> luego meter lo de handlelotserialInfo
    // local procedure Cdu22_OnAfterInsertItemLedgEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer; var ValueEntryNo: Integer; var ItemApplnEntryNo: Integer; GlobalValueEntry: Record "Value Entry"; TransferItem: Boolean; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; var OldItemLedgerEntry: Record "Item Ledger Entry")
    // var
    //     Logistica: Record "Logística";
    //     ChangeLogManagement: Codeunit "Change Log Management";
    //     LotNoInfo: Record "Lot No. Information";
    //     LotNoInfo2: Record "Lot No. Information";
    //     lc_Raiz: Decimal;
    //     lc_RaizRedondeo: Decimal;
    //     lc_RaizInteger: Integer;
    //     LicPermission: Record "License Permission";
    //     SerialNoInfo: Record "Serial No. Information";
    //     Impresionetiquetas: Record "Impresion etiquetas";
    //     intMov: Integer;
    //     ProductionOrder: Record 5405;
    //     ProdOrderLine: Record 5406;
    //     Solicitarcantidad: Page 50196;
    //     intQty: Integer;
    //     intEtiquetas: Integer;
    //     inti: Integer;
    //     lc_EntradaLote: Record "Entrada Lote Interface LIMS";
    //     lc_NumMov: Integer;
    //     lc_CompanyInf: Record "Company Information";
    //     lc_Item: Record Item;
    //     Bin: Record 7354;
    //     PurchRcptHeader: Record 120;
    //     RecordURL: Record "Purchase Header";
    //     URLText: Text;
    //     ItemVariant: record "Item Variant";
    //     intPallets: integer;
    //     lc_Location: record Location;
    //     WareHouseSetup: Record "Warehouse Setup";
    //     ItemVendor: Record "Item Vendor Moehs";
    //     SamplingRules: Code[50];
    //     Tiposdeenvase: record "Tipos de envase";
    //     intEnvases: Integer;
    //     Status: Record "Lot-/ Serial No. Status";
    //     ProdOrder: Record "Production Order";
    //     tieneboottling: Boolean;
    //     Text001: Label 'Can''t post because the batch is not available';
    //     Text002: Label 'Can''t register due to retest date';
    //     Text004: Label 'Cannot consume batch %1 in the state it is in (%2)';
    //     Text005: Label 'Cannot consume batch %1 since the retest date has expired';
    // // MovProductoRelacionado: record "Item Ledger Entry";
    // // ItemRegister: record "Item Register";
    // begin

    //     WareHouseSetup.get();
    //     lc_CompanyInf.GET;
    //     lc_Item.GET(ItemLedgerEntry."Item No.");
    //     lc_Location.GET(ItemLedgerEntry."Location Code");
    //     tieneboottling := false;

    //     //VCC - CALCULAR AQUÍ BIEN N. UNITS Y ETIQUETAS
    //     if ItemLedgerEntry."Variant Code" <> '' then begin
    //         if ItemVariant.get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") then begin
    //             if ItemVariant."Cdad. por envase" <> 0 then
    //                 ItemLedgerEntry."No. of Units" := Round(ItemLedgerEntry.Quantity / ItemVariant."Cdad. por envase", 1, '>');
    //         end;
    //     end;
    //     if ItemLedgerEntry."No. of Units" = 0 then
    //         ItemLedgerEntry."No. of Units" := 1;

    //     ItemLedgerEntry."LIMS Labels Number" := ItemLedgerEntry."No. of Units";

    //     //SI LOS PESOS ESTÁN VACÍO, RECALCUAR BIEN AQUÍ                 
    //     // IF (ItemLedgerEntry."Net Weight Container" = 0) AND
    //     //    (ItemLedgerEntry."Gross Weight Container" = 0) AND
    //     //    (ItemLedgerEntry."Net Weight Rest" = 0) AND
    //     //    (ItemLedgerEntry."Gross Weight Rest" = 0) THEN BEGIN
    //     //     IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
    //     //         IF ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") THEN BEGIN
    //     //              //cálculo envases

    //     //             intEnvases := 0;
    //     //             IF ItemVariant."Cdad. por envase" <> 0 THEN

    //     //     IF intEnvases = 0 THEN
    //     //         intEnvases := 1;
    //     //             netos
    //     //             // LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
    //     //         //pesos brutos
    //     //         // LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
    //     //             LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";

    //     //             Itemtry."Net Weight Container" := ItemVariant."Cdad. por envase" * intEnvases;
    //     //             IF Tipos.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
    //     //                 ELSE

    //     //             END;
    //     //     IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= ItemLedgerEntry.Quantity) THEN BEGIN
    //     //                 ItemLedgerEntry."Net Weight Rest" := ItemLedgerEntry.Quantity MOD ItemVariant."Cdad. por envase";
    //     //                 IF ItemLedgerEntry."Net Weight Rest" <> 0 THEN BEGIN
    //     //                     IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
    //     //                         ItemLedgerEntry."Gross Weight Rest" := ItemLedgerEntry."Net Weight Rest" + (Tiposdeenvase."Tara (Kg)" * intEnvases)
    //     //                     ELSE
    //     //                         ItemLedgerEntry."Gross Weight Rest" := ItemLedgerEntry."Net Weight Rest";
    //     //                 END;
    //     //             end;

    //     //         END;
    //     //     END;
    //     // END;
    //     //VCC

    //     //Entrada datos tabla Starlims
    //     IF (ItemJournalLine.Quantity >= 0) AND
    //        (lc_CompanyInf."Alias LIMS" <> '') AND
    //        (lc_Item."Gestionar con LIMS") AND
    //        (lc_Location."Gestionar con LIMS") AND
    //        ((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
    //     THEN BEGIN
    //         //MIRAR SI TIENE ENVASADO ASOCIADO
    //         ProdOrder.Reset();
    //         ProdOrder.SetRange(Status, ProdOrder.Status::Released);
    //         ProdOrder.SetRange("No.", ItemLedgerEntry."Document No.");
    //         if ProdOrder.FindFirst() then begin
    //             ProdOrder.CalcFields("Order Structure Type");
    //             if ProdOrder."Order Structure Type" = ProdOrder."Order Structure Type"::"Manufacturing Structure" then
    //                 tieneboottling := CheckOrderWithBoottling(ItemLedgerEntry."Document No.");
    //         end;

    //         if not tieneboottling then begin


    //             //antes de crear entrada LIMS hay que comprobar si el mov de producto está asociado a otro y sumar la cantidad al movimiento de LIMS ya existente
    //             //1.buscar en Item Ledger entry otro movimiento (-1) para la misma OP, producto y lote.
    //             //2.mirar si pertencen al mismo Item Register
    //             //3.si las dos premisas son afirmativas, buscamos el EntradaLote del primer mov. de producto y agregamos ahí la cantidad.                


    //             IF lc_EntradaLote.FINDLAST THEN
    //                 lc_NumMov += lc_EntradaLote."Nº mov" + 1
    //             ELSE
    //                 lc_NumMov := 1;

    //             lc_EntradaLote.INIT;
    //             lc_EntradaLote."Nº mov" := lc_NumMov;
    //             lc_EntradaLote.PLANT := lc_CompanyInf."Alias LIMS";
    //             //lc_EntradaLote.TYPE:=lc_Item."Inventory Posting Group";
    //             lc_EntradaLote.TYPE := FORMAT(lc_Item.Clasificación);
    //             lc_EntradaLote.MATCODE := ItemLedgerEntry."Item No.";
    //             lc_EntradaLote.SAMPLEGROUPNAME := lc_Item.Description;
    //             lc_EntradaLote.BATCHNO := ItemLedgerEntry."Lot No.";
    //             lc_EntradaLote.OPENDATE := ItemLedgerEntry."Posting Date";
    //             IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output THEN
    //                 lc_EntradaLote.ENDDATE := ItemLedgerEntry."Posting Date";

    //             lc_EntradaLote.ESTIMATED_VOL := ItemLedgerEntry.Quantity;
    //             lc_EntradaLote.ESTIMATEDVOL_UNITS := FORMAT(ItemLedgerEntry."Unit of Measure Code");
    //             IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output THEN
    //                 lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry.Quantity;
    //             //-006

    //             lc_EntradaLote.NUM_LABELS := FORMAT(ItemLedgerEntry."LIMS Labels Number");
    //             IF ItemLedgerEntry."LIMS Labels Number" = 0 THEN
    //                 lc_EntradaLote.NUM_LABELS := FORMAT(ItemLedgerEntry."No. of Units");
    //             //+006
    //             //[02]>>XGG 040219
    //             lc_EntradaLote.VARIANT := ItemLedgerEntry."Variant Code";
    //             //[02]<<XGG 040219



    //             lc_EntradaLote.X_ENVASEALMACEN := FORMAT(ItemLedgerEntry."No. of Units");

    //             IF (ItemLedgerEntry."No. of Units" = 1) OR (lc_Item."Inventory Posting Group" = 'PI') THEN
    //                 lc_RaizInteger := 1
    //             ELSE BEGIN
    //                 lc_Raiz := POWER(ItemLedgerEntry."No. of Units", 1 / 2);
    //                 lc_RaizRedondeo := ROUND(lc_Raiz, 0.01, '=');
    //                 IF (lc_RaizRedondeo MOD 1) <= 0.44 THEN
    //                     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '<')) + 1
    //                 ELSE
    //                     lc_RaizInteger := (ROUND(lc_RaizRedondeo, 1, '>')) + 1;
    //             END;
    //             lc_EntradaLote.NUM_CONTAINERS := lc_RaizInteger;

    //             //-328 QUITAR DESARROLLO 2358. 28.09.22 se vuelve a activar para pruebas.(estaba funcionando mal)
    //             //-238
    //             //Si hay variante, el cálculo de etiquetas se hace con parámetroc onfigurado en la tabla de variantes.
    //             IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
    //                 ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code");
    //                 if ItemVariant."Num. Env Pallet" <> 0 then
    //                     intPallets := ROUND(ItemLedgerEntry."No. of Units" / ItemVariant."Num. Env Pallet", 1, '>')
    //                 else
    //                     intPallets := 1;
    //                 lc_EntradaLote.NUM_LABELS := FORMAT(ItemVariant."Etiquetas por embalaje" * intPallets);
    //             END;

    //             //20/04/23 --> ETIQUETAS BASADAS EN NO OF UNITS DEL LOTE

    //             //+238
    //             //+328

    //             IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase THEN BEGIN
    //                 lc_EntradaLote.SUPPBATCHNO := ItemLedgerEntry."External Lot No.";
    //                 //lc_EntradaLote.XMFBATCHNO:=ItemLedgerEntry."External Lot No.";
    //                 lc_EntradaLote.SUPPCODE := ItemLedgerEntry."Source No.";
    //             END;
    //             lc_EntradaLote.XMANUFACTURAR_SUPP := ItemLedgerEntry."Manufacturer Code";
    //             lc_EntradaLote.X_FAB_HOMO := ItemLedgerEntry."Producto en homologación";
    //             lc_EntradaLote.NAV_DATE := WORKDATE;
    //             lc_EntradaLote."Estado Registro" := lc_EntradaLote."Estado Registro"::Pendiente;
    //             IF ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase THEN
    //                 lc_EntradaLote."Tipo registro" := lc_EntradaLote."Tipo registro"::"Recep. Compra"
    //             ELSE
    //                 lc_EntradaLote."Tipo registro" := lc_EntradaLote."Tipo registro"::"Salida Fabrica";
    //             lc_EntradaLote.EXPDATE := ItemLedgerEntry."Retest Date"; //Añadido el 31 de Agosto de 2018
    //             //-001
    //             // lc_EntradaLote.X_NET_WEIGHT := ItemLedgerEntry."Net Weight Container";
    //             // lc_EntradaLote.X_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Container";
    //             // lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry."Net Weight Rest";
    //             // lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := ItemLedgerEntry."Gross Weight Rest";
    //             //+001
    //             //>XGG 040218
    //             lc_EntradaLote.VARIANT := ItemLedgerEntry."Variant Code";
    //             //<XGG 040219
    //             //-246
    //             IF (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) THEN BEGIN
    //                 IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
    //                     IF RecordURL.GET(RecordURL."Document Type"::Order, PurchRcptHeader."Order No.") THEN BEGIN
    //                         URLText := GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50, RecordURL);
    //                         lc_EntradaLote.COMMENTS := URLText;
    //                     END;
    //                 END;
    //             END;
    //             //+246
    //             //calcular pesos

    //             IF (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output) THEN
    //                 lc_EntradaLote.COMMENTS := ItemLedgerEntry."Observaciones internas";


    //             IF ItemLedgerEntry."Variant Code" <> '' THEN BEGIN
    //                 IF ItemVariant.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code") THEN BEGIN
    //                     //cálculo envases

    //                     intEnvases := 0;
    //                     IF ItemVariant."Cdad. por envase" <> 0 THEN
    //                         intEnvases := ItemLedgerEntry.Quantity DIV ItemVariant."Cdad. por envase";
    //                     IF intEnvases = 0 THEN
    //                         intEnvases := 1;
    //                     //pesos netos
    //                     lc_EntradaLote.X_NET_WEIGHT := ItemVariant."Cdad. por envase";
    //                     IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
    //                         lc_EntradaLote.X_GROSS_WEIGHT := lc_EntradaLote.X_NET_WEIGHT + Tiposdeenvase."Tara (Kg)";

    //                     //pesos brutos
    //                     IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= ItemLedgerEntry.Quantity) THEN BEGIN
    //                         lc_EntradaLote.X_REMAINDER_NET_WEIGHT := ItemLedgerEntry.Quantity MOD ItemVariant."Cdad. por envase";
    //                         IF lc_EntradaLote.X_REMAINDER_NET_WEIGHT <> 0 THEN BEGIN
    //                             IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
    //                                 lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT + (Tiposdeenvase."Tara (Kg)")
    //                             ELSE
    //                                 lc_EntradaLote.X_REMAINDER_GROSS_WEIGHT := lc_EntradaLote.X_REMAINDER_NET_WEIGHT;
    //                         END;
    //                     end;

    //                 END;
    //             END;

    //             lc_EntradaLote.INSERT;
    //             //<< P0021
    //             ItemLedgerEntry."No mov LIMS" := lc_EntradaLote."Nº mov";
    //             ItemLedgerEntry.Modify();
    //         END;
    //     end;


    //     IF (ItemJournalLine.Quantity >= 0) AND
    //        ((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
    //     THEN BEGIN
    //         if ItemLedgerEntry."Lot No." <> '' then begin
    //             if not LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
    //                 LotNoInfo.Init();
    //                 LotNoInfo."Item No." := ItemLedgerEntry."Item No.";
    //                 LotNoInfo."Variant Code" := ItemLedgerEntry."Variant Code";
    //                 LotNoInfo."Lot No." := ItemLedgerEntry."Lot No.";
    //                 LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
    //                 LotNoInfo."Entry Date Const" := ItemLedgerEntry."Posting Date";
    //                 //FALTAN VARIABLES --> Trading Unit, Trading Unit No
    //                 if ItemLedgerEntry.Positive then begin
    //                     LotNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
    //                 end;

    //                 LotNoInfo."En Homologación" := ItemLedgerEntry."Producto en homologación";
    //                 LotNoInfo."Manufacturer Code" := ItemLedgerEntry."Manufacturer Code";

    //                 LotNoInfo."Nº Envases almacén" := ItemLedgerEntry."No. of Units";

    //                 //CÁLCULO Nº ENVASES MUESTRA -->CAMBIO
    //                 ItemVendor.SetRange("Item No.", ItemLedgerEntry."Item No.");
    //                 ItemVendor.SetRange("Manufacturer Code", ItemLedgerEntry."Manufacturer Code");
    //                 if ItemVendor.FindFirst() then begin
    //                     if ItemVendor."Sampling Rules" = '' then begin
    //                         SamplingRules := WareHouseSetup."Default Sampling Rules";
    //                     end
    //                     else
    //                         SamplingRules := ItemVendor."Sampling Rules";

    //                     if SamplingRules = 'ESTANDAR' then begin
    //                         lc_Raiz := ROUND(POWER(ItemLedgerEntry."No. of Units", 1 / 2)) + 1;
    //                         lc_RaizInteger := ROUND(lc_Raiz, 1, '<');
    //                         LotNoInfo."Nº Envases muestra" := lc_RaizInteger;
    //                     end;
    //                     if SamplingRules = 'TODOSENVASES' then begin
    //                         LotNoInfo."Nº Envases muestra" := ItemLedgerEntry."No. of Units";
    //                     end;
    //                     if SamplingRules = 'UNICOENVASE' then begin
    //                         LotNoInfo."Nº Envases muestra" := 1;
    //                     end;
    //                 end;



    //                 LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
    //                 LotNoInfo."Gross Weight Container" := ItemLedgerEntry."Gross Weight Container";
    //                 LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
    //                 LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";
    //                 LotNoInfo.Status := ItemLedgerEntry.Status;
    //                 //15.06.23
    //                 //LotNoInfo."Fecha de creación" := Today;
    //                 //LotNoInfo."Hora de creación" := Time;
    //                 LotNoInfo."Fecha de creación" := ItemJournalLine."Posting Date";

    //                 //NUEVAS VARIABLES
    //                 LotNoInfo."Retest Date" := ItemLedgerEntry."Retest Date";
    //                 LotNoInfo."Quarantine Date" := ItemLedgerEntry."Quarantine Date";
    //                 LotNoInfo."Manufacturer Name" := ItemLedgerEntry."Manufacturer Name";
    //                 LotNoInfo."Entry Date" := ItemLedgerEntry."Entry Date";
    //                 if LotNoInfo."Entry Date" = 0D then
    //                     LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
    //                 LotNoInfo."Entry Date Const" := ItemLedgerEntry."Entry Date";
    //                 LotNoInfo."No. of Units" := ItemLedgerEntry."No. of Units";
    //                 LotNoInfo.Status := ItemLedgerEntry.Status;
    //                 LotNoInfo."External Lot No." := ItemLedgerEntry."External Lot No.";




    //                 LotNoInfo.Insert();


    //             end else begin
    //                 LotNoInfo."En Homologación" := ItemLedgerEntry."Producto en homologación";
    //                 LotNoInfo."Manufacturer Code" := ItemLedgerEntry."Manufacturer Code";

    //                 //LotNoInfo."Lot No. Trading Unit" := ItemLedgerEntry."Lot No. Trading Unit";
    //                 //LotNoInfo."Trading Unit No." := ItemLedgerEntry."Trading Unit No.";

    //                 if ItemLedgerEntry.Positive then begin
    //                     LotNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
    //                 end;
    //                 LotNoInfo."Net Weight Container" := ItemLedgerEntry."Net Weight Container";
    //                 LotNoInfo."Gross Weight Container" := ItemLedgerEntry."Gross Weight Container";
    //                 LotNoInfo."Net Weight Rest" := ItemLedgerEntry."Net Weight Rest";
    //                 LotNoInfo."Gross Weight Rest" := ItemLedgerEntry."Gross Weight Rest";

    //                 //LotNoInfo."Fecha de creación" := Today;
    //                 //LotNoInfo."Hora de creación" := Time;
    //                 LotNoInfo."Fecha de creación" := ItemJournalLine."Posting Date";


    //                 //NUEVAS VARIABLES
    //                 LotNoInfo."Retest Date" := ItemLedgerEntry."Retest Date";
    //                 LotNoInfo."Quarantine Date" := ItemLedgerEntry."Quarantine Date";
    //                 LotNoInfo."Manufacturer Name" := ItemLedgerEntry."Manufacturer Name";
    //                 LotNoInfo."Entry Date" := ItemLedgerEntry."Entry Date";
    //                 if LotNoInfo."Entry Date" = 0D then
    //                     LotNoInfo."Entry Date" := ItemLedgerEntry."Posting Date";
    //                 LotNoInfo."Entry Date Const" := ItemLedgerEntry."Entry Date";
    //                 LotNoInfo."No. of Units" := ItemLedgerEntry."No. of Units";
    //                 LotNoInfo.Status := ItemLedgerEntry.Status;
    //                 LotNoInfo."External Lot No." := ItemLedgerEntry."External Lot No.";
    //                 LotNoInfo."Nº Envases almacén" := ItemLedgerEntry."No. of Units";

    //                 //CÁLCULO Nº ENVASES MUESTRA -->CAMBIO
    //                 ItemVendor.SetRange("Item No.", ItemLedgerEntry."Item No.");
    //                 ItemVendor.SetRange("Manufacturer Code", ItemLedgerEntry."Manufacturer Code");
    //                 if ItemVendor.FindFirst() then begin
    //                     if ItemVendor."Sampling Rules" = '' then begin
    //                         SamplingRules := WareHouseSetup."Default Sampling Rules";
    //                     end
    //                     else
    //                         SamplingRules := ItemVendor."Sampling Rules";

    //                     if SamplingRules = 'ESTANDAR' then begin
    //                         lc_Raiz := ROUND(POWER(ItemLedgerEntry."No. of Units", 1 / 2)) + 1;
    //                         lc_RaizInteger := ROUND(lc_Raiz, 1, '<');
    //                         LotNoInfo."Nº Envases muestra" := lc_RaizInteger;
    //                     end;
    //                     if SamplingRules = 'TODOSENVASES' then begin
    //                         LotNoInfo."Nº Envases muestra" := ItemLedgerEntry."No. of Units";
    //                     end;
    //                     if SamplingRules = 'UNICOENVASE' then begin
    //                         LotNoInfo."Nº Envases muestra" := 1;
    //                     end;
    //                 end;

    //                 if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output then
    //                     lotNoInfo.Observaciones := ItemLedgerEntry."Observaciones internas";

    //                 LotNoInfo.MODIFY;



    //             end;



    //         end;




    //         IF ItemLedgerEntry."Serial No." <> '' THEN BEGIN
    //             IF NOT SerialNoInfo.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Serial No.") THEN BEGIN
    //                 SerialNoInfo."Item No." := ItemLedgerEntry."Item No.";
    //                 SerialNoInfo."Variant Code" := ItemLedgerEntry."Variant Code";
    //                 SerialNoInfo."Serial No." := ItemLedgerEntry."Serial No.";
    //                 IF ItemLedgerEntry.Positive THEN BEGIN
    //                     SerialNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
    //                 END;
    //                 SerialNoInfo.INSERT;
    //             END ELSE BEGIN
    //                 IF ItemLedgerEntry.Positive THEN BEGIN
    //                     SerialNoInfo."Expiration Date" := ItemLedgerEntry."Expiration Date";
    //                     SerialNoInfo.Modify();
    //                 END;

    //             END;
    //         END;
    //     end;


    //     if ((ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase) OR (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output))
    //     THEN BEGIN

    //         if ItemLedgerEntry."Lot No." <> '' then begin
    //             if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
    //                 LotNoInfo2.Reset();
    //                 LotNoInfo2.SetRange("Item No.", LotNoInfo."Item No.");
    //                 LotNoInfo2.SetRange("Lot No.", LotNoInfo."Lot No.");
    //                 LotNoInfo2.SetFilter("Variant Code", '<>%1', LotNoInfo."Variant Code");
    //                 if LotNoInfo2.FindFirst() then begin
    //                     LotNoInfo.Status := LotNoInfo2.Status;
    //                     LotNoInfo."Retest Date" := LotNoInfo2."Retest Date";
    //                     LotNoInfo.Modify();
    //                     ItemLedgerEntry.Status := LotNoInfo2.Status;
    //                     ItemLedgerEntry.Modify();

    //                     if copystr(ItemLedgerEntry."Lot No.", 1, 2) = 'RT' THEN BEGIN
    //                         LotNoInfo2.Reset();
    //                         LotNoInfo2.SetRange("Item No.", LotNoInfo."Item No.");
    //                         LotNoInfo2.SetRange("Lot No.", copystr(LotNoInfo."Lot No.", 3));
    //                         if LotNoInfo2.FindFirst() then begin
    //                             LotNoInfo.Status := LotNoInfo2.Status;
    //                             LotNoInfo."Retest Date" := LotNoInfo2."Retest Date";
    //                             LotNoInfo.Modify();
    //                             ItemLedgerEntry.Status := LotNoInfo2.Status;
    //                             ItemLedgerEntry.Modify();
    //                         end

    //                     END;

    //                 end;


    //             end;

    //         end;
    //     end
    //     else begin
    //         if ItemLedgerEntry."Lot No." <> '' then begin
    //             if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
    //                 ItemLedgerEntry.Status := LotNoInfo.Status;
    //                 ItemLedgerEntry.Modify();
    //             end;
    //         end;
    //     end;


    //     //si es salida de envasado hay que marcar muestra
    //     if (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Output) and (ItemLedgerEntry."Lot No." <> '') THEN BEGIN
    //         //mirar si es de envasado
    //         ProdOrder.Reset();
    //         ProdOrder.SetRange(Status, ProdOrder.Status::Released);
    //         ProdOrder.SetRange("No.", ItemLedgerEntry."Document No.");
    //         if ProdOrder.FindFirst() then begin
    //             ProdOrder.CalcFields("Order Structure Type");
    //             if ProdOrder."Order Structure Type" = ProdOrder."Order Structure Type"::"Bottling Structure" then begin
    //                 if LotNoInfo.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.") then begin
    //                     LotNoInfo.Muestra := true;
    //                     LotNoInfo.modify;
    //                 end;
    //             end;
    //         end;
    //     end;








    //     // if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin

    //     //     if LotNoInfo.Get(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Lot No.") then begin
    //     //         if LotNoInfo."Retest Date" < WorkDate() then
    //     //             Error(Text005, ItemJournalLine."Lot No.");
    //     //         Status.get(LotNoInfo.Status);
    //     //         if Status."Consumo Manufacturing" = false then
    //     //             Error(Text004, ItemJournalLine."Lot No.", Status.Description);
    //     //     END;



    //     // end;



    //     //Invetory Overview
    //     IOverviewOnInsertItemLedgEntry(ItemLedgerEntry);

    //     // if (ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Return Shipment") then begin

    //     //     //IMPRESIÓN DE LAS ETIQUETAS --> CÓDIGO DE BARRAS PROVISIONAL
    //     //     Solicitarcantidad.SetNItemNLote(ItemLedgerEntry."Item No.", ItemLedgerEntry."Lot No.");
    //     //     Solicitarcantidad.LOOKUPMODE := TRUE;
    //     //     COMMIT;
    //     //     IF Solicitarcantidad.RUNMODAL = ACTION::LookupOK THEN
    //     //         intEtiquetas := Solicitarcantidad.GetNewQty;

    //     //     Impresionetiquetas.RESET;
    //     //     IF Impresionetiquetas.FINDLAST THEN
    //     //         intMov := Impresionetiquetas."No. impresion" + 1
    //     //     ELSE
    //     //         intMov := 1;

    //     //     FOR inti := 1 TO intEtiquetas DO BEGIN
    //     //         Impresionetiquetas.INIT;
    //     //         Impresionetiquetas."No. impresion" := intMov;
    //     //         intMov += 1;
    //     //         Impresionetiquetas."No. producto" := ItemLedgerEntry."Item No.";
    //     //         Impresionetiquetas.Fecha := WORKDATE;
    //     //         Impresionetiquetas.Lote := ItemLedgerEntry."Lot No.";
    //     //         Impresionetiquetas.Formato := 'DEVOL';
    //     //         Impresionetiquetas.Descripcion := ItemJournalLine.Description;
    //     //         Impresionetiquetas."User ID" := USERID;
    //     //         Impresionetiquetas.Variante := ItemLedgerEntry."Variant Code";
    //     //         Impresionetiquetas."Código barras" := ItemLedgerEntry."Item No." + '$' + ItemLedgerEntry."Variant Code" + '$' + ItemLedgerEntry."Lot No.";
    //     //         Impresionetiquetas."Nº pedido venta" := ItemLedgerEntry."Document No.";
    //     //         Impresionetiquetas."Total etiquetas" := intEtiquetas;
    //     //         Impresionetiquetas.INSERT;
    //     //     end;


    //     // end;



    // end;


    [EventSubscriber(ObjectType::Table, 83, 'OnBeforePostingItemJnlFromProduction', '', false, false)]
    local procedure OnBeforePostingItemJnlFromProduction(var ItemJournalLine: Record "Item Journal Line"; Print: Boolean; var IsHandled: Boolean)
    var
        SolicitarObservaciones: Page "Solicitar observaciones";

        //VARIABLES PARA RFID
        UsuarioRFID: Record "Usuarios RFID";
        IntroducirRFID: Page "Introducir RFID";
        UserSetup: Record "User Setup";
        Text003_RFID: Label 'You are not authorized to post output';
        Text004_RFID: Label 'Welcome %1';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text002: Label 'Choose one of the options:';
        Text005_RFID: Label 'You are not authorized to perform this operation';
        g_codUsario: Text;
        Text004: Label 'Canceled process';
        Text005: Label 'You must validate yourself as a user';
        lc_Item: Record Item;
        Impresionetiquetas: Record "Impresion etiquetas";
    begin

        //PEDIR RFID SI ES USARIO DE SERVICIO PARA PODER HACER SALIDA
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    Commit();
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        ItemJournalLine."Usuario RFID" := ScannerPage.GetUsuario();

                    end;
                    if ItemJournalLine."Usuario RFID" = '' then begin
                        Error(Text004);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        Commit();
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);
                            ItemJournalLine."Usuario RFID" := UsuarioRFID."User Name";
                        end
                        else
                            Error(Text005);
                    end
                    else begin
                        if ItemJournalLine."Usuario RFID" = '' then
                            Error(Text005);
                    end;
                end;
            end
            else begin
                ItemJournalLine."Usuario RFID" := UserId;
            end;
        end;

        SolicitarObservaciones.LOOKUPMODE := TRUE;
        SolicitarObservaciones.SetVisibilityObservaciones();
        IF SolicitarObservaciones.RUNMODAL = ACTION::LookupOK THEN begin
            ItemJournalLine."Observaciones internas" := SolicitarObservaciones.GetObservaciones();
            ItemJournalLine.modify;
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertCorrItemLedgEntry', '', false, false)]
    local procedure Cdu22_OnAfterInsertCorrItemLedgEntry(var NewItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var OldItemLedgerEntry: Record "Item Ledger Entry")
    begin
        IOverviewOnInsertItemLedgEntry(NewItemLedgerEntry);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnAfterInsertWhseEntry', '', false, false)]
    // local procedure cdu7301_OnAfterInsertWhseEntry(var WarehouseEntry: Record "Warehouse Entry"; var WarehouseJournalLine: Record "Warehouse Journal Line")
    // begin
    //     IOverviewOnInsertItemWhseEntry(WarehouseEntry);
    // end;

    // local procedure IOverviewOnInsertItemWhseEntry(var WhseEntry: Record "Warehouse Entry")
    // var
    //     Location: record Location;
    //     Item: record Item;
    //     ItemTrackingCode: record "Item Tracking Code";
    // begin

    //     IF NOT Location.GET(WhseEntry."Location Code") THEN
    //         CLEAR(Location);

    //     Item.GET(WhseEntry."Item No.");
    //     IF NOT ItemTrackingCode.GET(Item."Item Tracking Code") THEN
    //         CLEAR(ItemTrackingCode);


    //     IF Location."Directed Put-away and Pick" THEN
    //         IF WhseEntry."Bin Code" = Location."Adjustment Bin Code" THEN
    //             EXIT;


    //     //quitamos temporalmente porque "Lot Warehouse Tracking" siempre está desmarcado
    //     //IF (NOT Location."Bin Mandatory") OR (ItemTrackingCode."Lot Specific Tracking" AND (NOT ItemTrackingCode."Lot Warehouse Tracking")) THEN
    //     //    EXIT;

    //     IF (NOT Location."Bin Mandatory") THEN
    //         EXIT;


    //     UpdateData(
    //     WhseEntry."Item No.",
    //     WhseEntry."Variant Code",
    //     WhseEntry."Location Code",
    //     WhseEntry."Bin Code",
    //     WhseEntry."Lot No.",
    //     WhseEntry."Qty. (Base)",
    //     //WhseEntry."Unit of Measure Code",
    //     //WhseEntry."Qty. per Unit of Measure",
    //     Item."Base Unit of Measure",
    //     1,
    //     '');
    // end;

    local procedure IOverviewOnInsertItemLedgEntry(var ItemLedgEntry: Record "Item Ledger Entry")
    var
        Location: record Location;
        Item: record Item;
        ItemTrackingCode: record "Item Tracking Code";
        codPedido: code[20];
        ReceiptHeader: record "Purch. Rcpt. Header";
    begin
        IF NOT Location.GET(ItemLedgEntry."Location Code") THEN
            CLEAR(Location);

        Item.GET(ItemLedgEntry."Item No.");
        IF NOT ItemTrackingCode.GET(Item."Item Tracking Code") THEN
            CLEAR(ItemTrackingCode);

        //IF Location."Bin Mandatory" AND NOT (ItemTrackingCode."Lot Specific Tracking" AND (NOT ItemTrackingCode."Lot Warehouse Tracking")) THEN
        //    EXIT;

        //IF Location."Bin Mandatory" THEN
        //     EXIT;

        IF ItemLedgEntry."Document Type" = ItemLedgEntry."Document Type"::"Purchase Receipt" then
            if ReceiptHeader.get(ItemLedgEntry."Document No.") then
                codPedido := ReceiptHeader."Order No.";

        UpdateData(
        ItemLedgEntry."Item No.",
        ItemLedgEntry."Variant Code",
        ItemLedgEntry."Location Code",
        '',
        ItemLedgEntry."Lot No.",
        ItemLedgEntry.Quantity,
        //ItemLedgEntry."Unit of Measure Code",
        Item."Base Unit of Measure",
        //ItemLedgEntry."Qty. per Unit of Measure",
        1,
        //ItemLedgEntry."Lot No. Trading Unit",
        //ItemLedgEntry."Trading Unit No.",
        codPedido);


    end;

    local procedure UpdateData(ItemNo: code[20]; VariantCode: code[10]; LocationCode: code[10]; BinCode: code[20]; LotNo: code[20]; DiffQty: decimal; UOM: code[10]; QtyPer: decimal; PurchaseOrder: code[20])
    var
        Location: record Location;
        Item: record Item;
        ItemTrackingCode: record "Item Tracking Code";
        InvOverview: record "Inventory Overview";
        InvOverview2: record "Inventory Overview";
        LotNoInfo: record "Lot No. Information";
        SNInfo: record "Serial No. Information";
        ItemUnitMeasure: record "Item Unit of Measure";
    begin

        Item.GET(ItemNo);

        IF NOT ItemTrackingCode.GET(Item."Item Tracking Code") THEN
            CLEAR(ItemTrackingCode);


        InvOverview.RESET;
        InvOverview.SETCURRENTKEY("Item No.", "Variant Code", "Serial No.", "Lot No.", "Location Code", "Bin Code");
        InvOverview.SETRANGE("Item No.", ItemNo);
        InvOverview.SETRANGE("Variant Code", VariantCode);
        InvOverview.SETRANGE("Unit of Measure Code", UOM);

        // IF ItemTrackingCode."Lot Specific Tracking" THEN
        //     InvOverview.SETRANGE("Lot No.", LotNo)
        // ELSE BEGIN
        //     InvOverview.SETRANGE("Lot No.", '');
        //     LotNo := '';
        // END;
        InvOverview.SETRANGE("Lot No.", LotNo);
        InvOverview.SETRANGE("Location Code", LocationCode);
        //temporalmente no filtraremos
        //InvOverview.SETRANGE("Bin Code", BinCode);
        IF NOT InvOverview.FINDFIRST THEN BEGIN

            InvOverview.RESET;
            IF NOT InvOverview.FINDLAST THEN BEGIN
                InvOverview."Entry No." := 0;
            END;

            InvOverview.INIT;
            InvOverview."Entry No." := InvOverview."Entry No." + 1;
            InvOverview."Item No." := ItemNo;
            InvOverview."Variant Code" := VariantCode;
            InvOverview."Location Code" := LocationCode;
            InvOverview."Bin Code" := BinCode;
            InvOverview."Lot No." := LotNo;
            //InvOverview."Lot No. Trading Unit" := LotNoTradingUnit;
            //InvOverview."Trading Unit No." := TradingUnitNo;
            InvOverview."Unit of Measure Code" := UOM;
            //InvOverview.Quantity := 0;
            InvOverview."No. pedido compra" := PurchaseOrder;
            InvOverview."Unit of Measure Code 2" := Item."Unit of Measure 2";
            InvOverview.INSERT;
        END;


        InvOverview."Item Category Code" := Item."Item Category Code";
        InvOverview."Unit of Measure Code 2" := Item."Unit of Measure 2";

        //Temporal para que actualice cuando entra por mov. almacén
        // if bincode <> '' then
        //     InvOverview."Bin Code" := BinCode;


        IF LotNo <> '' THEN BEGIN
            IF LotNoInfo.GET(ItemNo, VariantCode, LotNo) THEN BEGIN
                InvOverview."Warranty Date" := LotNoInfo."Warranty Date";
                InvOverview."Expiration Date" := LotNoInfo."Expiration Date";
                InvOverview."Entry Date" := LotNoInfo."Entry Date";
                // InvOverview."Fecha creacion lote" := LotNoInfo."Entry Date Const";
                // InvOverview."Retest Date" := LotNoInfo."Retest Date";
                InvOverview."Quarantine Date" := LotNoInfo."Quarantine Date";
                IF InvOverview."Quarantine Date" <> 0D THEN
                    InvOverview."Availability Date" := InvOverview."Quarantine Date" + 1;
                // InvOverview.Status := LotNoInfo.Status;
                // InvOverview."External Lot No." := LotNoInfo."External Lot No.";
            END;
        END;

        // InvOverview."Quantity (Base)" := InvOverview."Quantity (Base)" + DiffQty;
        // IF QtyPer <> 1 THEN
        //     InvOverview.Quantity := InvOverview."Quantity (Base)" / QtyPer
        // ELSE
        //     InvOverview.Quantity := InvOverview.Quantity + DiffQty;

        // IF InvOverview."Quantity (Base)" = 0 THEN
        //     InvOverview.DELETE
        // ELSE
        //     InvOverview.MODIFY;

        //ActualizarInfoAlmacenes();

        iF ItemUnitMeasure.GET(ItemNo, Item."Unit of Measure 2") THEN BEGIN
            InvOverview.CALCFIELDS(ItemQuantity);
            InvOverview."Qty Unit of Measure Code 2" := InvOverview.ItemQuantity / ItemUnitMeasure."Qty. per Unit of Measure";
        END;

        InvOverview.MODIFY;

        InvOverview.CALCFIELDS(ItemQuantity);
        IF InvOverview.ItemQuantity = 0 THEN
            InvOverview.DELETE;

    end;

    [EventSubscriber(ObjectType::Page, Page::"Purchase Order", 'OnBeforeActionEvent', 'Release', false, false)]
    local procedure Pg50_OnAfterRelease(var Rec: Record "Purchase Header")
    var
        PurchLines: Record "Purchase Line";
        ItemVendor: Record "Item Vendor Moehs";
        MOEHS_001: Label 'The Manufacturers Status is "In Approval" and has exceeded the Maximum quantity';
        MOEHS_002: Label 'Attention!!! Manufacturer in Homologation';
    begin
        PurchLines.RESET;
        PurchLines.SETRANGE("Document Type", Rec."Document Type");
        PurchLines.SETRANGE("Document No.", Rec."No.");

        if PurchLines.FindFirst() then begin
            repeat
                If (PurchLines.Type = PurchLines.Type::Item) and (PurchLines."Manufacturer Code" <> '') then begin
                    ItemVendor.SETRANGE("Vendor No.", PurchLines."Buy-from Vendor No.");
                    ItemVendor.SETRANGE("Item No.", PurchLines."No.");
                    ItemVendor.SETRANGE(Approved, TRUE);
                    ItemVendor.SETRANGE("Manufacturer Code", PurchLines."Manufacturer Code");
                    IF ItemVendor.FINDFIRST THEN BEGIN
                        IF (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::"En Homologación") THEN BEGIN
                            Message(MOEHS_002);
                            IF PurchLines.Quantity > ItemVendor."Max. Quantity" THEN
                                ERROR(MOEHS_001);
                        end;
                    end;

                end;
            until PurchLines.Next() = 0;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeReleasePurchaseDoc', '', false, false)]
    procedure Cdu415_OnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        UserSetup: Record "User Setup";
        PurchLine: Record "Purchase Line";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        ItemVendor: Record "Item Vendor Moehs";
        Text50000: Label 'Code manufacturer is required for product %1 in %2 %3, line %4';
        Text50001: Label 'Product %1 %2 is not approved by supplier %3 %4 and manufacturer %5';
    begin
        IF PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Quote THEN
            IF UserSetup.GET(USERID) AND UserSetup."Permite sin homologación" THEN
                EXIT;

        PurchLine.RESET;
        PurchLine.SETRANGE(PurchLine."Document Type", PurchaseHeader."Document Type");
        PurchLine.SETRANGE(PurchLine."Document No.", PurchaseHeader."No.");
        PurchLine.SETRANGE(PurchLine.Type, PurchLine.Type::Item);
        PurchLine.SETFILTER(PurchLine."No.", '<>%1', '');
        IF PurchLine.FINDSET THEN
            REPEAT
                Item.GET(PurchLine."No.");
                IF ItemCategory.GET(Item."Item Category Code") AND (ItemCategory."Requiere aprobacion homologac.") THEN BEGIN
                    IF PurchLine."Manufacturer Code" = '' THEN
                        ERROR(Text50000, PurchLine."No.", FORMAT(PurchLine."Document Type"), PurchLine."Document No.", PurchLine."Line No.");
                    IF NOT (ItemVendor.GET(PurchLine."Buy-from Vendor No.", PurchLine."No.", PurchLine."Variant Code", PurchLine."Manufacturer Code") AND
                            ItemVendor.Approved) THEN
                        ERROR(Text50001, PurchLine."No.", PurchLine.Description, PurchLine."Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor Name", PurchLine."Manufacturer Code");
                END;
            UNTIL PurchLine.NEXT = 0;

    end;

    [EventSubscriber(ObjectType::Codeunit, CODEUNIT::"Sales-Post (Yes/No)", 'OnBeforeConfirmSalesPost', '', false, false)]
    procedure Cdu81_OnBeforeConfirmSalesPost(var DefaultOption: Integer; var HideDialog: Boolean; var IsHandled: Boolean; var PostAndSend: Boolean; var SalesHeader: Record "Sales Header")
    var
        TrackingSpecification: Record 337;
        SalesLine: Record "Sales Line";
        LotInfo: Record "Lot No. Information";
        Text001: Label 'Sales order cannot be posted due to lot %1 on line %2 as its status is NOT AVAILABLE';
        Item: Record Item;
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then begin
            repeat
                Item.Reset();
                if Item.get(SalesLine."No.") then begin
                    if Item."Item Tracking Code" <> '' then begin
                        TrackingSpecification.Reset();
                        TrackingSpecification.SetRange("Item No.", SalesLine."No.");
                        TrackingSpecification.SetRange("Variant Code", SalesLine."Variant Code");
                        TrackingSpecification.SetRange("Source Ref. No.", SalesLine."Line No.");
                        TrackingSpecification.SetRange("Source ID", SalesLine."Document No.");
                        if TrackingSpecification.FindSet() then begin
                            repeat
                                LotInfo.Reset();
                                LotInfo.SetRange("Item No.", TrackingSpecification."Item No.");
                                LotInfo.SetRange("Variant Code", TrackingSpecification."Variant Code");
                                LotInfo.SetRange("Lot No.", TrackingSpecification."Lot No.");
                                if LotInfo.FindFirst() then begin
                                    if LotInfo.Status <> '2' then
                                        Error(Text001, LotInfo."Lot No.", SalesLine."Line No.");
                                end
                            until TrackingSpecification.Next() = 0;
                        end;
                    end;
                end;
            until SalesLine.Next() = 0;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    procedure Cdu90_OnBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        UserSetup: Record "User Setup";
        PurchLine: Record "Purchase Line";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        ItemVendor: Record "Item Vendor Moehs";
        Text50000: Label 'Code manufacturer is required for product %1 in %2 %3, line %4';
        Text50001: Label 'Product %1 %2 is not approved by supplier %3 %4 and manufacturer %5';
    begin
        IF PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Quote THEN
            IF UserSetup.GET(USERID) AND UserSetup."Permite sin homologación" THEN
                EXIT;

        PurchLine.RESET;
        PurchLine.SETRANGE(PurchLine."Document Type", PurchaseHeader."Document Type");
        PurchLine.SETRANGE(PurchLine."Document No.", PurchaseHeader."No.");
        PurchLine.SETRANGE(PurchLine.Type, PurchLine.Type::Item);
        PurchLine.SETFILTER(PurchLine."No.", '<>%1', '');
        IF PurchLine.FINDSET THEN
            REPEAT
                Item.GET(PurchLine."No.");
                IF ItemCategory.GET(Item."Item Category Code") AND (ItemCategory."Requiere aprobacion homologac.") THEN BEGIN
                    IF PurchLine."Manufacturer Code" = '' THEN
                        ERROR(Text50000, PurchLine."No.", FORMAT(PurchLine."Document Type"), PurchLine."Document No.", PurchLine."Line No.");
                    IF NOT (ItemVendor.GET(PurchLine."Buy-from Vendor No.", PurchLine."No.", PurchLine."Variant Code", PurchLine."Manufacturer Code") AND
                            ItemVendor.Approved) THEN
                        ERROR(Text50001, PurchLine."No.", PurchLine.Description, PurchLine."Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor Name", PurchLine."Manufacturer Code");
                END;
            UNTIL PurchLine.NEXT = 0;

    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnAfterPurchInvLineInsert', '', FALSE, FALSE)]
    procedure cdu90OnAfterPurchInvLineInsert(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchHeader: Record "Purchase Header"; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header")
    var
        WasteLine: record "Waste Shipment Line New";
        WasteHeader: record "Waste Shipment Header";
        blnTodoFacturado: Boolean;
    begin
        if WasteLine.GET(PurchLine."Waste Doc. No.", PurchLine."Waste Doc. Line No.") THEN BEGIN
            WasteLine.Invoiced := true;
            WasteLine."Invoice No." := PurchInvLine."Document No.";
            WasteLine.Modify;

            //si todas las lineas están marcadas, marcar también la cabecera

            blnTodoFacturado := true;
            WasteLine.RESET;
            WasteLine.SETRANGE("Document No.", PurchLine."Waste Doc. No.");
            IF WasteLine.FINDFIRST THEN BEGIN
                REPEAT
                    if wasteLine.Invoiced = false then
                        blnTodoFacturado := false;
                UNTIL wasteLine.next = 0;
            END;

            if blnTodoFacturado then begin
                WasteHeadER.GET(PurchLine."Waste Doc. No.");
                WasteHeader.Invoiced := true;
                WasteHeader.modify;

            end;

        END;


    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnAfterPostPurchaseDoc', '', FALSE, FALSE)]
    procedure cdu90OnAfterPostPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20]; CommitIsSupressed: Boolean)
    var
        Text100: Label 'Delivery note number %1 has been generated';
        Text101: Label 'Invoice number %1 has been generated';
        Text102: Label 'Credit memo number %1 has been generated';
        CargosProd: record "Cargos producto";
        recPurchInvLine: record "Purch. Inv. Line";
        recPurchReceipt: record "Purch. Rcpt. Header";


    begin
        // - JOL 27/01/11
        IF PurchaseHeader.Receive AND (NOT PurchaseHeader.Invoice) THEN begin
            MESSAGE(Text100, PurchRcpHdrNo);

            CargosProd.reset;
            cargosprod.setrange("Nº pedido", PurchaseHeader."No.");
            if cargosprod.findset then begin
                repeat
                    cargosprod."Nº albarán" := PurchRcpHdrNo;
                    cargosprod.Modify();
                until cargosprod.next = 0;
            end
        end;
        IF PurchaseHeader.Invoice THEN
            CASE PurchaseHeader."Document Type" OF
                PurchaseHeader."Document Type"::Invoice:
                    begin
                        MESSAGE(Text101, PurchInvHdrNo);
                        recPurchInvLine.reset;
                        recPurchInvLine.setrange("Document No.", PurchInvHdrNo);
                        recPurchInvLine.setrange("Type", recPurchInvLine.Type::Item);
                        if recPurchInvLine.findlast then begin
                            if recPurchInvLine."Order No." <> '' then begin
                                CargosProd.reset;
                                cargosprod.setrange("Nº pedido", recPurchInvLine."Order No.");
                                if cargosprod.findset then begin
                                    repeat
                                        cargosprod."Nº factura" := PurchInvHdrNo;
                                        cargosprod.Modify();
                                    until cargosprod.next = 0;
                                end;
                            end;
                        end;



                    end;
                PurchaseHeader."Document Type"::"Credit Memo":
                    MESSAGE(Text102, PurchCrMemoHdrNo);
                PurchaseHeader."Document Type"::Order:
                    begin
                        CargosProd.reset;
                        cargosprod.setrange("Nº pedido", PurchaseHeader."No.");
                        if cargosprod.findset then begin
                            repeat
                                cargosprod."Nº factura" := PurchInvHdrNo;
                                cargosprod.Modify();
                            until cargosprod.next = 0;
                        end;

                    end;
            END;
        // + JOL
    end;

    //OnBeforePostItemJnlLine --> mirar que sea de tipo salida
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforePostOutput', '', false, false)]
    local procedure cdu22_OnBeforePostOutput(var ItemJnlLine: Record "Item Journal Line")
    var
        aux: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        InfoLote: Record "Lot No. Information";
        lc_Raiz: Decimal;
        lc_RaizInteger: Integer;
        ProdOrder: Record 5405;
        ProdOrderLine: record 5406;

        lc_Item: Record Item;
        Impresionetiquetas: Record "Impresion etiquetas";
    begin
        //Traspaso procedimiento FabricanteHomologacion Navision
        //VCC. 02.11.22 lo quitamos porque la homologación de salida ahora no fucniona así.
        // if ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Output then begin
        //     ItemLedgerEntry.Reset();
        //     ItemLedgerEntry.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
        //     ItemLedgerEntry.SetRange("Order Type", ItemLedgerEntry."Order Type"::Production);
        //     ItemLedgerEntry.SetRange("Order No.", ItemJnlLine."Order No.");
        //     ItemLedgerEntry.SetRange("Order Line No.", ItemJnlLine."Order Line No.");
        //     ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Consumption);

        //     if ItemLedgerEntry.FindSet() then begin
        //         repeat begin
        //             if ItemLedgerEntry."Lot No." <> '' then begin
        //                 InfoLote.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.");
        //                 ItemJnlLine."Producto en homologación" := InfoLote."En Homologación";
        //                 if InfoLote.Get(ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ItemJnlLine."Lot No.") then begin
        //                     InfoLote."En Homologación" := ItemJnlLine."Producto en homologación";
        //                     InfoLote."Nº Envases almacén" := ItemJnlLine."No. of Units";

        //                     if ItemJnlLine."No. of Units" >= 0 then begin
        //                         lc_Raiz := ROUND(POWER(ItemJnlLine."No. of Units", 1 / 2)) + 1;
        //                         lc_RaizInteger := Round(lc_Raiz, 1, '>');
        //                         InfoLote."Nº Envases muestra" := -lc_RaizInteger;
        //                     end
        //                     else begin
        //                         lc_Raiz := ROUND(POWER(ABS(ItemJnlLine."No. of Units"), 1 / 2)) + 1;
        //                         lc_RaizInteger := ROUND(lc_Raiz, 1, '>');
        //                         InfoLote."Nº Envases muestra" := -lc_RaizInteger;
        //                     end;
        //                     InfoLote.Modify();
        //                 end;
        //             end
        //         end;

        //         until (ItemLedgerEntry.Next() = 0) or (ItemJnlLine."Producto en homologación" = true);
        //     end;
        // end;





        if ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Output then begin
            if ProdOrder.Get(ProdOrder.Status::Released, ItemJnlLine."Order No.") then
                ItemJnlLine."Producto en homologación" := ProdOrder."Homologación";
            if ProdOrderLine.get(ProdOrder.Status::Released, ItemJnlLine."Order No.", ItemJnlLine."Order Line No.") then begin
                itemJnlLine."Gross Weight Container" := ProdOrderLine."Gross Weight Container";
                itemJnlLine."Gross Weight Rest" := ProdOrderLine."Gross Weight Rest";
                itemJnlLine."Net Weight Rest" := ProdOrderLine."Net Weight Rest";
            end
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnApplyItemLedgEntryOnBeforeInsertApplEntry', '', false, false)]
    local procedure cdu22_OnApplyItemLedgEntryOnBeforeInsertApplEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; var OldItemLedgEntry: Record "Item Ledger Entry"; var GlobalItemLedgEntry: Record "Item Ledger Entry"; var AppliedQty: Decimal)
    begin
        ItemLedgerEntry."Quarantine Date" := OldItemLedgEntry."Quarantine Date";
        ItemLedgerEntry."Retest Date" := OldItemLedgEntry."Retest Date";
        ItemLedgerEntry.Status := OldItemLedgEntry.Status;
        ItemLedgerEntry."Entry Date" := OldItemLedgEntry."Entry Date";
        ItemLedgerEntry."External Lot No." := OldItemLedgEntry."External Lot No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnInsertTransferEntryOnTransferValues', '', false, false)]
    local procedure cdu22_OnInsertTransferEntryOnTransferValues(var NewItemLedgerEntry: Record "Item Ledger Entry"; OldItemLedgerEntry: Record "Item Ledger Entry"; ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; var TempItemEntryRelation: Record "Item Entry Relation")
    begin
        NewItemLedgerEntry.Status := ItemJournalLine."Status";
        NewItemLedgerEntry."External Lot No." := ItemJournalLine."External Lot No.";
        NewItemLedgerEntry."Quarantine Date" := ItemJournalLine."Quarantine Date";
        NewItemLedgerEntry."Retest Date" := ItemJournalLine."Retest Date";
        NewItemLedgerEntry."Entry Date" := ItemJournalLine."Entry Date";
        NewItemLedgerEntry."Warranty Date" := ItemJournalLine."Warranty Date";
        NewItemLedgerEntry."Expiration Date" := ItemJournalLine."New Item Expiration Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
    local procedure cdu22_OnAfterInitItemLedgEntry(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer)
    begin
        NewItemLedgEntry."Warranty Date" := ItemJournalLine."Warranty Date";
        NewItemLedgEntry."Expiration Date" := ItemJournalLine."Item Expiration Date";
        NewItemLedgEntry."No. of Units" := ItemJournalLine."No. of Units";
        NewItemLedgEntry."External Lot No." := ItemJournalLine."External Lot No.";
        NewItemLedgEntry.VALIDATE("Quarantine Date", ItemJournalLine."Quarantine Date");
        NewItemLedgEntry."Retest Date" := ItemJournalLine."Retest Date";
        NewItemLedgEntry."Entry Date" := ItemJournalLine."Entry Date";
        NewItemLedgEntry.Status := ItemJournalLine.Status;
        NewItemLedgEntry."Net Weight Container" := ItemJournalLine."Net Weight Container";
        NewItemLedgEntry."Gross Weight Container" := ItemJournalLine."Gross Weight Container";
        NewItemLedgEntry."Net Weight Rest" := ItemJournalLine."Net Weight Rest";
        NewItemLedgEntry."Gross Weight Rest" := ItemJournalLine."Gross Weight Rest";
        NewItemLedgEntry."LIMS Labels Number" := ItemJournalLine."LIMS Labels Number";
    end;


    [EventSubscriber(ObjectType::Table, 83, 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]
    procedure T83_OnAfterCopyItemJnlLineFromPurchLine(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    var
        lc_TarifaProd: record "Item Vendor Moehs";
        PurchaseHeader: record "Purchase Header";
    BEGIN

        ItemJnlLine."Manufacturer Code" := PurchLine."Manufacturer Code";
        IF ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Purchase THEN BEGIN
            // IF lc_TarifaProd.GET(PurchLine."Buy-from Vendor No.", PurchLine."No.", PurchLine."Variant Code", PurchLine."Manufacturer Code") THEN
            //     IF lc_TarifaProd."Manufacturer Status" = lc_TarifaProd."Manufacturer Status"::"En Homologación" THEN
            //         ItemJnlLine."Producto en homologación" := TRUE;
            PurchaseHeader.GET(PurchLine."Document Type", PurchLine."Document No.");
            if PurchaseHeader."Pedido en homologación" then
                ItemJnlLine."Producto en homologación" := TRUE;
        END;

    END;

    [EventSubscriber(ObjectType::Table, 336, 'OnAfterValidateEvent', 'Quantity (Base)', false, false)]
    LOCAL PROCEDURE Table336_OnAfterValidateEvent_Quantity(VAR Rec: Record 336; VAR xRec: Record 336; CurrFieldNo: Integer);
    VAR
        Variante: Record "Item Variant";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    BEGIN


        if Rec."Variant Code" <> '' then begin
            if Variante.get(Rec."Item No.", Rec."Variant Code") then begin
                if Variante."Cdad. por envase" <> 0 then
                    Rec."No. of Units" := Round(Rec."Qty. to Handle" / Variante."Cdad. por envase", 1, '>');
            end;
        end;
        if Rec."No. of Units" = 0 then
            Rec."No. of Units" := 1;

        Rec."LIMS Labels Number" := Rec."No. of Units";
        if Rec."LIMS Labels Number" = 0 then
            Rec."LIMS Labels Number" := 1;

        //NUEVA IMPLEMENTACIÓN
        WarehouseReceiptLine.SetRange("Source No.", Rec."Source ID");
        if WarehouseReceiptLine.FindLast() then begin
            if WarehouseReceiptLine."No. de Unidades" = 0 then
                Rec."No. of Units" := 1
            else
                Rec."No. of Units" := WarehouseReceiptLine."No. de Unidades";
            if WarehouseReceiptLine."No. Etiquetas LIMS" = 0 then
                Rec."LIMS Labels Number" := 1
            else
                Rec."LIMS Labels Number" := WarehouseReceiptLine."No. Etiquetas LIMS";
        end;
    END;

    [EventSubscriber(ObjectType::Table, 336, 'OnAfterValidateEvent', 'No. of Units', false, false)]
    LOCAL PROCEDURE Table336_OnAfterValidateEvent_NoUnits(VAR Rec: Record 336; VAR xRec: Record 336; CurrFieldNo: Integer);
    BEGIN
        Rec."LIMS Labels Number" := Rec."No. of Units";
    END;


    //TRASPASO CODEUNIT 50000 T39_ONVALLIDATEMANUFACTURERCODE
    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Manufacturer Code', FALSE, FALSE)]
    procedure T39_OnValidateManufacturerCode(VAR Rec: Record "Purchase Line"; VAR xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        ItemVendor: Record "Item Vendor Moehs";
        MOEHS_Text_001: Label 'Manufacturer Status is Rejected or Blocked';
    begin
        IF (Rec.Type = Rec.Type::Item) AND (Rec."No." <> '') THEN BEGIN
            Item.GET(Rec."No.");
            IF Item."Use Only Approved Manufact" THEN BEGIN
                ItemVendor.SETRANGE("Vendor No.", Rec."Buy-from Vendor No.");
                ItemVendor.SETRANGE("Item No.", Rec."No.");
                ItemVendor.SETRANGE("Manufacturer Code", Rec."Manufacturer Code");
                //+215
                ItemVendor.SETRANGE("Variant Code", Rec."Variant Code");
                //+215 
                IF ItemVendor.FINDFIRST THEN BEGIN
                    ItemVendor.TESTFIELD(Approved, TRUE);
                    ItemVendor.TESTFIELD(ItemVendor."Manufacturer Status");
                    IF (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::Bloqueado) OR
                        (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::Rechazado) THEN
                        ERROR(MOEHS_Text_001);
                    IF (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::"Muestras I+D") THEN
                        MESSAGE('%1', FORMAT(ItemVendor."Manufacturer Status"));
                END;
            END;
        END;
    end;

    [EventSubscriber(ObjectType::Codeunit, 99000830, 'OnCreateReservEntryExtraFields', '', false, false)]
    local procedure cdu99000830_OnCreateReservEntryExtraFields(var InsertReservEntry: Record "Reservation Entry"; OldTrackingSpecification: Record "Tracking Specification"; NewTrackingSpecification: Record "Tracking Specification")
    begin
        InsertReservEntry."No. of Units" := NewTrackingSpecification."No. of Units";
        InsertReservEntry.NLotesFabricante := NewTrackingSpecification.NLotesFabricante;
        InsertReservEntry."External Lot No." := NewTrackingSpecification."External Lot No.";
        InsertReservEntry."Quarantine Date" := NewTrackingSpecification."Quarantine Date";
        InsertReservEntry."Retest Date" := NewTrackingSpecification."Retest Date";
        InsertReservEntry.Status := NewTrackingSpecification.Status;
        InsertReservEntry."Entry Date" := NewTrackingSpecification."Entry Date";
        InsertReservEntry."Warranty Date" := NewTrackingSpecification."Warranty Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, 22, 'OnBeforeInsertSetupTempSplitItemJnlLine', '', false, false)]
    local procedure cdu22_OnBeforeInsertSetupTempSplitItemJnlLine(var TempTrackingSpecification: Record "Tracking Specification" temporary; var TempItemJournalLine: Record "Item Journal Line" temporary; var PostItemJnlLine: Boolean; var ItemJournalLine2: Record "Item Journal Line"; SignFactor: Integer; FloatingFactor: Decimal)
    begin

        //VCC28.03.23 LO QUITAMOS PARA QUE SE TRASPASE LA INFO QUE PONEN MANUALMANTE EN LA LÍNEA DEL DIARIO
        //TempItemJournalLine."No. of Units" := TempTrackingSpecification."No. of Units";
        TempItemJournalLine."External Lot No." := TempTrackingSpecification."External Lot No.";
        TempItemJournalLine."Retest Date" := TempTrackingSpecification."Retest Date";
        TempItemJournalLine.Status := TempTrackingSpecification.Status;
        TempItemJournalLine."Entry Date" := TempTrackingSpecification."Entry Date";

    end;

    [EventSubscriber(ObjectType::Table, 336, 'OnAfterInitFromProdOrderLine', '', false, false)]
    local procedure t336_OnAfterInitFromProdOrderLine(var TrackingSpecification: Record "Tracking Specification"; ProdOrderLine: Record "Prod. Order Line")
    begin
        TrackingSpecification."Net Weight Container" := ProdOrderLine."Net Weight Container";
        TrackingSpecification."Net Weight Rest" := ProdOrderLine."Net Weight Rest";
        TrackingSpecification."Gross Weight Container" := ProdOrderLine."Gross Weight Container";
        TrackingSpecification."Gross Weight Rest" := ProdOrderLine."Gross Weight Rest";


    end;

    [EventSubscriber(ObjectType::Table, 336, 'OnAfterInitFromItemJnlLine', '', false, false)]
    local procedure t336_OnAfterInitFromItemJnlLine(var TrackingSpecification: Record "Tracking Specification"; ItemJournalLine: Record "Item Journal Line")
    begin
        TrackingSpecification."Net Weight Container" := ItemJournalLine."Net Weight Container";
        TrackingSpecification."Net Weight Rest" := ItemJournalLine."Net Weight Rest";
        TrackingSpecification."Gross Weight Container" := ItemJournalLine."Gross Weight Container";
        TrackingSpecification."Gross Weight Rest" := ItemJournalLine."Gross Weight Rest";
        TrackingSpecification."No. of Units" := ItemJournalLine."No. of Units";
    end;

    [EventSubscriber(ObjectType::Table, 5406, 'OnAfterValidateEvent', 'Variant Code', FALSE, FALSE)]
    LOCAL PROCEDURE Table5406_OnAfterValidate_VariantCode(VAR Rec: Record 5406; VAR xRec: Record 5406; CurrFieldNo: Integer);
    var
        intEnvases: integer;
        ItemVariant: record "Item Variant";
        decResto: decimal;
        Tiposdeenvase: record "Tipos de envase";
    begin

        if ItemVariant.GET(Rec."Item No.", Rec."Variant Code") then begin
            intEnvases := 0;
            IF ItemVariant."Cdad. por envase" <> 0 THEN
                intEnvases := Rec.Quantity DIV ItemVariant."Cdad. por envase";
        end;
        IF intEnvases = 0 THEN
            intEnvases := 1;

        if Rec."Variant Code" <> '' then begin

            Rec.VALIDATE("Net Weight Container", ItemVariant."Cdad. por envase" * intEnvases);

            IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= Rec.Quantity) THEN BEGIN
                decResto := Rec.Quantity MOD ItemVariant."Cdad. por envase";
                Rec.VALIDATE("Net Weight Rest", decResto);
            END ELSE
                Rec.VALIDATE("Net Weight Rest", 0);

            //peso bruto envase
            IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN BEGIN
                Rec.VALIDATE("Gross Weight Container", Rec."Net Weight Container" + (Tiposdeenvase."Tara (Kg)" * intEnvases));
                IF Rec."Net Weight Rest" <> 0 THEN
                    Rec.VALIDATE("Gross Weight Rest", Rec."Net Weight Rest" + Tiposdeenvase."Tara (Kg)")
                ELSE
                    Rec.VALIDATE("Gross Weight Rest", 0);
            END ELSE BEGIN
                Rec.VALIDATE("Gross Weight Container", Rec."Net Weight Container");
                Rec.VALIDATE("Gross Weight Rest", Rec."Net Weight Rest");
            END;
        end;

    end;

    [EventSubscriber(ObjectType::Table, 5406, 'OnAfterValidateEvent', 'Quantity', FALSE, FALSE)]
    LOCAL PROCEDURE Table5406_OnAfterValidate_Quantity(VAR Rec: Record 5406; VAR xRec: Record 5406; CurrFieldNo: Integer);
    var
        intEnvases: integer;
        ItemVariant: record "Item Variant";
        decResto: decimal;
        Tiposdeenvase: record "Tipos de envase";
        Text001: Label 'The weight values have been changed to 0 due to the change in quantity.';
    begin

        Rec.VALIDATE("Net Weight Container", 0);
        Rec.VALIDATE("Gross Weight Container", 0);
        IF Rec."Variant Code" <> '' THEN BEGIN
            IF ItemVariant.GET(Rec."Item No.", Rec."Variant Code") THEN BEGIN
                intEnvases := 0;
                IF ItemVariant."Cdad. por envase" <> 0 THEN
                    intEnvases := Rec.Quantity DIV ItemVariant."Cdad. por envase";
                IF intEnvases = 0 THEN
                    intEnvases := 1;

                Rec.VALIDATE("Net Weight Container", ItemVariant."Cdad. por envase");

                IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                    Rec.VALIDATE("Gross Weight Container", Rec."Net Weight Container" + Tiposdeenvase."Tara (Kg)");

            END;
        END;

        IF Rec."Net Weight Container" <> 0 THEN
            Rec."Nº Etiquetas LIMS" := ROUND(Rec.Quantity / Rec."Net Weight Container", 1, '>')
        ELSE
            Rec."Nº Etiquetas LIMS" := 1;

        IF Rec."Nº Etiquetas LIMS" = 0 THEN
            Rec."Nº Etiquetas LIMS" := 1;



        Rec.VALIDATE("Net Weight Rest", 0);
        Rec.VALIDATE("Gross Weight Rest", 0);
        IF Rec."Variant Code" <> '' THEN BEGIN
            IF ItemVariant.GET(Rec."Item No.", Rec."Variant Code") THEN BEGIN
                IF (ItemVariant."Cdad. por envase" <> 0) AND (ItemVariant."Cdad. por envase" <= Rec.Quantity) THEN BEGIN
                    Rec.VALIDATE("Net Weight Rest", Rec.Quantity MOD ItemVariant."Cdad. por envase");
                    IF Rec."Net Weight Rest" <> 0 THEN BEGIN
                        IF Tiposdeenvase.GET(Tiposdeenvase.Clase::Package, ItemVariant."Cod. Envase Pack") THEN
                            Rec.VALIDATE("Gross Weight Rest", Rec."Net Weight Rest" + Tiposdeenvase."Tara (Kg)")
                        ELSE
                            Rec.VALIDATE("Gross Weight Rest", Rec."Net Weight Rest");
                    END;
                END;
            END;
        END;

    end;

    [EventSubscriber(ObjectType::Report, 4810, 'OnBeforeInsertItemLedgerLine', '', false, false)]
    local procedure r4810_OnBeforeInsertItemLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        SalesShipmentHeader: record "Sales Shipment Header";
        PurchRcptHeader: record "Purch. Rcpt. Header";
        recSalesShipmentHeader: record "Sales Shipment Header";
        recSalesInvoiceHeader: record "Sales Invoice Header";
        recReturnReceiptHeader: record "Return Receipt Header";
        recSalesCrMemoHeader: record "Sales Cr.Memo Header";
        Item: record Item;
        TransMet: record "Transport Method";
        Uno: Text[2];
        Int1: Integer;
    begin
        IF IntrastatReportLine."Transaction Type" = '' THEN
            IntrastatReportLine."Transaction Type" := '11';

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF SalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := SalesShipmentHeader."Shipment Method Code";
        END;
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" THEN BEGIN
            IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := PurchRcptHeader."Shipment Method Code";
        END;
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN
            IntrastatReportLine.Type := IntrastatReportLine.Type::Shipment;

        //Obtener CIF
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF recSalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesInvoiceHeader.RESET;
                recSalesInvoiceHeader.SETCURRENTKEY("Order No.");
                recSalesInvoiceHeader.SETRANGE("Order No.", recSalesShipmentHeader."Order No.");
                IF recSalesInvoiceHeader.FINDFIRST THEN BEGIN

                    IF recSalesInvoiceHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesInvoiceHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."Bill-to Country/Region Code" + recSalesInvoiceHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recSalesShipmentHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."Bill-to Country/Region Code" + recSalesShipmentHeader."VAT Registration No.";
                end;
            END;
        END;


        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN BEGIN
            IF recReturnReceiptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesCrMemoHeader.RESET;
                recSalesCrMemoHeader.SETCURRENTKEY("Return Order No.");
                recSalesCrMemoHeader.SETRANGE("Return Order No.", recReturnReceiptHeader."Return Order No.");
                IF recSalesCrMemoHeader.FINDFIRST THEN BEGIN
                    IF recSalesCrMemoHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesCrMemoHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."Bill-to Country/Region Code" + recSalesCrMemoHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recReturnReceiptHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."Bill-to Country/Region Code" + recReturnReceiptHeader."VAT Registration No.";
                end;
            END;
        END;


        //Obtener pais de origen
        Item.GET(IntrastatReportLine."Item No.");
        IntrastatReportLine."Country/Region of Origin Code" := Item."Country/Region of Origin Code";

        // if TransMet.GET(IntrastatJnlLine."Transport Method") then
        //     IntrastatJnlLine."Transport Method" := TransMet."Intrastat Code";



    end;

    [EventSubscriber(ObjectType::Report, 4810, 'OnBeforeInsertValueEntryLine', '', false, false)]
    local procedure r4810_OnBeforeInsertValueEntryLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        SalesShipmentHeader: record "Sales Shipment Header";
        PurchRcptHeader: record "Purch. Rcpt. Header";
        recSalesShipmentHeader: record "Sales Shipment Header";
        recSalesInvoiceHeader: record "Sales Invoice Header";
        recReturnReceiptHeader: record "Return Receipt Header";
        recSalesCrMemoHeader: record "Sales Cr.Memo Header";
        Item: record Item;
        TransMet: record "Transport Method";
        Uno: Text[2];
        Int1: Integer;
    begin

        IF IntrastatReportLine."Transaction Type" = '' then
            IntrastatReportLine."Transaction Type" := '11';

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF SalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := SalesShipmentHeader."Shipment Method Code";
        END;

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" THEN BEGIN
            IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := PurchRcptHeader."Shipment Method Code";
        END;

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN
            IntrastatReportLine.Type := IntrastatReportLine.Type::Shipment;

        //Obtener CIF
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF recSalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesInvoiceHeader.RESET;
                recSalesInvoiceHeader.SETCURRENTKEY("Order No.");
                recSalesInvoiceHeader.SETRANGE("Order No.", recSalesShipmentHeader."Order No.");
                IF recSalesInvoiceHeader.FINDFIRST THEN BEGIN

                    IF recSalesInvoiceHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesInvoiceHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."Bill-to Country/Region Code" + recSalesInvoiceHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recSalesShipmentHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."Bill-to Country/Region Code" + recSalesShipmentHeader."VAT Registration No.";
                end;
            END;
        END;


        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN BEGIN
            IF recReturnReceiptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesCrMemoHeader.RESET;
                recSalesCrMemoHeader.SETCURRENTKEY("Return Order No.");
                recSalesCrMemoHeader.SETRANGE("Return Order No.", recReturnReceiptHeader."Return Order No.");
                IF recSalesCrMemoHeader.FINDFIRST THEN BEGIN
                    IF recSalesCrMemoHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesCrMemoHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."Bill-to Country/Region Code" + recSalesCrMemoHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recReturnReceiptHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."Bill-to Country/Region Code" + recReturnReceiptHeader."VAT Registration No.";
                end;
            END;
        END;

        // if TransMet.GET(IntrastatJnlLine."Transport Method") then
        //     IntrastatJnlLine."Transport Method" := TransMet."Intrastat Code";

        //Obtener pais de origen
        Item.GET(IntrastatReportLine."Item No.");
        IntrastatReportLine."Country/Region of Origin Code" := Item."Country/Region of Origin Code";


    end;

    [EventSubscriber(ObjectType::Report, 50086, 'OnBeforeInsertItemLedgerLine', '', false, false)]
    local procedure r50086_OnBeforeInsertItemLedgerLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        SalesShipmentHeader: record "Sales Shipment Header";
        PurchRcptHeader: record "Purch. Rcpt. Header";
        recSalesShipmentHeader: record "Sales Shipment Header";
        recSalesInvoiceHeader: record "Sales Invoice Header";
        recReturnReceiptHeader: record "Return Receipt Header";
        recSalesCrMemoHeader: record "Sales Cr.Memo Header";
        Item: record Item;
        TransMet: record "Transport Method";
        Uno: Text[2];
        Int1: Integer;
    begin
        IF IntrastatReportLine."Transaction Type" = '' THEN
            IntrastatReportLine."Transaction Type" := '11';

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF SalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := SalesShipmentHeader."Shipment Method Code";
        END;
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" THEN BEGIN
            IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := PurchRcptHeader."Shipment Method Code";
        END;
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN
            IntrastatReportLine.Type := IntrastatReportLine.Type::Shipment;

        //Obtener CIF
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF recSalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesInvoiceHeader.RESET;
                recSalesInvoiceHeader.SETCURRENTKEY("Order No.");
                recSalesInvoiceHeader.SETRANGE("Order No.", recSalesShipmentHeader."Order No.");
                IF recSalesInvoiceHeader.FINDFIRST THEN BEGIN

                    IF recSalesInvoiceHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesInvoiceHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."Bill-to Country/Region Code" + recSalesInvoiceHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recSalesShipmentHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."Bill-to Country/Region Code" + recSalesShipmentHeader."VAT Registration No.";
                end;
            END;
        END;


        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN BEGIN
            IF recReturnReceiptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesCrMemoHeader.RESET;
                recSalesCrMemoHeader.SETCURRENTKEY("Return Order No.");
                recSalesCrMemoHeader.SETRANGE("Return Order No.", recReturnReceiptHeader."Return Order No.");
                IF recSalesCrMemoHeader.FINDFIRST THEN BEGIN
                    IF recSalesCrMemoHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesCrMemoHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."Bill-to Country/Region Code" + recSalesCrMemoHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recReturnReceiptHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."Bill-to Country/Region Code" + recReturnReceiptHeader."VAT Registration No.";
                end;
            END;
        END;


        //Obtener pais de origen
        Item.GET(IntrastatReportLine."Item No.");
        IntrastatReportLine."Country/Region of Origin Code" := Item."Country/Region of Origin Code";

        // if TransMet.GET(IntrastatJnlLine."Transport Method") then
        //     IntrastatJnlLine."Transport Method" := TransMet."Intrastat Code";



    end;

    [EventSubscriber(ObjectType::Report, 50086, 'OnBeforeInsertValueEntryLine', '', false, false)]
    local procedure r50086_OnBeforeInsertValueEntryLine(var IntrastatReportLine: Record "Intrastat Report Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        SalesShipmentHeader: record "Sales Shipment Header";
        PurchRcptHeader: record "Purch. Rcpt. Header";
        recSalesShipmentHeader: record "Sales Shipment Header";
        recSalesInvoiceHeader: record "Sales Invoice Header";
        recReturnReceiptHeader: record "Return Receipt Header";
        recSalesCrMemoHeader: record "Sales Cr.Memo Header";
        Item: record Item;
        TransMet: record "Transport Method";
        Uno: Text[2];
        Int1: Integer;
    begin

        IF IntrastatReportLine."Transaction Type" = '' then
            IntrastatReportLine."Transaction Type" := '11';

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF SalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := SalesShipmentHeader."Shipment Method Code";
        END;

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" THEN BEGIN
            IF PurchRcptHeader.GET(ItemLedgerEntry."Document No.") THEN
                IntrastatReportLine."Shpt. Method Code" := PurchRcptHeader."Shipment Method Code";
        END;

        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN
            IntrastatReportLine.Type := IntrastatReportLine.Type::Shipment;

        //Obtener CIF
        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
            IF recSalesShipmentHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesInvoiceHeader.RESET;
                recSalesInvoiceHeader.SETCURRENTKEY("Order No.");
                recSalesInvoiceHeader.SETRANGE("Order No.", recSalesShipmentHeader."Order No.");
                IF recSalesInvoiceHeader.FINDFIRST THEN BEGIN

                    IF recSalesInvoiceHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesInvoiceHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesInvoiceHeader."Bill-to Country/Region Code" + recSalesInvoiceHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recSalesShipmentHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recSalesShipmentHeader."Bill-to Country/Region Code" + recSalesShipmentHeader."VAT Registration No.";
                end;
            END;
        END;


        IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Return Receipt" THEN BEGIN
            IF recReturnReceiptHeader.GET(ItemLedgerEntry."Document No.") THEN BEGIN
                recSalesCrMemoHeader.RESET;
                recSalesCrMemoHeader.SETCURRENTKEY("Return Order No.");
                recSalesCrMemoHeader.SETRANGE("Return Order No.", recReturnReceiptHeader."Return Order No.");
                IF recSalesCrMemoHeader.FINDFIRST THEN BEGIN
                    IF recSalesCrMemoHeader."EU 3-Party Trade" THEN
                        IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                    ELSE begin
                        Uno := CopyStr(recSalesCrMemoHeader."VAT Registration No.", 1, 2);
                        if not Evaluate(Int1, Uno) then
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."VAT Registration No."
                        else
                            IntrastatReportLine."Partner VAT ID" := recSalesCrMemoHeader."Bill-to Country/Region Code" + recSalesCrMemoHeader."VAT Registration No.";
                    end;
                END
                else begin
                    Uno := CopyStr(recReturnReceiptHeader."VAT Registration No.", 1, 2);
                    if not Evaluate(Int1, Uno) then
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."VAT Registration No."
                    else
                        IntrastatReportLine."Partner VAT ID" := recReturnReceiptHeader."Bill-to Country/Region Code" + recReturnReceiptHeader."VAT Registration No.";
                end;
            END;
        END;

        // if TransMet.GET(IntrastatJnlLine."Transport Method") then
        //     IntrastatJnlLine."Transport Method" := TransMet."Intrastat Code";

        //Obtener pais de origen
        Item.GET(IntrastatReportLine."Item No.");
        IntrastatReportLine."Country/Region of Origin Code" := Item."Country/Region of Origin Code";


    end;

    [EventSubscriber(ObjectType::Report, 99001025, 'OnBeforeCalcProdOrder', '', false, false)]
    local procedure r99001025_OnBeforeCalcProdOrder(var ProductionOrder: Record "Production Order"; Direction: Option Forward,Backward)
    var
        Item: record "Item";
        ProdStrctHdr: record "Production Structure Header M";
    begin
        if ProductionOrder."Production Structure No." <> '' then
            ProdStrctHdr.GET(ProductionOrder."Production Structure No.");
        Item.GET(ProductionOrder."Source No.");
        Item."Routing No." := ProdStrctHdr."Routing No.";
        Item."Production BOM No." := ProdStrctHdr."Production BOM No.";
        Item.MODIFY;
    end;

    [EventSubscriber(ObjectType::Report, 99001025, 'OnAfterRefreshProdOrder', '', false, false)]
    local procedure r99001025_OnAfterRefreshProdOrder(var ProductionOrder: Record "Production Order"; ErrorOccured: Boolean)
    var
        Item: record "Item";
    begin

        Item.GET(ProductionOrder."Source No.");
        Item."Routing No." := '';
        Item."Production BOM No." := '';
        Item.MODIFY;
    end;


    [EventSubscriber(ObjectType::Report, 99001025, 'OnAfterGetRoutingNo', '', false, false)]
    local procedure r99001025_OnAfterGetRoutingNo(var ProductionOrder: Record "Production Order"; var RoutingNo: Code[20])
    var
        ProductionStructure: record "Production Structure Header M";
    begin
        IF ProductionOrder."Production Structure No." <> '' then begin
            ProductionStructure.GET(ProductionOrder."Production Structure No.");
            RoutingNo := ProductionStructure."Routing No.";
        end
    end;

    //CAL0009
    [EventSubscriber(ObjectType::Codeunit, 5510, 'OnBeforeInsertOutputJnlLine', '', false, false)]
    local procedure cdu5510_OnBeforeInsertOutputJnlLine(var ItemJournalLine: Record "Item Journal Line"; ProdOrderRtngLine: Record "Prod. Order Routing Line"; ProdOrderLine: Record "Prod. Order Line")
    begin
        if ProdOrderLine."Cantidad aprobada" <> 0 then
            ItemJournalLine.VALIDATE("Output Quantity", ProdOrderLine."Cantidad aprobada");
        // ProdOrderLine."Cantidad aprobada" := 0;
        // ProdOrderLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnAfterReturnShptLineInsert', '', false, false)]
    local procedure cdu90_OnAfterReturnShptLineInsert(var ReturnShptLine: Record "Return Shipment Line"; ReturnShptHeader: Record "Return Shipment Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; xPurchLine: Record "Purchase Line");
    var

        PurchaseHeader: Record 38;
        LinPedidoCompra: Record 39;
        LinContrato: Record 50085;
        Text_MOEHS001: Label 'At least one line of the related purchase order is linked to a contract. do you wish to continue?.';
        Text_MOEHS002: Label 'Process canceled by the user.';
    BEGIN


        IF (PurchLine.Type = PurchLine.Type::Item) AND (PurchLine."Return Qty. to Ship" <> 0) THEN BEGIN
            PurchaseHeader.GET(PurchLine."Document Type", PurchLine."Document No.");
            IF PurchaseHeader."Purch. Order No." <> '' THEN BEGIN
                LinPedidoCompra.RESET;
                LinPedidoCompra.SETRANGE("Document Type", PurchLine."Document Type"::Order);
                LinPedidoCompra.SETRANGE("Document No.", PurchaseHeader."Purch. Order No.");
                LinPedidoCompra.SETRANGE(Type, PurchLine.Type);
                LinPedidoCompra.SETRANGE("No.", PurchLine."No.");
                IF LinPedidoCompra.FINDFIRST THEN BEGIN
                    IF LinPedidoCompra."Nº contrato compra" <> '' THEN BEGIN
                        IF NOT CONFIRM(Text_MOEHS001, TRUE) THEN
                            Error(Text_MOEHS002);
                        ModifyLinContratoxDevolucion(LinPedidoCompra, ABS(PurchLine."Return Qty. to Ship"));
                    END;
                END;
            END;
        END;
    END;

    LOCAL PROCEDURE ModifyLinContratoxDevolucion(l_PurchOrderLine: Record 39; QtyDev: decimal);
    VAR
        recLineaContrato: record "Líneas contrato";

    BEGIN

        IF recLineaContrato.GET(l_PurchOrderLine."Nº contrato compra", l_PurchOrderLine."Nº lín. contrato compra") THEN BEGIN
            recLineaContrato."Outstanding Quantity" += QtyDev;
            recLineaContrato."Cdad. devoluciones" += QtyDev;
            IF recLineaContrato."Outstanding Quantity" <= 0 THEN begin
                recLineaContrato.Cerrado := TRUE;
                recLineaContrato.Finalizado := true;
            end
            ELSE begin
                recLineaContrato.Cerrado := FALSE;
                recLineaContrato.Finalizado := false;
            end;
            recLineaContrato.MODIFY;
        END;

    END;

    [EventSubscriber(ObjectType::Table, 77, 'OnBeforePrintDocument', '', false, false)]
    local procedure OnBeforePrintDocument(TempReportSelections: Record "Report Selections" temporary; IsGUI: Boolean; RecVarToPrint: Variant; var IsHandled: Boolean)
    begin
        Commit();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", 'OnPurchLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure cdu5992_OnPurchLine2ReceiptLineOnAfterInitNewLine(var WareHouseReceiptLine: Record "Warehouse Receipt Line"; WareHouseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseLine: Record "Purchase Line")
    begin
        WareHouseReceiptLine.Validate("No. de Unidades", PurchaseLine."No. de Unidades");
    end;

    procedure LanzarPropuestaQA(Rec: Record "Cab. solicitud aprobación QA")
    var
        UserSetup: record "User Setup";
        UserSetupAprobador: record "User Setup";
        UserSetupAprobador2: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        QAProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients1: List of [Text];
        Recipients2: List of [Text];
        ManufSetup: Record "Manufacturing Setup";
        ExistingBodyText: Text;
        Text50001: Label 'PO: %1   Quantity: %2 ';
        Text50002: Label 'Production structure: %1   Description: %2 ';
        Text50003: Label 'Destruction order: %1   Description: %2 ';
        Text50004: Label 'PO: %1   Description: %2   Reason for removal: %3';
        Text50005: Label 'PO: %1   Weighing No.: %2   Net weight: %3';
        Text50006: Label 'Reason for reprint: %1';
        Text50009: Label 'Room: %1 Element: %2  Frequency: %3   Date: %4';

        Text50007: Label 'You cannot submit a proposal that has not been made by you.';
        Text50008: Label 'No puede volver a lanzar una propuesta que ya ha sido lanzada';
        Text50000: Label 'Do you confirm that you want to launch the request for approval? Once launched, no modifications can be made.';

        UserSetup2: Record "User Setup";

        Body: Text;
        QALines: Text;
        Título: Text;
        Footer: Text;
        Cont: Integer;

        Text001: Label 'Production request pending approval';
        Text002: Label 'Production structure request pending approval';
        Text003: Label 'Production structure version request pending approval';
        Text004: Label 'Request for destruction order pending approval';
        Text005: Label 'LIMS Label Reprint Request Pending Approval';
        Text006: Label 'Request for change of weight in weighing pending approval';
        Text007: Label 'Request for change in cleaning calendar';
        Text008: Label 'Request for OP removal order pending approval';
        Text009: Label ' requires your approval';
        Text010: Label ' for the following reason: ';

        Text011: Label 'The production request ';
        Text012: Label 'The request for production structure ';
        Text013: Label 'The request for destruction ';
        Text014: Label 'LIMS Label Reprint Request ';
        Text015: Label 'The request for a change of weight in a weighing ';
        Text016: Label 'The request for a change in the cleaning calendar ';
        Text017: Label 'OP deletion request ';



    BEGIN
        if UserId <> Rec."User ID" then
            Error(Text50007);
        if Rec.Status = Rec.Status::Lanzado then begin
            Error(Text50008);
        end;
        RecordURL.GET(Rec.No);
        //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';

        //cambiar estado a Lanzada

        //buscar aprobado
        UserSetup.GET(Rec."User ID");
        //UserSetup.TESTFIELD("Approver ID");
        //UserSetupAprobador.GET(UserSetup."Approver ID");
        //UserSetupAprobador.TESTFIELD(UserSetupAprobador."E-Mail");
        Rec.CalcFields(Version);
        Rec.CalcFields(Type);
        //enviar correo al aprobador
        ManufSetup.Get();
        UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
        if UserSetup2.FindSet() then begin
            repeat
                Recipients1.Add(UserSetup2."E-Mail");
            until UserSetup2.next = 0;
        end;
        if Rec.Type = Rec.Type::OP then begin
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text011 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + '</h2></br></br><center>';
            Título := Text001;
        end
        else begin
            if Rec.Type = Rec.Type::"Production Structure" then begin
                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text012 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + '</h2></br></br><center>';
                Título := Text002;
            end
            else begin
                if Rec.Type = Rec.Type::"OP From Version" then begin
                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text012 + '</strong><span style="color:#04D939">' + Rec.No + '</span> con versión </strong><span style="color:#04D939">' + format(Rec.Version) + Text009 + '</h2></br></br><center>';
                    Título := Text003;
                end
                else begin
                    if Rec.Type = Rec.Type::"Destroy Order" then begin
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text013 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + '</h2></br></br><center>';
                        Título := Text004;
                    end
                    else begin
                        if Rec.Type = Rec.Type::"Reprint LIMS" then begin
                            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text014 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + '</h2></br></br><center>';
                            Título := Text005;
                        end
                        else begin
                            if Rec.Type = Rec.Type::"Change Pesada" then begin
                                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text015 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + Text010 + '</strong><span style="color:#04D939">' + Rec.Observations + '</span></h2></br></br><center>';
                                Título := Text006;
                            end
                            else begin
                                if Rec.Type = Rec.Type::"Change Calendar" then begin
                                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text016 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + ' </span></h2></br></br><center>';
                                    Título := Text007;
                                end
                                else begin
                                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text017 + '</strong><span style="color:#04D939">' + Rec.No + '</span>' + Text009 + '</h2></br></br><center>';
                                    Título := Text008;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        //-066
        QAProposalLines.RESET;
        QAProposalLines.SETRANGE(No, Rec.No);
        IF QAProposalLines.FINDFIRST THEN BEGIN
            REPEAT
                ExistingBodyText := EmailMessage.GetBody();
                if Rec.Type = Rec.Type::OP then
                    QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, QAProposalLines.OP, QAProposalLines.Quantity) + '</h3></br>'
                else begin
                    if Rec.Type = Rec.Type::"Destroy Order" then
                        QALines := QALines + '<h3>' + STRSUBSTNO(Text50003, QAProposalLines."Production Structure", QAProposalLines.Description) + '</h3></br>'
                    else begin
                        if Rec.Type = Rec.Type::"Delete OP" then
                            QALines := QALines + '<h3>' + STRSUBSTNO(Text50004, QAProposalLines.OP, QAProposalLines.Description, QAProposalLines."Motivo de eliminación") + '</h3></br>'
                        else begin
                            if Rec.Type = Rec.Type::"Reprint LIMS" then
                                QALines := '<h3>' + STRSUBSTNO(Text50006, QAProposalLines.Observaciones) + '</h3></br>'
                            else begin
                                if Rec.Type = Rec.Type::"Change Pesada" then
                                    QALines := QALines + '<h3>' + STRSUBSTNO(Text50005, QAProposalLines.OP, QAProposalLines.NPesada, QAProposalLines."Peso Neto") + '</h3></br>'
                                else
                                    if Rec.Type = Rec.Type::"Change Calendar" then
                                        QALines := QALines + '<h3>' + STRSUBSTNO(Text50009, QAProposalLines.Sala, QAProposalLines.Observaciones, QAProposalLines."Frecuencia Limpieza", QAProposalLines."Fecha Ultima Limpieza") + '</h3></br>'
                                    else
                                        QALines := QALines + '<h3>' + STRSUBSTNO(Text50002, QAProposalLines."Production Structure", QAProposalLines.Description) + '</h3></br>';
                            end;
                        end;
                    end;
                end;

            UNTIL QAProposalLines.NEXT = 0;
        END;
        //+066


        Footer := URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        EmailMessage.Create(Recipients1, Título, Body + QALines + Footer, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);


        Rec.TESTFIELD(Rec.Status, Rec.Status::Solicitado);
        Rec.Status := Rec.Status::Lanzado;
        Rec.MODIFY;


    END;

    procedure ReLanzarPropuestaQA(Rec: Record "Cab. solicitud aprobación QA")
    var
        UserSetup: record "User Setup";
        UserSetupAprobador: record "User Setup";
        UserSetupAprobador2: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        QAProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients1: List of [Text];
        Recipients2: List of [Text];
        ManufSetup: Record "Manufacturing Setup";
        ExistingBodyText: Text;
        Text50001: Label 'PO: %1   Quantity: %2 ';
        Text50002: Label 'Production structure: %1   Description: %2 ';
        Text50003: Label 'Destruction order: %1   Description: %2 ';
        Text50004: Label 'PO: %1   Description: %2   Reason for removal: %3';
        Text50005: Label 'PO: %1   Weighing No.: %2   Net weight: %3';
        Text50006: Label 'Reason for reprint: %1';

        Text50007: Label 'You cannot submit a proposal that has not been made by you.';
        Text50008: Label 'No puede volver a lanzar una propuesta que ya ha sido lanzada';
        Text50000: Label 'Do you confirm that you want to launch the request for approval? Once launched, no modifications can be made.';

        UserSetup2: Record "User Setup";

        Body: Text;
        QALines: Text;
        Título: Text;
        Footer: Text;
        Cont: Integer;



    BEGIN
        if UserId <> Rec."User ID" then
            Error(Text50007);


        RecordURL.GET(Rec.No);
        //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';

        //cambiar estado a Lanzada

        //buscar aprobado
        UserSetup.GET(Rec."User ID");
        //UserSetup.TESTFIELD("Approver ID");
        //UserSetupAprobador.GET(UserSetup."Approver ID");
        //UserSetupAprobador.TESTFIELD(UserSetupAprobador."E-Mail");
        Rec.CalcFields(Version);
        Rec.CalcFields(Type);
        //enviar correo al aprobador
        ManufSetup.Get();
        UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
        if UserSetup2.FindSet() then begin
            repeat
                Recipients1.Add(UserSetup2."E-Mail");
            until UserSetup2.next = 0;
        end;
        if Rec.Type = Rec.Type::OP then begin
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de producción </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';
            Título := 'Solicitud de producción pendiente de aprobación';
        end
        else begin
            if Rec.Type = Rec.Type::"Production Structure" then begin
                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de estructura de producción </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';
                Título := 'Solicitud de estructura de producción pendiente de aprobación';
            end
            else begin
                if Rec.Type = Rec.Type::"OP From Version" then begin
                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de estructura de producción </strong><span style="color:#04D939">' + Rec.No + '</span> con versión </strong><span style="color:#04D939">' + format(Rec.Version) + ' requiere su aprobación</h2></br></br><center>';
                    Título := 'Solicitud de versión de estructura de producción pendiente de aprobación';
                end
                else begin
                    if Rec.Type = Rec.Type::"Destroy Order" then begin
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de destrucción </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';
                        Título := 'Solicitud de orden de destrucción pendiente de aprobación';
                    end
                    else begin
                        if Rec.Type = Rec.Type::"Reprint LIMS" then begin
                            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de reimpresión de etiquetas LIMS </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';
                            Título := 'Solicitud de orden reimpresión de etiquetas de LIMS pendiente de aprobación';
                        end
                        else begin
                            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de eliminación de OP </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';
                            Título := 'Solicitud de orden de eliminación de OP pendiente de aprobación';
                        end;
                    end;
                end;
            end;
        end;

        //-066
        QAProposalLines.RESET;
        QAProposalLines.SETRANGE(No, Rec.No);
        if Rec.Type = Rec.Type::OP then
            QAProposalLines.SETRANGE("Type Line", QAProposalLines."Type Line"::OP)
        else
            QAProposalLines.SETRANGE("Type Line", QAProposalLines."Type Line"::"Production Structure");
        IF QAProposalLines.FINDFIRST THEN BEGIN
            REPEAT
                ExistingBodyText := EmailMessage.GetBody();
                if Rec.Type = Rec.Type::OP then
                    QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, QAProposalLines.OP, QAProposalLines.Quantity) + '</h3></br>'
                else begin
                    if Rec.Type = Rec.Type::"Destroy Order" then
                        QALines := QALines + '<h3>' + STRSUBSTNO(Text50003, QAProposalLines."Production Structure", QAProposalLines.Description) + '</h3></br>'
                    else begin
                        if Rec.Type = Rec.Type::"Delete OP" then
                            QALines := QALines + '<h3>' + STRSUBSTNO(Text50004, QAProposalLines.OP, QAProposalLines.Description, QAProposalLines."Motivo de eliminación") + '</h3></br>'
                        else begin
                            if Rec.Type = Rec.Type::"Reprint LIMS" then
                                QALines := '<h3>' + STRSUBSTNO(Text50006, QAProposalLines.Observaciones) + '</h3></br>'
                            else
                                QALines := QALines + '<h3>' + STRSUBSTNO(Text50002, QAProposalLines."Production Structure", QAProposalLines.Description) + '</h3></br>';
                        end;
                    end;
                end;

            UNTIL QAProposalLines.NEXT = 0;
        END;
        //+066


        Footer := URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        EmailMessage.Create(Recipients1, Título, Body + QALines + Footer, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);





    END;

    procedure ImpresionEtiquetasTambor(SalesHeader: Record "Sales Header")
    var
        Text001: Label 'Do you confirm that you want to print the labels?';
        Text002: Label 'Canceled process';
        Text003: Label 'Print logs created';
        Text004: Label 'Conditions for printing drum labels are not met';
        ImpresionEtiquetas: Record "Impresion etiquetas";
        NoImpresion: Integer;
        CabPrePackingList: Record "Cab. Pre-Packing List";
        CabPackingList: Record "Cab. Packing List";
        Pallets: Integer;
        contador: Integer;
        CountryRegion: Record "Country/Region";
        PoblaciónIncoterm: Record "Población Incoterm";
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
    begin
        Database.SelectLatestVersion();
        if not confirm(Text001, true) then
            Error(Text002);

        if TestEtiquetasTambor(SalesHeader) then begin
            ImpresionEtiquetas.Reset();
            if ImpresionEtiquetas.FindLast() then
                NoImpresion := ImpresionEtiquetas."No. impresion" + 1
            else
                NoImpresion := 1;

            //mirar si está en Pre-Packing
            CabPrePackingList.Reset();
            CabPrePackingList.SetRange("Documento origen", CabPrePackingList."Documento origen"::"Sales Order");
            CabPrePackingList.SetRange("Nº Pedido", SalesHeader."No.");
            if CabPrePackingList.FindSet() then begin
                repeat
                    CabPrePackingList.CALCFIELDS("Total Cdad. Pallets");
                    CabPrePackingList.CALCFIELDS("Total Cdad. Packages");
                    Pallets := CabPrePackingList."Total Cdad. Pallets";
                    IF Pallets = 0 THEN
                        Pallets := CabPrePackingList."Total Cdad. Packages";
                    FOR contador := 1 TO Pallets DO BEGIN
                        Impresionetiquetas.INIT;
                        Impresionetiquetas."No. impresion" := NoImpresion;
                        NoImpresion += 1;
                        Impresionetiquetas."No. etiqueta" := FORMAT(contador);
                        Impresionetiquetas."Total etiquetas" := Pallets;
                        Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                        IF SalesHeader."Shipment Method Code" IN ['FCA', 'FOB'] THEN BEGIN
                            IF CountryRegion.GET(SalesHeader."Ship-to Country/Region Code") THEN
                                Impresionetiquetas.Destino := CountryRegion.Name;
                        END ELSE BEGIN
                            IF PoblaciónIncoterm.GET(SalesHeader."Población Incoterm") THEN
                                Impresionetiquetas.Destino := PoblaciónIncoterm.Description;
                        END;
                        //NUEVO FORMATO BARTENDER
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('SOBRE_PALET') then begin
                                Impresionetiquetas.Formato := 'SOBRE_PALET';
                                Impresionetiquetas.Printer := LabelFormat.Printer;
                            end;
                        end
                        else begin
                            Impresionetiquetas.Formato := 'SOBRE_PALET';
                        end;
                        Impresionetiquetas."User ID" := USERID;
                        Impresionetiquetas.INSERT;
                    END;
                until CabPrePackingList.Next() = 0;
                MESSAGE(Text003);
            end
            else begin
                CabPackingList.RESET;
                CabPackingList.SETRANGE("Documento origen", CabPackingList."Documento origen"::"Sales Order");
                CabPackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
                IF CabPackingList.FINDSET THEN BEGIN
                    REPEAT
                        CabPackingList.CALCFIELDS("Total Cdad. Pallets");
                        CabPackingList.CALCFIELDS("Total Cdad. Packages");
                        Pallets := CabPackingList."Total Cdad. Pallets";
                        IF Pallets = 0 THEN
                            Pallets := CabPackingList."Total Cdad. Packages";
                        FOR contador := 1 TO Pallets DO BEGIN
                            Impresionetiquetas.INIT;
                            Impresionetiquetas."No. impresion" := NoImpresion;
                            NoImpresion += 1;
                            Impresionetiquetas."No. etiqueta" := FORMAT(contador);
                            Impresionetiquetas."Total etiquetas" := Pallets;
                            Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                            IF PoblaciónIncoterm.GET(SalesHeader."Población Incoterm") THEN
                                Impresionetiquetas.Destino := PoblaciónIncoterm.Description;
                            //NUEVO FORMATO BARTENDER
                            CompanyInfo.Reset();
                            CompanyInfo.get();
                            if CompanyInfo."Nuevo Formato Bartender" then begin
                                LabelFormat.Reset();
                                if LabelFormat.Get('SOBRE_PALET') then begin
                                    Impresionetiquetas.Formato := 'SOBRE_PALET';
                                    Impresionetiquetas.Printer := LabelFormat.Printer;
                                end;
                            end
                            else begin
                                Impresionetiquetas.Formato := 'SOBRE_PALET';
                            end;
                            Impresionetiquetas."User ID" := USERID;
                            Impresionetiquetas.INSERT;
                        END;
                    UNTIL CabPackingList.NEXT = 0;
                    MESSAGE(Text003);
                END;
            end;

        end
        else
            Error(Text004);
    end;

    procedure TestEtiquetasTambor(SalesHeader: Record "Sales Header"): Boolean
    begin
        IF (SalesHeader."Transport Method" = 'AIR') OR (SalesHeader."Transport Method" = 'SEA') THEN BEGIN
            IF SalesHeader."Shipment Method Code" IN ['DAP', 'CIP', 'CPT', 'CIF', 'CFR', 'FCA', 'FOB'] THEN
                EXIT(TRUE);
        END;
    end;

    procedure ImpresionEtiquetasADRTambor(SalesHeader: Record "Sales Header")
    var
        Text001: Label 'Do you confirm that you want to print the labels?';
        Text002: Label 'Canceled process';
        Text003: Label 'Conditions for printing ADR labels are not met';
        Impresionetiquetas: Record "Impresion etiquetas";
        Impresionetiquetas2: Record "Impresion etiquetas";
        NoImpresion: Integer;
        IntNoEtiqueta: Integer;
        LineasPrePackingList: Record "Lineas Pre-Packing List";
        CabPrePackingList: Record "Cab. Pre-Packing List";
        IntEtiquetasTotales: Integer;
        CdadEtiquetas: Integer;
        Item: Record Item;
        contador: Integer;
        CompanyInformation: Record "Company Information";
        CountryRegion: Record "Country/Region";
        ShiptoAddress: Record "Ship-to Address";
        Customer: Record Customer;
        LineasPackingList: Record "Lineas Packing List";
        CabPackingList: Record "Cab. Packing List";
        PictogramList: record "Item Pictograms";
        PictogramImage: Record "Pictogramas GHS/SGA";
        OutStream: OutStream;
        InStream: InStream;
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";

    begin
        Database.SelectLatestVersion();
        if not confirm(Text001, true) then
            Error(Text002);

        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            NoImpresion := Impresionetiquetas."No. impresion" + 1
        else
            NoImpresion := 1;
        IntNoEtiqueta := 1;
        //mirar si está en Pre-Packing
        LineasPrePackingList.RESET;
        LineasPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
        LineasPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
        IF LineasPrePackingList.FINDSET THEN BEGIN
            CabPrePackingList.GET(LineasPrePackingList."Tipo Registro", LineasPrePackingList."Nº Prepacking", LineasPrePackingList."Nº Pedido");
            CabPrePackingList.CALCFIELDS("Total Cdad. Packages");
            CabPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
            CabPrePackingList.TESTFIELD("Total Cdad. Packages");
            IntEtiquetasTotales := CabPrePackingList."Total Cdad. Packages";
            repeat
                CdadEtiquetas := LineasPrePackingList."Cdad. Packages";
                Item.GET(LineasPrePackingList.Producto);
                Item.TESTFIELD("Nº ONU");

                FOR contador := 1 TO CdadEtiquetas DO BEGIN
                    Impresionetiquetas.INIT;
                    Impresionetiquetas."No. impresion" := NoImpresion;
                    NoImpresion += 1;
                    Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
                    IntNoEtiqueta += 1;
                    Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
                    Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                    //NUEVO FORMATO BARTENDER
                    CompanyInfo.Reset();
                    CompanyInfo.get();
                    if CompanyInfo."Nuevo Formato Bartender" then begin
                        LabelFormat.Reset();
                        if LabelFormat.Get('ADR_TAMBOR') then begin
                            Impresionetiquetas.Formato := 'ADR_TAMBOR';
                            Impresionetiquetas.Printer := LabelFormat.Printer;
                        end;
                    end
                    else begin
                        Impresionetiquetas.Formato := 'ADR_TAMBOR_PALLET';
                    end;
                    Impresionetiquetas."User ID" := USERID;
                    Impresionetiquetas."No. producto" := Item."No.";
                    Impresionetiquetas.TextEtiqueta := COPYSTR(Item."Nº ONU", 1, 6);
                    Impresionetiquetas."Texto producto ADR ENU" := Item."Descripción ADR etiquetas ENU";
                    //Impresionetiquetas."Texto producto ADR ESP" := Item."Descripción ADR etiquetas ESP";
                    Impresionetiquetas.Peso := LineasPrePackingList."Peso Neto/Package";
                    Impresionetiquetas."Peso Total" := CabPrePackingList."Total Peso Neto (Kg)";
                    CompanyInformation.GET;
                    Impresionetiquetas.Empresa := CompanyInformation.Name;
                    Impresionetiquetas."Telefono empresa" := CompanyInformation."Phone No.";
                    CountryRegion.GET(CompanyInformation."Country/Region Code");
                    Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
                    CountryRegion.GET(SalesHeader."Ship-to Country/Region Code");
                    IF CountryRegion.Code = 'US' THEN BEGIN
                        Impresionetiquetas.USA := TRUE;
                        Impresionetiquetas."Texto USA" := 'Calling from USA: 011 34 93 586 05 20';
                    END ELSE BEGIN
                        Impresionetiquetas.USA := FALSE;
                        Impresionetiquetas."Texto USA" := '';
                    END;
                    Impresionetiquetas."Dirección envío" := STRSUBSTNO('%1 %2 %3 %4 %5 %6 %7', SalesHeader."Ship-to Name", SalesHeader."Ship-to Address", SalesHeader."Ship-to Address 2", SalesHeader."Ship-to Post Code",
                    SalesHeader."Ship-to City", SalesHeader."Ship-to County", CountryRegion.Name);
                    IF ShiptoAddress.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code") THEN
                        Impresionetiquetas."Telefono destino" := ShiptoAddress."Phone No."
                    ELSE BEGIN
                        Customer.GET(SalesHeader."Sell-to Customer No.");
                        Impresionetiquetas."Telefono destino" := Customer."Phone No.";
                    END;
                    Impresionetiquetas.INSERT;

                END;
            until LineasPrePackingList.Next() = 0;
        end
        else begin
            //mirar si está en packing
            LineasPackingList.RESET;
            LineasPackingList.SETRANGE("Documento origen", LineasPackingList."Documento origen"::"Sales Order");
            LineasPackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
            IF LineasPackingList.FINDSET THEN BEGIN
                CabPackingList.GET(LineasPackingList."Tipo Registro", LineasPackingList.Envío);
                CabPackingList.CALCFIELDS("Total Cdad. Packages");
                CabPackingList.CALCFIELDS("Total Peso Neto (Kg)");
                CabPackingList.TESTFIELD("Total Cdad. Packages");
                IntEtiquetasTotales := CabPackingList."Total Cdad. Packages";
                REPEAT
                    CdadEtiquetas := LineasPackingList."Cdad. Packages";
                    Item.GET(LineasPackingList.Producto);
                    Item.TESTFIELD("Nº ONU");
                    FOR contador := 1 TO CdadEtiquetas DO BEGIN
                        Impresionetiquetas.INIT;
                        Impresionetiquetas."No. impresion" := NoImpresion;
                        NoImpresion += 1;
                        Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
                        IntNoEtiqueta += 1;
                        Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
                        Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                        //NUEVO FORMATO BARTENDER
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('ADR_TAMBOR') then begin
                                Impresionetiquetas.Formato := 'ADR_TAMBOR';
                                Impresionetiquetas.Printer := LabelFormat.Printer;
                            end;
                        end
                        else begin
                            Impresionetiquetas.Formato := 'ADR_TAMBOR_PALLET';
                        end;
                        Impresionetiquetas."User ID" := USERID;
                        Impresionetiquetas."No. producto" := Item."No.";
                        Impresionetiquetas.TextEtiqueta := COPYSTR(Item."Nº ONU", 1, 6);
                        Impresionetiquetas."Texto producto ADR ENU" := Item."Descripción ADR etiquetas ENU";
                        //Impresionetiquetas."Texto producto ADR ESP" := Item."Descripción ADR etiquetas ESP";
                        Impresionetiquetas.Peso := LineasPackingList."Peso Neto/Package";
                        Impresionetiquetas."Peso Total" := CabPackingList."Total Peso Neto (Kg)";
                        CompanyInformation.GET;
                        Impresionetiquetas.Empresa := CompanyInformation.Name;
                        Impresionetiquetas."Telefono empresa" := CompanyInformation."Phone No.";
                        CountryRegion.GET(CompanyInformation."Country/Region Code");
                        Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
                        CountryRegion.GET(SalesHeader."Ship-to Country/Region Code");
                        IF CountryRegion.Code = 'US' THEN BEGIN
                            Impresionetiquetas.USA := TRUE;
                            Impresionetiquetas."Texto USA" := 'Calling from USA: 011 34 93 586 05 20';
                        END ELSE BEGIN
                            Impresionetiquetas.USA := FALSE;
                            Impresionetiquetas."Texto USA" := '';
                        END;

                        Impresionetiquetas."Dirección envío" := STRSUBSTNO('%1 %2 %3 %4 %5 %6 %7', SalesHeader."Ship-to Name", SalesHeader."Ship-to Address", SalesHeader."Ship-to Address 2", SalesHeader."Ship-to Post Code",
                        SalesHeader."Ship-to City", SalesHeader."Ship-to County", CountryRegion.Name);
                        IF ShiptoAddress.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code") THEN
                            Impresionetiquetas."Telefono destino" := ShiptoAddress."Phone No."
                        ELSE BEGIN
                            Customer.GET(SalesHeader."Sell-to Customer No.");
                            Impresionetiquetas."Telefono destino" := Customer."Phone No.";
                        END;
                        Impresionetiquetas.INSERT;
                    END;
                UNTIL LineasPackingList.NEXT = 0;
            END;
        end;

        //-->INTERNA006
        //GENERACIÓN ETIQUETAS ADR_FRASES
        //mirar si está en Pre-Packing
        // LineasPrePackingList.RESET;
        // LineasPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
        // LineasPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
        // IF LineasPrePackingList.FINDSET THEN BEGIN
        //     CabPrePackingList.GET(LineasPrePackingList."Tipo Registro", LineasPrePackingList."Nº Prepacking", LineasPrePackingList."Nº Pedido");
        //     CabPrePackingList.CALCFIELDS("Total Cdad. Packages");
        //     CabPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
        //     CabPrePackingList.TESTFIELD("Total Cdad. Packages");
        //     IntEtiquetasTotales := CabPrePackingList."Total Cdad. Packages";
        //     IntNoEtiqueta := 1;
        //     repeat
        //         CdadEtiquetas := LineasPrePackingList."Cdad. Packages";
        //         Item.GET(LineasPrePackingList.Producto);
        //         Item.TESTFIELD("Nº ONU");
        //         FOR contador := 1 TO CdadEtiquetas DO BEGIN
        //             Impresionetiquetas.INIT;
        //             Impresionetiquetas."No. impresion" := NoImpresion;
        //             NoImpresion += 1;
        //             Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
        //             IntNoEtiqueta += 1;
        //             Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
        //             Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
        //             Impresionetiquetas.Formato := 'ADR_FRASES';
        //             Impresionetiquetas."User ID" := USERID;
        //             Impresionetiquetas."No. producto" := Item."No.";
        //             CompanyInformation.GET;
        //             Impresionetiquetas.Empresa := CompanyInformation.Name;
        //             CountryRegion.GET(CompanyInformation."Country/Region Code");
        //             Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
        //             //-->INC0000168
        //             //COGER DATOS DE PICTOGRAMAS
        //             PictogramList.Reset();
        //             PictogramList.SetRange(Item, Item."No.");
        //             PictogramList.SetRange(Type, PictogramList.Type::"5");
        //             if PictogramList.FindFirst() then begin
        //                 PictogramImage.Reset();
        //                 PictogramImage.SetRange(Cod, PictogramList."Pictogram Code");
        //                 if PictogramImage.FindFirst() then begin
        //                     PictogramImage.CalcFields(Image);
        //                     if PictogramImage.Image.HasValue then begin
        //                         PictogramImage.Image.CreateInStream(InStream);
        //                         Impresionetiquetas.Image.CreateOutStream(OutStream);
        //                         CopyStream(OutStream, InStream);
        //                     end;
        //                 end;
        //             end;
        //             //<--INC0000168
        //             Impresionetiquetas.INSERT;
        //         END;
        //     until LineasPrePackingList.Next() = 0;
        // end;
        //<--INTERNA006

    end;

    procedure TestEtiquetasADR(SalesHeader: Record "Sales Header"): Boolean
    begin
        IF (SalesHeader."Transport Method" = 'AIR') THEN
            EXIT(TRUE);
    end;


    procedure ImpresionEtiquetasADRPallet(SalesHeader: Record "Sales Header")
    var
        Text001: Label 'Do you confirm that you want to print the labels?';
        Text002: Label 'Canceled process';
        Text003: Label 'Conditions for printing ADR labels are not met';
        Impresionetiquetas: Record "Impresion etiquetas";
        NoImpresion: Integer;
        IntNoEtiqueta: Integer;
        CabPrePackingList: Record "Cab. Pre-Packing List";
        IntEtiquetasTotales: Integer;
        LineasPrePackingList: Record "Lineas Pre-Packing List";
        CdadEtiquetas: Integer;
        Item: Record Item;
        contador: Integer;
        CompanyInformation: Record "Company Information";
        CountryRegion: Record "Country/Region";
        ShiptoAddress: Record "Ship-to Address";
        Customer: Record Customer;
        LineasPrePackingListCero: Record "Lineas Pre-Packing List";
        intSiguiente: Integer;
        CabPackingList: Record "Cab. Packing List";
        LineasPackingList: Record "Lineas Packing List";
        LineasPackingListCero: Record "Lineas Packing List";
        PictogramList: record "Item Pictograms";
        PictogramImage: Record "Pictogramas GHS/SGA";
        OutStream: OutStream;
        InStream: InStream;
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
    begin
        Database.SelectLatestVersion();
        CompanyInfo.Reset();
        CompanyInfo.get();
        if not confirm(Text001, true) then
            Error(Text002);


        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            NoImpresion := Impresionetiquetas."No. impresion" + 1
        ELSE
            NoImpresion := 1;
        IntNoEtiqueta := 1;

        //mirar si está en Pre-Packing

        CabPrePackingList.RESET;
        CabPrePackingList.SETRANGE("Documento origen", CabPrePackingList."Documento origen"::"Sales Order");
        CabPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
        IF CabPrePackingList.FINDSET THEN BEGIN
            CabPrePackingList.CALCFIELDS("Total Cdad. Pallets");
            CabPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
            CabPrePackingList.TESTFIELD("Total Cdad. Pallets");
            IntEtiquetasTotales := CabPrePackingList."Total Cdad. Pallets";
            LineasPrePackingList.SETRANGE("Tipo Registro", CabPrePackingList."Tipo Registro");
            LineasPrePackingList.SETRANGE("Nº Pedido", CabPrePackingList."Nº Pedido");
            LineasPrePackingList.SETRANGE("Nº Prepacking", CabPrePackingList."Nº Prepacking");
            LineasPrePackingList.SETFILTER("Cód. Env. (Pallets)", '<>%1', '');
            IF LineasPrePackingList.FINDSET THEN BEGIN
                REPEAT
                    CdadEtiquetas := LineasPrePackingList."Cdad.Cód.Env. (Pallet)";
                    Item.GET(LineasPrePackingList.Producto);
                    Item.TESTFIELD("Nº ONU");
                    FOR contador := 1 TO CdadEtiquetas DO BEGIN
                        Impresionetiquetas.INIT;
                        Impresionetiquetas."No. impresion" := NoImpresion;
                        NoImpresion += 1;
                        Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
                        IntNoEtiqueta += 1;
                        Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
                        Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                        //NUEVO FORMATO BARTENDER
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('ADR_TAMBOR') then begin
                                Impresionetiquetas.Formato := 'ADR_TAMBOR';
                                Impresionetiquetas.Printer := LabelFormat.Printer;
                            end;
                        end
                        else begin
                            Impresionetiquetas.Formato := 'ADR_TAMBOR_PALLET';
                        end;
                        Impresionetiquetas."User ID" := USERID;
                        Impresionetiquetas.TextEtiqueta := COPYSTR(Item."Nº ONU", 1, 6);
                        Impresionetiquetas."No. producto" := Item."No.";
                        Impresionetiquetas."Texto producto ADR ENU" := Item."Descripción ADR etiquetas ENU";
                        //Impresionetiquetas."Texto producto ADR ESP" := Item."Descripción ADR etiquetas ESP";
                        Impresionetiquetas.Peso := LineasPrePackingList."Total Peso Neto" / CdadEtiquetas;
                        Impresionetiquetas."Peso Total" := CabPrePackingList."Total Peso Neto (Kg)";
                        CompanyInformation.GET;
                        Impresionetiquetas.Empresa := CompanyInformation.Name;
                        Impresionetiquetas."Telefono empresa" := CompanyInformation."Phone No.";
                        CountryRegion.GET(CompanyInformation."Country/Region Code");
                        Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
                        CountryRegion.GET(SalesHeader."Ship-to Country/Region Code");
                        IF CountryRegion.Code = 'US' THEN BEGIN
                            Impresionetiquetas.USA := TRUE;
                            Impresionetiquetas."Texto USA" := 'Calling from USA: 011 34 93 586 05 20';
                        END ELSE BEGIN
                            Impresionetiquetas.USA := FALSE;
                            Impresionetiquetas."Texto USA" := '';
                        END;

                        Impresionetiquetas."Dirección envío" := STRSUBSTNO('%1 %2 %3 %4 %5 %6 %7', SalesHeader."Ship-to Name", SalesHeader."Ship-to Address", SalesHeader."Ship-to Address 2", SalesHeader."Ship-to Post Code",
                        SalesHeader."Ship-to City", SalesHeader."Ship-to County", CountryRegion.Name);
                        IF ShiptoAddress.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code") THEN
                            Impresionetiquetas."Telefono destino" := ShiptoAddress."Phone No."
                        ELSE BEGIN
                            Customer.GET(SalesHeader."Sell-to Customer No.");
                            Impresionetiquetas."Telefono destino" := Customer."Phone No.";
                        END;
                        Impresionetiquetas.INSERT;

                        //ÚLTIMA ETIQUETA
                        IF contador = CdadEtiquetas THEN BEGIN
                            //-xx
                            //buscar siguiente disntinta de 0
                            LineasPrePackingListCero.RESET;
                            LineasPrePackingListCero.SETRANGE("Tipo Registro", LineasPrePackingList."Tipo Registro");
                            LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                            LineasPrePackingListCero.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                            LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking");
                            //-275
                            //IF LineasPackingListCero.FINDFIRST THEN
                            IF LineasPrePackingListCero.FINDFIRST THEN
                                //+275
                                intSiguiente := LineasPrePackingListCero."Nº Linea Prepacking"
                            ELSE
                                intSiguiente := 0;
                            //buscar 0
                            LineasPrePackingListCero.RESET;
                            LineasPrePackingListCero.SETRANGE(LineasPrePackingListCero."Tipo Registro", LineasPrePackingList."Tipo Registro");
                            LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                            LineasPrePackingListCero.SETRANGE("Cdad.Cód.Env. (Pallet)", 0);
                            IF intSiguiente = 0 THEN
                                LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking")
                            ELSE
                                LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '%1..%2', LineasPrePackingList."Nº Linea Prepacking", intSiguiente);
                            IF LineasPrePackingListCero.FINDSET THEN BEGIN
                                REPEAT
                                    Impresionetiquetas.Peso += LineasPrePackingListCero."Total Peso Neto";
                                    Impresionetiquetas.MODIFY;
                                UNTIL LineasPrePackingListCero.NEXT = 0;
                            END;

                        END;
                    END;
                UNTIL LineasPrePackingList.NEXT = 0;
            end;
        end
        else begin
            //mirar si está en packing
            CabPackingList.RESET;
            CabPackingList.SETRANGE("Documento origen", CabPackingList."Documento origen"::"Sales Order");
            CabPackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
            IF CabPrePackingList.FINDSET THEN BEGIN
                CabPackingList.CALCFIELDS("Total Cdad. Pallets");
                CabPackingList.CALCFIELDS("Total Peso Neto (Kg)");
                IntEtiquetasTotales := CabPackingList."Total Cdad. Pallets";
                LineasPackingList.SETRANGE("Tipo Registro", CabPackingList."Tipo Registro");
                LineasPackingList.SETRANGE(Envío, CabPackingList.Envío);
                LineasPackingList.SETFILTER("Cód. Env. (Pallets)", '<>%1', '');
                IF LineasPackingList.FINDSET THEN BEGIN
                    REPEAT
                        CdadEtiquetas := LineasPackingList."Cdad.Cód.Env. (Pallet)";
                        Item.GET(LineasPackingList.Producto);
                        Item.TESTFIELD("Nº ONU");
                        FOR contador := 1 TO CdadEtiquetas DO BEGIN
                            Impresionetiquetas.INIT;
                            Impresionetiquetas."No. impresion" := NoImpresion;
                            NoImpresion += 1;
                            Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
                            IntNoEtiqueta += 1;
                            Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
                            Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                            //NUEVO FORMATO BARTENDER
                            CompanyInfo.Reset();
                            CompanyInfo.get();
                            if CompanyInfo."Nuevo Formato Bartender" then begin
                                LabelFormat.Reset();
                                if LabelFormat.Get('ADR_TAMBOR') then begin
                                    Impresionetiquetas.Formato := 'ADR_TAMBOR';
                                    Impresionetiquetas.Printer := LabelFormat.Printer;
                                end;
                            end
                            else begin
                                Impresionetiquetas.Formato := 'ADR_TAMBOR_PALLET';
                            end;
                            Impresionetiquetas."User ID" := USERID;
                            Impresionetiquetas.TextEtiqueta := COPYSTR(Item."Nº ONU", 1, 6);
                            Impresionetiquetas."No. producto" := Item."No.";
                            Impresionetiquetas."Texto producto ADR ENU" := Item."Descripción ADR etiquetas ENU";
                            //Impresionetiquetas."Texto producto ADR ESP" := Item."Descripción ADR etiquetas ESP";
                            Impresionetiquetas.Peso := LineasPrePackingList."Total Peso Neto";
                            Impresionetiquetas."Peso Total" := CabPackingList."Total Peso Neto (Kg)";
                            CompanyInformation.GET;
                            Impresionetiquetas.Empresa := CompanyInformation.Name;
                            Impresionetiquetas."Telefono empresa" := CompanyInformation."Phone No.";
                            CountryRegion.GET(CompanyInformation."Country/Region Code");
                            Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
                            CountryRegion.GET(SalesHeader."Ship-to Country/Region Code");
                            IF CountryRegion.Code = 'US' THEN BEGIN
                                Impresionetiquetas.USA := TRUE;
                                Impresionetiquetas."Texto USA" := 'Calling from USA: 011 34 93 586 05 20';
                            END ELSE BEGIN
                                Impresionetiquetas.USA := FALSE;
                                Impresionetiquetas."Texto USA" := '';
                            END;

                            Impresionetiquetas."Dirección envío" := STRSUBSTNO('%1 %2 %3 %4 %5 %6 %7', SalesHeader."Ship-to Name", SalesHeader."Ship-to Address", SalesHeader."Ship-to Address 2", SalesHeader."Ship-to Post Code",
                            SalesHeader."Ship-to City", SalesHeader."Ship-to County", CountryRegion.Name);

                            IF ShiptoAddress.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code") THEN
                                Impresionetiquetas."Telefono destino" := ShiptoAddress."Phone No."
                            ELSE BEGIN
                                Customer.GET(SalesHeader."Sell-to Customer No.");
                                Impresionetiquetas."Telefono destino" := Customer."Phone No.";
                            END;
                            Impresionetiquetas.INSERT;
                            //ÚLTIMA ETIQUETA
                            IF contador = CdadEtiquetas THEN BEGIN
                                //buscar siguiente línea dintinta de 0
                                LineasPackingListCero.RESET;
                                LineasPackingListCero.SETRANGE(LineasPackingListCero."Tipo Registro", LineasPackingList."Tipo Registro");
                                LineasPackingListCero.SETRANGE(Envío, LineasPackingList.Envío);
                                LineasPackingListCero.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                                LineasPackingListCero.SETFILTER("Nº Linea envío", '>%1', LineasPackingList."Nº Linea envío");
                                IF LineasPackingListCero.FINDFIRST THEN
                                    intSiguiente := LineasPackingListCero."Nº Linea envío"
                                ELSE
                                    intSiguiente := 0;
                                //Buscar 0
                                LineasPackingListCero.RESET;
                                LineasPackingListCero.SETRANGE(LineasPackingListCero."Tipo Registro", LineasPackingList."Tipo Registro");
                                LineasPackingListCero.SETRANGE(Envío, LineasPackingList.Envío);
                                IF intSiguiente = 0 THEN
                                    LineasPackingListCero.SETFILTER("Nº Linea envío", '>%1', LineasPackingList."Nº Linea envío")
                                ELSE
                                    LineasPackingListCero.SETFILTER("Nº Linea envío", '%1..%2', LineasPackingList."Nº Linea envío", intSiguiente);
                                LineasPackingListCero.SETRANGE("Cdad.Cód.Env. (Pallet)", 0);
                                IF LineasPackingListCero.FINDSET THEN BEGIN
                                    REPEAT
                                        Impresionetiquetas.Peso += LineasPackingListCero."Total Peso Neto";
                                        Impresionetiquetas.MODIFY;
                                    UNTIL LineasPackingListCero.NEXT = 0;
                                END;
                                //+xx
                            END;
                        END;
                    UNTIL LineasPackingList.NEXT = 0;
                END;
            END;
        end;

        //-->INTERNA006
        //GENERACIÓN ETIQUETAS ADR_FRASES
        //mirar si está en Pre-Packing
        // LineasPrePackingList.RESET;
        // LineasPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
        // LineasPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
        // IF LineasPrePackingList.FINDSET THEN BEGIN
        //     CabPrePackingList.GET(LineasPrePackingList."Tipo Registro", LineasPrePackingList."Nº Prepacking", LineasPrePackingList."Nº Pedido");
        //     CabPrePackingList.CALCFIELDS("Total Cdad. Pallets");
        //     CabPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
        //     CabPrePackingList.TESTFIELD("Total Cdad. Pallets");
        //     IntEtiquetasTotales := CabPrePackingList."Total Cdad. Pallets";
        //     IntNoEtiqueta := 1;
        //     repeat
        //         CdadEtiquetas := LineasPrePackingList."Cdad.Cód.Env. (Pallet)";
        //         Item.GET(LineasPrePackingList.Producto);
        //         Item.TESTFIELD("Nº ONU");
        //         FOR contador := 1 TO CdadEtiquetas DO BEGIN
        //             Impresionetiquetas.INIT;
        //             Impresionetiquetas."No. impresion" := NoImpresion;
        //             NoImpresion += 1;
        //             Impresionetiquetas."No. etiqueta" := FORMAT(IntNoEtiqueta);
        //             IntNoEtiqueta += 1;
        //             Impresionetiquetas."Total etiquetas" := IntEtiquetasTotales;
        //             Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
        //             Impresionetiquetas.Formato := 'ADR_FRASES';
        //             Impresionetiquetas."User ID" := USERID;
        //             Impresionetiquetas."No. producto" := Item."No.";
        //             CompanyInformation.GET;
        //             Impresionetiquetas.Empresa := CompanyInformation.Name;
        //             CountryRegion.GET(CompanyInformation."Country/Region Code");
        //             Impresionetiquetas."Dirección empresa" := STRSUBSTNO('%1 %2 %3 (%4) %5', CompanyInformation.Address, CompanyInformation."Post Code", CompanyInformation.City, CompanyInformation.County, CountryRegion.Name);
        //             //-->INC0000168
        //             //COGER DATOS DE PICTOGRAMAS
        //             PictogramList.Reset();
        //             PictogramList.SetRange(Item, Item."No.");
        //             PictogramList.SetRange(Type, PictogramList.Type::"5");
        //             if PictogramList.FindFirst() then begin
        //                 PictogramImage.Reset();
        //                 PictogramImage.SetRange(Cod, PictogramList."Pictogram Code");
        //                 if PictogramImage.FindFirst() then begin
        //                     PictogramImage.CalcFields(Image);
        //                     if PictogramImage.Image.HasValue then begin
        //                         PictogramImage.Image.CreateInStream(InStream);
        //                         Impresionetiquetas.Image.CreateOutStream(OutStream);
        //                         CopyStream(OutStream, InStream);
        //                     end;
        //                 end;
        //             end;
        //             //<--INC0000168
        //             Impresionetiquetas.INSERT;
        //         END;
        //     until LineasPrePackingList.Next() = 0;
        // end;
        //<--INTERNA006

    end;

    procedure ImpresionEtiquetasOverpackInformeNew(SalesHeader: Record "Sales Header")
    var
        CabeceraPrePackingList: Record "Cab. Pre-Packing List";
        LineasPrePackingList: Record "Lineas Pre-Packing List";
        SalesLine: Record "Sales Line";
        TotalCdadPallets: Integer;
        TotalPesoNeto: Decimal;
    begin
        CabeceraPrePackingList.RESET;
        CabeceraPrePackingList.SETRANGE("Documento origen", CabeceraPrePackingList."Documento origen"::"Sales Order");
        CabeceraPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
        IF CabeceraPrePackingList.FINDFIRST THEN BEGIN
            CabeceraPrePackingList.CALCFIELDS("Total Cdad. Pallets");
            CabeceraPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
            CabeceraPrePackingList.TESTFIELD("Total Cdad. Pallets");
            TotalCdadPallets := CabeceraPrePackingList."Total Cdad. Pallets";
            TotalPesoNeto := CabeceraPrePackingList."Total Peso Neto (Kg)";
            IF TotalCdadPallets = 1 THEN BEGIN
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                IF SalesLine.FINDSET THEN begin
                    Commit();
                    REPORT.RUNMODAL(50110, TRUE, FALSE, SalesLine);
                end;
            END ELSE BEGIN
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                IF SalesLine.FINDSET THEN begin
                    Commit();
                    REPORT.RUNMODAL(50111, TRUE, FALSE, SalesLine);
                end;
            END;
        end;
    end;

    procedure ImpresionEtiquetasOverpackInforme(SalesHeader: Record "Sales Header")
    var
        CabeceraPrePackingList: Record "Cab. Pre-Packing List";
        LineasPrePackingList: Record "Lineas Pre-Packing List";
        TotalCdadPallets: Integer;
        TotalPesoNeto: Decimal;
        SalesLine: Record "Sales Line";
        Impresionetiquetas: Record "Impresion etiquetas";
        contador: Integer;
        NoImpresion: Integer;
        CompanyInformation: Record "Company Information";
        Item: Record Item;
        ContadorEtiqueta: Integer;
        codProducto: Code[20];
        PesoNeto: decimal;
        LineasPrePackingListCero: Record "Lineas Pre-Packing List";
        intSiguiente: integer;
        LetraEtiqueta: text;
        Letra1: text;
        Letra2: text;
    begin
        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            NoImpresion := Impresionetiquetas."No. impresion" + 1
        else
            NoImpresion := 1;
        //-150
        //mirar si está en Pre-Packing
        CabeceraPrePackingList.RESET;
        CabeceraPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
        CabeceraPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");

        IF CabeceraPrePackingList.FINDFIRST THEN BEGIN
            CabeceraPrePackingList.CALCFIELDS("Total Cdad. Pallets");
            CabeceraPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
            CabeceraPrePackingList.TESTFIELD("Total Cdad. Pallets");
            TotalCdadPallets := CabeceraPrePackingList."Total Cdad. Pallets";
            TotalPesoNeto := CabeceraPrePackingList."Total Peso Neto (Kg)";
            IF TotalCdadPallets = 1 THEN BEGIN
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                IF SalesLine.FINDSET THEN begin
                    REPEAT
                        //REPORT.RUNMODAL(50110, TRUE, FALSE, SalesLine); //SUSTITUIR POR CÓDIGO QUE SE REALICE
                        Impresionetiquetas.INIT;
                        Impresionetiquetas."No. impresion" := NoImpresion;
                        NoImpresion += 1;
                        Impresionetiquetas."No. etiqueta" := '1';
                        Impresionetiquetas."Total etiquetas" := '1';
                        Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                        Item.GET(SalesLine."No.");
                        Impresionetiquetas."No. producto" := COPYSTR(Item."ADR Description", 1, 7);
                        Impresionetiquetas."Peso Total" := TotalPesoNeto;
                        CompanyInformation.GET;
                        Impresionetiquetas.Empresa := CompanyInformation.Name;
                        Impresionetiquetas.Formato := 'OVERPACK UNO';
                        Impresionetiquetas."User ID" := USERID;
                        Impresionetiquetas.INSERT;
                    UNTIL SalesLine.NEXT = 0;
                end;
            END ELSE BEGIN
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                IF SalesLine.FINDSET THEN begin
                    REPEAT
                        //REPORT.RUNMODAL(50111, TRUE, FALSE, SalesLine); //SUSTITUIR POR CÓDIGO QUE SE REALICE
                        Item.GET(SalesLine."No.");
                        codProducto := COPYSTR(Item."ADR Description", 1, 7);
                        ContadorEtiqueta := 1;
                        LineasPrePackingList.RESET;
                        LineasPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
                        LineasPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
                        LineasPrePackingList.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                        IF LineasPrePackingList.FINDSET THEN BEGIN
                            REPEAT
                                PesoNeto := LineasPrePackingList."Total Peso Neto" / LineasPrePackingList."Cdad.Cód.Env. (Pallet)";
                                TotalCdadPallets := LineasPrePackingList."Cdad.Cód.Env. (Pallet)";
                                LineasPrePackingListCero.RESET;
                                LineasPrePackingListCero.SETRANGE("Tipo Registro", LineasPrePackingList."Tipo Registro");
                                LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                                LineasPrePackingListCero.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                                LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking");
                                IF LineasPrePackingListCero.FINDFIRST THEN
                                    intSiguiente := LineasPrePackingListCero."Nº Linea Prepacking"
                                ELSE
                                    intSiguiente := 0;

                                //buscar 0
                                LineasPrePackingListCero.RESET;
                                LineasPrePackingListCero.SETRANGE(LineasPrePackingListCero."Tipo Registro", LineasPrePackingList."Tipo Registro");
                                LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                                LineasPrePackingListCero.SETRANGE("Cdad.Cód.Env. (Pallet)", 0);
                                IF intSiguiente = 0 THEN
                                    LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking")
                                ELSE
                                    LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '%1..%2', LineasPrePackingList."Nº Linea Prepacking", intSiguiente);
                                IF LineasPrePackingListCero.FINDSET THEN BEGIN
                                    REPEAT
                                        PesoNeto += LineasPrePackingListCero."Total Peso Neto";
                                    UNTIL LineasPrePackingListCero.NEXT = 0;
                                END;

                                FOR contador := 1 TO TotalCdadPallets DO BEGIN
                                    IF ContadorEtiqueta < 27 THEN BEGIN
                                        LetraEtiqueta := GetLetra(ContadorEtiqueta);
                                    END ELSE BEGIN
                                        //letra 1
                                        IF (ContadorEtiqueta MOD 26) <> 0 THEN
                                            Letra1 := GetLetra(ContadorEtiqueta DIV 26)
                                        ELSE
                                            Letra1 := GetLetra((ContadorEtiqueta DIV 26) - 1);

                                        //letra 2
                                        IF (ContadorEtiqueta MOD 26) = 0 THEN
                                            Letra2 := 'Z'
                                        ELSE
                                            Letra2 := GetLetra(ContadorEtiqueta MOD 26);

                                        LetraEtiqueta := Letra1 + Letra2;
                                    end;
                                    //etiqueta
                                    Impresionetiquetas.INIT;
                                    Impresionetiquetas."No. impresion" := NoImpresion;
                                    NoImpresion += 1;
                                    Impresionetiquetas."No. etiqueta" := FORMAT(contador);
                                    Impresionetiquetas."Total etiquetas" := TotalCdadPallets;
                                    Impresionetiquetas."Nº pedido venta" := SalesHeader."No.";
                                    Item.GET(SalesLine."No.");
                                    Impresionetiquetas."No. producto" := COPYSTR(Item."ADR Description", 1, 7);
                                    Impresionetiquetas."Peso Total" := PesoNeto;
                                    CompanyInformation.GET;
                                    Impresionetiquetas.Empresa := CompanyInformation.Name;
                                    Impresionetiquetas.Formato := 'OVERPACK VARIOS';
                                    Impresionetiquetas."User ID" := USERID;
                                    Impresionetiquetas.Letra := LetraEtiqueta;
                                    Impresionetiquetas.INSERT;

                                    ContadorEtiqueta += 1;
                                END;
                            UNTIL LineasPrePackingList.NEXT = 0;
                        END;
                    UNTIL SalesLine.NEXT = 0;
                end;
            END;
        END;
    end;

    procedure GetLetra(intPrmNumero: Integer): Text
    begin
        IF intPrmNumero = 1 THEN
            EXIT('A');
        IF intPrmNumero = 2 THEN
            EXIT('B');
        IF intPrmNumero = 3 THEN
            EXIT('C');
        IF intPrmNumero = 4 THEN
            EXIT('D');
        IF intPrmNumero = 5 THEN
            EXIT('E');
        IF intPrmNumero = 6 THEN
            EXIT('F');
        IF intPrmNumero = 7 THEN
            EXIT('G');
        IF intPrmNumero = 8 THEN
            EXIT('H');
        IF intPrmNumero = 9 THEN
            EXIT('I');
        IF intPrmNumero = 10 THEN
            EXIT('J');
        IF intPrmNumero = 11 THEN
            EXIT('K');
        IF intPrmNumero = 12 THEN
            EXIT('L');
        IF intPrmNumero = 13 THEN
            EXIT('M');
        IF intPrmNumero = 14 THEN
            EXIT('N');
        IF intPrmNumero = 15 THEN
            EXIT('O');
        IF intPrmNumero = 16 THEN
            EXIT('P');
        IF intPrmNumero = 17 THEN
            EXIT('Q');
        IF intPrmNumero = 18 THEN
            EXIT('R');
        IF intPrmNumero = 19 THEN
            EXIT('S');
        IF intPrmNumero = 20 THEN
            EXIT('T');
        IF intPrmNumero = 21 THEN
            EXIT('U');
        IF intPrmNumero = 22 THEN
            EXIT('V');
        IF intPrmNumero = 23 THEN
            EXIT('W');
        IF intPrmNumero = 24 THEN
            EXIT('X');
        IF intPrmNumero = 25 THEN
            EXIT('Y');
        IF intPrmNumero = 26 THEN
            EXIT('Z');
    end;

    [EventSubscriber(ObjectType::Page, 6510, 'OnBeforeAssignLotNo', '', false, false)]
    local procedure P6510_OnBeforeAssignLotNo(var TrackingSpecification: Record "Tracking Specification"; var TempItemTrackLineInsert: Record "Tracking Specification" temporary; SourceQuantityArray: array[5] of Decimal; var IsHandled: Boolean)
    var
        NoSeriesLine: record "No. Series Line";
        codUltimoUtilizado: code[20];
        codVerificacionUsuario: code[20];
        codSiguiente: code[20];
        SolicitarVerificacion: page "Solicitar verificación lote";
        Item: record "Item";
        NoSeriesMgt: codeunit NoSeriesManagement;
        Text001: Label 'Incorrect last used batch verification.';
    begin
        //-291
        Item.GET(TrackingSpecification."Item No.");
        NoSeriesLine.RESET;
        NoSeriesLine.SETCURRENTKEY("Series Code", "Starting Date");
        NoSeriesLine.SETRANGE("Series Code", Item."Lot Nos.");
        NoSeriesLine.SETRANGE("Starting Date", 0D, WORKDATE);
        IF NoSeriesLine.FINDLAST THEN BEGIN
            NoSeriesLine.SETRANGE("Starting Date", NoSeriesLine."Starting Date");
            NoSeriesLine.SETRANGE(Open, TRUE);
            IF NoSeriesLine.FINDFIRST THEN BEGIN
                codUltimoUtilizado := NoSeriesLine."Last No. Used";
                codSiguiente := NoSeriesMgt.TryGetNextNo(Item."Lot Nos.", WORKDATE);
                SolicitarVerificacion.LOOKUPMODE := TRUE;
                SolicitarVerificacion.SetUltimo(codUltimoUtilizado);
                SolicitarVerificacion.SetSiguiente(codSiguiente);
                IF SolicitarVerificacion.RUNMODAL = ACTION::LookupOK THEN
                    codVerificacionUsuario := SolicitarVerificacion.GetVerificacion;
                IF codVerificacionUsuario <> codUltimoUtilizado THEN
                    ERROR(Text001);
            END;
        END;
        //+291
    end;

    [EventSubscriber(ObjectType::Page, 6510, 'OnAfterSetSourceSpec', '', false, false)]
    local procedure P6510_OnAfterSetSourceSpec(var TrackingSpecification: Record "Tracking Specification"; var CurrTrackingSpecification: Record "Tracking Specification"; var AvailabilityDate: Date; var BlockCommit: Boolean; FunctionsDemandVisible: Boolean; FunctionsSupplyVisible: Boolean; var QtyToHandleBaseEditable: Boolean; var QuantityBaseEditable: Boolean; var InsertIsBlocked: Boolean)
    begin
        //-001
        CurrTrackingSpecification."Net Weight Container" := TrackingSpecification."Net Weight Container";
        CurrTrackingSpecification."Gross Weight Container" := TrackingSpecification."Gross Weight Container";
        CurrTrackingSpecification."Net Weight Rest" := TrackingSpecification."Net Weight Rest";
        CurrTrackingSpecification."Gross Weight Rest" := TrackingSpecification."Gross Weight Rest";
        // CurrTrackingSpecification."No. of Units" := TrackingSpecification."No. of Units";
        //+001
    end;

    [EventSubscriber(ObjectType::Page, 6510, 'OnBeforeAddToGlobalRecordSet', '', false, false)]
    local procedure P6510_OnBeforeAddToGlobalRecordSet(var TrackingSpecification: Record "Tracking Specification"; EntriesExist: Boolean; CurrentSignFactor: Integer; var TempTrackingSpecification: Record "Tracking Specification" temporary)
    begin
        //-001
        TrackingSpecification."Net Weight Container" := TempTrackingSpecification."Net Weight Container";
        TrackingSpecification."Gross Weight Container" := TempTrackingSpecification."Gross Weight Container";
        TrackingSpecification."Net Weight Rest" := TempTrackingSpecification."Net Weight Rest";
        TrackingSpecification."Gross Weight Rest" := TempTrackingSpecification."Gross Weight Rest";
        // TrackingSpecification."No. of Units" := TempTrackingSpecification."No. of Units";
        //+001
    end;



    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnAfterCalculate', '', false, false)]
    // local procedure OnAfterCalculate(ProdOrderLine: Record "Prod. Order Line"; var ErrorOccured: Boolean)
    // var
    //     MovReserva: Record "Reservation Entry";
    //     NumMov: Integer;
    //     recProdOrderLine: Record 5406;
    //     ProductionOrder: Record "Production Order";
    //     LotNo: Code[20];
    // begin
    //     ProductionOrder.SetRange(Status, ProdOrderLine.Status);
    //     ProductionOrder.SetRange("No.", ProdOrderLine."Prod. Order No.");
    //     ProductionOrder.FindFirst();
    //     LotNo := ProductionOrder."Lot No.";

    //     MovReserva.RESET;
    //     IF MovReserva.FINDLAST THEN
    //         NumMov := MovReserva."Entry No." + 1;

    //     MovReserva.INIT;
    //     MovReserva."Entry No." := NumMov;
    //     MovReserva.Positive := TRUE;
    //     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
    //     MovReserva.VALIDATE("Source Type", 5406);
    //     MovReserva.VALIDATE("Source Subtype", 3);
    //     MovReserva.VALIDATE("Source ID", ProdOrderLine."Prod. Order No.");
    //     MovReserva.VALIDATE("Source Prod. Order Line", ProdOrderLine."Line No.");
    //     MovReserva.VALIDATE("Item No.", ProdOrderLine."Item No.");
    //     MovReserva.VALIDATE("Variant Code", ProdOrderLine."Variant Code");
    //     MovReserva.VALIDATE("Location Code", ProdOrderLine."Location Code");
    //     MovReserva.VALIDATE("Quantity (Base)", (ROUND(ProdOrderLine.Quantity * ProdOrderLine."Qty. per Unit of Measure", 0.00001)));
    //     MovReserva.VALIDATE("Lot No.", LotNo);
    //     MovReserva."Creation Date" := WORKDATE;
    //     MovReserva."Expected Receipt Date" := WORKDATE;
    //     MovReserva."Created By" := USERID;
    //     MovReserva.INSERT;
    // end;

    [EventSubscriber(ObjectType::Page, Page::"Warehouse Shipment", 'OnBeforeActionEvent', 'P&ost Shipment', false, false)]
    local procedure Pg7335_OnAfterRelease(var Rec: Record "Warehouse Shipment Header")
    var
        WarehouseLine: Record "Warehouse Shipment Line";
        Packing: Record "Cab. Pre-Packing List";
        Text001: Label 'Sales must have packing';
        Text002: Label 'Sales must have Item Type';
        Text003: Label 'Batch %1 does not have the quality required in Product Type %2';
        Text004: Label 'Cannot consume batch %1 in the state it is in (%2)';
        Text005: Label 'Cannot consume batch %1 since the retest date has expired';
        Text006: Label 'Batch %1 cannot be consumed since it does not have any associated quality';
        SalesLine: Record "Sales Line";
        ItemType: Record "Tipo  Producto";
        ReservEntry: Record 337;
        InfoLote: Record "Lot No. Information";
        Calidades: Record "Calidades por lote LIMS";
        BoolEncontrado: Boolean;
        BoolDisponible: Boolean;
        Status: Record "Lot-/ Serial No. Status";
        AuxText: Text;
        intaux: Integer;
        ManufSetup: Record "Manufacturing Setup";

    begin
        //MIRA A VER SI TIENE PACKING SI ES UN PEDIDO
        WarehouseLine.Get(Rec."No.", 10000);
        if WarehouseLine."Source Document" = WarehouseLine."Source Document"::"Sales Order" then begin
            Packing.SetRange(Packing."Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
            Packing.SetRange("Nº Pedido", WarehouseLine."Source No.");
            if not Packing.FindFirst() then
                Error(Text001);

            //PEDIDO DE COMPRA DEBE TENER ITEM TYPE
            SalesLine.get(SalesLine."Document Type"::Order, WarehouseLine."Source No.", 10000);

            //MIRA A VER QUE LOS LOTES DEL SEGUIMIENTO SON DE LA CALIDAD QUE TIENE QUE TENER
            if SalesLine."Item Type" <> '' then begin
                ItemType.SetRange("Item Type", SalesLine."Item Type");
                ItemType.FindFirst();
                ReservEntry.SetRange("Item No.", WarehouseLine."Item No.");
                ReservEntry.SetRange("Source ID", WarehouseLine."Source No.");
                ManufSetup.Get();
                if ReservEntry.FindSet() then begin
                    repeat
                        //MIRA SI EL LOTE TIENE ACTIVADO EL BOOL DE CONSUMO MANUFACTURING SEGÚN EL ESTADO
                        InfoLote.SetRange("Item No.", ReservEntry."Item No.");
                        InfoLote.SetRange("Lot No.", ReservEntry."Lot No.");
                        InfoLote.SetRange("Variant Code", ReservEntry."Variant Code");
                        InfoLote.FindFirst();
                        if InfoLote."Retest Date" < WorkDate() then
                            Error(Text005, ReservEntry."Lot No.");
                        Status.get(InfoLote.Status);
                        if InfoLote.Status <> '2' then
                            Error(Text004, ReservEntry."Lot No.", Status.Description);


                        if SalesLine."Item Type" <> '' then begin
                            //MIRA SI EXISTE LAS CALIDADES
                            Calidades.reset();
                            Calidades.SetRange("Item No.", ReservEntry."Item No.");
                            Calidades.SetRange("Lot No.", ReservEntry."Lot No.");
                            Calidades.SetRange("Variant Code", ReservEntry."Variant Code");
                            if Calidades.FindSet() then begin
                                intaux := Text.StrLen(ItemType."Item Type");
                                if intaux <> 0 then
                                    intaux := intaux - 2;
                                AuxText := Text.DelStr(ItemType."Item Type", 1, intaux);
                                repeat
                                    if Calidades.Calidad = AuxText then
                                        BoolEncontrado := true;
                                until Calidades.Next() = 0;
                                if BoolEncontrado = false then
                                    Error(Text003, ReservEntry."Lot No.", ItemType."Item Type");
                            end
                            else begin
                                if not ManufSetup."Sin calidades" then
                                    Error(Text006);
                            end;
                        end;

                    until ReservEntry.Next() = 0;
                end;
            end;
        end;

    end;


    procedure CambiarCamposMovimientoProducto(InfoLote: Record "Lot No. Information")
    var
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        ItemLedgEntry.SetRange("Item No.", InfoLote."Item No.");
        ItemLedgEntry.SetRange("Lot No.", InfoLote."Lot No.");
        ItemLedgEntry.SetRange("Variant Code", InfoLote."Variant Code");
        ItemLedgEntry.SetRange(Open, true);
        if ItemLedgEntry.FindSet() then begin
            repeat
                ItemLedgEntry."Retest Date" := InfoLote."Retest Date";
                // ItemLedgEntry."Posting Date" := InfoLote."Fecha de creación";
                ItemLedgEntry.Status := InfoLote.Status;
                ItemLedgEntry."Producto en homologación" := InfoLote."En Homologación";
                ItemLedgEntry.Modify();
            until ItemLedgEntry.Next() = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Consumption Journal", 'OnBeforeActionEvent', 'P&ost', false, false)]
    local procedure Pg7335_OnBeforeActionEvent_Post(var Rec: Record "Item Journal Line")
    var
        Lot: Record "Lot No. Information";
        Text001: Label 'Can''t post because the batch is not available';
        Text002: Label 'Can''t register due to retest date';
        Text003: Label 'Can''t post because batch %1 of item %2 is not available';
        Text004: Label 'There is no state';
        Text005: Label 'Batch %1 of product %2 and variant %3 was not found on line %4';
        ItemJnlLine: Record "Item Journal Line";
        Estado: Record "Lot-/ Serial No. Status";
        Item: Record Item;
        VarText: Text;
        Location: Record Location;
    begin
        //COMPROBACIÓN DE QUE TODAS LAS LÍNEAS QUE SE ESTÁN INTENTANDO REGISTRAR TIENE EL LOTE EN DISPONIBLE
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", 'CONSUMO');
        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.SetRange("Document No.", Rec."Document No.");
        if ItemJnlLine.FindSet() then begin
            repeat
                Location.Reset();
                Location.get(ItemJnlLine."Location Code");
                if Location."Control consumo" then
                    Error(Text003, Location.Code);
                if Item.get(ItemJnlLine."Item No.") then begin
                    if Item."Item Tracking Code" <> 'SIN LOTE' then begin
                        Lot.Reset();
                        Lot.SetRange("Lot No.", ItemJnlLine."Num Lote");
                        Lot.SetRange("Variant Code", ItemJnlLine."Variant Code");
                        Lot.SetRange("Item No.", ItemJnlLine."Item No.");
                        if Lot.FindFirst() then begin
                            Estado.Reset();
                            Estado.SetRange(Code, Lot.Status);
                            if Estado.FindFirst() then begin
                                if not Estado."Consumo Manufacturing" then
                                    Error(Text001, Lot."Lot No.", ItemJnlLine."Item No.")
                            end
                            else
                                Error(Text004);
                            if Item."Gestionar con LIMS" then begin
                                if Item."Clasificación" <> Item."Clasificación"::PI then begin
                                    VarText := Lot."Lot No.";
                                    if not VarText.StartsWith('RT') then begin
                                        if Lot."Retest Date" <> 0D then begin
                                            if Lot."Retest Date" < WorkDate() then
                                                Error(Text002, Lot."Lot No.", ItemJnlLine."Item No.");
                                        end;
                                    end;
                                end;
                            end;
                        end
                        else
                            Error(Text005, ItemJnlLine."Num Lote", ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ItemJnlLine."Line No.");
                    end;
                end;
            until ItemJnlLine.Next() = 0;
        end;
    end;

    //OnInitRecordOnBeforeAssignShipmentDate
    // [EventSubscriber(ObjectType::Table, 36, 'OnInitRecordOnBeforeAssignShipmentDate', '', false, false)]
    // local procedure Tab36_OnInitRecordOnBeforeAssignShipmentDate(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    // var

    // begin
    //     SalesHeader."Shipment Date" := 0D;
    //     IsHandled := true;
    // end;
    //OnAfterInitPostingNoSeries
    [EventSubscriber(ObjectType::Table, 36, 'OnAfterOnInsert', '', false, false)]
    local procedure Tab36_OnAfterInitPostingNoSeries(var SalesHeader: Record "Sales Header")
    var
        Series: Record "No. Series";
        NSeries: Record "No. Series Line";
        NSeries2: Record "No. Series Line";
        Utilizado: Code[30];
        LineNo: Integer;
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        //Rellenar el campo de Posting No.
        if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then
            SalesHeader."Posting No." := NoSeriesMgt.GetNextNo(SalesHeader."Posting No. Series", WORKDATE, TRUE);
    end;

    [EventSubscriber(ObjectType::Table, 5407, 'OnBeforeRoundExpectedQuantity', '', false, false)]
    local procedure T5407_OnBeforeRoundExpectedQuantity(var ProdOrderComponent: Record "Prod. Order Component"; var IsHandled: Boolean)
    VAR
        Item: record Item;
    begin
        IsHandled := TRUE;
        Item.Get(ProdOrderComponent."Item No.");
        ProdOrderComponent."Expected Quantity" := ROUND(ProdOrderComponent."Expected Quantity", Item."Rounding Precision", '=');
    end;



    [EventSubscriber(ObjectType::Codeunit, 5055, 'OnAfterUpdateCustomer', '', false, false)]
    local procedure Cdu6620_OnAfterUpdateCustomer(Contact: Record Contact; var ContBusRel: Record "Contact Business Relation"; var Customer: Record Customer)
    var
    begin
        Customer."CRM Contact Code" := Contact."CRM Contact Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, 5055, 'OnAfterUpdateVendor', '', false, false)]
    local procedure Cdu6620_OnAfterUpdateVendor(Contact: Record Contact; var ContBusRel: Record "Contact Business Relation"; var Vendor: Record Vendor)
    var
    begin
        Vendor."CRM Contact Code" := Contact."CRM Contact Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, 6500, 'OnCopyItemTracking3OnAfterTempReservEntryInsert', '', false, false)]
    local procedure cdu6500OnCopyItemTracking3OnAfterTempReservEntryInsert(var TempReservEntry: Record "Reservation Entry" temporary; ReservEntry: Record "Reservation Entry")
    var
        LotNoInformation: Record 6505;
    begin
        TempReservEntry."New Lot No." := TempReservEntry."Lot No.";
        IF LotNoInformation.GET(TempReservEntry."Item No.", TempReservEntry."Variant Code", TempReservEntry."Lot No.") THEN
            TempReservEntry."New Expiration Date" := LotNoInformation."Expiration Date";
        TempReservEntry.modify;
    end;

    //OnBeforeShowCheckCustMessage
    [EventSubscriber(ObjectType::Table, 381, 'OnBeforeShowCheckCustMessage', '', FALSE, FALSE)]
    LOCAL PROCEDURE Table381_OnBeforeShowCheckCustMessage(TextString: Text; var IsHandled: Boolean);
    var
        Text001: Label 'This VAT registration number has already been entered for the following customers:\ %1';
    begin
        Error(StrSubstNo(Text001, TextString));
    end;

    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeClosePage(var TrackingSpecification: Record "Tracking Specification"; var SkipWriteToDatabase: Boolean)
    // begin
    // end;
    [EventSubscriber(ObjectType::Page, 6510, 'OnBeforeClosePage', '', FALSE, FALSE)]
    local procedure Page6510_OnBeforeClosePage(var TrackingSpecification: Record "Tracking Specification"; var SkipWriteToDatabase: Boolean)
    var
        ProdOrder: Record "Production Order";
        ItemJnlLine: Record "Item Journal Line";
        Text001: Label 'To see the batch change you must refresh the page (F5)';
    begin
        ProdOrder.Reset();
        ProdOrder.SetRange("No.", TrackingSpecification."Source ID");
        if ProdOrder.FindFirst() then begin
            if ProdOrder."Lot No." <> TrackingSpecification."Lot No." then begin
                ProdOrder."Lot No." := TrackingSpecification."Lot No.";
                ProdOrder.Modify();
                Message(Text001);
            end;
        end;

        if TrackingSpecification."Source Type" = 83 then begin
            ItemJnlLine.Reset();
            ItemJnlLine.SetRange("Journal Template Name", TrackingSpecification."Source ID");
            ItemJnlLine.SetRange("Journal Batch Name", TrackingSpecification."Source Batch Name");
            ItemJnlLine.SetRange("Line No.", TrackingSpecification."Source Ref. No.");
            if ItemJnlLine.FindFirst() then begin
                if ItemJnlLine."Num Lote" <> TrackingSpecification."Lot No." then begin
                    //ItemJnlLine."Lot No." := TrackingSpecification."Lot No.";
                    ItemJnlLine."Num Lote" := TrackingSpecification."Lot No.";
                    ItemJnlLine.Modify();
                    //Message('Para poder ver el cambio de lote debe actualizar la página (F5)');
                end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeValidatePostCode', '', FALSE, FALSE)]
    local procedure Table222_OnBeforeValidatePostCode(ShipToAddress: Record "Ship-to Address"; var PostCodeRec: Record "Post Code")
    var
        Text001: Label 'Has not been linked to any zip code in the existing table';
        Text002: Label 'The Code must be established first. country/region';
    begin
        PostCodeRec.Reset();
        PostCodeRec.SetRange(Code, ShipToAddress."Post Code");
        if not PostCodeRec.FindFirst() then
            Error(Text001);
        if ShipToAddress."Country/Region Code" = '' then
            Error(Text002);
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeLookupPostCode', '', FALSE, FALSE)]
    local procedure Table222_OnBeforeLookupPostCode(ShipToAddress: Record "Ship-to Address"; var PostCodeRec: Record "Post Code")
    var
    begin
        ShipToAddress.TestField("Country/Region Code");
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnBeforeSalesLineInsert', '', FALSE, FALSE)]
    local procedure OnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header")
    begin
        if SalesLine.Type <> SalesLine.Type::" " then begin
            SalesLine.Validate("Unit Price", TempSalesLine."Unit Price");
            SalesLine.Validate("Item Type", TempSalesLine."Item Type");
            SalesLine.Validate("Pallet Code", TempSalesLine."Pallet Code");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 86, 'OnBeforeDeleteSalesQuote', '', FALSE, FALSE)]
    local procedure Cod86_OnBeforeDeleteSalesQuote(var IsHandled: Boolean; var OrderSalesHeader: Record "Sales Header"; var QuoteSalesHeader: Record "Sales Header"; var SalesQuoteLine: Record "Sales Line")
    var
        Editarfactboxrequerimientos: Record "Editar factbox requerimientos";
        Editarfactboxrequerimientos2: Record "Editar factbox requerimientos";
    begin
        IF Editarfactboxrequerimientos.GET(QuoteSalesHeader."Document Type", QuoteSalesHeader."No.") THEN BEGIN
            Editarfactboxrequerimientos2.INIT;
            Editarfactboxrequerimientos2."Document Type" := OrderSalesHeader."Document Type";
            Editarfactboxrequerimientos2."No." := OrderSalesHeader."No.";
            Editarfactboxrequerimientos2."Warehouse Req New" := Editarfactboxrequerimientos."Warehouse Req New";
            Editarfactboxrequerimientos2."Logistics Req New" := Editarfactboxrequerimientos."Logistics Req New";
            Editarfactboxrequerimientos2."QC Req New" := Editarfactboxrequerimientos."QC Req New";
            Editarfactboxrequerimientos2."Client Remarks" := Editarfactboxrequerimientos."Client Remarks";
            IF NOT Editarfactboxrequerimientos2.INSERT THEN
                Editarfactboxrequerimientos2.MODIFY;
            Editarfactboxrequerimientos.DELETE;
        END;

        OrderSalesHeader."Client Remarks" := QuoteSalesHeader."Client Remarks";
        OrderSalesHeader."Logistic Request" := QuoteSalesHeader."Logistic Request";
        OrderSalesHeader."Laboratoy Request" := QuoteSalesHeader."Laboratoy Request";
        OrderSalesHeader."Location Request" := QuoteSalesHeader."Location Request";
        OrderSalesHeader.Modify();

    end;

    [EventSubscriber(ObjectType::Codeunit, 86, 'OnAfterInsertSalesOrderHeader', '', FALSE, FALSE)]
    local procedure Cod86_OnAfterInsertSalesOrderHeader(var SalesOrderHeader: Record "Sales Header"; SalesQuoteHeader: Record "Sales Header")
    var
        Editarfactboxrequerimientos: Record "Editar factbox requerimientos";
        Editarfactboxrequerimientos2: Record "Editar factbox requerimientos";
    begin
        IF Editarfactboxrequerimientos.GET(SalesQuoteHeader."Document Type", SalesQuoteHeader."No.") THEN BEGIN
            Editarfactboxrequerimientos2.INIT;
            Editarfactboxrequerimientos2."Document Type" := SalesOrderHeader."Document Type";
            Editarfactboxrequerimientos2."No." := SalesOrderHeader."No.";
            Editarfactboxrequerimientos2."Warehouse Req New" := Editarfactboxrequerimientos."Warehouse Req New";
            Editarfactboxrequerimientos2."Logistics Req New" := Editarfactboxrequerimientos."Logistics Req New";
            Editarfactboxrequerimientos2."QC Req New" := Editarfactboxrequerimientos."QC Req New";
            Editarfactboxrequerimientos2."Client Remarks" := Editarfactboxrequerimientos."Client Remarks";
            IF NOT Editarfactboxrequerimientos2.INSERT THEN
                Editarfactboxrequerimientos2.MODIFY;
            Editarfactboxrequerimientos.DELETE;
        END;

        SalesOrderHeader."Client Remarks" := SalesQuoteHeader."Client Remarks";
        SalesOrderHeader."Logistic Request" := SalesQuoteHeader."Logistic Request";
        SalesOrderHeader."Laboratoy Request" := SalesQuoteHeader."Laboratoy Request";
        SalesOrderHeader."Location Request" := SalesQuoteHeader."Location Request";
        SalesOrderHeader.Modify();

    end;

    [EventSubscriber(ObjectType::Codeunit, 7000005, 'OnBeforeSplitPurchInvCloseEntry', '', FALSE, FALSE)]
    local procedure OnBeforeSplitPurchInvCloseEntry(var GenJournalLine: Record "Gen. Journal Line"; PurchaseHeader: Record "Purchase Header")
    begin
        GenJournalLine.Description := PurchaseHeader."Posting Description";
    end;



    [EventSubscriber(ObjectType::Codeunit, 12, 'OnBeforePostVend', '', FALSE, FALSE)]
    local procedure OnBeforePostVend(var GenJournalLine: Record "Gen. Journal Line")
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        if GenJournalLine."Document Type" = GenJournalLine."Document Type"::bill then begin
            VendorLedgerEntry.reset;
            VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::Invoice);
            VendorLedgerEntry.setrange("Document No.", GenJournalLine."Document No.");
            if VendorLedgerEntry.findlast then
                GenJournalLine.Description := VendorLedgerEntry.Description;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 6501, 'OnAssistEditTrackingNoOnBeforeSetSources', '', FALSE, FALSE)]
    local procedure OnAssistEditTrackingNoOnBeforeSetSources(var TempTrackingSpecification: Record "Tracking Specification" temporary; var TempGlobalEntrySummary: Record "Entry Summary" temporary; var MaxQuantity: Decimal);
    var
        Infolote: Record "Lot No. Information";
    begin
        if TempGlobalEntrySummary.FindSet() then begin
            repeat
                Infolote.Reset();
                Infolote.SetRange("Item No.", TempTrackingSpecification."Item No.");
                Infolote.SetRange("Lot No.", TempGlobalEntrySummary."Lot No.");
                if Infolote.FindFirst() then begin
                    TempGlobalEntrySummary.Status := Infolote."Status Description";
                    TempGlobalEntrySummary.Modify();
                end;
            until TempGlobalEntrySummary.Next() = 0;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, 90, 'OnBeforeItemJnlPostLine', '', FALSE, FALSE)]
    local procedure OnBeforeItemJnlPostLine(var ItemJournalLine: Record "Item Journal Line"; PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; var IsHandled: Boolean; WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseShipmentHeader: Record "Warehouse Shipment Header"; TempItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)" temporary; TempWarehouseReceiptHeader: Record "Warehouse Receipt Header" temporary; PurchInvHeader: Record "Purch. Inv. Header"; PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.")
    begin
        ItemJournalLine."Usuario RFID" := WhseReceiptHeader."Usuario RFID";
        if PurchaseHeader."Usuario RFID" <> '' then
            ItemJournalLine."Usuario RFID" := PurchaseHeader."Usuario RFID";

    end;

    /// --> INC0000142
    [EventSubscriber(ObjectType::Codeunit, 22, 'OnSetupSplitJnlLineOnBeforeCheckUseExpirationDates', '', FALSE, FALSE)]
    local procedure OnSetupSplitJnlLineOnBeforeCheckUseExpirationDates(var ItemJnlLine2: Record "Item Journal Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; Item: Record Item; var CalcExpirationDate: Date)
    var
        Text50001: Label 'Retest date is not reported in batch %1. Do you want to set the retest date?';
        Text50002: Label 'Process canceled by the user.';
        FechaRetestPage: Page "Fecha Retest";
    begin
        if ItemJnlLine2."Entry Type" = ItemJnlLine2."Entry Type"::Purchase then begin
            if TempTrackingSpecification."Retest Date" = 0D then begin
                if Confirm(StrSubstNo(Text50001, TempTrackingSpecification."Lot No."), TRUE) then begin
                    //AÑADIR FECHA RETEST
                    Commit();
                    FechaRetestPage.SetVisibility();
                    if FechaRetestPage.RunModal() = Action::OK then begin
                        TempTrackingSpecification."Retest Date" := FechaRetestPage.GetDate();
                        TempTrackingSpecification.Modify();
                    end;

                end;
            end;
        end;
    end;
    /// <-- INC0000142

    ////- INC0000121
    [EventSubscriber(ObjectType::Codeunit, 1222, 'OnAfterCreateTempJnlLines', '', FALSE, FALSE)]
    local procedure cdu1222_OnAfterCreateTempJnlLines(var FromGenJnlLine: Record "Gen. Journal Line"; var TempGenJnlLine: Record "Gen. Journal Line" temporary)
    var
        VendLedgEntry: record "Vendor Ledger Entry";
    begin

        TempGenJnlLine.Reset();
        if TempGenJnlLine.FindSet then
            repeat
                if TempGenJnlLine."Account Type" = TempGenJnlLine."Account Type"::Vendor then begin

                    if VendLedgEntry.GET(TempGenJnlLine."Line No.") THEN BEGIN
                        TempGenJnlLine.Description := VendLedgEntry."External Document No.";
                        TempGenJnlLine.MODIFY;
                    END;
                end;
            until TempGenJnlLine.Next() = 0;
    end;
    //// + INC0000121

    //-->INC0000198
    [EventSubscriber(ObjectType::Table, 5050, 'OnAfterCreateCustomer', '', FALSE, FALSE)]
    local procedure OnAfterCreateCustomer(var Contact: Record Contact; var Customer: Record Customer)
    var
        Text001: Label 'Customer with number %1 has been created';
    begin
        Message(Text001, Customer."No.");
    end;
    //<--INC0000198

    [EventSubscriber(ObjectType::Table, 5050, 'OnAfterCreateVendor', '', FALSE, FALSE)]
    local procedure OnAfterCreateVendor(var Contact: Record Contact; var Vendor: Record Vendor)
    var
        Text001: Label 'Supplier with number %1 has been created';
    begin
        Message(Text001, Vendor."No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, 86, 'OnAfterInsertSalesOrderLine', '', false, false)]
    local procedure OnAfterInsertSalesOrderLine(var SalesOrderLine: Record "Sales Line"; SalesOrderHeader: Record "Sales Header"; SalesQuoteLine: Record "Sales Line"; SalesQuoteHeader: Record "Sales Header")
    var
        PalletsPerShipment: Record "Pallets per shipment";
        ItemVariant: Record "Item Variant";
    begin

        PalletsPerShipment.Reset();
        PalletsPerShipment.SetRange("Transport Method", SalesOrderHeader."Transport Method");
        if PalletsPerShipment.FindFirst() then
            SalesOrderLine."Pallet Code" := PalletsPerShipment."Pallet Code";

        if ItemVariant.Get(SalesOrderLine."No.", SalesOrderLine."Variant Code") then begin
            if SalesOrderLine.Quantity / ItemVariant."Cdad. por envase" <= 2 then begin
                PalletsPerShipment.Reset();
                PalletsPerShipment.SetRange("Small Pallet", true);
                if PalletsPerShipment.FindFirst() then
                    SalesOrderLine."Pallet Code" := PalletsPerShipment."Pallet Code";
            end;
        end;
        SalesOrderLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, 1221, 'OnFillExportBufferOnBeforeInsertPaymentExportData', '', false, false)]
    local procedure OnFillExportBufferOnBeforeInsertPaymentExportData(var PaymentExportData: Record "Payment Export Data"; var TempGenJnlLine: Record "Gen. Journal Line" temporary)
    begin
        PaymentExportData.AddRemittanceText(TempGenJnlLine."External Document No.");
    end;

    [EventSubscriber(ObjectType::Table, 156, 'OnBeforeOnInsert', '', false, false)]
    local procedure OnBeforeOnInsert(var Resource: Record Resource; var IsHandled: Boolean; var xResource: Record Resource)
    var
        PagRFID: Page 50288;
        RFID: Record "Usuarios RFID";
        Text001: Label 'Do you want to create a person type resource associated with an RFID?';
    begin
        //MENSAJE DE SI QUIERE CREAR USUARIO DESDE RFID
        IF CONFIRM(Text001, TRUE) THEN BEGIN
            if PagRFID.RunModal() = Action::OK then begin
                //RELLENAR DATOS CON LOS DEL RFID
                Resource.Type := Resource.Type::Person;
                Resource.Name := PagRFID.GetFullName();
                Resource."No." := PagRFID.GetID();
                Resource."Job Title" := PagRFID.GetDept();
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 156, 'OnBeforeValidateNo', '', false, false)]
    local procedure OnBeforeValidateNo(var Resource: Record Resource; xResource: Record Resource; var IsHandled: Boolean)
    var
        PagRFID: Page 50288;
        RFID: Record "Usuarios RFID";
        Text001: Label 'Do you want to create a person type resource associated with an RFID?';
    begin
        IF CONFIRM(Text001, TRUE) THEN BEGIN
            if PagRFID.RunModal() = Action::OK then begin
                //RELLENAR DATOS CON LOS DEL RFID
                Resource.Type := Resource.Type::Person;
                Resource.Name := PagRFID.GetFullName();
                Resource."No." := PagRFID.GetID();
                Resource."Job Title" := PagRFID.GetDept();
            end;
        end;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, 64, 'OnRunAfterFilterSalesShpLine', '', false, false)]
    local procedure OnRunAfterFilterSalesShpLine(var SalesShptLine: Record "Sales Shipment Line"; SalesHeader: Record "Sales Header")
    begin
        SalesShptLine.SETRANGE("Incluido en factura", FALSE);
    end;

    [EventSubscriber(ObjectType::Codeunit, 64, 'OnAfterInsertLine', '', false, false)]
    local procedure OnAfterInsertLine(var SalesShptLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; SalesShptLine2: Record "Sales Shipment Line"; TransferLine: Boolean; var SalesHeader: Record "Sales Header")
    begin
        SalesShptLine2."Incluido en factura" := true;
        SalesShptLine2.modify;
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterDeleteEvent', '', false, false)]
    LOCAL PROCEDURE Table37_OnAfterDeleteEvent(VAR Rec: Record 37; RunTrigger: Boolean);
    var
        recShipmentLine: record "Sales Shipment Line";
    begin
        if Rec."Shipment No." <> '' then begin
            if recShipmentLine.GET(Rec."Shipment No.", Rec."Shipment Line No.") then begin
                recShipmentLine."Incluido en factura" := FALSE;
                recShipmentLine.modify;
            end;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, 99000773, 'OnAfterTransferBOMComponent', '', false, false)]
    local procedure OnAfterTransferBOMComponent(var ProdOrderLine: Record "Prod. Order Line"; var ProductionBOMLine: Record "Production BOM Line"; var ProdOrderComponent: Record "Prod. Order Component"; LineQtyPerUOM: Decimal; ItemQtyPerUOM: Decimal)
    var
        ProdOrder: record "Production Order";
        ProdStrucLine: record "Production Structure Line M";
        ProdBOMLineLevel1: record "Production BOM Line";
        ProdOrderComponentInsertado: Record "Prod. Order Component";
        blnEncontrado: boolean;
    begin
        if ProdOrderComponent.Position = '' then begin
            ProdOrder.GET(ProdOrderLine.Status, ProdOrderLine."Prod. Order No.");
            if ProductionBOMLine."Production BOM No." <> ProdOrderLine."Production BOM No." then begin
                ProdBOMLineLevel1.reset;
                ProdBOMLineLevel1.setrange("Production BOM No.", ProdOrderLine."Production BOM No.");
                ProdBOMLineLevel1.setrange("Version Code", ProdOrderLine."Production BOM Version Code");
                ProdBOMLineLevel1.setrange("No.", ProductionBOMLine."Production BOM No.");
                if ProdBOMLineLevel1.findfirst then begin
                    if ProdBOMLineLevel1.count = 1 then
                        ProdOrderComponent.position := ProdBOMLineLevel1.position;
                    if ProdBOMLineLevel1.count > 1 then begin
                        repeat
                            ProdOrderComponentInsertado.reset;
                            ProdOrderComponentInsertado.setrange(Status, ProdOrderLine.Status);
                            ProdOrderComponentInsertado.setrange("Prod. Order No.", ProdOrderLine."Prod. Order No.");
                            ProdOrderComponentInsertado.setrange("Prod. Order Line No.", ProdOrderLine."Line No.");
                            ProdOrderComponentInsertado.setrange("Item No.", ProdOrderComponent."Item No.");
                            ProdOrderComponentInsertado.setrange(position, ProdBOMLineLevel1.position);
                            if ProdOrderComponentInsertado.isempty then begin
                                ProdOrderComponent.position := ProdBOMLineLevel1.position;
                                blnEncontrado := true;
                            end;
                        until (ProdBOMLineLevel1.next = 0) or blnEncontrado;
                    end
                end;


            end;


        end;

    end;


    [EventSubscriber(ObjectType::Codeunit, 5407, 'OnBeforeCheckBeforeFinishProdOrder', '', false, false)]
    local procedure OnBeforeCheckBeforeFinishProdOrder(var ProductionOrder: Record "Production Order"; var IsHandled: Boolean)
    var
        Text001: Label 'The OPs weighings are not finalized. Do you confirm that you want to continue?';
        Text002: Label 'Canceled process';
    begin
        If ProductionOrder."Lote Finalizado" = 0 then begin
            IF CONFIRM(Text001, TRUE) THEN BEGIN
                if ProductionOrder."Lote Finalizado" = 0 then begin
                    ProductionOrder."Lote Finalizado" := 1;
                    ProductionOrder.Modify();
                end;
            end
            else begin
                Error(Text002);
            end;
        end;
    end;


    procedure TraerLineasResiduos(codPrmNoFactura: Code[20]);

    VAR
        PurchHeader: Record "Purchase Header";
        DiarioResiduos: record 50110;
        pagTraerLinResiduos: page 50087;
    begin


        PurchHeader.GET(PurchHeader."Document Type"::Invoice, codPrmNoFactura);
        PurchHeader.TestField("Document Type", PurchHeader."Document Type"::Invoice);
        PurchHeader.TestField(Status, PurchHeader.Status::Open);

        DiarioResiduos.SetCurrentKey(Vendor);
        DiarioResiduos.SetRange(Vendor, PurchHeader."Buy-from Vendor No.");
        DiarioResiduos.SetRange("Invoice No.", '');
        DiarioResiduos.SetRange("Send it", true);

        pagTraerLinResiduos.SetTableView(DiarioResiduos);
        pagTraerLinResiduos.SetFactura(codPrmNoFactura);
        pagTraerLinResiduos.LookupMode := true;
        if pagTraerLinResiduos.RunModal <> ACTION::Cancel then;

    end;

    procedure CreateInvLines(var PurchRcptLine2: Record "Waste Shipment Line New"; codPrmNoFactura: Code[20])
    var
        TransferLine: Boolean;
        PrepmtAmtToDeductRounding: Decimal;
        IsHandled: Boolean;
        ShowDifferentPayToVendMsg: Boolean;
        PurchLine: record "Purchase Line";
        PurchHeader: Record "Purchase Header";
        NextLineNo: integer;
    begin
        PurchHeader.GET(PurchHeader."Document Type"::Invoice, codPrmNoFactura);
        PurchLine.Reset();
        PurchLine.SetRange("Document Type", PurchHeader."Document Type");
        PurchLine.SetRange("Document No.", PurchHeader."No.");
        if PurchLine.Find('+') then
            NextLineNo := PurchLine."Line No." + 10000
        else
            NextLineNo := 10000;


        with PurchRcptLine2 do begin
            if Find('-') then begin

                repeat
                    PurchLine.Init();
                    PurchLine."Line No." := NextLineNo;
                    PurchLine."Document Type" := PurchHeader."Document Type";
                    PurchLine."Document No." := codPrmNoFactura;
                    PurchLine.Insert(true);
                    PurchLine.Type := PurchLine.Type::Item;
                    PurchLine.validate("No.", PurchRcptLine2.Item);
                    if PurchRcptLine2."Variant Code" <> '' then
                        PurchLine.validate("Variant Code", PurchRcptLine2."Variant Code");
                    PurchLine.validate(Quantity, PurchRcptLine2.Quantity);
                    purchline."Waste Doc. No." := purchrcptline2."Document No.";
                    purchline."Waste Doc. Line No." := purchrcptline2."Line No.";
                    PurchLine.modify;
                    NextLineNo := NextLineNo + 10000;
                until Next() = 0;

            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5612, 'OnAfterValidateEvent', 'FA Posting Group', FALSE, FALSE)]
    LOCAL PROCEDURE Table5612_OnAfterValidate_ShipToCode(VAR Rec: Record 5612; VAR xRec: Record 5612; CurrFieldNo: Integer);
    VAR
        ShipToAddr: Record 222;
        blnChanged: Boolean;
        GLSetup: Record 98;
        Cust: Record 18;

        AF: Record "Fixed Asset";
    BEGIN
        if AF.Get(Rec."FA No.") then begin
            AF."FA Posting Group" := Rec."FA Posting Group";
            AF.Modify();
        end;
    END;


    //OnBeforeValidateExpectedReceiptDate
    [EventSubscriber(ObjectType::Table, 38, 'OnBeforeValidateExpectedReceiptDate', '', FALSE, FALSE)]
    LOCAL PROCEDURE Table38_OnBeforeValidateExpectedReceiptDate(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CallingFieldNo: Integer; var IsHandled: Boolean);
    VAR
        PurchaseLine: Record "Purchase Line";
    BEGIN
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet() then begin
            repeat
                PurchaseLine."Expected Receipt Date" := PurchaseHeader."Expected Receipt Date";
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;
        end;
    END;

    [EventSubscriber(ObjectType::Codeunit, 91, 'OnBeforeOnRun', '', FALSE, FALSE)]
    LOCAL PROCEDURE Codeunit91_OnBeforeOnRun(var PurchaseHeader: Record "Purchase Header");
    VAR
        Text0001: Label 'You cannot register the invoice if the Vendor invoice No field is not filled in.';
    BEGIN
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then begin
            if PurchaseHeader."Vendor Invoice No." = '' then
                Error(Text0001);
        end;
    END;


    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeOnRun(var PurchaseHeader: Record "Purchase Header")
    // begin
    // end; OnCopyJobTasksOnBeforeTargetJobTaskInsert

    [EventSubscriber(ObjectType::Codeunit, 1006, 'OnCopyJobTasksOnBeforeTargetJobTaskInsert', '', FALSE, FALSE)]
    LOCAL PROCEDURE Codeunit1006_OnCopyJobTasksOnBeforeTargetJobTaskInsert(SourceJobTask: Record "Job Task"; var IsHandled: Boolean; var TargetJobTask: Record "Job Task");
    VAR
        Text0001: Label 'You cannot register the invoice if the Vendor invoice No field is not filled in.';
        JobTask: Record "Job Task";
    BEGIN
        //MIRAR SI EXISTE YA ESA TAREA
        JobTask.Reset();
        JobTask.SetRange("Job No.", TargetJobTask."Job No.");
        JobTask.SetRange("Job Task No.", TargetJobTask."Job Task No.");
        if JobTask.FindFirst() then
            IsHandled := true;
    END;


    // [EventSubscriber(ObjectType::Table, 37, 'OnAfterInitOutstanding', '', FALSE, FALSE)]
    // local procedure OnAfterInitOutstanding(var SalesLine: Record "Sales Line")
    // var
    //     SalesShipmentLine: Record "Sales Shipment Line";
    //     QtySent : Decimal;
    // begin
    //     // PARA PEDIDOS QUE SE HA HECHO UN ABONO Y NO CALCULA CORRECTAMENTE EL CAMPO
    //     // OUTSANTING QUANTITY DIFERENTE DE 0 PERO TIENE LÍNEA DE ALBARÁN CREADA
    //     if SalesLine.Quantity <> 0 then begin
    //         if SalesLine."Outstanding Quantity" <> 0 then begin
    //             SalesShipmentLine.Reset();
    //             SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
    //             SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");

    //             if SalesShipmentLine.FindSet() then begin
    //                 repeat
    //                     QtySent += SalesShipmentLine.Quantity;
    //                 until SalesShipmentLine.Next() = 0;
    //             end;

    //             if QtySent <> 0 then
    //                 SalesLine."Completely Shipped" := true;
    //         end;
    //         // SI OUTSTANDING = 0, YA ESTABA MARCADO Y NO HACEMOS NADA
    //     end;
    // end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInitOutstanding', '', false, false)]
    local procedure OnAfterInitOutstanding(var SalesLine: Record "Sales Line")
    var
        SalesShipmentLine: Record "Sales Shipment Line";
        QtySent: Decimal;
        QtyReturned: Decimal;
        CabSales: Record "Sales Header";
        RepPrueba: Report 292;
    begin
        // Regla de negocio propia: el estándar no es fiable en este flujo
        // if SalesLine.Quantity = 0 then begin
        //     SalesLine."Completely Shipped" := false;
        //     exit;
        // end;

        QtySent := 0;
        QtyReturned := 0;

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        SalesShipmentLine.SetCurrentKey("Order No.", "Order Line No.");

        if SalesLine."Document Type" = SalesLine."Document Type"::Order then begin
            if SalesShipmentLine.FindSet() then
                repeat
                    if SalesShipmentLine."Quantity Invoiced" > 0 then
                        QtySent += SalesShipmentLine."Quantity Invoiced"
                    else
                        QtyReturned += Abs(SalesShipmentLine."Quantity Invoiced");
                until SalesShipmentLine.Next() = 0;

            // MARCAMOS EL CAMPO SI HAY ENVIO SIN REVERTIR TOTALMENTE
            if QtySent <> QtyReturned then begin
                if QtySent > QtyReturned then
                    SalesLine."Completely Shipped" := true
                else
                    SalesLine."Completely Shipped" := false;

                SalesLine.Modify();
            end;

            CabSales.Reset();
            if CabSales.get(CabSales."Document Type"::Order, SalesLine."Document No.") then
                Cabsales.CalcFields("Completely Shipped");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue Error Handler", 'OnAfterLogError', '', false, false)]
    local procedure AutoRecover(var JobQueueEntry: Record "Job Queue Entry")
    begin
        // Volver a poner la cola en estado Ready
        JobQueueEntry.Status := JobQueueEntry.Status::Ready;
        JobQueueEntry."Error Message" := '';
        JobQueueEntry.Modify();
    end;


    [EventSubscriber(ObjectType::Report, 292, 'OnPreReportOnBeforeCopySalesDoc', '', false, false)]
    local procedure OnPreReportOnBeforeCopySalesDoc(var CopyDocumentMgt: Codeunit "Copy Document Mgt."; DocType: Integer; DocNo: Code[20]; SalesHeader: Record "Sales Header"; CurrReportUseRequestPage: Boolean; IncludeHeader: Boolean; RecalculateLines: Boolean; ExactCostReversingMandatory: Boolean)
    var
        RecSalesHeader: Record "Sales Header";
        CopySalesDocument: Report "Copy Sales Document";
        Text001: Label 'Order %1 has already been assigned to invoice %2. Would you like to continue?';
        Text002: Label 'Process cancelled';
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
            RecSalesHeader.Reset();
            RecSalesHeader.SetRange(RecSalesHeader."Document Type", RecSalesHeader."Document Type"::Invoice);
            RecSalesHeader.SetRange("Nº pedido", DocNo);
            if RecSalesHeader.FindFirst() then begin
                IF not CONFIRM(Text001, TRUE, DocNo, RecSalesHeader."No.") then
                    Error(Text002);
            end;
        end;
    end;


}
