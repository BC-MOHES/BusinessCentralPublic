report 50075 "Fast Document Entries MOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Finanzas/DocumentEntriesMOEHSFAST.rdl';
    Caption = 'Document Entries MOEHS - FAST VERSION';

    dataset
    {
        dataitem(DataItem5444; 2000000026)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = FILTER(1 ..));
            column(TodayFormatted; FORMAT(TODAY, 0, 4))
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(DocNoFilter; Text001 + FORMAT(DocNoFilter))
            {
            }
            column(PostDateFilter; Text002 + PostingDateFilter)
            {
            }
            column(DocEntryNoofRecords; DocEntry."No. of Records")
            {
            }
            column(DocEntryTableName; DocEntry."Table Name")
            {
            }
            column(PrintAmountsInLCY; PrintAmountsInLCY)
            {
            }
            column(CurrencyCaptionRBC; CurrencyCaptionRBC)
            {
            }
            column(DocEntriesCaption; DocEntriesCaptionLbl)
            {
            }
            column(PageNoCaption; PageNoCaptionLbl)
            {
            }
            column(NavigateFiltersCaption; NavigateFiltersCaptionLbl)
            {
            }
            column(DocEntryNoofRecordsCptn; DocEntryNoofRecordsCptnLbl)
            {
            }
            column(DocEntryTableNameCaption; DocEntryTableNameCaptionLbl)
            {
            }


















            dataitem(DataItem7069; 17)
            {
                DataItemTableView = SORTING("G/L Account No.", "Posting Date");
                column(PostingDate_GLEntry; FORMAT("Posting Date"))
                {
                }
                column(DocNo_GLEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Description_GLEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(VATAmount_GLEntry; "VAT Amount")
                {
                    IncludeCaption = true;
                }
                column(DebitAmount_GLEntry; "Debit Amount")
                {
                    IncludeCaption = true;
                }
                column(CreditAmount_GLEntry; "Credit Amount")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_GLEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(Quantity_GLEntry; Quantity)
                {
                    IncludeCaption = true;
                }
                column(GLAccNo_GLEntry; "G/L Account No.")
                {
                    IncludeCaption = true;
                }
                column(GLEntryPostDtCaption; GLEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"G/L Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.", "Posting Date");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }

            dataitem(DataItem8503; 21)
            {
                DataItemTableView = SORTING("Document No.");
                column(CustLedgEntryCurrCaption; CurrencyCaption)
                {
                }
                column(CustLedgEntry__Entry_No__; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(Amount_CustLedgEntry; Amount)
                {
                    IncludeCaption = true;
                }
                column(PstDate_CustLedgEntry; FORMAT("Posting Date"))
                {
                }
                column(DocNo_CustLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_CustLedgEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(RemainAmt_CustLedgEntry; "Remaining Amount")
                {
                    IncludeCaption = true;
                }
                column(CurrCode_CustLedgEntry; "Currency Code")
                {
                    IncludeCaption = true;
                }
                column(CustNo_CustLedgEntry; "Customer No.")
                {
                    IncludeCaption = true;
                }
                column(AmtLCY_CustLedgEntry; "Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(RemainAmtLCY_CustLedgEntry; "Remaining Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                column(CustLedgEntryPostDtCaption; CustLedgEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"Cust. Ledger Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }
            dataitem(DataItem6942; 379)
            {
                DataItemTableView = SORTING("Document No.");
                column(DtldCustLedgEntryCurrCaption; CurrencyCaption)
                {
                }
                column(PstDate_DtldCustLedgEntry; FORMAT("Posting Date"))
                {
                }
                column(DocNo_DtldCustLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(DebitAmt_DtldCustLedgEntry; "Debit Amount")
                {
                    IncludeCaption = true;
                }
                column(CreditAmt_DtldCustLedgEntry; "Credit Amount")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_DtldCustLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(DocType_DtldCustLedgEntry; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(CurrCode_DtldCustLedgEntry; "Currency Code")
                {
                }
                column(DebitAmtLCY_DtldCustLedgEntry; "Debit Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(CreditAmtLCY_DtldCustLedgEntry; "Credit Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(DtldCustLedgEntryPostDtCaption; DtldCustLedgEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"Detailed Cust. Ledg. Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }

            dataitem(DataItem4114; 25)
            {
                DataItemTableView = SORTING("Document No.");
                column(VendLedgEntryCurrCaption; CurrencyCaption)
                {
                }
                column(EntryNo_VenLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(PstDate_VenLedgEntry; FORMAT("Posting Date"))
                {
                }
                column(DocNo_VenLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_VenLedgEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(Amt_VenLedgEntry; Amount)
                {
                    IncludeCaption = true;
                }
                column(RemainAmt_VenLedgEntry; "Remaining Amount")
                {
                    IncludeCaption = true;
                }
                column(CurrCode_VenLedgEntry; "Currency Code")
                {
                }
                column(AmtLCY_VenLedgEntry; "Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(RemainAmtLCY_VenLedgEntry; "Remaining Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                column(VendLedgEntryPostDtCaption; VendLedgEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"Vendor Ledger Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }
            dataitem(DataItem2149; 380)
            {
                DataItemTableView = SORTING("Document No.");
                column(DtldVendLedgEntryCurrCaption; CurrencyCaption)
                {
                }
                column(PstDate_DtldVenLedgEntry; FORMAT("Posting Date"))
                {
                }
                column(DebitAmt_DtldVenLedgEntry; "Debit Amount")
                {
                    IncludeCaption = true;
                }
                column(CreditAmt_DtldVenLedgEntry; "Credit Amount")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_DtldVenLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(DocType_DtldVenLedgEntry; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(DocNo_DtldVenLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(CurrCode_DtldVenLedgEntry; "Currency Code")
                {
                }
                column(DebitAmtLCY_DtldVenLedgEntry; "Debit Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(CreditAmtLCY_DtldVenLedgEntry; "Credit Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(DtldVendLedgEntryPostDtCaption; DtldVendLedgEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"Detailed Vendor Ledg. Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }

            dataitem(DataItem4920; 271)
            {
                DataItemTableView = SORTING("Document No.", "Posting Date");
                column(BankAccLedgEntryCurrCaption; CurrencyCaption)
                {
                }
                column(EntryNo_BankAccLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(PstDate_BankAccLedgEntry; FORMAT("Posting Date"))
                {
                }
                column(DocNo_BankAccLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Bank_Account; "Bank Account No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_BankAccLedgEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(DebitAmt_BankAccLedgEntry; "Debit Amount")
                {
                    IncludeCaption = true;
                }
                column(CreditAmt_BankAccLedgEntry; "Credit Amount")
                {
                    IncludeCaption = true;
                }
                column(CurrCode_BankAccLedgEntry; "Currency Code")
                {
                    IncludeCaption = true;
                }
                column(DebitAmtLCY_BankAccLedgEntry; "Debit Amount (LCY)")
                {
                    IncludeCaption = false;
                }
                column(CreditAmtLCY_BankAccLedgEntry; "Credit Amount (LCY)")
                {
                    IncludeCaption = false;
                }
                column(BankAccLedgEntryPostDtCaption; BankAccLedgEntryPostDtCaptionLbl)
                {
                }

                trigger OnPreDataItem()
                begin
                    IF DocEntry."Table ID" <> DATABASE::"Bank Account Ledger Entry" THEN
                        CurrReport.BREAK;

                    SETCURRENTKEY("Document No.", "Posting Date");
                    SETFILTER("Document No.", DocNoFilter);
                    SETFILTER("Posting Date", PostingDateFilter);
                end;
            }





            trigger OnAfterGetRecord()
            begin
                IF Number = 1 THEN BEGIN
                    IF NOT DocEntry.FIND('-') THEN
                        CurrReport.BREAK;
                END ELSE
                    IF DocEntry.NEXT = 0 THEN
                        CurrReport.BREAK;
                CurrencyCaptionRBC := Text003;
            end;

            trigger OnPreDataItem()
            begin
                IF NOT PrintAmountsInLCY THEN
                    CurrencyCaption := Text003
                ELSE
                    CurrencyCaption := '';
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintAmountsInLCY; PrintAmountsInLCY)
                    {
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies whether report amounts are displayed in DL. If you leave the check box blank, amounts are displayed in foreign currencies.';
                    }

                    //IMPRESSIÓ REPORT BAN: report fast versión, poder aplicar filtro documento.
                    field(DocNoFilter; DocNoFilter)
                    {
                        Caption = 'Filter Document No.';
                        //ToolTip = 'Permite especificar si los importes del informe se muestran en DL. Si deja la casilla de verificación en blanco, los importes se muestran en monedas extranjeras.';
                    }
                    //IMPRESSIÓ REPORT BAN: report fast versión, poder aplicar filtro documento.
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

    var
        DocEntry: Record 265 temporary;
        CurrExchRate: Record 330;
        DocNoFilter: Code[250];
        PostingDateFilter: Text[250];
        Text001: Label 'Document No. : ';
        Text002: Label 'Posting Date : ';
        PrintAmountsInLCY: Boolean;
        CurrencyCaption: Text[30];
        Text003: Label 'Currency Code';
        CurrencyCaptionRBC: Text[30];
        DocEntriesCaptionLbl: Label 'Document Entries';
        PageNoCaptionLbl: Label 'Page';
        NavigateFiltersCaptionLbl: Label 'Navigate Filters';
        DocEntryNoofRecordsCptnLbl: Label 'No. of Records';
        DocEntryTableNameCaptionLbl: Label 'Table Name';
        ServLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        WarrantyLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        ServShptHeaderPostDateCaptionLbl: Label 'Posting Date';
        SalesShptHeaderPostingDtCaptionLbl: Label 'Posting Date';
        SalesInvHeaderPostDateCaptionLbl: Label 'Posting Date';
        ReturnRcptHeaderPostDtCaptionLbl: Label 'Posting Date';
        SalesCrMemoHeaderPostDtCaptionLbl: Label 'Posting Date';
        IssuedReminderHeaderPostDtCaptionLbl: Label 'Posting Date';
        IssuedFinChgMemoHeaderPostDateCaptionLbl: Label 'Posting Date';
        PurchRcptHeaderPostDtCaptionLbl: Label 'Posting Date';
        PurchInvHeaderPostDtCaptionLbl: Label 'Posting Date';
        ReturnShptHeaderPostDtCaptionLbl: Label 'Posting Date';
        PurchCrMemoHdrPostDtCaptionLbl: Label 'Posting Date';
        TransShptHeaderPostDtCaptionLbl: Label 'Posting Date';
        TransRcptHeaderPostDtCaptionLbl: Label 'Posting Date';
        PostedWhseShptLinePostDtCaptionLbl: Label 'Posting Date';
        PostedWhseRcptLinePostDtCaptionLbl: Label 'Posting Date';
        GLEntryPostDtCaptionLbl: Label 'Posting Date';
        VATEntryPostDtCaptionLbl: Label 'Posting Date';
        CustLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        DtldCustLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        ReminderEntryPostDtCaptionLbl: Label 'Posting Date';
        VendLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        DtldVendLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        ItemLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        ValueEntryPostDtCaptionLbl: Label 'Posting Date';
        PhysInvtLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        ResLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        JobLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        BankAccLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        CheckLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        CheckLedgEntryCheckDtCaptionLbl: Label 'Check Date';
        FALedgEntryPostDtCaptionLbl: Label 'Posting Date';
        MaintenanceLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        InsCoverageLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        CapLedgEntryPostDtCaptionLbl: Label 'Posting Date';
        WhseEntryRegisteringDateCaptionLbl: Label 'Registering Date';

    procedure TransferDocEntries(var NewDocEntry: Record 265)
    var
        TempDocumentEntry: Record 265;
    begin
        TempDocumentEntry := NewDocEntry;
        NewDocEntry.RESET;
        IF NewDocEntry.FIND('-') THEN
            REPEAT
                DocEntry := NewDocEntry;
                DocEntry.INSERT;
            UNTIL NewDocEntry.NEXT = 0;
        NewDocEntry := TempDocumentEntry;
    end;

    procedure TransferFilters(NewDocNoFilter: Code[250]; NewPostingDateFilter: Text[250])
    begin
        DocNoFilter := NewDocNoFilter;
        PostingDateFilter := NewPostingDateFilter;
    end;
}

