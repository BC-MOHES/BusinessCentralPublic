report 50018 ExportMovXRT
{
    Caption = 'Exportación movimientos XRT';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;
    Permissions = tabledata 271 = rm;
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Opciones';

                    field(StartingDate; StartingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha registro desde';
                    }

                    field(EndingDate; EndingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha registro hasta';
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        ValidateExecutionCompany();
        ExportFile();
    end;

    var
        StartingDate: Date;
        EndingDate: Date;

        CompanyInfo: Record "Company Information";
        CompanyRec: Record Company;
        TempBlob: Codeunit "Temp Blob";
        FileMgmt: Codeunit "File Management";

        CurrentCompanyName: Text;
        OutputFileName: Text;

        ErrOnlyMaster: TextConst ESP = 'Este proceso solo puede ejecutarse desde la empresa MATRIZ';
        ErrDateRange: TextConst ESP = 'La fecha inicial no puede ser mayor que la final.';
        ErrMissingCompanyXRT: TextConst ESP = 'La empresa %1 no tiene informado el Código XRT en Información empresa.';
        ErrMissingBankXRT: TextConst ESP = 'La cuenta bancaria %1 de la empresa %2 no tiene informado el Código XRT.';
        TxtNoLines: TextConst ESP = 'No hay movimientos pendientes de exportar con los filtros indicados.';
        TxtDone: TextConst ESP = 'Exportación XRT generada correctamente. Líneas exportadas: %1';

    local procedure ValidateExecutionCompany()
    begin
        if (StartingDate <> 0D) and (EndingDate <> 0D) and (StartingDate > EndingDate) then
            Error(ErrDateRange);

        CompanyInfo.get;
        CompanyInfo.TestField(Master);

        CurrentCompanyName := CompanyName();
    end;

    local procedure ExportFile()
    var
        OutStr: OutStream;
        InStr: InStream;
        ExportedLines: Integer;
    begin
        TempBlob.CreateOutStream(OutStr, TextEncoding::UTF8);

        ExportedLines := 0;

        if CompanyRec.FindSet() then
            repeat
                ExportCompanyMovements(CompanyRec.Name, OutStr, ExportedLines);
            until CompanyRec.Next() = 0;

        if ExportedLines = 0 then
            Message(TxtNoLines)
        else begin
            TempBlob.CreateInStream(InStr, TextEncoding::UTF8);
            OutputFileName := 'XRT_MOVS.csv';
            DownloadFromStream(InStr, '', '', '', OutputFileName);
            Message(TxtDone, ExportedLines);
        end;
    end;

    local procedure ExportCompanyMovements(CompanyNameToRead: Text; var OutStr: OutStream; var ExportedLines: Integer)
    var
        CompanyInfoOther: Record "Company Information";
        BankLedgerEntry: Record "Bank Account Ledger Entry";
        BankAccount: Record "Bank Account";
        CompanyXRTCode: Code[20];
        BankXRTCode: Code[20];
        LineTxt: Text;
        BankCurrencyCode: code[10];
    begin
        CompanyInfoOther.ChangeCompany(CompanyNameToRead);
        if not CompanyInfoOther.Get() then
            exit;

        CompanyXRTCode := CompanyInfoOther."Código XRT";

        BankAccount.ChangeCompany(CompanyNameToRead);
        BankAccount.setrange("Exportar a XRT", true);
        if BankAccount.FindSet() then begin
            repeat
                if BankAccount."Código XRT" = '' then
                    error(strsubstno('Código XRT no informado en banco %1 empresa %2', BankAccount.Name, CompanyNameToRead));
                BankXRTCode := BankAccount."Código XRT";


                BankLedgerEntry.ChangeCompany(CompanyNameToRead);
                BankLedgerEntry.Reset();
                BankLedgerEntry.setrange("Bank Account No.", BankAccount."No.");
                BankLedgerEntry.SetRange("Exportado a XRT", false);

                if StartingDate <> 0D then
                    BankLedgerEntry.SetRange("Posting Date", StartingDate, DMY2Date(31, 12, 9999))
                else
                    if EndingDate <> 0D then
                        BankLedgerEntry.SetRange("Posting Date", 0D, EndingDate);

                if (StartingDate <> 0D) and (EndingDate <> 0D) then
                    BankLedgerEntry.SetRange("Posting Date", StartingDate, EndingDate);

                if BankLedgerEntry.FindSet() then begin

                    repeat
                        if BankLedgerEntry."Currency Code" = '' then
                            BankCurrencyCode := 'EUR'
                        else
                            BankCurrencyCode := BankLedgerEntry."Currency Code";
                        LineTxt := BuildLine(
                            CompanyXRTCode,
                            BankXRTCode,
                            BankLedgerEntry."Posting Date",
                            BankLedgerEntry.Amount,
                            BankCurrencyCode,
                            BankLedgerEntry."Document No.",
                            BankLedgerEntry.Description);

                        OutStr.WriteText(LineTxt);
                        OutStr.WriteText();

                        BankLedgerEntry."Exportado a XRT" := true;
                        BankLedgerEntry."Fecha exportación XRT" := CurrentDateTime();
                        BankLedgerEntry.Modify();

                        ExportedLines += 1;
                    until BankLedgerEntry.Next() = 0;
                end;
            until BankAccount.next = 0;
        end;
    end;

    local procedure BuildLine(
        CompanyXRTCode: Code[20];
        BankXRTCode: Code[20];
        PostingDate: Date;
        Amount: Decimal;
        CurrencyCode: Code[10];
        DocumentNo: Code[20];
        Description: Text[100]): Text
    var
        SafeDocumentNo: Text;
        SafeDescription: Text;
        SignTxt: Text[1];
        AmountTxt: Text;
    begin
        SafeDocumentNo := SanitizeText(DocumentNo);
        SafeDescription := SanitizeText(Description);
        SignTxt := GetDHSign(Amount);
        AmountTxt := FormatAmountForXRT(Abs(Amount));

        exit(
            CompanyXRTCode + ';' +
            BankXRTCode + ';' +
            FormatDateYYYYMMDD(PostingDate) + ';' +
            AmountTxt + ';' +
            CurrencyCode + ';' +
            SignTxt + ';' +
            SignTxt + ';' +
            SafeDocumentNo + ';' +
            SafeDescription + ';'
        );
    end;

    local procedure GetDHSign(Amount: Decimal): Text[1]
    begin
        // Regla actual:
        // Amount >= 0 => D
        // Amount < 0  => H     
        if Amount < 0 then
            exit('H');

        exit('D');
    end;

    local procedure FormatDateYYYYMMDD(InputDate: Date): Text[8]
    begin
        exit(
            PadLeft(Format(Date2DMY(InputDate, 3)), 4, '0') +
            PadLeft(Format(Date2DMY(InputDate, 2)), 2, '0') +
            PadLeft(Format(Date2DMY(InputDate, 1)), 2, '0'));
    end;

    local procedure FormatAmountForXRT(InputAmount: Decimal): Text
    begin
        // 2 decimales, punto decimal y sin separador de miles.
        exit(Format(Round(InputAmount, 0.01, '='), 0, '<Precision,2:2><Standard Format,9>'));
    end;

    local procedure PadLeft(InputText: Text; TotalLength: Integer; FillChar: Text[1]): Text
    begin
        while StrLen(InputText) < TotalLength do
            InputText := FillChar + InputText;

        exit(InputText);
    end;

    local procedure SanitizeText(InputText: Text): Text
    var
        ResultTxt: Text;
    begin
        ResultTxt := InputText;
        ResultTxt := ConvertStr(ResultTxt, ';', ',');
        exit(ResultTxt);
    end;
}
