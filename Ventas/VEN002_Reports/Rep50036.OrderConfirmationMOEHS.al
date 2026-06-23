report 50036 "Order Confirmation MOEHS"
{
    // #TMW17.00:A001 29.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:A001 18.05.12  DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // #TMW17.01:T502 25.10.13  DEMSR.SSZ
    //   #Hidden Property transfered from Line Text control to the whole line
    //   #completed dynamic layout in Line Text
    // #TMW17.10.01:T100 01.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    // 
    // #AMPW17.10.01:T102 01.08.14 DEMSR.KHS
    //   add Proforma invoice
    // 
    // #AMPW18.00.00.04:T500 03.03.15 DEMSR.KHS
    //   Proforma Invoice header not used
    // 
    // #AMPW110.00.03:T500 07.06.17 DEMSR.SSZ
    //   Proforma Invoice header not used
    // 
    // 001 MOEHS/VCC 08.10.18 : Mostrar campo "Logistics Request Inside".
    // 002 MOEHS/VCC 08.10.18 : Mostrar observaciones cliente.
    // 123 VCC 22.08.19: Logo calculado de info empresa. Fijo derecha.
    // 128 VCC 19.09.19: Mostrar Nomrbe largo si está informado.
    // 211 VCC 02.10.20: Añadir pie de página con registro mercantil.
    // 212 VCC 09.10.20: Ajustes Layout mas espacio a home page e email para que no haga sato de línea y se corten datos de la cabecera.
    // 288 VCC 07.05.21: Mostrar en Layout textos del Factbox de requerimientos.
    // DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ventas/VEN002_Reports/OrderConfirmation.rdl';

    Caption = 'Order Confirmation';
    PreviewMode = PrintLayout;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Header"; 36)
        {
            DataItemTableView = SORTING("Document Type", "No.")
                                WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Sales Order';
            column(PaymentTermsDescription; PaymentTerms.Description)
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
            column(ShipmentMethodDescription; ShipmentMethod.Description)
            {
            }
            column(PaymentMethodDescription; PaymentMethod.Description)
            {
            }
            column(DocType_SalesHeader; "Document Type")
            {
            }
            column(No_SalesHeader; "No.")
            {
            }
            column(PaymentTermsCaption; PaymentTermsCaptionLbl)
            {
            }
            column(ShipmentMethodCaption; ShipmentMethodCaptionLbl)
            {
            }
            column(PaymentMethodCaption; PaymentMethodCaptionLbl)
            {
            }
            column(HomePageCaption; HomePageCaptionLbl)
            {
            }
            column(EmailCaption; EmailCaptionLbl)
            {
            }
            column(DocumentDateCaption; DocumentDateCaptionLbl)
            {
            }
            column(AllowInvDiscCaption; AllowInvDiscCaptionLbl)
            {
            }
            column(DescTrab; CommentText)
            {
            }
            column(LogisticsRequestInside; RequestText)
            {
            }
            column(ObservacionesCliente; ObservacionesCliente)
            {
            }
            dataitem(CopyLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; 2000000026)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(SalesHeaderCopyText; STRSUBSTNO(TitleTxt, CopyText))
                    {
                    }
                    column(CustAddr1; txtNombreLargoFactura)
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoVATRegistrationNo; CompanyInfo."VAT Registration No.")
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
                    column(BilltoCustNo_SalesHeader; "Sales Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocDate_SalesHeader; FORMAT("Sales Header"."Document Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesHeader; "Sales Header"."VAT Registration No.")
                    {
                    }
                    column(ShipmentDate_SalesHeader; FORMAT("Sales Header"."Shipment Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(SalesHeaderNo1; "Sales Header"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_SalesHeader; "Sales Header"."Your Reference")
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(PricesIncludVAT_SalesHeader; "Sales Header"."Prices Including VAT")
                    {
                    }
                    column(PageCaption; PageCaptionCap)
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PricesInclVATYesNo_SalesHeader; FORMAT("Sales Header"."Prices Including VAT"))
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(VATRegNoCaption; VATRegNoCaptionLbl)
                    {
                    }
                    column(GiroNoCaption; GiroNoCaptionLbl)
                    {
                    }
                    column(BankNameCaption; BankNameCaptionLbl)
                    {
                    }
                    column(BankAccountNoCaption; BankAccountNoCaptionLbl)
                    {
                    }
                    column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                    {
                    }
                    column(OrderNoCaption; OrderNoCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesHeaderCaption; "Sales Header".FIELDCAPTION("Bill-to Customer No."))
                    {
                    }
                    column(PricesIncludVAT_SalesHeaderCaption; "Sales Header".FIELDCAPTION("Prices Including VAT"))
                    {
                    }
                    column(CACCaption; CACCaptionLbl)
                    {
                    }
                    column(ShipMeth; "Sales Header"."Shipment Method Code")
                    {
                    }
                    column(TransMeth; "Sales Header"."Transport Method")
                    {
                    }
                    column(PobIncot; "Sales Header"."Población Incoterm")
                    {
                    }
                    column(ExtDoc; "Sales Header"."External Document No.")
                    {
                    }
                    column(ExtDoc_Lbl; ExtDocLbl)
                    {
                    }
                    column(StsDoc; "Sales Header"."Status order")
                    {
                    }
                    column(StsDoc_Lbl; StsDocLbl)
                    {
                    }
                    column(SelltoCustNo; "Sales Header"."Sell-to Customer No.")
                    {
                    }
                    column(SelltoCustNo_Capt; "Sales Header".FIELDCAPTION("Sell-to Customer No."))
                    {
                    }
                    column(SelltoCustName; txtNombreLargoVenta)
                    {
                    }
                    column(SelltoCustAddr; "Sales Header"."Sell-to Address")
                    {
                    }
                    column(FechaPreCoa; FORMAT("Sales Header"."Fecha PRE-COA", 0, '<Day,2>/<Month,2>/<Year>'))
                    {

                    }
                    column(FechaPreDocs; FORMAT("Sales Header"."Fecha PRE-DOCS", 0, '<Day,2>/<Month,2>/<Year>'))
                    {

                    }
                    column(FechaPreCoaLabel; FechaPreCoaLabel)
                    {

                    }
                    column(FechaPreDocLabel; FechaPreDocLabel)
                    {

                    }
                    column(SelltoCustCity; "Sales Header"."Sell-to City")
                    {
                    }
                    column(SelltoCustCount; "Sales Header"."Bill-to County")
                    {
                    }
                    column(SelltoCustCountry; "Sales Header"."Bill-to Country/Region Code")
                    {
                    }
                    column(SelltoCustCountryExtra; "Sales Header"."Sell-to Country/Region Code")
                    {
                    }
                    column(CompanyInfoRegMercantil; CompanyInfo."Registro mercantil")
                    {
                    }
                    column(txtCorrespondencia1; txtCorrespondencia1)
                    {
                    }
                    column(txtCorrespondencia2; txtCorrespondencia2)
                    {
                    }
                    dataitem(DimensionLoop1; 2000000026)
                    {
                        DataItemLinkReference = "Sales Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText_DimLoop1; DimText)
                        {
                        }
                        column(Number_DimLoop1; Number)
                        {
                        }
                        column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN BEGIN
                                IF NOT DimSetEntry1.FIND('-') THEN
                                    CurrReport.BREAK;
                            END ELSE
                                IF NOT Continue THEN
                                    CurrReport.BREAK;

                            CLEAR(DimText);
                            Continue := FALSE;
                            REPEAT
                                OldDimText := DimText;
                                IF DimText = '' THEN
                                    DimText := STRSUBSTNO('%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                ELSE
                                    DimText :=
                                      STRSUBSTNO(
                                        '%1, %2 %3', DimText,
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
                    // dataitem(TMHeader; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMHeader_Number; TMHeader.Number)
                    //     {
                    //     }
                    // column(TMHeader_Text;TempTMLine.Text)
                    // {
                    // }
                    // column(TMHeader_Italic;TempTMLine.Italic)
                    // {
                    // }
                    // column(TMHeader_Bold;TempTMLine.Bold)
                    // {
                    // }
                    // column(TMHeader_Underline;TempTMLine.Underline)
                    // {
                    // }
                    // column(TMHeader_Color;TempTMLine.Color)
                    // {
                    // }

                    // trigger OnAfterGetRecord()
                    // begin
                    //     // >> #TMW17.00:A001
                    //     IF Number = 1 THEN
                    //       TempTMLine.FINDFIRST
                    //     ELSE
                    //       TempTMLine.NEXT;
                    //     // << #TMW17.00:A001
                    // end;

                    // trigger OnPreDataItem()
                    // begin
                    //     // >> #TMW17.00:A001
                    //     IF TestLicPermissionTM THEN BEGIN
                    //       // >> #TMW17.10.01:T100
                    //       // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Header", "Sales Header", CurrReport.OBJECTID(FALSE));
                    //       TMEngine.GetTextSetForReport(TempTMLine,"Sales Header"."Text Set ID Header",CurrReport.OBJECTID(FALSE));
                    //       // << #TMW17.10.01:T100

                    //       SETRANGE(Number, 1, TempTMLine.COUNT);
                    //     END ELSE BEGIN
                    //       CurrReport.BREAK;
                    //     END;
                    //     // << #TMW17.00:A001
                    // end;
                    // }
                    dataitem("Sales Line"; 37)
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"),
                                       "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");

                        trigger OnPreDataItem()
                        begin
                            CurrReport.BREAK;
                        end;
                    }
                    dataitem(RoundLoop; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(LineAmt_SalesLine; SalesLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Desc_SalesLine; "Sales Line".Description)
                        {
                        }
                        column(NNCSalesLineLineAmt; NNC_SalesLineLineAmt)
                        {
                        }
                        column(NNCSalesLineInvDiscAmt; NNC_SalesLineInvDiscAmt)
                        {
                        }
                        column(NNCTotalExclVAT; NNC_TotalExclVAT)
                        {
                        }
                        column(NNCVATAmt; NNC_VATAmt)
                        {
                        }
                        column(NNCPmtDiscOnVAT; NNC_PmtDiscOnVAT)
                        {
                        }
                        column(NNCTotalInclVAT2; NNC_TotalInclVAT2)
                        {
                        }
                        column(NNCVatAmt2; NNC_VatAmt2)
                        {
                        }
                        column(NNCTotalExclVAT2; NNC_TotalExclVAT2)
                        {
                        }
                        column(VATBaseDisc_SalesHeader; "Sales Header"."VAT Base Discount %")
                        {
                        }
                        column(AsmInfoExistsForLine; AsmInfoExistsForLine)
                        {
                        }
                        column(No2_SalesLine; "Sales Line"."No.")
                        {
                        }
                        column(Qty_SalesLine; "Sales Line".Quantity)
                        {
                        }
                        column(UOM_SalesLine; "Sales Line"."Unit of Measure")
                        {
                        }
                        column(UnitPrice_SalesLine; "Sales Line"."Unit Price")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 2;
                        }
                        column(LineDisc_SalesLine; "Sales Line"."Line Discount %")
                        {
                        }
                        column(LineAmt1_SalesLine; "Sales Line"."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(AllowInvDisc_SalesLine; "Sales Line"."Allow Invoice Disc.")
                        {
                        }
                        column(VATIdentifier_SalesLine; "Sales Line"."VAT Identifier")
                        {
                        }
                        column(OutQuant_SalesLine; SalesLine."Outstanding Quantity")
                        {
                        }
                        column(Type_SalesLine; FORMAT("Sales Line".Type))
                        {
                        }
                        column(No1_SalesLine; "Sales Line"."Line No.")
                        {
                        }
                        column(AllowInvDisYesNo_SalesLine; FORMAT("Sales Line"."Allow Invoice Disc."))
                        {
                        }
                        column(SalesLineInvDiscAmt; SalesLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(SalesLineLineAmtInvDiscAmt; -SalesLine."Pmt. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(NNCPmtDiscGivenAmount; NNC_PmtDiscGivenAmount)
                        {
                        }
                        column(SalesLinePmtDiscGivenAmt; SalesLine."Pmt. Discount Amount")
                        {
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(VATAmtLineVATAmtText; VATAmountLine.VATAmountText)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(VATAmount; VATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(SalesLineLAmtInvDiscAmtVATAmt; SalesLine."Line Amount" - SalesLine."Inv. Discount Amount" - SalesLine."Pmt. Discount Amount" + VATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATDiscountAmount; -VATDiscountAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBaseAmount; VATBaseAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(UnitPriceCaption; UnitPriceCaptionLbl)
                        {
                        }
                        column(DiscountCaption; DiscountCaptionLbl)
                        {
                        }
                        column(AmountCaption; AmountCaptionLbl)
                        {
                        }
                        column(InvDiscAmtCaption; InvDiscAmtCaptionLbl)
                        {
                        }
                        column(SubtotalCaption; SubtotalCaptionLbl)
                        {
                        }
                        column(PmtDiscGivenAmtCaption; PmtDiscGivenAmtCaptionLbl)
                        {
                        }
                        column(PaymentDiscVATCaption; PaymentDiscVATCaptionLbl)
                        {
                        }
                        column(Desc_SalesLineCaption; "Sales Line".FIELDCAPTION(Description))
                        {
                        }
                        column(No_SalesLineCaption; "Sales Line".FIELDCAPTION("No."))
                        {
                        }
                        column(Qty_SalesLineCaption; "Sales Line".FIELDCAPTION(Quantity))
                        {
                        }
                        column(UOM_SalesLineCaption; "Sales Line".FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(AllowInvDisc_SalesLineCaption; "Sales Line".FIELDCAPTION("Allow Invoice Disc."))
                        {
                        }
                        column(VATIdentifier_SalesLineCaption; "Sales Line".FIELDCAPTION("VAT Identifier"))
                        {
                        }
                        column(TProd; WTipoPRod)
                        {
                        }
                        dataitem(DimensionLoop2; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText_DimLoop2; DimText)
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
                                        DimText := STRSUBSTNO('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1, %2 %3', DimText,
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

                                DimSetEntry2.SETRANGE("Dimension Set ID", "Sales Line"."Dimension Set ID");
                            end;
                        }
                        dataitem(AsmLoop; 2000000026)
                        {
                            column(AsmLineUnitOfMeasureText; GetUnitOfMeasureDescr(AsmLine."Unit of Measure Code"))
                            {
                            }
                            column(AsmLineQuantity; AsmLine.Quantity)
                            {
                            }
                            column(AsmLineDescription; BlanksForIndent + AsmLine.Description)
                            {
                            }
                            column(AsmLineNo; BlanksForIndent + AsmLine."No.")
                            {
                            }
                            column(AsmLineType; AsmLine.Type)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN
                                    AsmLine.FINDSET
                                ELSE
                                    AsmLine.NEXT;
                            end;

                            trigger OnPreDataItem()
                            begin
                                IF NOT DisplayAssemblyInformation THEN
                                    CurrReport.BREAK;
                                IF NOT AsmInfoExistsForLine THEN
                                    CurrReport.BREAK;
                                AsmLine.SETRANGE("Document Type", AsmHeader."Document Type");
                                AsmLine.SETRANGE("Document No.", AsmHeader."No.");
                                SETRANGE(Number, 1, AsmLine.COUNT);
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN
                                SalesLine.FIND('-')
                            ELSE
                                SalesLine.NEXT;
                            "Sales Line" := SalesLine;
                            IF DisplayAssemblyInformation THEN
                                AsmInfoExistsForLine := SalesLine.AsmToOrderExists(AsmHeader);

                            IF NOT "Sales Header"."Prices Including VAT" AND
                               (SalesLine."VAT Calculation Type" = SalesLine."VAT Calculation Type"::"Full VAT")
                            THEN
                                SalesLine."Line Amount" := 0;

                            IF (SalesLine.Type = SalesLine.Type::"G/L Account") AND (NOT ShowInternalInfo) THEN
                                "Sales Line"."No." := '';

                            NNC_SalesLineLineAmt += SalesLine."Line Amount";
                            NNC_SalesLineInvDiscAmt += SalesLine."Inv. Discount Amount";

                            NNC_TotalLCY := NNC_SalesLineLineAmt - NNC_SalesLineInvDiscAmt;

                            NNC_TotalExclVAT := NNC_TotalLCY;
                            NNC_VATAmt := VATAmount;
                            NNC_TotalInclVAT := NNC_TotalLCY - NNC_VATAmt;

                            NNC_PmtDiscOnVAT := -VATDiscountAmount;

                            NNC_TotalInclVAT2 := TotalAmountInclVAT;

                            NNC_VatAmt2 := VATAmount;
                            NNC_TotalExclVAT2 := VATBaseAmount;
                            NNC_PmtDiscGivenAmount := NNC_PmtDiscGivenAmount - SalesLine."Pmt. Discount Amount";

                            /// MOEHS 150118
                            WTipoPRod := '';
                            TipoProd.SETCURRENTKEY("Item No.", "Item Type");
                            TipoProd.SETFILTER("Item No.", "Sales Line"."No.");
                            TipoProd.SETFILTER("Item Type", "Sales Line"."Item Type");
                            //TipoProd.GET(SalesLine."No.","Sales Line"."Item Type");
                            IF "Sales Line"."Item Type" <> '' THEN BEGIN
                                IF TipoProd.FIND('-') THEN
                                    WTipoPRod := TipoProd.Comment;
                            END
                            /// ------150118
                        end;

                        trigger OnPostDataItem()
                        begin
                            SalesLine.DELETEALL;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := SalesLine.FIND('+');
                            WHILE MoreLines AND (SalesLine.Description = '') AND (SalesLine."Description 2" = '') AND
                                  (SalesLine."No." = '') AND (SalesLine.Quantity = 0) AND
                                  (SalesLine.Amount = 0)
                            DO
                                MoreLines := SalesLine.NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK;
                            SalesLine.SETRANGE("Line No.", 0, SalesLine."Line No.");
                            SETRANGE(Number, 1, SalesLine.COUNT);
                            CurrReport.CREATETOTALS(SalesLine."Line Amount", SalesLine."Inv. Discount Amount", SalesLine."Pmt. Discount Amount");
                        end;
                    }
                    dataitem(VATCounter; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmountLineVATECBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineVATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineLineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscBaseAmt; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscAmtPmtDiscAmt; VATAmountLine."Invoice Discount Amount" + VATAmountLine."Pmt. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineECAmt; VATAmountLine."EC Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineVAT_VATCounter; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 6;
                        }
                        column(VATAmtLineVATIdentifier_VATCounter; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATAmountLineEC; VATAmountLine."EC %")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATPecrentCaption; VATPecrentCaptionLbl)
                        {
                        }
                        column(VATECBaseCaption; VATECBaseCaptionLbl)
                        {
                        }
                        column(VATAmountCaption; VATAmountCaptionLbl)
                        {
                        }
                        column(VATAmtSpecCaption; VATAmtSpecCaptionLbl)
                        {
                        }
                        column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                        {
                        }
                        column(LineAmountCaption; LineAmountCaptionLbl)
                        {
                        }
                        column(InvPmtDiscountsCaption; InvPmtDiscountsCaptionLbl)
                        {
                        }
                        column(VATIdentifierCaption; VATIdentifierCaptionLbl)
                        {
                        }
                        column(ECAmtCaption; ECAmtCaptionLbl)
                        {
                        }
                        column(ECPercentCaption; ECPercentCaptionLbl)
                        {
                        }
                        column(TotalCaption; TotalCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            IF VATAmountLine."VAT Amount" = 0 THEN
                                VATAmountLine."VAT %" := 0;
                            IF VATAmountLine."EC Amount" = 0 THEN
                                VATAmountLine."EC %" := 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF (VATAmount = 0) AND (VATAmountLine."VAT %" + VATAmountLine."EC %" = 0) THEN
                                CurrReport.BREAK;
                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(
                              VATAmountLine."Line Amount", VATAmountLine."Inv. Disc. Base Amount",
                              VATAmountLine."Invoice Discount Amount", VATAmountLine."VAT Base", VATAmountLine."VAT Amount",
                              VATAmountLine."EC Amount", VATAmountLine."Pmt. Discount Amount");
                        end;
                    }
                    dataitem(VATCounterLCY; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VALExchRate; VALExchRate)
                        {
                        }
                        column(VALSpecLCYHeader; VALSpecLCYHeader)
                        {
                        }
                        column(VALVATBaseLCY; VALVATBaseLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATAmountLCY; VALVATAmountLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineVAT_VATCounterLCY; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmtLineVATIdentifier_VATCounterLCY; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATBaseCaption; VATBaseCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            VALVATBaseLCY :=
                              VATAmountLine.GetBaseLCY(
                                "Sales Header"."Posting Date", "Sales Header"."Currency Code", "Sales Header"."Currency Factor");
                            VALVATAmountLCY :=
                              VATAmountLine.GetAmountLCY(
                                "Sales Header"."Posting Date", "Sales Header"."Currency Code", "Sales Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF (NOT GLSetup."Print VAT specification in LCY") OR
                               ("Sales Header"."Currency Code" = '') OR
                               (VATAmountLine.GetTotalVATAmount = 0)
                            THEN
                                CurrReport.BREAK;

                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(VALVATBaseLCY, VALVATAmountLCY);

                            IF GLSetup."LCY Code" = '' THEN
                                VALSpecLCYHeader := Text007 + Text008
                            ELSE
                                VALSpecLCYHeader := Text007 + FORMAT(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Header"."Posting Date", "Sales Header"."Currency Code", 1);
                            VALExchRate := STRSUBSTNO(Text009, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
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
                        column(SelltoCustNo_SalesHeader; "Sales Header"."Sell-to Customer No.")
                        {
                        }
                        column(ShipToAddr8; ShipToAddr[8])
                        {
                        }
                        column(ShipToAddr7; ShipToAddr[7])
                        {
                        }
                        column(ShipToAddr6; ShipToAddr[6])
                        {
                        }
                        column(ShipToAddr5; ShipToAddr[5])
                        {
                        }
                        column(ShipToAddr4; ShipToAddr[4])
                        {
                        }
                        column(ShipToAddr3; ShipToAddr[3])
                        {
                        }
                        column(ShipToAddr2; ShipToAddr[2])
                        {
                        }
                        column(ShipToAddr1; ShipToAddr[1])
                        {
                        }
                        column(Atencion; "Sales Header"."Ship-to Contact")
                        {
                        }
                        column(ShiptoAddressCaption; ShiptoAddressCaptionLbl)
                        {
                        }
                        column(SelltoCustNo_SalesHeaderCaption; "Sales Header".FIELDCAPTION("Sell-to Customer No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowShippingAddr THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(PrepmtLoop; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(PrepmtLineAmount; PrepmtLineAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBufDesc; PrepmtInvBuf.Description)
                        {
                        }
                        column(GLAccountNo_PrepmtInvBuf; PrepmtInvBuf."G/L Account No.")
                        {
                        }
                        column(TotalExclVATText1; TotalExclVATText)
                        {
                        }
                        column(PrepmtVATAmtLineVATAmtTxt; PrepmtVATAmountLine.VATAmountText)
                        {
                        }
                        column(TotalInclVATTxt; TotalInclVATText)
                        {
                        }
                        column(PrepmtInvBufAmount; PrepmtInvBuf.Amount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmount; PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBufAmtPrepmtVATAmt; PrepmtInvBuf.Amount + PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLVATAmtText1; VATAmountLine.VATAmountText)
                        {
                        }
                        column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATBaseAmount; PrepmtVATBaseAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DescriptionCaption; DescriptionCaptionLbl)
                        {
                        }
                        column(GLAccountNoCaption; GLAccountNoCaptionLbl)
                        {
                        }
                        column(PrepaymentSpecCaption; PrepaymentSpecCaptionLbl)
                        {
                        }
                        dataitem(PrepmtDimLoop; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText2; DimText)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN BEGIN
                                    IF NOT TempPrepmtDimSetEntry.FIND('-') THEN
                                        CurrReport.BREAK;
                                END ELSE
                                    IF NOT Continue THEN
                                        CurrReport.BREAK;

                                CLEAR(DimText);
                                Continue := FALSE;
                                REPEAT
                                    OldDimText := DimText;
                                    IF DimText = '' THEN
                                        DimText :=
                                          STRSUBSTNO('%1 %2', TempPrepmtDimSetEntry."Dimension Code", TempPrepmtDimSetEntry."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1, %2 %3', DimText,
                                            TempPrepmtDimSetEntry."Dimension Code", TempPrepmtDimSetEntry."Dimension Value Code");
                                    IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                        DimText := OldDimText;
                                        Continue := TRUE;
                                        EXIT;
                                    END;
                                UNTIL TempPrepmtDimSetEntry.NEXT = 0;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN BEGIN
                                IF NOT PrepmtInvBuf.FIND('-') THEN
                                    CurrReport.BREAK;
                            END ELSE
                                IF PrepmtInvBuf.NEXT = 0 THEN
                                    CurrReport.BREAK;

                            IF ShowInternalInfo THEN
                                DimMgt.GetDimensionSet(TempPrepmtDimSetEntry, PrepmtInvBuf."Dimension Set ID");

                            IF "Sales Header"."Prices Including VAT" THEN
                                PrepmtLineAmount := PrepmtInvBuf."Amount Incl. VAT"
                            ELSE
                                PrepmtLineAmount := PrepmtInvBuf.Amount;
                        end;

                        trigger OnPreDataItem()
                        begin
                            CurrReport.CREATETOTALS(
                              PrepmtInvBuf.Amount, PrepmtInvBuf."Amount Incl. VAT",
                              PrepmtVATAmountLine."Line Amount", PrepmtVATAmountLine."VAT Base",
                              PrepmtVATAmountLine."VAT Amount",
                              PrepmtLineAmount);
                        end;
                    }
                    dataitem(PrepmtVATCounter; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmt_PrepmtVATAmtLine; PrepmtVATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBase_PrepmtVATAmtLine; PrepmtVATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(LineAmt_PrepmtVATAmtLine; PrepmtVATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VAT_PrepmtVATAmtLine; PrepmtVATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATIdentifier_PrepmtVATAmtLine; PrepmtVATAmountLine."VAT Identifier")
                        {
                        }
                        column(PrepaymentVATAmtSpecCaption; PrepaymentVATAmtSpecCaptionLbl)
                        {
                        }
                        column(PrepmtVATPercentCaption; VATPecrentCaptionLbl)
                        {
                        }
                        column(PrepmtVATBaseCaption; VATECBaseCaptionLbl)
                        {
                        }
                        column(PrepmtVATAmtCaption; VATAmountCaptionLbl)
                        {
                        }
                        column(PrepmtVATIdentCaption; VATIdentifierCaptionLbl)
                        {
                        }
                        column(PrepmtLineAmtCaption; LineAmountCaptionLbl)
                        {
                        }
                        column(PrepmtTotalCaption; TotalCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            PrepmtVATAmountLine.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            SETRANGE(Number, 1, PrepmtVATAmountLine.COUNT);
                        end;
                    }
                    dataitem(PrepmtTotal; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(PrepmtPaymentTermsDesc; PrepmtPaymentTerms.Description)
                        {
                        }
                        column(PrepmtPaymentTermsCaption; PrepmtPaymentTermsCaptionLbl)
                        {
                        }
                        // dataitem(TMLine; 2000000026)
                        // {
                        //     DataItemTableView = SORTING(Number);
                        //     column(TMLine_Number; TMLine.Number)
                        //     {
                        //     }
                        // column(TMLine_Text;TempTMLine.Text)
                        // {
                        // }
                        // column(TMLine_Italic;TempTMLine.Italic)
                        // {
                        // }
                        // column(TMLine_Bold;TempTMLine.Bold)
                        // {
                        // }
                        // column(TMLine_Underline;TempTMLine.Underline)
                        // {
                        // }
                        // column(TMLine_Color;TempTMLine.Color)
                        // {
                        // }

                        // trigger OnAfterGetRecord()
                        // begin
                        //     // >> #TMW17.00:A001
                        //     IF Number = 1 THEN
                        //       TempTMLine.FINDFIRST
                        //     ELSE
                        //       TempTMLine.NEXT;
                        //     // << #TMW17.00:A001
                        // end;

                        // trigger OnPreDataItem()
                        // begin
                        //     // >> #TMW17.00:A001
                        //     IF TestLicPermissionTM THEN BEGIN
                        //       // >> #TMW17.10.01:T100
                        //       // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Line", "Sales Line", CurrReport.OBJECTID(FALSE));
                        //       TMEngine.GetTextSetForReport(TempTMLine,"Sales Line"."Text Set ID",CurrReport.OBJECTID(FALSE));
                        //       // << #TMW17.10.01:T100
                        //       SETRANGE(Number, 1, TempTMLine.COUNT);
                        //     END ELSE BEGIN
                        //       CurrReport.BREAK;
                        //     END;
                        //     // << #TMW17.00:A001
                        // end;
                        // }

                        trigger OnPreDataItem()
                        begin
                            IF NOT PrepmtInvBuf.FIND('-') THEN
                                CurrReport.BREAK;
                        end;
                    }
                    // dataitem(TMFooter; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMFooter_Number; TMFooter.Number)
                    //     {
                    //     }
                    // column(TMFooter_Text;TempTMLine.Text)
                    // {
                    // }
                    // column(TMFooter_Italic;TempTMLine.Italic)
                    // {
                    // }
                    // column(TMFooter_Bold;TempTMLine.Bold)
                    // {
                    // }
                    // column(TMFooter_Underline;TempTMLine.Underline)
                    // {
                    // }
                    // column(TMFooter_Color;TempTMLine.Color)
                    // {
                    // }

                    // trigger OnAfterGetRecord()
                    // begin
                    //     // >> #TMW17.00:A001
                    //     IF Number = 1 THEN
                    //       TempTMLine.FINDFIRST
                    //     ELSE
                    //       TempTMLine.NEXT;
                    //     // << #TMW17.00:A001
                    // end;

                    // trigger OnPreDataItem()
                    // begin
                    //     // >> #TMW17.00:A001
                    //     IF TestLicPermissionTM THEN BEGIN
                    //       // >> #TMW17.10.01:T100
                    //       // TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Sales Header", "Sales Header", CurrReport.OBJECTID(FALSE));
                    //       TMEngine.GetTextSetForReport(TempTMLine,"Sales Header"."Text Set ID Footer",CurrReport.OBJECTID(FALSE));
                    //       // << #TMW17.10.01:T100
                    //       SETRANGE(Number, 1, TempTMLine.COUNT);
                    //     END ELSE BEGIN
                    //       CurrReport.BREAK;
                    //     END;
                    //     // << #TMW17.00:A001
                    // end;
                    // }
                    dataitem(ReqAlmacen; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(txtReqAlmacen; txtReqAlmacen)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF txtReqAlmacen <> '' THEN
                                SETRANGE(Number, 1, 1)
                            ELSE
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(ReqLogistica; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(txtReqLogistca; txtReqLogistca)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF txtReqLogistca <> '' THEN
                                SETRANGE(Number, 1, 1)
                            ELSE
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(ReqQC; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(txtReqQC; txtReqQC)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF txtReqQC <> '' THEN
                                SETRANGE(Number, 1, 1)
                            ELSE
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(ClieRem; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(txtClientRemarks; txtClientRemarks)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF txtClientRemarks <> '' THEN
                                SETRANGE(Number, 1, 1)
                            ELSE
                                CurrReport.BREAK;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtSalesLine: Record 37 temporary;
                    TempSalesLine: Record 37 temporary;
                    SalesPost: Codeunit 80;
                begin
                    CLEAR(SalesLine);
                    CLEAR(SalesPost);
                    VATAmountLine.DELETEALL;
                    SalesLine.DELETEALL;
                    SalesPost.GetSalesLines("Sales Header", SalesLine, 0);
                    SalesLine.CalcVATAmountLines(0, "Sales Header", SalesLine, VATAmountLine);
                    SalesLine.UpdateVATOnLines(0, "Sales Header", SalesLine, VATAmountLine);
                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Sales Header"."Currency Code", "Sales Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;

                    PrepmtInvBuf.DELETEALL;
                    SalesPostPrepmt.GetSalesLines("Sales Header", 0, PrepmtSalesLine);

                    IF NOT PrepmtSalesLine.ISEMPTY THEN BEGIN
                        SalesPostPrepmt.GetSalesLinesToDeduct("Sales Header", TempSalesLine);
                        IF NOT TempSalesLine.ISEMPTY THEN
                            SalesPostPrepmt.CalcVATAmountLines("Sales Header", TempSalesLine, PrepmtVATAmountLineDeduct, 1);
                    END;
                    SalesPostPrepmt.CalcVATAmountLines("Sales Header", PrepmtSalesLine, PrepmtVATAmountLine, 0);
                    PrepmtVATAmountLine.DeductVATAmountLine(PrepmtVATAmountLineDeduct);
                    SalesPostPrepmt.UpdateVATOnLines("Sales Header", PrepmtSalesLine, PrepmtVATAmountLine, 0);
                    // SalesPostPrepmt.BuildInvLineBuffer2("Sales Header",PrepmtSalesLine,0,PrepmtInvBuf);
                    PrepmtVATAmount := PrepmtVATAmountLine.GetTotalVATAmount;
                    PrepmtVATBaseAmount := PrepmtVATAmountLine.GetTotalVATBase;
                    PrepmtTotalAmountInclVAT := PrepmtVATAmountLine.GetTotalAmountInclVAT;

                    IF (VATAmountLine."VAT Calculation Type" = VATAmountLine."VAT Calculation Type"::"Reverse Charge VAT") AND
                       "Sales Header"."Prices Including VAT"
                    THEN BEGIN
                        VATBaseAmount := VATAmountLine.GetTotalLineAmount(FALSE, "Sales Header"."Currency Code");
                        TotalAmountInclVAT := VATAmountLine.GetTotalLineAmount(FALSE, "Sales Header"."Currency Code");
                    END;

                    IF Number > 1 THEN BEGIN
                        CopyText := FormatDocument.GetCOPYText;
                        OutputNo += 1;
                    END;
                    CurrReport.PAGENO := 1;

                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_TotalInclVAT := 0;
                    NNC_PmtDiscGivenAmount := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalInclVAT2 := 0;
                    NNC_VatAmt2 := 0;
                    NNC_TotalExclVAT2 := 0;
                    NNC_SalesLineLineAmt := 0;
                    NNC_SalesLineInvDiscAmt := 0;
                end;

                trigger OnPostDataItem()
                begin
                    IF Print THEN
                        CODEUNIT.RUN(CODEUNIT::"Sales-Printed", "Sales Header");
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
                recSalesLine: Record 37;
                // recObservacionesCliente: Record 50047;
                recCustomer: Record 18;
                Text001: Label 'Warehouse Requirements: ';
                Text002: Label 'Logistic Requirements: ';
                Text003: Label 'QC Requirements: ';
            begin
                CurrReport.Language := Languagev.GetLanguageIdOrDefault("Language Code");

                FormatAddressFields("Sales Header");
                FormatDocumentFields("Sales Header");

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                ShowCashAccountingCriteria("Sales Header");

                IF Print THEN BEGIN
                    IF CurrReport.USEREQUESTPAGE AND ArchiveDocument OR
                       NOT CurrReport.USEREQUESTPAGE AND SalesSetup."Archive Orders"
                    THEN
                        ArchiveManagement.StoreSalesDocument("Sales Header", LogInteraction);

                    IF LogInteraction THEN BEGIN
                        CALCFIELDS("No. of Archived Versions");
                        IF "Bill-to Contact No." <> '' THEN
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No."
                              , "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.")
                        ELSE
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                    END;
                END;

                //> MOEHS
                /*
                "Sales Header".CALCFIELDS("Work Description");
                "Sales Header"."Work Description".CREATEINSTREAM(CommentStream);
                CommentStream.READTEXT(CommentText);
                */
                CommentText := "Sales Header".GetWorkDescription();

                //"Sales Header"."Work Description".CREATEINSTREAM(CommentStream);
                //BinaryReader := BinaryReader.BinaryReader(CommentStream,Encoding.UTF8,FALSE);
                //MESSAGE('Your note text is %1',BinaryReader.ReadString);


                //< MOEHS


                // //-001
                // "Sales Header".CALCFIELDS("Logistics Request Inside");
                // "Sales Header"."Logistics Request Inside".CREATEINSTREAM(RequestStream);
                // RequestStream.READ(RequestText);
                // //+001

                RequestText := "Sales Header"."Logistics Request Inside";

                //-002
                //Buscar producto de venta
                // ObservacionesCliente := '';
                // recSalesLine.RESET;
                // recSalesLine.SETRANGE("Document Type","Sales Header"."Document Type");
                // recSalesLine.SETRANGE("Document No.","Sales Header"."No.");
                // recSalesLine.SETRANGE(recSalesLine.Type,recSalesLine.Type::Item);
                // IF recSalesLine.FINDFIRST THEN BEGIN
                //   recObservacionesCliente.RESET;
                //   recObservacionesCliente.SETRANGE(Cliente,"Sales Header"."Bill-to Customer No.");
                //   recObservacionesCliente.SETRANGE(Producto,recSalesLine."No.");
                //   IF recObservacionesCliente.FINDFIRST THEN BEGIN
                //     REPEAT
                //       IF recObservacionesCliente.Email <> '' THEN
                //       ObservacionesCliente += recObservacionesCliente.Email;
                //       IF recObservacionesCliente.Observaciones <> '' THEN
                //         ObservacionesCliente += ', ' + recObservacionesCliente.Observaciones + '; '
                //       ELSE
                //         ObservacionesCliente += '; '
                //     UNTIL recObservacionesCliente.NEXT=0;
                //   END ELSE BEGIN
                //     recObservacionesCliente.SETRANGE(Producto);
                //     IF recObservacionesCliente.FINDFIRST THEN BEGIN
                //       REPEAT
                //         IF recObservacionesCliente.Email <> '' THEN
                //           ObservacionesCliente += recObservacionesCliente.Email;
                //         IF recObservacionesCliente.Observaciones <> '' THEN
                //           ObservacionesCliente += ', ' + recObservacionesCliente.Observaciones + '; '
                //         ELSE
                //           ObservacionesCliente += '; '
                //       UNTIL recObservacionesCliente.NEXT=0;
                //     END;
                //   END;
                // END ELSE BEGIN
                //   recObservacionesCliente.RESET;
                //   recObservacionesCliente.SETRANGE(Cliente,"Sales Header"."Bill-to Customer No.");
                //   IF recObservacionesCliente.FINDFIRST THEN BEGIN
                //     REPEAT
                //       IF recObservacionesCliente.Email <> '' THEN
                //       ObservacionesCliente += recObservacionesCliente.Email;
                //       IF recObservacionesCliente.Observaciones <> '' THEN
                //         ObservacionesCliente += ', ' + recObservacionesCliente.Observaciones + '; '
                //       ELSE
                //         ObservacionesCliente += '; '
                //     UNTIL recObservacionesCliente.NEXT=0;
                //   END;
                // END;
                //+002

                //-128
                txtNombreLargoFactura := CustAddr[1];
                txtNombreLargoVenta := "Sales Header"."Sell-to Customer Name";

                IF recCustomer.GET("Sales Header"."Bill-to Customer No.") THEN BEGIN
                    IF recCustomer."Extended Name" <> '' THEN
                        txtNombreLargoFactura := recCustomer."Extended Name";
                END;

                IF recCustomer.GET("Sales Header"."Sell-to Customer No.") THEN BEGIN
                    IF recCustomer."Extended Name" <> '' THEN
                        txtNombreLargoVenta := recCustomer."Extended Name";
                END;
                //+128

                //-213
                IF CompanyInfo."Ship-to Address" <> '' THEN BEGIN
                    txtCorrespondencia1 := 'Correspod.: ' + CompanyInfo."Ship-to Address";
                    txtCorrespondencia2 := CompanyInfo."Ship-to Post Code" + ' ' + CompanyInfo."Ship-to City" + ' ' + CompanyInfo."Ship-to County";
                END;
                //+213

                //-288
                txtReqAlmacen := GetWarehouseReq("Sales Header");
                IF txtReqAlmacen <> '' THEN
                    txtReqAlmacen := Text001 + txtReqAlmacen;


                txtReqLogistca := GetLogisticReq("Sales Header");
                IF txtReqLogistca <> '' THEN
                    txtReqLogistca := Text002 + txtReqLogistca;

                txtReqQC := GetQCReq("Sales Header");
                IF txtReqQC <> '' THEN
                    txtReqQC := Text003 + txtReqQC;

                txtClientRemarks := GetClientRemarks("Sales Header");
                IF txtClientRemarks <> '' THEN
                    txtClientRemarks := 'Client Remarks: ' + txtClientRemarks;
                //+288

            end;

            trigger OnPreDataItem()
            begin
                Print := Print OR NOT CurrReport.PREVIEW;
                AsmInfoExistsForLine := FALSE;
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
                        ApplicationArea = Basic, Suite;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies how many copies of the document to print.';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies if the document shows internal information.';
                    }
                    field(ArchiveDocument; ArchiveDocument)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Archive Document';
                        ToolTip = 'Specifies if the document is archived after you print it.';

                        trigger OnValidate()
                        begin
                            IF NOT ArchiveDocument THEN
                                LogInteraction := FALSE;
                        end;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies that interactions with the contact are logged.';

                        trigger OnValidate()
                        begin
                            IF LogInteraction THEN
                                ArchiveDocument := ArchiveDocumentEnable;
                        end;
                    }
                    field(ShowAssemblyComponents; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
                        ToolTip = 'Especifica si desea que el informe incluya información sobre componentes que se utilizaron en pedidos de ensamblado vinculados que suministraron el producto de venta.';
                    }
                    field(PrintAsProformaInvoice; PrintAsProformaInvoice)
                    {
                        Caption = 'Print Proforma Invoice';

                        trigger OnValidate()
                        begin
                            // >> #AMPW17.10.01:T102
                            IF PrintAsProformaInvoice THEN BEGIN
                                IF NOT AllowProForma THEN BEGIN
                                    ERROR(ProFormaNotAllowed);
                                END;
                            END;
                            // << #AMPW17.10.01:T102
                        end;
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
            ArchiveDocument := SalesSetup."Archive Orders";
            LogInteraction := SegManagement.FindInteractionTemplateCode(3) <> '';

            LogInteractionEnable := LogInteraction;

            // >> #AMPW17.10.01:T102
            // AllowProForma := SalesSetup."Allow Proforma Invoice";
            PrintAsProformaInvoice := FALSE;
            // << #AMPW17.10.01:T102
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.GET;
        CompanyInfo.GET;
        CompanyInfo.CalcFields(Picture);
        CompanyInfo.CalcFields(NewLogo);
        SalesSetup.GET;
        FormatDocument.SetLogoPosition(SalesSetup."Logo Position on Documents", CompanyInfo1, CompanyInfo2, CompanyInfo3);
    end;

    trigger OnPreReport()
    begin
        // >> #AMPW17.10.01:T102
        IF PrintAsProformaInvoice THEN BEGIN
            TitleTxt := ProFormaInvoiceTxt;
        END ELSE BEGIN
            TitleTxt := Text004;
        END;
        // << #AMPW17.10.01:T102
    end;

    var
        Text004: Label 'Order Confirmation %1', Comment = '%1 = Document No.';
        PageCaptionCap: Label 'Page %1 of %2';
        GLSetup: Record 98;
        ShipmentMethod: Record 10;
        PaymentTerms: Record 3;
        PrepmtPaymentTerms: Record 3;
        SalesPurchPerson: Record 13;
        CompanyInfo: Record 79;
        CompanyInfo1: Record 79;
        CompanyInfo2: Record 79;
        CompanyInfo3: Record 79;
        SalesSetup: Record 311;
        VATAmountLine: Record 290 temporary;
        PrepmtVATAmountLine: Record 290 temporary;
        PrepmtVATAmountLineDeduct: Record 290 temporary;
        SalesLine: Record 37 temporary;
        DimSetEntry1: Record 480;
        DimSetEntry2: Record 480;
        TempPrepmtDimSetEntry: Record 480 temporary;
        PrepmtInvBuf: Record 461 temporary;
        RespCenter: Record 5714;
        Languagev: Codeunit Language;
        CurrExchRate: Record 330;
        AsmHeader: Record 900;
        AsmLine: Record 901;
        TipoProd: Record 50000;
        FormatAddr: Codeunit 365;
        SegManagement: Codeunit 5051;
        ArchiveManagement: Codeunit 5063;
        FormatDocument: Codeunit 368;
        SalesPostPrepmt: Codeunit 442;
        DimMgt: Codeunit 408;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        SalesPersonText: Text[30];
        VATNoText: Text[80];
        ReferenceText: Text[80];
        TotalText: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        ShowShippingAddr: Boolean;
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        ArchiveDocument: Boolean;
        LogInteraction: Boolean;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VALSpecLCYHeader: Text[80];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        Text009: Label 'Exchange rate: %1/%2';
        VALExchRate: Text[50];
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtLineAmount: Decimal;
        OutputNo: Integer;
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_VatAmt2: Decimal;
        NNC_TotalExclVAT2: Decimal;
        NNC_SalesLineLineAmt: Decimal;
        NNC_SalesLineInvDiscAmt: Decimal;
        Print: Boolean;
        PaymentMethod: Record 289;
        NNC_PmtDiscGivenAmount: Decimal;
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        DisplayAssemblyInformation: Boolean;
        AsmInfoExistsForLine: Boolean;
        PaymentTermsCaptionLbl: Label 'Payment Terms';
        ShipmentMethodCaptionLbl: Label 'Shipment Method';
        PaymentMethodCaptionLbl: Label 'Payment Method';
        PhoneNoCaptionLbl: Label 'Phone No.';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        BankNameCaptionLbl: Label 'Bank';
        BankAccountNoCaptionLbl: Label 'Account No.';
        ShipmentDateCaptionLbl: Label 'Shipment Date';
        OrderNoCaptionLbl: Label 'Order No.';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Discount %';
        AmountCaptionLbl: Label 'Amount';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        PmtDiscGivenAmtCaptionLbl: Label 'Pmt. Discount Given Amount';
        PaymentDiscVATCaptionLbl: Label 'Payment Discount on VAT';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        VATPecrentCaptionLbl: Label 'VAT %';
        VATECBaseCaptionLbl: Label 'VAT+EC Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmtSpecCaptionLbl: Label 'VAT Amount Specification';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmountCaptionLbl: Label 'Line Amount';
        InvPmtDiscountsCaptionLbl: Label 'Invoice and Pmt. Discounts';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        ECAmtCaptionLbl: Label 'EC Amount';
        ECPercentCaptionLbl: Label 'EC %';
        TotalCaptionLbl: Label 'Total';
        VATBaseCaptionLbl: Label 'VAT Base';
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        DescriptionCaptionLbl: Label 'Description';
        GLAccountNoCaptionLbl: Label 'G/L Account No.';
        PrepaymentSpecCaptionLbl: Label 'Prepayment Specification';
        PrepaymentVATAmtSpecCaptionLbl: Label 'Prepayment VAT Amount Specification';
        PrepmtPaymentTermsCaptionLbl: Label 'Prepmt. Payment Terms';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'E-Mail';
        DocumentDateCaptionLbl: Label 'Document Date';
        AllowInvDiscCaptionLbl: Label 'Allow Invoice Discount';
        FechaPreCoaLabel: Label 'Pre-coa Date';
        FechaPreDocLabel: Label 'Pre-doc Date';
        "--- TM glob. Vars. ---": Integer;
        LicPermission: Record 2000000043;
        // TMEngine: Codeunit 5060604;
        // TempTMLine: Record 5060613 temporary;
        "--- PM ---": Integer;
        PrintAsProformaInvoice: Boolean;
        AllowProForma: Boolean;
        ProFormaInvoiceTxt: Label 'Order - Proforma Invoice %1';
        TitleTxt: Text;
        ProFormaNotAllowed: Label 'Proforma Invoice is not allowed.';
        CACCaptionLbl: Text;
        CACTxt: Label 'Special regime of the cash basis';
        ExtDocLbl: Label 'External Doc.';
        StsDocLbl: Label 'Status ';
        WTipoPRod: Text[50];
        BinaryReader: DotNet BinaryReader;
        Encoding: DotNet Encoding;
        CommentStream: InStream;
        CommentText: Text;
        RequestStream: InStream;
        RequestText: Text;
        ObservacionesCliente: Text;
        txtNombreLargoFactura: Text[250];
        txtNombreLargoVenta: Text[250];
        txtCorrespondencia1: Text;
        txtCorrespondencia2: Text;
        txtReqAlmacen: Text;
        txtReqLogistca: Text;
        txtReqQC: Text;
        txtClientRemarks: Text;

    procedure InitializeRequest(NoOfCopiesFrom: Integer; ShowInternalInfoFrom: Boolean; ArchiveDocumentFrom: Boolean; LogInteractionFrom: Boolean; PrintFrom: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NoOfCopiesFrom;
        ShowInternalInfo := ShowInternalInfoFrom;
        ArchiveDocument := ArchiveDocumentFrom;
        LogInteraction := LogInteractionFrom;
        Print := PrintFrom;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    local procedure FormatAddressFields(var SalesHeader: Record 36)
    begin
        FormatAddr.GetCompanyAddr(SalesHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesHeaderBillTo(CustAddr, SalesHeader);
        ShowShippingAddr := FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, SalesHeader);
        //-INC0000016
        ShowShippingAddr := true;
        //+INC0000016
    end;

    local procedure FormatDocumentFields(SalesHeader: Record 36)
    begin
        WITH SalesHeader DO BEGIN
            FormatDocument.SetTotalLabels("Currency Code", TotalText, TotalInclVATText, TotalExclVATText);
            FormatDocument.SetSalesPerson(SalesPurchPerson, "Salesperson Code", SalesPersonText);
            FormatDocument.SetPaymentTerms(PaymentTerms, "Payment Terms Code", "Language Code");
            FormatDocument.SetPaymentTerms(PrepmtPaymentTerms, "Prepmt. Payment Terms Code", "Language Code");
            FormatDocument.SetShipmentMethod(ShipmentMethod, "Shipment Method Code", "Language Code");
            FormatDocument.SetPaymentMethod(PaymentMethod, "Payment Method Code", "Language Code");

            ReferenceText := FormatDocument.SetText("Your Reference" <> '', FIELDCAPTION("Your Reference"));
            VATNoText := FormatDocument.SetText("VAT Registration No." <> '', FIELDCAPTION("VAT Registration No."));
        END;
    end;

    local procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record 204;
    begin
        IF NOT UnitOfMeasure.GET(UOMCode) THEN
            EXIT(UOMCode);
        EXIT(UnitOfMeasure.Description);
    end;

    procedure ShowCashAccountingCriteria(SalesHeader: Record 36): Text
    var
        VATPostingSetup: Record 325;
        SalesLine: Record 37;
    begin
        GLSetup.GET;
        IF NOT GLSetup."VAT Cash Regime" THEN
            EXIT;
        CACCaptionLbl := '';
        SalesLine.SETRANGE("Document No.", SalesHeader."No.");
        IF SalesLine.FINDSET THEN
            REPEAT
                IF VATPostingSetup.GET(SalesHeader."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group") THEN
                    IF VATPostingSetup."Unrealized VAT Type" <> VATPostingSetup."Unrealized VAT Type"::" " THEN
                        CACCaptionLbl := CACTxt;
            UNTIL (SalesLine.NEXT = 0) OR (CACCaptionLbl <> '');
        EXIT(CACCaptionLbl);
    end;

    procedure BlanksForIndent(): Text[10]
    begin
        EXIT(PADSTR('', 2, ' '));
    end;

    // procedure "--- Text Module ---"()
    // begin
    // end;

    // procedure TestLicPermissionTM(): Boolean
    // begin
    //     // >> #TMW17.00:A001
    //     IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
    //        (LicPermission."Object Number" <> CODEUNIT::"Text Module Functions")
    //     THEN BEGIN
    //       LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Functions");
    //     END;

    //     IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
    //       EXIT(TRUE);
    //     END ELSE BEGIN
    //       EXIT(FALSE);
    //     END;
    //     // << #TMW17.00:A001
    // end;

    // local procedure "//<< MOEHS FUNCIONES: P0016"()
    // begin
    // end;

    procedure GetWarehouseReq(SalesHeader: Record 36): Text
    var
        DeliverySpecipications: Record 50023;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;
        //TempBlob : Record 99008535;
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
        CR: Text;

    begin

        //>> [02]:P0019
        // CalcFields("QC Req");
        // "QC Req".CreateInStream(InStream, TEXTENCODING::UTF8);
        // TypeHelper.TryReadAsTextWithSeparator(InStream, TypeHelper.LFSeparator(), CR);
        //EXIT(CR);
        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET(SalesHeader."Document Type", SalesHeader."No.") THEN BEGIN
            // Editarfactboxrequerimientos.CALCFIELDS("Warehouse Req");
            IF Editarfactboxrequerimientos."Warehouse Req New" = '' THEN
                EXIT('');
            EXIT(Editarfactboxrequerimientos."Warehouse Req New");
        END ELSE BEGIN
            SalesLine.RESET;
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.SETRANGE(Type, SalesLine.Type::Item);
            IF SalesLine.FINDFIRST THEN BEGIN
                DeliverySpecipications.RESET;
                DeliverySpecipications.SETRANGE("Customer No.", SalesHeader."Sell-to Customer No.");
                DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                IF DeliverySpecipications.FINDLAST THEN BEGIN
                    exit(DeliverySpecipications."Location Request");
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;

    procedure GetLogisticReq(SalesHeader: Record 36): Text
    var

        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
        CR: Text;
        DeliverySpecipications: Record 50023;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;

    begin

        //>> [02]:P0019

        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET(SalesHeader."Document Type", SalesHeader."No.") THEN BEGIN
            // Editarfactboxrequerimientos.CALCFIELDS("Logistics Req");
            IF Editarfactboxrequerimientos."Logistics Req New" = '' THEN
                EXIT('');
            EXIT(Editarfactboxrequerimientos."Logistics Req New");
        END ELSE BEGIN
            SalesLine.RESET;
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.SETRANGE(Type, SalesLine.Type::Item);
            IF SalesLine.FINDFIRST THEN BEGIN
                DeliverySpecipications.RESET;
                DeliverySpecipications.SETRANGE("Customer No.", SalesHeader."Sell-to Customer No.");
                DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                IF DeliverySpecipications.FINDLAST THEN BEGIN
                    exit(DeliverySpecipications."Logistic Request");
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;

    procedure GetQCReq(SalesHeader: Record 36): Text
    var

        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
        CR: Text;
        DeliverySpecipications: Record 50023;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;

    begin

        //>> [02]:P0019

        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET(SalesHeader."Document Type", SalesHeader."No.") THEN BEGIN
            // Editarfactboxrequerimientos.CALCFIELDS("QC Req New");
            IF Editarfactboxrequerimientos."QC Req New" = '' THEN
                EXIT('');
            EXIT(Editarfactboxrequerimientos."QC Req New");
        END ELSE BEGIN
            SalesLine.RESET;
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.SETRANGE(Type, SalesLine.Type::Item);
            IF SalesLine.FINDFIRST THEN BEGIN
                DeliverySpecipications.RESET;
                DeliverySpecipications.SETRANGE("Customer No.", SalesHeader."Sell-to Customer No.");
                DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                IF DeliverySpecipications.FINDLAST THEN BEGIN
                    exit(DeliverySpecipications."Laboratory Request");
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;


    procedure GetClientRemarks(SalesHeader: Record 36): Text
    var

        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
        CR: Text;
        DeliverySpecipications: Record 50023;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;

    begin

        //>> [02]:P0019

        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET(SalesHeader."Document Type", SalesHeader."No.") THEN BEGIN
            // Editarfactboxrequerimientos.CALCFIELDS("QC Req New");
            IF Editarfactboxrequerimientos."Client Remarks" = '' THEN
                EXIT('');
            EXIT(Editarfactboxrequerimientos."Client Remarks");
        END ELSE BEGIN
            SalesLine.RESET;
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.SETRANGE(Type, SalesLine.Type::Item);
            IF SalesLine.FINDFIRST THEN BEGIN
                DeliverySpecipications.RESET;
                DeliverySpecipications.SETRANGE("Customer No.", SalesHeader."Sell-to Customer No.");
                DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                IF DeliverySpecipications.FINDLAST THEN BEGIN
                    exit(DeliverySpecipications."Client Remarks");
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;
}

