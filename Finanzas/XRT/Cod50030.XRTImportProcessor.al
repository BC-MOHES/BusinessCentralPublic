codeunit 50030 "XRT Import Processor"
{


    trigger OnRun()
    begin
        ProcessPending();
    end;

    procedure ProcessPending()
    var
        Buffer: Record "Import Fichero XRT";
    begin
        Buffer.Reset();
        Buffer.SetRange(Status, Buffer.Status::Pending);

        if Buffer.FindSet(true, false) then
            repeat
                ProcessOne(Buffer);
            until Buffer.Next() = 0;
    end;

    local procedure ProcessOne(var Buffer: Record "Import Fichero XRT")
    begin
        ClearLastError();

        if not TryProcessOne(Buffer) then begin
            Buffer.Status := Buffer.Status::Error;
            Buffer."Error Message" := CopyStr(GetLastErrorText(), 1, MaxStrLen(Buffer."Error Message"));
            Buffer.Modify();
            Commit();
        end;
    end;

    [TryFunction]
    local procedure TryProcessOne(var Buffer: Record "Import Fichero XRT")
    var
        BankAccount: Record "Bank Account";
        GenJnlLine: Record "Gen. Journal Line";
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        BalAccountNo: Code[20];
        BankXRTCode: Code[30];
        LineNo: Integer;
        AmountToPost: Decimal;
    begin
        GetFlowRules(
            Buffer."Flow Code",
            JournalTemplateName,
            JournalBatchName,
            BalAccountNo,
            BankXRTCode,
            AmountToPost,
            Buffer);

        BankAccount.Reset();
        BankAccount.SetRange("Código XRT", BankXRTCode);

        if not BankAccount.FindFirst() then
            Error('No se ha encontrado banco con Código XRT %1.', BankXRTCode);

        LineNo := GetNextJournalLineNo(JournalTemplateName, JournalBatchName);

        GenJnlLine.Init();
        GenJnlLine."Journal Template Name" := JournalTemplateName;
        GenJnlLine."Journal Batch Name" := JournalBatchName;
        GenJnlLine."Line No." := LineNo;

        GenJnlLine.Validate("Posting Date", Buffer."Posting Date");
        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::" ");
        GenJnlLine."Document No." := GetDocumentNo(Buffer);

        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"Bank Account");
        GenJnlLine.Validate("Account No.", BankAccount."No.");

        if Buffer."Currency Code" <> '' then
            GenJnlLine.Validate("Currency Code", Buffer."Currency Code");

        GenJnlLine.Validate(Amount, AmountToPost);

        GenJnlLine.Description := CopyStr(Buffer.Description, 1, MaxStrLen(GenJnlLine.Description));

        GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
        GenJnlLine.Validate("Bal. Account No.", BalAccountNo);

        GenJnlLine.Insert(true);

        Buffer.Status := Buffer.Status::Processed;
        Buffer."Processed At" := CurrentDateTime();
        Buffer."Error Message" := '';
        Buffer."Journal Template Name" := JournalTemplateName;
        Buffer."Journal Batch Name" := JournalBatchName;
        Buffer."Journal Line No." := LineNo;
        Buffer.Modify();

        Commit();
    end;

    local procedure GetFlowRules(
        FlowCode: Code[10];
        var JournalTemplateName: Code[10];
        var JournalBatchName: Code[10];
        var BalAccountNo: Code[20];
        var BankXRTCode: Code[30];
        var AmountToPost: Decimal;
        Buffer: Record "Import Fichero XRT")
    begin
        case FlowCode of
            'PTRA':
                begin
                    JournalTemplateName := 'PAGOS';
                    JournalBatchName := 'BANCO';
                    BalAccountNo := '57900901';
                    BankXRTCode := Buffer."Source Bank XRT Code";
                    AmountToPost := -Abs(Buffer.Amount);
                end;

            'CTRA':
                begin
                    JournalTemplateName := 'COBROS';
                    JournalBatchName := 'BANCO';
                    BalAccountNo := '57900901';
                    BankXRTCode := Buffer."Target Bank XRT Code";
                    AmountToPost := Abs(Buffer.Amount);
                end;

            'PINT':
                begin
                    JournalTemplateName := 'PAGOS';
                    JournalBatchName := 'BANCO';
                    BalAccountNo := '55225001';
                    BankXRTCode := Buffer."Source Bank XRT Code";
                    AmountToPost := -Abs(Buffer.Amount);
                end;

            'CINT':
                begin
                    JournalTemplateName := 'COBROS';
                    JournalBatchName := 'BANCO';
                    BalAccountNo := '55225001';
                    BankXRTCode := Buffer."Target Bank XRT Code";
                    AmountToPost := Abs(Buffer.Amount);
                end;

            else
                Error('Código de flujo XRT no contemplado: %1.', FlowCode);
        end;
    end;

    local procedure GetNextJournalLineNo(JournalTemplateName: Code[10]; JournalBatchName: Code[10]): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.SetRange("Journal Template Name", JournalTemplateName);
        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);

        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure GetDocumentNo(Buffer: Record "Import Fichero XRT"): Code[20]
    begin
        exit(CopyStr(StrSubstNo('XRT%1', Buffer."Entry No."), 1, 20));
    end;
}