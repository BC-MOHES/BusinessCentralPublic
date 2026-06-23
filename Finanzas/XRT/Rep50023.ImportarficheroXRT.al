report 50023 "Importar fichero XRT"
{
    Caption = 'Importar fichero XRT';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;

    trigger OnPreReport()
    begin
        ValidateMasterCompany();
        ImportFile();
    end;

    var
        ErrOnlyMaster: TextConst ESP = 'Este proceso solo puede ejecutarse desde la empresa MATRIZ.';
        ErrCompanyNotFound: TextConst ESP = 'No se ha encontrado ninguna empresa con Código XRT %1. Línea %2.';
        TxtDone: TextConst ESP = 'Importación finalizada. Líneas importadas: %1.';

    local procedure ValidateMasterCompany()
    var
        CompanyInfo: Record "Company Information";
    begin
        CompanyInfo.Get();

        if not CompanyInfo.Master then
            Error(ErrOnlyMaster);
    end;

    local procedure ImportFile()
    var
        InStr: InStream;
        FileName: Text;
        LineTxt: Text;
        LineNo: Integer;
        ImportedLines: Integer;
    begin
        if not UploadIntoStream('Selecciona fichero XRT', '', 'TXT files (*.txt)|*.txt|All files (*.*)|*.*', FileName, InStr) then
            exit;

        LineNo := 0;
        ImportedLines := 0;

        while not InStr.EOS do begin
            InStr.ReadText(LineTxt);
            LineNo += 1;

            if DelChr(LineTxt, '=', ' ') <> '' then begin
                ImportLine(FileName, LineNo, LineTxt);
                ImportedLines += 1;
            end;
        end;

        Message(TxtDone, ImportedLines);
    end;

    local procedure ImportLine(FileName: Text; LineNo: Integer; LineTxt: Text)
    var
        ParsedLine: Record "Import Fichero XRT" temporary;
        TargetCompanyName: Text;
    begin
        ParseXRTLine(LineTxt, ParsedLine);

        TargetCompanyName := FindCompanyByXRTCode(ParsedLine."Company XRT Code", LineNo);

        InsertBufferInCompany(TargetCompanyName, FileName, LineNo, ParsedLine);
    end;

    local procedure ParseXRTLine(LineTxt: Text; var TempBuffer: Record "Import Fichero XRT" temporary)
    var
        AmountTxt: Text;
        DateTxt: Text;
    begin
        // Ejemplo:
        // 001BAK6854 PTRA 115000,00EUR03032026001BBV2243

        TempBuffer.Init();

        TempBuffer."Source Bank XRT Code" := CopyStr(CopyStr(LineTxt, 1, 10), 1, 30);
        TempBuffer."Company XRT Code" := CopyStr(TempBuffer."Source Bank XRT Code", 1, 3);

        TempBuffer."Flow Code" := CopyStr(DelChr(CopyStr(LineTxt, 12, 4), '=', ' '), 1, 10);

        AmountTxt := DelChr(CopyStr(LineTxt, 17, 10), '=', ' ');
        TempBuffer.Amount := EvaluateAmount(AmountTxt);

        TempBuffer."Currency Code" := CopyStr(LineTxt, 27, 3);

        DateTxt := CopyStr(LineTxt, 30, 8);
        TempBuffer."Posting Date" := EvaluateDateDDMMYYYY(DateTxt);

        TempBuffer."Target Bank XRT Code" := CopyStr(CopyStr(LineTxt, 38, 10), 1, 30);

        TempBuffer.Description :=
            CopyStr(
                StrSubstNo('%1 %2 %3', TempBuffer."Flow Code", TempBuffer."Source Bank XRT Code", TempBuffer."Target Bank XRT Code"),
                1,
                100);
    end;

    local procedure FindCompanyByXRTCode(CompanyXRTCode: Code[20]; FileLineNo: Integer): Text
    var
        CompanyRec: Record Company;
        CompanyInfo: Record "Company Information";
    begin
        if CompanyRec.FindSet() then
            repeat
                CompanyInfo.ChangeCompany(CompanyRec.Name);
                if CompanyInfo.Get() then
                    if CompanyInfo."Código XRT" = CompanyXRTCode then
                        exit(CompanyRec.Name);
            until CompanyRec.Next() = 0;

        Error(ErrCompanyNotFound, CompanyXRTCode, FileLineNo);
    end;

    local procedure InsertBufferInCompany(TargetCompanyName: Text; FileName: Text; LineNo: Integer; var ParsedLine: Record "Import Fichero XRT" temporary)
    var
        Buffer: Record "Import Fichero XRT";
    begin
        Buffer.ChangeCompany(TargetCompanyName);
        Buffer.Init();
        Buffer."File Name" := CopyStr(FileName, 1, MaxStrLen(Buffer."File Name"));
        Buffer."File Line No." := LineNo;
        Buffer."Company XRT Code" := ParsedLine."Company XRT Code";
        Buffer."Source Bank XRT Code" := ParsedLine."Source Bank XRT Code";
        Buffer."Target Bank XRT Code" := ParsedLine."Target Bank XRT Code";
        Buffer."Flow Code" := ParsedLine."Flow Code";
        Buffer."Posting Date" := ParsedLine."Posting Date";
        Buffer.Amount := ParsedLine.Amount;
        Buffer."Currency Code" := ParsedLine."Currency Code";
        Buffer.Description := ParsedLine.Description;
        Buffer.Status := Buffer.Status::Pending;
        Buffer."Imported At" := CurrentDateTime();
        Buffer.Insert(true);
    end;

    local procedure EvaluateAmount(AmountTxt: Text): Decimal
    var
        AmountDec: Decimal;
    begin
        AmountTxt := ConvertStr(AmountTxt, ',', '.');
        Evaluate(AmountDec, AmountTxt, 9);
        exit(AmountDec);
    end;

    local procedure EvaluateDateDDMMYYYY(DateTxt: Text): Date
    var
        DayNo: Integer;
        MonthNo: Integer;
        YearNo: Integer;
    begin
        Evaluate(DayNo, CopyStr(DateTxt, 1, 2));
        Evaluate(MonthNo, CopyStr(DateTxt, 3, 2));
        Evaluate(YearNo, CopyStr(DateTxt, 5, 4));

        exit(DMY2Date(DayNo, MonthNo, YearNo));
    end;
}
