codeunit 50052 "BEN Substitute Report NIQ"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::ReportManagement, 'OnAfterSubstituteReport', '', false, false)]
    local procedure OnSubstituteReport(ReportId: Integer; var NewReportId: Integer)
    begin
        if CompanyName = 'BENECHIM, S.R.L.' then begin
            if ReportId = Report::"Detail Trial Balance" then
                NewReportId := Report::"BEN Detail Trial Balance NIQ";
        end;
    end;

}
