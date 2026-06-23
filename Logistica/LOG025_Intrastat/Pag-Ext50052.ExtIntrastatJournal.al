pageextension 50052 "ExtIntrastatJournal" extends "Intrastat Report"
{
    // layout
    // {
    //     addlast(Control1)
    //     {
    //         field("VAT Registration No."; "VAT Registration No.")
    //         {
    //             Caption = 'VAT Registration No"';
    //             ApplicationArea = All;
    //         }
    //     }
    // }

    actions
    {
        // modify(CreateFile)
        // {
        //     Visible = false;
        // }
        // modify(GetEntries)
        // {
        //     Visible = false;
        // }
        addfirst(processing)
        {
            action("Proponer líneas MOEHS")
            {
                ApplicationArea = All;
                Caption = 'Propose lines MOEHS';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    VATReportsConfiguration: Record "VAT Reports Configuration";
                    GetItemEntries: Report 50086;
                begin
                    VATReportsConfiguration.SetRange("VAT Report Type", "VAT Report Configuration"::"Intrastat Report");
                    if VATReportsConfiguration.FindFirst and (VATReportsConfiguration."Suggest Lines Codeunit ID" <> 0) then begin
                        CODEUNIT.Run(VATReportsConfiguration."Suggest Lines Codeunit ID", Rec);
                        exit;
                    end;

                    GetItemEntries.SetIntrastatReportHeader(Rec);
                    GetItemEntries.RunModal;
                    Clear(GetItemEntries);
                end;

            }
        }
        addafter(ChecklistReport)
        {
            action("Make Declaration")
            {
                ApplicationArea = All;
                Caption = 'Make Declaration MOEHS';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Create the Intrastat reporting file.';

                trigger OnAction()
                var
                    VATReportsConfiguration: Record "VAT Reports Configuration";
                    ErrorMessage: Record "Error Message";
                begin
                    // FeatureTelemetry.LogUptake('0000I8Z', IntrastatReportTok, Enum::"Feature Uptake Status"::Used);
                    // Commit();

                    // if FindVATReportsConfiguration(VATReportsConfiguration) and
                    //     (VATReportsConfiguration."Validate Codeunit ID" <> 0)
                    // then begin
                    //     Commit();
                    //     Codeunit.Run(VATReportsConfiguration."Validate Codeunit ID", Rec);
                    // end else
                    //     IntrastatReportMgt.ValidateReportWithAdvancedChecklist(Rec, false);

                    // UpdateErrors();
                    // Commit();

                    // ErrorMessage.SetRange("Context Record ID", Rec.recordID);
                    // if not ErrorMessage.IsEmpty() then
                    //     Error(HasErrorsMsg);


                    IntrastatReportHeader.reset;
                    IntrastatReportHeader.setrange("No.", "No.");
                    IF IntrastatReportHeader.FindSet() THEN
                        REPORT.Run(REPORT::IntrastatFicheroMOEHS, true, false, IntrastatReportHeader);


                    FeatureTelemetry.LogUsage('0000I90', IntrastatReportTok, 'File created');
                end;
            }
        }
    }

    var
        ReportPrint: Codeunit "Test Report-Print";
        IntrastatReportLine: Record "Intrastat Report Line";
        IntrastatReportHeader: Record "Intrastat Report Header";
        IntrastatReportMgt: Codeunit IntrastatReportManagement;
        FeatureTelemetry: Codeunit "Feature Telemetry";
        HasErrorsMsg: Label 'One or more errors were found. You must resolve all the errors before you can proceed.';
        IntrastatReportTok: Label 'Intrastat Report', Locked = true;

    local procedure FindVATReportsConfiguration(var VATReportsConfiguration: Record "VAT Reports Configuration"): Boolean
    var
        VATReportConfiguration: Enum "VAT Report Configuration";
    begin
        VATReportsConfiguration.SetRange("VAT Report Type", VATReportConfiguration::"Intrastat Report");
        exit(VATReportsConfiguration.FindFirst());
    end;

}
