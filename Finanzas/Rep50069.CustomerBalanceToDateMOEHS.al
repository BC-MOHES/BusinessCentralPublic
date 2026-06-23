report 50069 "CustomerBalanceToDateMOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Finanzas/CustomerBalanceToDateMOEHS.rdl';
    Caption = 'Customer - Balance to Date MOEHS';

    dataset
    {
        dataitem(Customer; 18)
        {
            DataItemTableView = SORTING("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Search Name", Blocked;
            column(TodayFormatted; FORMAT(TODAY, 0, '<Day,2>/<Month,2>/<Year>'))
            {
            }
            column(TxtCustGeTranmaxDtFilter; STRSUBSTNO(Text000, FORMAT(GETRANGEMAX("Date Filter"))))
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(PrintOnePrPage; PrintOnePrPage)
            {
            }
            column(CustFilter; CustFilter)
            {
            }
            column(PrintAmountInLCY; PrintAmountInLCY)
            {
            }
            column(CustTableCaptCustFilter; TABLECAPTION + ': ' + CustFilter)
            {
            }
            column(No_Customer; "No.")
            {
            }
            column(Name_Customer; Name)
            {
            }
            column(PhoneNo_Customer; "Phone No.")
            {
                IncludeCaption = true;
            }
            column(CustBalancetoDateCaption; CustBalancetoDateCaptionLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(AllamtsareinLCYCaption; AllamtsareinLCYCaptionLbl)
            {
            }
            column(CustLedgEntryPostingDtCaption; CustLedgEntryPostingDtCaptionLbl)
            {
            }
            column(OriginalAmtCaption; OriginalAmtCaptionLbl)
            {
            }
            dataitem(CustLedgEntry3; 21)
            {
                DataItemTableView = SORTING("Entry No.");
                column(PostingDt_CustLedgEntry; FORMAT("Posting Date", 0, '<Day,2>/<Month,2>/<Year>'))
                {
                    IncludeCaption = false;
                }
                column(DocType_CustLedgEntry; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(DocNo_CustLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_CustLedgEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(OriginalAmt; OriginalAmt)
                {
                    AutoFormatExpression = CurrencyCode;
                    AutoFormatType = 1;
                }
                column(EntryNo_CustLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(CurrencyCode; CurrencyCode)
                {
                }
                column(Due_Date; format("Due Date", 0, '<Day,2>/<Month,2>/<Year>'))
                {
                    //IncludeCaption = true;
                }
                column(Due_DateCaption; Fecha_Caption)
                {
                    //IncludeCaption = true;
                }
                dataitem("Detailed Cust. Ledg. Entry"; 379)
                {
                    DataItemLink = "Cust. Ledger Entry No." = FIELD("Entry No."),
                                   "Posting Date" = FIELD("Date Filter");
                    DataItemTableView = SORTING("Cust. Ledger Entry No.", "Posting Date")
                                        WHERE("Entry Type" = FILTER(<> "Initial Entry"));
                    column(EntType_DtldCustLedgEnt; "Entry Type")
                    {
                    }
                    column(postDt_DtldCustLedgEntry; FORMAT("Posting Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                    }
                    column(DocType_DtldCustLedgEntry; "Document Type")
                    {
                    }
                    column(DocNo_DtldCustLedgEntry; "Document No.")
                    {
                    }
                    column(Amt; Amt)
                    {
                        AutoFormatExpression = CurrencyCode;
                        AutoFormatType = 1;
                    }
                    column(CurrencyCodeDtldCustLedgEntry; CurrencyCode)
                    {
                    }
                    column(EntNo_DtldCustLedgEntry; DtldCustLedgEntryNum)
                    {
                    }
                    column(RemainingAmt; RemainingAmt)
                    {
                        AutoFormatExpression = CurrencyCode;
                        AutoFormatType = 1;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        IF NOT PrintUnappliedEntries THEN
                            IF Unapplied THEN
                                CurrReport.SKIP;

                        IF PrintAmountInLCY THEN BEGIN
                            Amt := "Amount (LCY)";
                            CurrencyCode := '';
                        END ELSE BEGIN
                            Amt := Amount;
                            CurrencyCode := "Currency Code";
                        END;
                        IF Amt = 0 THEN
                            CurrReport.SKIP;

                        DtldCustLedgEntryNum := DtldCustLedgEntryNum + 1;
                    end;

                    trigger OnPreDataItem()
                    begin
                        DtldCustLedgEntryNum := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    IF PrintAmountInLCY THEN BEGIN
                        CALCFIELDS("Original Amt. (LCY)", "Remaining Amt. (LCY)");
                        OriginalAmt := "Original Amt. (LCY)";
                        RemainingAmt := "Remaining Amt. (LCY)";
                        CurrencyCode := '';
                    END ELSE BEGIN
                        CALCFIELDS("Original Amount", "Remaining Amount");
                        OriginalAmt := "Original Amount";
                        RemainingAmt := "Remaining Amount";
                        CurrencyCode := "Currency Code";
                    END;
                end;

                trigger OnPreDataItem()
                var
                    TempCustLedgerEntry: Record 21 temporary;
                    ClosedEntryIncluded: Boolean;
                begin
                    RESET;
                    FilterCustLedgerEntry(CustLedgEntry3);
                    IF FINDSET THEN
                        REPEAT
                            IF NOT Open THEN
                                ClosedEntryIncluded := CheckCustEntryIncluded("Entry No.");
                            IF Open OR ClosedEntryIncluded THEN BEGIN
                                MARK(TRUE);
                                TempCustLedgerEntry := CustLedgEntry3;
                                TempCustLedgerEntry.INSERT;
                            END;
                        UNTIL NEXT = 0;

                    SETCURRENTKEY("Entry No.");
                    MARKEDONLY(TRUE);

                    AddCustomerDimensionFilter(CustLedgEntry3);

                    CalcCustomerTotalAmount(TempCustLedgerEntry);
                end;
            }
            dataitem(Integer2; 2000000026)
            {
                DataItemTableView = SORTING(Number)
                                    WHERE(Number = FILTER(1 ..));
                column(CustName; Customer.Name)
                {
                }
                column(TtlAmtCurrencyTtlBuff; CurrencyTotalBuffer."Total Amount")
                {
                    AutoFormatExpression = CurrencyTotalBuffer."Currency Code";
                    AutoFormatType = 1;
                }
                column(CurryCode_CurrencyTtBuff; CurrencyTotalBuffer."Currency Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number = 1 THEN
                        OK := CurrencyTotalBuffer.FIND('-')
                    ELSE
                        OK := CurrencyTotalBuffer.NEXT <> 0;
                    IF NOT OK THEN
                        CurrReport.BREAK;

                    CurrencyTotalBuffer2.UpdateTotal(
                      CurrencyTotalBuffer."Currency Code",
                      CurrencyTotalBuffer."Total Amount",
                      0,
                      Counter1);
                end;

                trigger OnPostDataItem()
                begin
                    CurrencyTotalBuffer.DELETEALL;
                end;

                trigger OnPreDataItem()
                begin
                    CurrencyTotalBuffer.SETFILTER("Total Amount", '<>0');
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF MaxDate = 0D THEN
                    ERROR(BlankMaxDateErr);

                SETRANGE("Date Filter", 0D, MaxDate);
                CALCFIELDS("Net Change (LCY)", "Net Change");

                IF ((PrintAmountInLCY AND ("Net Change (LCY)" = 0)) OR
                    ((NOT PrintAmountInLCY) AND ("Net Change" = 0)))
                THEN
                    CurrReport.SKIP;
            end;

            trigger OnPreDataItem()
            begin
                CurrReport.NEWPAGEPERRECORD := PrintOnePrPage;
            end;
        }
        dataitem(Integer3; 2000000026)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = FILTER(1 ..));
            column(CurryCode_CurrencyTtBuff2; CurrencyTotalBuffer2."Currency Code")
            {
            }
            column(TtlAmtCurrencyTtlBuff2; CurrencyTotalBuffer2."Total Amount")
            {
                AutoFormatExpression = CurrencyTotalBuffer2."Currency Code";
                AutoFormatType = 1;
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF Number = 1 THEN
                    OK := CurrencyTotalBuffer2.FIND('-')
                ELSE
                    OK := CurrencyTotalBuffer2.NEXT <> 0;
                IF NOT OK THEN
                    CurrReport.BREAK;
            end;

            trigger OnPostDataItem()
            begin
                CurrencyTotalBuffer2.DELETEALL;
            end;

            trigger OnPreDataItem()
            begin
                CurrencyTotalBuffer2.SETFILTER("Total Amount", '<>0');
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
                    field("Ending Date"; MaxDate)
                    {
                        Caption = 'Ending Date';
                        ToolTip = 'Specifies the last date until which information is displayed in the report. If left blank, the report shows information up to the current moment.';
                    }
                    field(PrintAmountInLCY; PrintAmountInLCY)
                    {
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies whether report amounts are displayed in DL. If you leave the check box blank, amounts are displayed in foreign currencies.';
                    }
                    field(PrintOnePrPage; PrintOnePrPage)
                    {
                        Caption = 'New Page per Customer';
                        ToolTip = 'Specifies whether each customer balance is printed on a separate sheet if two or more customers are included in the report.';
                    }
                    field(PrintUnappliedEntries; PrintUnappliedEntries)
                    {
                        Caption = 'Include Unapplied Entries';
                        ToolTip = 'Specifies whether unsettled entries are included in the report.';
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

    trigger OnPreReport()
    var
        FormatDocument: Codeunit "Format Document";
    begin
        CustFilter := FormatDocument.GetRecordFiltersWithCaptions(Customer);
    end;

    var
        Text000: Label 'Balance on %1';
        CurrencyTotalBuffer: Record 332 temporary;
        CurrencyTotalBuffer2: Record 332 temporary;
        PrintAmountInLCY: Boolean;
        PrintOnePrPage: Boolean;
        CustFilter: Text;
        MaxDate: Date;
        OriginalAmt: Decimal;
        Amt: Decimal;
        RemainingAmt: Decimal;
        Counter1: Integer;
        DtldCustLedgEntryNum: Integer;
        OK: Boolean;
        CurrencyCode: Code[10];
        PrintUnappliedEntries: Boolean;
        CustBalancetoDateCaptionLbl: Label 'Customer - Balance to Date';
        CurrReportPageNoCaptionLbl: Label 'Page';
        AllamtsareinLCYCaptionLbl: Label 'All amounts are in LCY';
        CustLedgEntryPostingDtCaptionLbl: Label 'Posting Date';
        OriginalAmtCaptionLbl: Label 'Amount';
        TotalCaptionLbl: Label 'Total';
        BlankMaxDateErr: Label 'Ending Date must have a value';
        Fecha_Caption: Label 'Expiration date';

    procedure InitializeRequest(NewPrintAmountInLCY: Boolean; NewPrintOnePrPage: Boolean; NewPrintUnappliedEntries: Boolean; NewEndingDate: Date)
    begin
        PrintAmountInLCY := NewPrintAmountInLCY;
        PrintOnePrPage := NewPrintOnePrPage;
        PrintUnappliedEntries := NewPrintUnappliedEntries;
        MaxDate := NewEndingDate;
    end;

    local procedure FilterCustLedgerEntry(var CustLedgerEntry: Record 21)
    begin
        WITH CustLedgerEntry DO BEGIN
            SETCURRENTKEY("Customer No.", "Posting Date");
            SETRANGE("Customer No.", Customer."No.");
            SETRANGE("Posting Date", 0D, MaxDate);
        END;
    end;

    local procedure AddCustomerDimensionFilter(var CustLedgerEntry: Record 21)
    begin
        WITH CustLedgerEntry DO BEGIN
            IF Customer.GETFILTER("Global Dimension 1 Filter") <> '' THEN
                SETFILTER("Global Dimension 1 Code", Customer.GETFILTER("Global Dimension 1 Filter"));
            IF Customer.GETFILTER("Global Dimension 2 Filter") <> '' THEN
                SETFILTER("Global Dimension 2 Code", Customer.GETFILTER("Global Dimension 2 Filter"));
            IF Customer.GETFILTER("Currency Filter") <> '' THEN
                SETFILTER("Currency Code", Customer.GETFILTER("Currency Filter"));
        END;
    end;

    local procedure CalcCustomerTotalAmount(var TempCustLedgerEntry: Record 21 temporary)
    begin
        WITH TempCustLedgerEntry DO BEGIN
            SETCURRENTKEY("Entry No.");
            SETRANGE("Date Filter", 0D, MaxDate);
            AddCustomerDimensionFilter(TempCustLedgerEntry);
            IF FINDSET THEN
                REPEAT
                    IF PrintAmountInLCY THEN BEGIN
                        CALCFIELDS("Remaining Amt. (LCY)");
                        RemainingAmt := "Remaining Amt. (LCY)";
                        CurrencyCode := '';
                    END ELSE BEGIN
                        CALCFIELDS("Remaining Amount");
                        RemainingAmt := "Remaining Amount";
                        CurrencyCode := "Currency Code";
                    END;
                    IF RemainingAmt <> 0 THEN
                        CurrencyTotalBuffer.UpdateTotal(
                          CurrencyCode,
                          RemainingAmt,
                          0,
                          Counter1);
                UNTIL NEXT = 0;
        END;
    end;

    local procedure CheckCustEntryIncluded(EntryNo: Integer): Boolean
    var
        CustLedgerEntry: Record 21;
    begin
        IF CustLedgerEntry.GET(EntryNo) AND (CustLedgerEntry."Posting Date" <= MaxDate) THEN BEGIN
            CustLedgerEntry.SETRANGE("Date Filter", 0D, MaxDate);
            CustLedgerEntry.CALCFIELDS("Remaining Amount");
            IF CustLedgerEntry."Remaining Amount" <> 0 THEN
                EXIT(TRUE);
            IF PrintUnappliedEntries THEN
                EXIT(CheckUnappliedEntryExists(EntryNo));
        END;
        EXIT(FALSE);
    end;

    local procedure CheckUnappliedEntryExists(EntryNo: Integer): Boolean
    var
        DetailedCustLedgEntry: Record 379;
    begin
        WITH DetailedCustLedgEntry DO BEGIN
            SETCURRENTKEY("Cust. Ledger Entry No.", "Entry Type", "Posting Date");
            SETRANGE("Cust. Ledger Entry No.", EntryNo);
            SETRANGE("Entry Type", "Entry Type"::Application);
            SETFILTER("Posting Date", '>%1', MaxDate);
            SETRANGE(Unapplied, TRUE);
            EXIT(NOT ISEMPTY);
        END;
    end;
}

