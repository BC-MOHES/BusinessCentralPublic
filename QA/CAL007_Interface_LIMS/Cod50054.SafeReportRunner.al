codeunit 50054 "Safe Report Runner"
{
    Subtype = Normal;
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        ReportID: Integer;
    begin
        // Rec es el Job Queue Entry
        if not Evaluate(ReportID, Rec."Parameter String") then
            exit;

        RunReportSafe(ReportID);
    end;

    procedure RunReportSafe(ReportID: Integer)
    var
        Obj: Record AllObjWithCaption;
    begin
        if Obj.Get(Obj."Object Type"::Report, ReportID) then begin
            // Ejecutar el report
            Report.Run(ReportID, false, false);

            // Enviar email con la descripción del report
            SendSuccessEmail(ReportID, Obj."Object Caption");
        end else
            LogMissingReport(ReportID);
    end;

    local procedure LogMissingReport(ReportID: Integer)
    var
        Log: Record "Job Queue Log Entry";
    begin
        Log.Init();
        //Log."Source" := 'Generic Report Runner';
        Log."Description" := StrSubstNo(
            'El report %1 no existe en esta versión de la extensión.',
            ReportID);
        Log.Insert();
    end;

    local procedure SendSuccessEmail(ReportID: Integer; ReportCaption: Text)
    var

        CompanyInfo: Record "Company Information";

        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Purchase Proposal Lines";
        URLText: text;
        RecordURL: record Incidencias;
        Recipients: List of [Text];
        Body: Text;
        Body2: Text;
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        CompanyInfo.Get();

        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        if GroupMember.FindSet() then begin
            repeat
                Recipients.Add(GroupMember."E-Mail");
            until GroupMember.Next() = 0;
        end;

        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> Se ha ejecutado correctamente el report <h3>' + ReportCaption + '</h3></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        EmailMessage.Create(Recipients, 'REPORT CORRECTAMENTE EJECUTADO EN ' + UpperCase(CompanyName), Body, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;
}