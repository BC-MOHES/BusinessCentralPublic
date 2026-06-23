report 50084 "IntrastatMakeDeclarationMOEHS"
{
    Caption = 'Intrastat - Make Declaration';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Intrastat Jnl. Batch"; "Intrastat Report Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            dataitem("Intrastat Jnl. Line"; "Intrastat Report Line")
            {
                DataItemLink = "Intrastat No." = FIELD("No.");
                RequestFilterFields = Type;

                trigger OnAfterGetRecord()
                var
                    CountryRegion: Record "Country/Region";
                    ServerFile: File;
                    ServerFileInStream: InStream;
                    CountryCode: Code[3];
                    CountryOfOriginCode: Code[3];
                    StatSystem: Code[1];
                    VATid: text[50];
                begin
                    if LineCounter >= 1000 then begin
                        LineCounter := 0;
                        IntraFile.Close;
                        Clear(IntraFile);
                        ClientFilename := ClientFilename;
                        ServerFile.Open(FileName);
                        ServerFile.CreateInStream(ServerFileInStream);
                        DataCompression.AddEntry(ServerFileInStream, ClientFilename);
                        ServerFile.Close;
                        FileName := FileMgt.ServerTempFileName('');
                        IntraFile.TextMode := true;
                        IntraFile.WriteMode := true;
                        IntraFile.Create(FileName);
                        IntraFile.CreateOutStream(OutStreamObj);
                        Window.Update(1, StrSubstNo(Text1100001, FileName));
                    end;

                    RecNo := RecNo + 1;
                    LineCounter := LineCounter + 1;

                    Window.Update(2, Round(RecNo / TotalRecNo * 10000, 1));

                    //JournalBatch.Get("Intrastat No.");
                    //JournalBatch.TestField(Reported, false);

                    if ("Tariff No." = '') and
                       ("Country/Region Code" = '') and
                       ("Transaction Type" = '') and
                       ("Transport Method" = '') and
                       ("Total Weight" = 0)
                    then
                        CurrReport.Skip();

                    "Tariff No." := DelChr("Tariff No.");
#if CLEAN19
                    IntraJnlManagement.ValidateReportWithAdvancedChecklist("Intrastat Jnl. Line", Report::"Intrastat - Make Declaration", false);
#else

                    TestField("Tariff No.");
                    TestField("Country/Region Code");
                    TestField("Transaction Type");
                    TestField("Total Weight");
                    TestField(Amount);

#endif

                    if "Total Weight" > 9999999999999.0 then
                        Error(Text1100000, FieldCaption("Total Weight"), "Total Weight");

                    if Amount > 9999999999999.0 then
                        Error(Text1100000, FieldCaption(Amount), Amount);

                    if Quantity > 9999999999999.0 then
                        Error(Text1100000, FieldCaption(Quantity), Quantity);

                    if "Statistical Value" > 9999999999999.0 then
                        Error(Text1100000, FieldCaption("Statistical Value"), "Statistical Value");

                    if CountryRegion.Get("Country/Region Code") then
                        CountryCode := CountryRegion."EU Country/Region Code"
                    else
                        CountryCode := '';
                    if CountryRegion.Get("Country/Region of Origin Code") then
                        CountryOfOriginCode := CountryRegion."EU Country/Region Code"
                    else
                        CountryOfOriginCode := '';
                    case "Statistical System" of
                        0:
                            StatSystem := '';
                        "Statistical System"::"1-Final Destination":
                            StatSystem := '1';
                        "Statistical System"::"2-Temporary Destination":
                            StatSystem := '2';
                        "Statistical System"::"3-Temporary Destination+Transformation":
                            StatSystem := '3';
                        "Statistical System"::"4-Return":
                            StatSystem := '4';
                        "Statistical System"::"5-Return+Transformation":
                            StatSystem := '5';
                    end;

                    if LineCounter <> 1 then
                        OutStreamObj.WriteText; // This command is to move to next line

                    if "Transaction Type" = '11' then
                        ValStat := (Amount - ("Total Weight" * 0.01593));
                    if "Transaction Type" = '21' then
                        ValStat := (Amount + ("Total Weight" * 0.055));

                    TransMet.get("Intrastat Jnl. Line"."Transport Method");
                    IF Country.GET("Intrastat Jnl. Line"."Country/Region Code") THEN
                        CountryCode := Country."EU Country/Region Code"
                    ELSE
                        CountryCode := '';
                    IF Country.GET("Intrastat Jnl. Line"."Country/Region of Origin Code") THEN
                        CountryOfOriginCode := Country."EU Country/Region Code"
                    ELSE
                        CountryOfOriginCode := '';

                    Mtransp := TransMet."Intrastat Code";
                    if Type = Type::Receipt then
                        VATid := ''
                    else
                        VATid := "Partner VAT ID";

                    WriteGrTotalsToFile2022("Intrastat Jnl. Line", CountryCode, CountryOfOriginCode, StatSystem, VATid);
                end;

                trigger OnPostDataItem()
                begin
#if CLEAN19
                    IntraJnlManagement.CheckForJournalBatchError("Intrastat Jnl. Line", true);
#else
                    // if IntrastatSetup."Use Advanced Checklist" then
                    //     IntraJnlManagement.CheckForJournalBatchError("Intrastat Jnl. Line", true);
#endif
                    IntraFile.Close();

                    "Intrastat Jnl. Batch".Reported := true;
                    "Intrastat Jnl. Batch"."Export Date" := WorkDate();
                    "Intrastat Jnl. Batch"."Export Time" := Time;
                    "Intrastat Jnl. Batch".Modify();

                end;

                trigger OnPreDataItem()
                begin
                    Window.Open(
                      '#1###################################################\\' +
                      '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\');
                    TotalRecNo := "Intrastat Jnl. Line".Count();

                    Window.Update(1, StrSubstNo(Text1100001, FileName));
                end;
            }

            trigger OnAfterGetRecord()
            begin
                //TestField(Reported, false);
                IntraReferenceNo := "Statistics Period" + '000000';
                //IntraJnlManagement.ChecklistClearBatchErrors("Intrastat Jnl. Batch");
            end;

            trigger OnPreDataItem()
            begin
                // IntrastatJnlLine4.CopyFilter("Journal Template Name", "Journal Template Name");
                // IntrastatJnlLine4.CopyFilter("Journal Batch Name", Name);
                //IntrastatJnlLine4.CopyFilter("Intrastat No.", "No.");
            end;
        }
    }

    requestpage
    {
        //SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    // field(ExportFormatField; ExportFormat)
                    // {
                    //     Caption = 'Export Format';
                    //     ToolTip = 'Specifies the year for which to report Intrastat. This ensures that the report has the correct format for that year.';
                    //     ApplicationArea = BasicEU;
                    // }
                    field(Filename; ClientFilename)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Intrastat File Name';
                        ToolTip = 'Specifies the Intrastat file.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if not IntrastatSetup.Get then
                exit;

            if IntrastatSetup."Report Receipts" and IntrastatSetup."Report Shipments" then
                exit;

            if IntrastatSetup."Report Receipts" then
                "Intrastat Jnl. Line".SetRange(Type, "Intrastat Jnl. Line".Type::Receipt)
            else
                if IntrastatSetup."Report Shipments" then
                    "Intrastat Jnl. Line".SetRange(Type, "Intrastat Jnl. Line".Type::Shipment)
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        ClientFilename := DefaultFilenameTxt;
    end;

    trigger OnPostReport()
    var
        ServerFileTempBlob: Codeunit "Temp Blob";
        ServerFileInStream: InStream;
        FileToDownload: Text;
    begin
        ClientFilename := ClientFilename;
        FileMgt.BLOBImportFromServerFile(ServerFileTempBlob, FileName);
        ServerFileTempBlob.CreateInStream(ServerFileInStream);
        DataCompression.AddEntry(ServerFileInStream, ClientFilename);
        FileToDownload := ZipFilenameTxt;
        DataCompression.SaveZipArchive(TempZipFileOutStream);
        DataCompression.CloseZipArchive;
        TempZipFile.Close;

        if ServerFileName = '' then
            FileMgt.DownloadHandler(TempZipFileName, '', '', FileMgt.GetToFilterText('', ZipFilenameTxt), ZipFilenameTxt)
        else
            FileMgt.CopyServerFile(TempZipFileName, ServerFileName, true);
    end;

    trigger OnPreReport()
    begin
        TempZipFileName := FileMgt.ServerTempFileName('zip');
        TempZipFile.Create(TempZipFileName);
        TempZipFile.CreateOutStream(TempZipFileOutStream);
        DataCompression.CreateZipArchive;
        FileName := FileMgt.ServerTempFileName('');

        //IntrastatJnlLine4.CopyFilters("Intrastat Jnl. Line");
        if FileName = '' then
            Error(Text000);
        IntraFile.TextMode := true;
        IntraFile.WriteMode := true;
        IntraFile.Create(FileName);
        IntraFile.CreateOutStream(OutStreamObj);

        // if ExportFormatIsSpecified then
        //     ExportFormat := SpecifiedExportFormat;
        //ExportFormat := SpecifiedExportFormat::"2022";
    end;

    var
        Text000: Label 'Enter the file name.';
        //IntrastatJnlLine4: Record "Intrastat Report Line";
        IntrastatSetup: Record "Intrastat Report Setup";
        FileMgt: Codeunit "File Management";
        //IntraJnlManagement: Codeunit IntraJnlManagement;
        DataCompression: Codeunit "Data Compression";
        TempZipFile: File;
        IntraFile: File;
        OutStreamObj: OutStream;
        TempZipFileOutStream: OutStream;
        FileName: Text;
        IntraReferenceNo: Text[10];
        Text1100000: Label 'The value of %1 %2  is bigger than maximum value allowed (9.999.999.999.999).';
        ServerFileName: Text;
        LineCounter: Integer;
        JournalBatch: Record "Intrastat Report Header";
        Text1100001: Label 'Exporting to file %1';
        TotalRecNo: Integer;
        RecNo: Integer;
        Window: Dialog;
        DefaultFilenameTxt: Label 'Default_0.txt', Locked = true;
        ClientFilename: Text;
        TempZipFileName: Text;
        ZipFilenameTxt: Label 'Intrastat.zip', Locked = true;
        //ExportFormat: Enum "Intrastat Export Format";
        //SpecifiedExportFormat: Enum "Intrastat Export Format";
        ExportFormatIsSpecified: Boolean;
        ValStat: Decimal;
        TransMet: Record "Transport Method";
        Country: Record "Country/Region";
        Mtransp: Text;

    procedure InitializeRequest(newServerFileName: Text)
    begin
        ServerFileName := newServerFileName;
    end;

    procedure InitializeRequestWithExportFormat(newServerFileName: Text)
    begin
        ServerFileName := newServerFileName;
        //SpecifiedExportFormat := NewExportFormat;
        ExportFormatIsSpecified := true;
    end;

    // [Scope('OnPrem')]
    // procedure WriteGrTotalsToFile(IntrastatJnlLine: Record "Intrastat Report Line"; CountryCode: Code[3]; CountryOfOriginCode: Code[3]; StatSystem: Code[1])
    // begin


    //     //if ExportFormat = ExportFormat::"2022" then begin
    //     WriteGrTotalsToFile2022(IntrastatJnlLine, CountryCode, CountryOfOriginCode, StatSystem);
    //     //    exit;
    //     // end;

    //     // OutStreamObj.WriteText(
    //     //       CopyStr(CountryCode, 1, 2) + ';' +
    //     //       CopyStr(IntrastatJnlLine.Area, 1, 2) + ';' +
    //     //       CopyStr(IntrastatJnlLine."Shpt. Method Code", 1, 3) + ';' +
    //     //       CopyStr(IntrastatJnlLine."Transaction Type", 1, 2) + ';' +
    //     //       CopyStr(IntrastatJnlLine."Transport Method", 1, 1) + ';' +
    //     //       CopyStr(IntrastatJnlLine."Entry/Exit Point", 1, 4) + ';' +
    //     //       PadStr(IntrastatJnlLine."Tariff No.", 8) + ';' +
    //     //       CopyStr(CountryOfOriginCode, 1, 2) + ';' +
    //     //       StatSystem + ';' +
    //     //       Format(IntrastatJnlLine."Total Weight", 0, '<Precision,3:3><Integer><Decimal>') + ';' +
    //     //       Format(IntrastatJnlLine.Quantity, 0, '<Precision,2:2><Integer><Decimal>') + ';' +
    //     //       Format(IntrastatJnlLine.Amount, 0, '<Precision,2:2><Integer><Decimal>') + ';' +
    //     //       Format(IntrastatJnlLine."Statistical Value", 0, '<Precision,2:2><Integer><Decimal>')
    //     //       );
    // end;

    local procedure WriteGrTotalsToFile2022(IntrastatJnlLine: Record "Intrastat Report Line"; CountryCode: Code[3]; CountryOfOriginCode: Code[3]; StatSystem: Code[1]; txtPartenerVatID: Text[50])
    var
        InfoEmpresa: Record "Company Information";
    begin
        InfoEmpresa.get();
        OutStreamObj.WriteText(
              CopyStr(CountryCode, 1, 2) + ';' +
              CopyStr(InfoEmpresa."Intrastat Area", 1, 2) + ';' +
              CopyStr(IntrastatJnlLine."Shpt. Method Code", 1, 3) + ';' +
              CopyStr(IntrastatJnlLine."Transaction Type", 1, 2) + ';' +
              //CopyStr(IntrastatJnlLine."Transport Method", 1, 1) + ';' +
              CopyStr(Mtransp, 1, 1) + ';' +
              CopyStr(IntrastatJnlLine."Entry/Exit Point", 1, 4) + ';' +
              PadStr(IntrastatJnlLine."Tariff No.", 8) + ';' +
              CopyStr(CountryOfOriginCode, 1, 2) + ';' +
              StatSystem + ';' +
              Format(IntrastatJnlLine."Total Weight", 0, '<Precision,3:3><Integer><Decimal>') + ';' +
            //   Format(IntrastatJnlLine.Quantity, 0, '<Precision,2:><Integer><Decimal>') + ';' +
            ';' +
              Format(IntrastatJnlLine.Amount, 0, '<Precision,2:2><Integer><Decimal>') + ';' +
              Format(ValStat, 0, '<Precision,2:2><Integer><Decimal>') + ';' +
              txtPartenerVatID
              );
    end;

    // [Scope('OnPrem')]
    // procedure FormatTextAmt(Amount: Decimal): Text[13]
    // var
    //     AmtText: Text[13];
    // begin
    //     AmtText := ConvertStr(Format(Amount), ' ', '0');
    //     AmtText := DelChr(AmtText, '=', ',');
    //     while StrLen(AmtText) < 13 do
    //         AmtText := '0' + AmtText;
    //     exit(AmtText);
    // end;
}

