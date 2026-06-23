report 50063 "PurchaseReturnShipment"
{
    // #TMW17.00:A001 31.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:T001 15.08.12 DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // #TMW17.10.01:T100 03.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Compras/COMREP_PedidoCompra/PurchaseReturnShipment.rdl';

    Caption = 'PurchaseReturnShipment';
    dataset
    {
        dataitem("Return Shipment Header"; 6650)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Posted Return Shipment';
            column(No_ReturnShipmentHeader; "No.")
            {
            }
            dataitem(CopyLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; 2000000026)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(PurchReturnShpCaption; STRSUBSTNO(Text002, CopyText))
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(DocDate_ReturnShpHeader; FORMAT("Return Shipment Header"."Document Date", 0, 4))
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourReference_ReturnShpHdr; "Return Shipment Header"."Your Reference")
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(BuyfromVendNo_ReturnShpHdr; "Return Shipment Header"."Buy-from Vendor No.")
                    {
                    }
                    column(BuyfromVendNo_ReturnShpHdrCaption; "Return Shipment Header".FIELDCAPTION("Buy-from Vendor No."))
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(PageCaption; STRSUBSTNO(Text003, ''))
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(CompanyInfoPhoneNoCaption; CompanyInfoPhoneNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoVATRegNoCaption; CompanyInfoVATRegNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankNameCaption; CompanyInfoBankNameCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankAccountNoCaption; CompanyInfoBankAccountNoCaptionLbl)
                    {
                    }
                    column(ReturnShipmentHeaderNoCaption; ReturnShipmentHeaderNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoHomePageCaption; CompanyInfoHomePageCaptionLbl)
                    {
                    }
                    column(CompanyEmailCaption; CompanyEmailCaptionLbl)
                    {
                    }
                    column(DocumentDataCaption; DocumentDataCaptionLbl)
                    {
                    }
                    dataitem(DimensionLoop1; 2000000026)
                    {
                        DataItemLinkReference = "Return Shipment Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(Number_Integer; Number)
                        {
                        }
                        column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN BEGIN
                                IF NOT DimSetEntry1.FINDSET THEN
                                    CurrReport.BREAK;
                            END ELSE
                                IF NOT Continue THEN
                                    CurrReport.BREAK;

                            CLEAR(DimText);
                            Continue := FALSE;
                            REPEAT
                                OldDimText := DimText;
                                IF DimText = '' THEN
                                    DimText := STRSUBSTNO('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                ELSE
                                    DimText :=
                                      STRSUBSTNO(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                                IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                    DimText := OldDimText;
                                    Continue := TRUE;
                                    EXIT;
                                END;
                            UNTIL DimSetEntry1.NEXT = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowInternalInfo THEN
                                CurrReport.BREAK;
                        end;
                    }
                    // dataitem(TMHeader;2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMHeader_Number;TMHeader.Number)
                    //     {
                    //     }
                    //     column(TMHeader_Text;TempTMLine.Text)
                    //     {
                    //     }
                    //     column(TMHeader_Italic;TempTMLine.Italic)
                    //     {
                    //     }
                    //     column(TMHeader_Bold;TempTMLine.Bold)
                    //     {
                    //     }
                    //     column(TMHeader_Underline;TempTMLine.Underline)
                    //     {
                    //     }
                    //     column(TMHeader_Color;TempTMLine.Color)
                    //     {
                    //     }

                    //     trigger OnAfterGetRecord()
                    //     begin
                    //         // >> #TMW17.00:A001
                    //         IF Number = 1 THEN
                    //           TempTMLine.FINDFIRST
                    //         ELSE
                    //           TempTMLine.NEXT;
                    //         // << #TMW17.00:A001
                    //     end;

                    //     trigger OnPreDataItem()
                    //     begin
                    //         // >> #TMW17.00:A001
                    //         IF TestLicPermissionTM THEN BEGIN
                    //           // >> #TMW17.10.01:T100
                    //           // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Return Shipment Header",
                    //           //                                    "Return Shipment Header", CurrReport.OBJECTID(FALSE));
                    //           TMEngine.GetTextSetForReport(TempTMLine,"Return Shipment Header"."Text Set ID Header",CurrReport.OBJECTID(FALSE));
                    //           // << #TMW17.10.01:T100
                    //           SETRANGE(Number, 1, TempTMLine.COUNT);
                    //         END ELSE BEGIN
                    //           CurrReport.BREAK;
                    //         END;
                    //         // << #TMW17.00:A001
                    //     end;
                    // }
                    dataitem("Return Shipment Line"; 6651)
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Return Shipment Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(TypeInt; TypeInt)
                        {
                        }
                        column(ShowInternalInfo; ShowInternalInfo)
                        {
                        }
                        column(Description_ReturnShpLine; Description)
                        {
                        }
                        column(UOM_ReturnShpLine; "Unit of Measure")
                        {
                        }
                        column(Qty_ReturnShipmentLine; Quantity)
                        {
                        }
                        column(No_ReturnShipmentLine; "No.")
                        {
                        }
                        column(LineNo_ReturnShipmentLine; "Line No.")
                        {
                        }
                        column(UOM_ReturnShpLineCaption; FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(Qty_ReturnShipmentLineCaption; FIELDCAPTION(Quantity))
                        {
                        }
                        column(Description_ReturnShpLineCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(No_ReturnShipmentLineCaption; FIELDCAPTION("No."))
                        {
                        }
                        column(TMLine_Number; 1)
                        {
                        }
                        // dataitem(TMLine;2000000026)
                        // {
                        //     DataItemTableView = SORTING(Number);
                        //     column(TMLine_Number;TMLine.Number)
                        //     {
                        //     }
                        //     column(TMLine_Text;TempTMLine.Text)
                        //     {
                        //     }
                        //     column(TMLine_Italic;TempTMLine.Italic)
                        //     {
                        //     }
                        //     column(TMLine_Bold;TempTMLine.Bold)
                        //     {
                        //     }
                        //     column(TMLine_Underline;TempTMLine.Underline)
                        //     {
                        //     }
                        //     column(TMLine_Color;TempTMLine.Color)
                        //     {
                        //     }

                        //     trigger OnAfterGetRecord()
                        //     begin
                        //         // >> #TMW17.00:A001
                        //         IF Number = 1 THEN
                        //           TempTMLine.FINDFIRST
                        //         ELSE
                        //           TempTMLine.NEXT;
                        //         // << #TMW17.00:A001
                        //     end;

                        //     trigger OnPreDataItem()
                        //     begin
                        //         // >> #TMW17.00:A001
                        //         IF TestLicPermissionTM THEN BEGIN
                        //           // >> #TMW17.10.01:T100
                        //           // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Return Shipment Line",
                        //           //                                    "Return Shipment Line", CurrReport.OBJECTID(FALSE));
                        //           TMEngine.GetTextSetForReport(TempTMLine,"Return Shipment Line"."Text Set ID",CurrReport.OBJECTID(FALSE));
                        //           // << #TMW17.10.01:T100
                        //           SETRANGE(Number, 1, TempTMLine.COUNT);
                        //         END ELSE BEGIN
                        //           CurrReport.BREAK;
                        //         END;
                        //         // << #TMW17.00:A001
                        //     end;
                        // }
                        dataitem(DimensionLoop2; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText_DimensionLoop2; DimText)
                            {
                            }
                            column(Number_DimensionLoop2; Number)
                            {
                            }
                            column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN BEGIN
                                    IF NOT DimSetEntry2.FINDSET THEN
                                        CurrReport.BREAK;
                                END ELSE
                                    IF NOT Continue THEN
                                        CurrReport.BREAK;

                                CLEAR(DimText);
                                Continue := FALSE;
                                REPEAT
                                    OldDimText := DimText;
                                    IF DimText = '' THEN
                                        DimText := STRSUBSTNO('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1; %2 - %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                    IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                        DimText := OldDimText;
                                        Continue := TRUE;
                                        EXIT;
                                    END;
                                UNTIL DimSetEntry2.NEXT = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                IF NOT ShowInternalInfo THEN
                                    CurrReport.BREAK;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF (NOT ShowCorrectionLines) AND Correction THEN
                                CurrReport.SKIP;

                            DimSetEntry2.SETRANGE("Dimension Set ID", "Dimension Set ID");
                            TypeInt := Type;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := FIND('+');
                            WHILE MoreLines AND (Description = '') AND ("No." = '') AND (Quantity = 0) DO
                                MoreLines := NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK;
                            SETRANGE("Line No.", 0, "Line No.");
                        end;
                    }
                    dataitem(Total; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));

                        trigger OnAfterGetRecord()
                        begin
                            PayToVendorNo := "Return Shipment Header"."Pay-to Vendor No.";
                            BuyFromVendorNo := "Return Shipment Header"."Buy-from Vendor No.";
                            PayToCaption := "Return Shipment Header".FIELDCAPTION("Pay-to Vendor No.");
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF "Return Shipment Header"."Buy-from Vendor No." = "Return Shipment Header"."Pay-to Vendor No." THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(Total2; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(VendAddr1; VendAddr[1])
                        {
                        }
                        column(VendAddr2; VendAddr[2])
                        {
                        }
                        column(VendAddr3; VendAddr[3])
                        {
                        }
                        column(VendAddr4; VendAddr[4])
                        {
                        }
                        column(VendAddr5; VendAddr[5])
                        {
                        }
                        column(VendAddr6; VendAddr[6])
                        {
                        }
                        column(VendAddr7; VendAddr[7])
                        {
                        }
                        column(VendAddr8; VendAddr[8])
                        {
                        }
                        column(PayToVendorNo; PayToVendorNo)
                        {
                        }
                        column(BuyFromVendorNo; BuyFromVendorNo)
                        {
                        }
                        column(PayToVendorNo_Total2; PayToCaption)
                        {
                        }
                        column(PaytoAddressCaption; PaytoAddressCaptionLbl)
                        {
                        }
                    }
                    // dataitem(TMFooter;2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMFooter_Number;TMFooter.Number)
                    //     {
                    //     }
                    //     column(TMFooter_Text;TempTMLine.Text)
                    //     {
                    //     }
                    //     column(TMFooter_Italic;TempTMLine.Italic)
                    //     {
                    //     }
                    //     column(TMFooter_Bold;TempTMLine.Bold)
                    //     {
                    //     }
                    //     column(TMFooter_Underline;TempTMLine.Underline)
                    //     {
                    //     }
                    //     column(TMFooter_Color;TempTMLine.Color)
                    //     {
                    //     }

                    //     trigger OnAfterGetRecord()
                    //     begin
                    //         // >> #TMW17.00:A001
                    //         IF Number = 1 THEN
                    //           TempTMLine.FINDFIRST
                    //         ELSE
                    //           TempTMLine.NEXT;
                    //         // << #TMW17.00:A001
                    //     end;

                    //     trigger OnPreDataItem()
                    //     begin
                    //         // >> #TMW17.00:A001
                    //         IF TestLicPermissionTM THEN BEGIN
                    //           // >> #TMW17.10.01:T100
                    //           // TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Return Shipment Header",
                    //           //                                    "Return Shipment Header", CurrReport.OBJECTID(FALSE));
                    //           TMEngine.GetTextSetForReport(TempTMLine,"Return Shipment Header"."Text Set ID Footer",CurrReport.OBJECTID(FALSE));
                    //           // << #TMW17.10.01:T100
                    //           SETRANGE(Number, 1, TempTMLine.COUNT);
                    //         END ELSE BEGIN
                    //           CurrReport.BREAK;
                    //         END;
                    //         // << #TMW17.00:A001
                    //     end;
                    // }
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := FormatDocument.GetCOPYText;
                        OutputNo += 1;
                    END;
                    CurrReport.PAGENO := 1;
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        CODEUNIT.RUN(CODEUNIT::"Return Shipment - Printed", "Return Shipment Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := ABS(NoOfCopies) + 1;
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language: Codeunit Language;
            begin
                CurrReport.Language := Language.GetLanguageIdOrDefault("Language Code");

                FormatAddressFields("Return Shipment Header");
                FormatDocumentFields("Return Shipment Header");

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                IF LogInteraction THEN
                    IF NOT CurrReport.PREVIEW THEN
                        SegManagement.LogDocument(
                          21, "No.", 0, 0, DATABASE::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');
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
                    field(NoOfCopies; NoOfCopies)
                    {
                        Caption = 'No. of Copies';
                        ToolTip = 'Especifica cuántas copias del documento se van a imprimir.';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                        ToolTip = 'Especifica si desea que el informe impreso muestre información para uso interno exclusivamente.';
                    }
                    field(ShowCorrectionLines; ShowCorrectionLines)
                    {
                        Caption = 'Show Correction Lines';
                        ToolTip = 'Especifica si se mostrarán en el informe las líneas de corrección provocadas al deshacer un registro de cantidad.';
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Especifica si desea que el programa registre esta interacción.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable := TRUE;
        end;

        trigger OnOpenPage()
        begin
            LogInteraction := SegManagement.FindInteractionTemplateCode(21) <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        CompanyInfo.GET;
    end;

    var
        Text002: Label 'Purchase - Return Shipment %1', Comment = '%1 = Document No.';
        Text003: Label 'Page %1';
        CompanyInfo: Record 79;
        SalesPurchPerson: Record 13;
        DimSetEntry1: Record 480;
        DimSetEntry2: Record 480;
        RespCenter: Record 5714;
        FormatAddr: Codeunit 365;
        FormatDocument: Codeunit 368;
        SegManagement: Codeunit 5051;
        VendAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        PurchaserText: Text[30];
        ReferenceText: Text[80];
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        MoreLines: Boolean;
        ShowCorrectionLines: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        TypeInt: Integer;
        PayToVendorNo: Code[20];
        BuyFromVendorNo: Code[20];
        PayToCaption: Text[30];
        [InDataSet]
        LogInteractionEnable: Boolean;
        CompanyInfoPhoneNoCaptionLbl: Label 'Phone No.';
        CompanyInfoVATRegNoCaptionLbl: Label 'VAT Reg. No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoBankAccountNoCaptionLbl: Label 'Account No.';
        ReturnShipmentHeaderNoCaptionLbl: Label 'Shipment No.';
        CompanyInfoHomePageCaptionLbl: Label 'Home Page';
        CompanyEmailCaptionLbl: Label 'Email';
        DocumentDataCaptionLbl: Label 'Document Date';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        PaytoAddressCaptionLbl: Label 'Pay-to Address';
        "--- TM glob. Vars. ---": Integer;
    // LicPermission: Record "2000000043";
    // TMEngine: Codeunit "5060604";
    // TempTMLine: Record "5060613" temporary;

    procedure InitializeRequest(NewNoOfCopies: Decimal; NewShowInternalInfo: Boolean; NewShowCorrectionLines: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ShowCorrectionLines := NewShowCorrectionLines;
        LogInteraction := NewLogInteraction;
    end;

    procedure "--- Text Module ---"()
    begin
    end;

    // procedure TestLicPermissionTM(): Boolean
    // begin
    //     // >> #TMW17.00:A001
    //     IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
    //        (LicPermission."Object Number" <> CODEUNIT::"Text Module Engine")  // #TMW17.10.01:T100
    //     THEN BEGIN
    //       LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Engine");  // #TMW17.10.01:T100
    //     END;

    //     IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
    //       EXIT(TRUE);
    //     END ELSE BEGIN
    //       EXIT(FALSE);
    //     END;
    //     // << #TMW17.00:A001
    // end;

    local procedure FormatAddressFields(var ReturnShipmentHeader: Record 6650)
    begin
        FormatAddr.GetCompanyAddr(ReturnShipmentHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.PurchShptBuyFrom(ShipToAddr, ReturnShipmentHeader);
        FormatAddr.PurchShptPayTo(VendAddr, ReturnShipmentHeader);
    end;

    local procedure FormatDocumentFields(ReturnShipmentHeader: Record 6650)
    begin
        WITH ReturnShipmentHeader DO BEGIN
            FormatDocument.SetPurchaser(SalesPurchPerson, "Purchaser Code", PurchaserText);

            ReferenceText := FormatDocument.SetText("Your Reference" <> '', FIELDCAPTION("Your Reference"));
        END;
    end;
}

