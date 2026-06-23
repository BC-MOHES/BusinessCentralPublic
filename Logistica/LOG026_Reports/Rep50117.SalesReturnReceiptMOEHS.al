report 50117 "Sales - Return Receipt MOEHS"
{
    // #TMW17.00:A001 29.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:T001 15.08.12 DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // #TMW17.10.01:T100 03.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    // 
    // #PMW16.00.02:T250 14.10.10 DEMSR.KHS
    //   Item Contingents
    // 
    // #PMW16.00.02.01:T501 06.12.10 DEMSR.KHS
    //   Check License Permission
    // 
    // #PMW16.00.03.01:T521 04.07.12 DEMSR.IST
    //   License check on Contingent Handling changed for RTC
    // 
    // #PMW17.00:T101 17.10.12 DEMSR.KHS
    //   Upgrade to NAV2013
    // 
    // #PMW17.10.00.03:T100 31.07.14 DEMSR.IST - Rebranding
    // 
    // 135 26.09.19 VCC: Modificaciones añadir Nº devolución y Nº factura correginda. A nivel de línea mostrar lotes y añadir usuario y fecha/hora de regsitro.
    // 139 18.10.19 VCC: Añadir en Layout espacio para la firma de dirección comercial.
    // 242 27.01.21 VCC: Añadir clumnas precio venta e importe línea.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/Log026_Reports/SalesReturnReceiptMOEHS.rdl';

    Caption = 'Sales - Return Receipt MOEHS';

    dataset
    {
        dataitem("Return Receipt Header"; 6660)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Return Receipt';
            column(No_ReturnRcptHeader; "No.")
            {
            }
            column(Logo; CompanyInfo.Picture)
            {
            }
            column(LogoNew; CompanyInfo.NewLogo)
            {
            }
            column(LogoVisibility; CompanyInfo.ActivarNewLogo)
            {

            }
            dataitem(CopyLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; 2000000026)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(SalesReturnRcptCopyText; STRSUBSTNO(Text002, CopyText))
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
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
                    column(SellCustNo_ReturnRcptHdr; "Return Receipt Header"."Sell-to Customer No.")
                    {
                    }
                    column(SellCustNo_ReturnRcptHdrCaption; "Return Receipt Header".FIELDCAPTION("Sell-to Customer No."))
                    {
                    }
                    column(DocDate_ReturnRcptHeader; FORMAT("Return Receipt Header"."Document Date", 0, 4))
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(No1_ReturnRcptHeader; "Return Receipt Header"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_ReturnRcptHeader; "Return Receipt Header"."Your Reference")
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(ShptDt_ReturnRcptHeader; FORMAT("Return Receipt Header"."Shipment Date"))
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PageCaption; STRSUBSTNO(Text003, ''))
                    {
                    }
                    column(CompanyInfoPhoneNoCaption; CompanyInfoPhoneNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoVATRegNoCptn; CompanyInfoVATRegNoCptnLbl)
                    {
                    }
                    column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankNameCptn; CompanyInfoBankNameCptnLbl)
                    {
                    }
                    column(CompanyInfoBankAccNoCptn; CompanyInfoBankAccNoCptnLbl)
                    {
                    }
                    column(ReturnReceiptHeaderNoCptn; ReturnReceiptHeaderNoCptnLbl)
                    {
                    }
                    column(ReturnRcptHdrShptDtCptn; ReturnRcptHdrShptDtCptnLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(ReturnOrderNoCaptionLbl; ReturnOrderNoCaptionLbl)
                    {
                    }
                    column(ReturnOrderNo; "Return Receipt Header"."Return Order No.")
                    {
                    }
                    column(CorrectedInvoiceCaptionLbl; CorrectedInvoiceCaptionLbl)
                    {
                    }
                    column(CorrectedInvoiceNo; ReturnOrderHeader."Corrected Invoice No.")
                    {
                    }
                    column(UsuarioRegistro; "Return Receipt Header"."User ID")
                    {
                    }
                    column(FechaRegistro; FORMAT("Return Receipt Header"."Posting Date", 0, 4))
                    {
                    }
                    dataitem(DimensionLoop1; 2000000026)
                    {
                        DataItemLinkReference = "Return Receipt Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(DimensionLoop1Number; Number)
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

                    dataitem("Return Receipt Line"; 6661)
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Return Receipt Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(ShowInternalInfo; ShowInternalInfo)
                        {
                        }
                        column(TypeInt; TypeInt)
                        {
                        }
                        column(Desc_ReturnReceiptLine; Description)
                        {
                        }
                        column(UOM_ReturnReceiptLine; "Unit of Measure")
                        {
                        }
                        column(Qty_ReturnReceiptLine; Quantity)
                        {
                        }
                        column(No_ReturnReceiptLine; "No.")
                        {
                        }
                        column(UnitPrice_ReturnReceiptLine; "Unit Price")
                        {
                        }
                        column(LineAmount_ReturnReceiptLine; "Item Charge Base Amount")
                        {
                        }
                        column(UOM_ReturnReceiptLineCaption; FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(Qty_ReturnReceiptLineCaption; FIELDCAPTION(Quantity))
                        {
                        }
                        column(Desc_ReturnReceiptLineCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(No_ReturnReceiptLineCaption; FIELDCAPTION("No."))
                        {
                        }
                        column(UnitPrice_ReturnReceiptLineCaption; FIELDCAPTION("Unit Price"))
                        {
                        }
                        column(LblImporteLinea; LblImporteLinea)
                        {
                        }
                        column(LineNo_ReturnReceiptLine; "Line No.")
                        {
                        }
                        column(ContingentManagementPrintText; ContingentManagementPrintText)
                        {
                        }
                        dataitem(VariosDatos; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1));
                            column(NumLote; NumLote)
                            {
                            }
                            column(LotsCaption; LotsLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //-135
                                IF NumLote <> '' THEN
                                    NumLote := COPYSTR(NumLote, 1, (STRLEN(NumLote) - 2))
                                ELSE
                                    NumLote := '';
                                //+135
                            end;
                        }

                        dataitem(DimensionLoop2; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText1; DimText)
                            {
                            }
                            column(DimensionLoop2Number; Number)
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
                        var
                            ValueEntryRelation: Record 6508;
                            ValueEntry: Record 5802;
                            ItemLedgEntry: Record 32;
                        begin
                            IF (NOT ShowCorrectionLines) AND Correction THEN
                                CurrReport.SKIP;

                            DimSetEntry2.SETRANGE("Dimension Set ID", "Dimension Set ID");
                            TypeInt := Type;



                            //-135
                            NumLote := LotsLbl + ': ';
                            ItemLedgEntry.RESET;
                            ItemLedgEntry.SETRANGE("Document No.", "Return Receipt Line"."Document No.");
                            ItemLedgEntry.SETRANGE("Document Line No.", "Return Receipt Line"."Line No.");
                            IF ItemLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    NumLote += ItemLedgEntry."Lot No." + ', ';
                                UNTIL ItemLedgEntry.NEXT = 0;
                            END ELSE
                                NumLote := '';
                            //+135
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
                    }
                    dataitem(Total2; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(BilltoCustNo_ReturnRcptHdr; "Return Receipt Header"."Bill-to Customer No.")
                        {
                        }
                        column(CustAddr1; CustAddr[1])
                        {
                        }
                        column(CustAddr2; CustAddr[2])
                        {
                        }
                        column(CustAddr3; CustAddr[3])
                        {
                        }
                        column(CustAddr4; CustAddr[4])
                        {
                        }
                        column(CustAddr5; CustAddr[5])
                        {
                        }
                        column(CustAddr6; CustAddr[6])
                        {
                        }
                        column(CustAddr7; CustAddr[7])
                        {
                        }
                        column(CustAddr8; CustAddr[8])
                        {
                        }
                        column(BilltoAddressCaption; BilltoAddressCaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowCustAddr THEN
                                CurrReport.BREAK;
                        end;
                    }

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
                        CODEUNIT.RUN(CODEUNIT::"Return Receipt - Printed", "Return Receipt Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := 1 + ABS(NoOfCopies);
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language: Codeunit Language;
                SalesLine: Record 37;
            begin
                CurrReport.LANGUAGE := Language.GetLanguageID('ENU');
                //-242
                LblImporteLinea := SalesLine.FIELDCAPTION("Line Amount");
                //+242

                FormatAddressFields("Return Receipt Header");
                FormatDocumentFields("Return Receipt Header");

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");
                //-135
                IF NOT ReturnOrderHeader.GET(ReturnOrderHeader."Document Type"::"Return Order", "Return Order No.") THEN
                    ReturnOrderHeader.INIT;
                //+135
                IF LogInteraction THEN
                    IF NOT CurrReport.PREVIEW THEN
                        SegManagement.LogDocument(
                          20, "No.", 0, 0, DATABASE::Customer, "Bill-to Customer No.", "Salesperson Code",
                          "Campaign No.", "Posting Description", '');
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
                        ToolTip = 'Especifica si desea que el sistema registre las recepciones de devolución de venta que se imprimen como interacciones y las añada a la tabla Mov. log de interacción.';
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
            InitLogInteraction;
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CalcFields(Picture);
        CompanyInfo.CalcFields(NewLogo);
        SalesSetup.GET;
        FormatDocument.SetLogoPosition(SalesSetup."Logo Position on Documents", CompanyInfo1, CompanyInfo2, CompanyInfo3);
    end;

    trigger OnPreReport()
    begin
        IF NOT CurrReport.USEREQUESTPAGE THEN
            InitLogInteraction;
    end;

    var
        Text002: Label 'Sales - Return Receipt %1', Comment = '%1 = Document No.';
        Text003: Label 'Page %1';
        SalesPurchPerson: Record 13;
        CompanyInfo: Record 79;
        CompanyInfo1: Record 79;
        CompanyInfo2: Record 79;
        CompanyInfo3: Record 79;
        DimSetEntry1: Record 480;
        DimSetEntry2: Record 480;
        RespCenter: Record 5714;
        SalesSetup: Record 311;
        FormatAddr: Codeunit 365;
        FormatDocument: Codeunit 368;
        SegManagement: Codeunit 5051;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        SalesPersonText: Text[20];
        ReferenceText: Text[80];
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        MoreLines: Boolean;
        ShowCustAddr: Boolean;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        ShowCorrectionLines: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        TypeInt: Integer;
        [InDataSet]
        LogInteractionEnable: Boolean;
        CompanyInfoPhoneNoCaptionLbl: Label 'Phone No.';
        CompanyInfoVATRegNoCptnLbl: Label 'VAT Reg. No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoBankNameCptnLbl: Label 'Bank';
        CompanyInfoBankAccNoCptnLbl: Label 'Account No.';
        ReturnReceiptHeaderNoCptnLbl: Label 'Receipt No.';
        ReturnRcptHdrShptDtCptnLbl: Label 'Shipment Date';
        DocumentDateCaptionLbl: Label 'Document Date';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'Email';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        BilltoAddressCaptionLbl: Label 'Bill-to Address';
        "--- TM glob. Vars. ---": Integer;
        // LicPermission: Record "2000000043";
        // TMEngine: Codeunit "5060604";
        // TempTMLine: Record "5060613" temporary;
        // "--- PM ---": Integer;
        // ContingentHandling: Codeunit 5012583;
        ContingentManagementPrintText: Text[250];
        ReturnOrderNoCaptionLbl: Label 'Return Order No.';
        ReturnOrderHeader: Record 36;
        CorrectedInvoiceCaptionLbl: Label 'Corrected Invoice No.';
        LotsLbl: Label 'Batch No.';
        NumLote: Text[250];
        LblImporteLinea: Text;

    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(20) <> '';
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

    local procedure FormatAddressFields(ReturnReceiptHeader: Record 6660)
    begin
        FormatAddr.GetCompanyAddr(ReturnReceiptHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesRcptShipTo(ShipToAddr, ReturnReceiptHeader);
        ShowCustAddr := FormatAddr.SalesRcptBillTo(CustAddr, ShipToAddr, ReturnReceiptHeader);
    end;

    local procedure FormatDocumentFields(ReturnReceiptHeader: Record 6660)
    begin
        WITH ReturnReceiptHeader DO BEGIN
            FormatDocument.SetSalesPerson(SalesPurchPerson, "Salesperson Code", SalesPersonText);

            ReferenceText := FormatDocument.SetText("Your Reference" <> '', FIELDCAPTION("Your Reference"));
        END;
    end;
}

