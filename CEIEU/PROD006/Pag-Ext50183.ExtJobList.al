pageextension 50183 ExtJobList extends "Job List"
{
    layout
    {

    }

    actions
    {
        addafter(CopyJob)
        {
            action("Nuevo proyecto")
            {
                ApplicationArea = All;
                Image = New;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Nuevo proyecto MOEHS';

                trigger OnAction()
                var
                    CopyJob: Codeunit "Copy Job";
                    SourceJob2: Record Job;
                    TargetJob: Record Job;
                begin
                    TargetJob.Reset();
                    SourceJob2.Reset();
                    TargetJobNo := '';
                    CurrPage.SetSelectionFilter(SourceJob2);
                    if SourceJob2.FindFirst() then begin
                        SourceJob := SourceJob2;
                        SourceJobNo := SourceJob."No.";
                        TargetJobDescription := SourceJob.Description;
                        TargetBillToCustomerNo := SourceJob."Bill-to Customer No.";
                        TargetSellToCustomerNo := SourceJob."Sell-to Customer No.";

                        //LLAMADAS A LA CODEUNIT DE COPIAR TRABAJO
                        ValidateUserInput;
                        CopyJob.SetCopyOptions(false, false, false, Source::None, PlanningLineType::"Budget+Billable", LedgerEntryType::"Usage+Sale");
                        CopyJob.SetJobTaskRange(FromJobTaskNo, ToJobTaskNo);
                        //CopyJob.SetJobTaskDateRange(FromDate, ToDate);
                        CopyJob.CopyJob(SourceJob, TargetJobNo, TargetJobDescription, TargetSellToCustomerNo, TargetBillToCustomerNo);
                        TargetJob.Get(TargetJobNo);
                        //Message(Text001, SourceJob."No.", TargetJob."No.", TargetJob.Status);
                    end;
                end;
            }
            action("Copiar proyecto a")
            {
                ApplicationArea = All;
                Image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Copiar proyecto MOEHS';

                trigger OnAction()
                var
                    CopyJob: Codeunit "Copy Job";
                    SourceJob2: Record Job;
                    TargetJob: Record Job;
                    TXT50001: Label 'Do you wish to copy the tasks from project %1 to the other projects?';

                begin
                    TargetJob.Reset();
                    SourceJob2.Reset();
                    TargetJobNo := '';
                    CurrPage.SetSelectionFilter(SourceJob2);
                    if SourceJob2.FindFirst() then begin
                        IF CONFIRM(TXT50001, TRUE, SourceJob2."No.") then begin
                            if TargetJob.FindSet() then begin
                                repeat
                                    if not TargetJob.Unico then begin
                                        if SourceJob2."No." <> TargetJob."No." then begin
                                            CopyJob.SetCopyOptions(false, false, false, Source, PlanningLineType, LedgerEntryType);
                                            CopyJob.SetJobTaskRange(FromJobTaskNo, ToJobTaskNo);
                                            CopyJob.CopyJobTasks(SourceJob2, TargetJob);
                                        end;
                                    end;
                                until TargetJob.Next() = 0;
                            end;

                        end;
                    end;
                end;
            }
        }
    }


    var
        SourceJob: Record Job;
        CopyJob: Codeunit "Copy Job";
        Source: Option "Job Planning Lines","Job Ledger Entries","None";
        PlanningLineType: Option "Budget+Billable",Budget,Billable;
        LedgerEntryType: Option "Usage+Sale",Usage,Sale;
        SourceJobNo: Code[20];
        FromJobTaskNo: Code[20];
        ToJobTaskNo: Code[20];
        TargetJobNo: Code[20];
        TargetJobDescription: Text[100];
        TargetBillToCustomerNo: Code[20];
        TargetSellToCustomerNo: Code[20];
        Text004: Label 'Provide a valid source %1.';
        Text002: Label 'Job No. %1 will be created. Do you want to continue?';


    local procedure ValidateUserInput()
    var
        JobsSetup: Record "Jobs Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        if (SourceJobNo = '') or not SourceJob.Get(SourceJob."No.") then
            Error(Text004, SourceJob.TableCaption);

        JobsSetup.Get();
        JobsSetup.TestField("Job Nos.");
        if TargetJobNo = '' then begin
            TargetJobNo := NoSeriesManagement.GetNextNo(JobsSetup."Job Nos.", 0D, true);
            if not Confirm(Text002, true, TargetJobNo) then begin
                TargetJobNo := '';
                Error('');
            end;
        end else
            NoSeriesManagement.TestManual(JobsSetup."Job Nos.");
    end;
}
