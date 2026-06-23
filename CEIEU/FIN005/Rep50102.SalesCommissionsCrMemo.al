report 50102 "Sales Commissions CrMemo"
{
    //Q17181 FIN005
    ApplicationArea = All;
    Caption = 'Sales Commissions';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/FIN005/Rep50102.SalesCommissionsCrMemo.rdlc';
    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            column(GLEntry_Entry; GLEntry."Entry No.") { }
            column(GLEntry_DocumentNo; "Document No.") { }
            column(GLEntry_PostingDate; "Posting Date") { }
            column(GLEntry_Amount; GLEntry.Amount) { }
            column(CompanyInformation_Name; CompanyInformation.Name) { }
            column(CompanyInformation_Address; CompanyInformation.Address + ' ' + CompanyInformation."Post Code" + ' ' + CompanyInformation.City + '(' + CompanyInformation.County + '-' + Country) { }
            column(CompanyInformation_Tel; 'Tel. ' + CompanyInformation."Phone No." + ' ' + CompanyInformation."Phone No. 2") { }
            column(CompanyInformation_Fax; 'Fax ' + CompanyInformation."Fax No.") { }
            column(CompanyInformation_VAT; 'VAT Nº ' + CompanyInformation."VAT Registration No.") { }
            column(CompanyInformation_Picture; CompanyInformation.Picture) { }
            column(CompanyInformation_RegistroMercantil; CompanyInformation."Registro mercantil") { }
            column(Vendor_Name; Vendor.Name) { }
            column(Vendor_Address; Vendor.Address) { }
            column(Vendor_City; Vendor.City + ' ' + Vendor."Post Code") { }
            column(Vendor_Country; VendorCountry) { }
            column(txtReminder; txtReminder) { }
            column(txtReminder2; txtReminder2) { }
            column(txtRevelant; txtRevelant) { }
            column(CommisionNo; CommisionNo) { }
            column(TotalCreditLbl; TotalCreditLbl) { }
            column(TotalDebitLbl; TotalDebitLbl) { }
            dataitem(InvoiceHeader; "Sales Cr.Memo Header")
            {
                DataItemLinkReference = GLEntry;
                column(Invoice_No; "No.") { }
                column(Invoice_AmountComSalesperson; "Amount Com. Salesperson") { }
                column(Invoice_Customer_Name; "Sell-to Customer Name") { }
                column(SalesInvoiceLine_ItemName; Item.Description) { }
                column(SalesInvoiceLine_Quantity; SalesCrMemoLine.Quantity * -1) { }
                column(SalesInvoiceLine_UoM; SalesCrMemoLine."Unit of Measure Code") { }
                column(FOB; Round(FOB, 0.01) * -1)
                {
                }
                column(CommissionPer; CommissionPer) { }
                column(CommissionerOthers; CommissionOthers) { }
                column(CommissionP; Commission) { }
                column(CommissionN; Commission * -1) { }
                column(CommissionPerOthers; CommissionPerOthers) { }
                column(Extras; Extras * -1) { }
                column(Invoice_External_Doc; InvoiceHeader."External Document No.") { }
                column(Invoice_PostingDate; InvoiceHeader."Posting Date") { }
                column(Divisa; Divisa) { }

                trigger OnPreDataItem()
                begin
                    InvoiceHeader.SetRange("No.", SalesInvHdrNo); //Sales Cr. Memo Header
                end;

                trigger OnAfterGetRecord() //Sales Cr. Memo Header
                var
                    SalesInvHeader2: Record "Sales Invoice Header";
                begin
                    InvoiceHeader.CalcFields("Amount Com. Salesperson");
                    CommissionPer := 0;
                    CommissionPerOthers := 0;
                    Commission := 0;
                    CommissionOthers := 0;
                    FOB := 0;
                    VendorCountry := '';

                    if (InvoiceHeader."Currency Code" = 'EUR') or (InvoiceHeader."Currency Code" = '') then
                        Divisa := 'EUR'
                    else
                        Divisa := 'US$';

                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetRange("Document No.", InvoiceHeader."No.");
                    SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::Item);
                    if SalesCrMemoLine.FindFirst() then begin
                        if SalesInvHeader2.Get(invoiceHeader."Corrected Invoice No.") then begin
                            SalesInvHeader2.CalcFields("Importe Seguro (Divisa)");
                            Extras := SalesInvHeader2."Importe Seguro (Divisa)" + SalesInvHeader2."Importe Flete (Divisa)";
                            FOB := SalesCrMemoLine."VAT Base Amount" - Extras;
                        end else
                            FOB := SalesCrMemoLine."VAT Base Amount";
                        //InvoiceHeader.CalcFields("Importe Seguro (Divisa)");
                        //FOB := SalesCrMemoLine."VAT Base Amount"; // - InvoiceHeader."Importe Seguro (Divisa)" - InvoiceHeader."Gastos Aduana Destino (Euros)" - InvoiceHeader."Importe Flete (Divisa)";
                        //Extras := InvoiceHeader."Importe Seguro (Divisa)" - InvoiceHeader."Gastos Aduana Destino (Euros)" - InvoiceHeader."Importe Flete (Divisa)";
                        //Extras := InvoiceHeader."Importe Seguro (Divisa)" + InvoiceHeader."Importe Flete (Divisa)";
                        //Extras := 0;
                        if SalesPerson = '1' then begin
                            if SalesPersonPurchaser.Get(SalesCrMemoLine."Salesperson Code") then
                                if Vendor.Get(SalesPersonPurchaser."Vendor No.") then;
                            CommissionPer := SalesCrMemoLine."% Commission Salesperson";
                            CommissionPerOthers := SalesCrMemoLine."% Commission 2nd Salesperson" + SalesCrMemoLine."% Commission 3rt Salesperson";
                            Commission := SalesCrMemoLine."Amount Com. Salesperson";
                            CommissionOthers := SalesCrMemoLine."Amount Com. 3rt Salesperson" + SalesCrMemoLine."Amount Com. 2nd Salesperson"
                        end;
                        if SalesPerson = '2' then begin
                            if SalesPersonPurchaser.Get(SalesCrMemoLine."2nd Salesperson Code") then
                                if Vendor.Get(SalesPersonPurchaser."Vendor No.") then;
                            CommissionPer := SalesCrMemoLine."% Commission 2nd Salesperson";
                            CommissionPerOthers := SalesCrMemoLine."% Commission Salesperson" + SalesCrMemoLine."% Commission 3rt Salesperson";
                            Commission := SalesCrMemoLine."Amount Com. 2nd Salesperson";
                            CommissionOthers := SalesCrMemoLine."Amount Com. Salesperson" + SalesCrMemoLine."Amount Com. 3rt Salesperson"
                        end;
                        if SalesPerson = '3' then begin
                            if SalesPersonPurchaser.Get(SalesCrMemoLine."3rt Salesperson Code") then
                                if Vendor.Get(SalesPersonPurchaser."Vendor No.") then;
                            CommissionPer := SalesCrMemoLine."% Commission 3rt Salesperson";
                            CommissionPerOthers := SalesCrMemoLine."% Commission Salesperson" + SalesCrMemoLine."% Commission 2nd Salesperson";
                            Commission := SalesCrMemoLine."Amount Com. 3rt Salesperson";
                            CommissionOthers := SalesCrMemoLine."Amount Com. Salesperson" + SalesCrMemoLine."Amount Com. 2nd Salesperson"
                        end;
                        FOB := FOB - Commission;
                    end;
                    if CountryRegion.Get(Vendor."Country/Region Code") then
                        VendorCountry := CountryRegion.Name;
                    if Item.Get(SalesCrMemoLine."No.") then;

                end;
            }
            trigger OnAfterGetRecord() //GLEntry
            begin
                CompanyInformation.Get();
                CompanyInformation.CalcFields(Picture);
                Country := '';

                if strpos(GLEntry."Document No.", '_') = 0 then
                    Error('El movimiento no pertenece a una comisión');

                SalesInvHdrNo := ConvertStr(GLEntry."Document No.", '_', ',');
                SalesPerson := SelectStr(2, SalesInvHdrNo);
                SalesInvHdrNo := SelectStr(1, SalesInvHdrNo);

                CommisionNo := ConvertStr(GLEntry.Description, ' ', ',');
                CommisionNo := SelectStr(1, CommisionNo);

                if CountryRegion.Get(CompanyInformation."Country/Region Code") then
                    Country := CountryRegion.Name;

                txtReminder := 'REMINDER:';
                txtReminder2 := 'We would like to inform you that from July 1, 2017 to proceed with payment we need to receive by e-mail contabilidad@moehs.es an invoice for each sale operation.';
                txtRevelant := 'THE RELEVANT COMMISSION WILL BE SENT TO YOU, AS SOON AS WE RECEIVE THE PAYMENT FROM THE CUSTOMER.';
            end;

        }
    }
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        CompanyInformation: Record "Company Information";
        SalesPersonPurchaser: Record "Salesperson/Purchaser";
        Vendor: Record "Vendor";
        CountryRegion: Record "Country/Region";
        Item: Record "Item";
        VendorCountry: Text;
        Country: Text;
        FOB: Decimal;
        CommissionPer: Decimal;
        CommissionPerOthers: Decimal;
        Commission: Decimal;
        CommissionOthers: Decimal;
        SalesInvHdrNo: Code[20];
        SalesPerson: Text[1];
        Extras: Decimal;
        txtReminder: Text;
        txtReminder2: Text;
        txtRevelant: Text;
        CommisionNo: text[500];
        Divisa: Text;
        TotalCreditLbl: Label 'TOTAL CREDIT /';
        TotalDebitLbl: Label 'TOTAL DEBIT /';

}
