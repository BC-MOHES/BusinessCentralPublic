report 50198 "Contrato de compra"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Compras/COMREP_PedidoCompra/New_Contrato_Compra.rdl';

    Caption = 'Purchase Contract';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Cabecera contrato"; "Cabecera contrato")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.";
            RequestFilterHeading = 'Contrato';
            column(No2_PurchHdr; "No.")
            {
            }
            column(DocumentDateCaption; DocumentDateCaptionLbl)
            {
            }
            column(ExptDateCaption; ExpDateCaptionLbl)
            {
            }
            column(HomePageCaption; HomePageCaptionLbl)
            {
            }
            column(EMailCaption; EMailCaptionLbl)
            {
            }
            column(PaymentTermsCaption; PaymentTermsCaptionLbl)
            {
            }
            column(TotalText; TotalText)
            {
            }
            column(TextoFijo; TextoFijo)
            {
            }
            column(TextFijo2; TextFijo2)
            {
            }
            column(TextFijo3; TextFijo3)
            {
            }
            column(TextFijo4; TextFijo4)
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(BlankPOCopyText; StrSubstNo(Text002, "Cabecera contrato"."No."))
                    {
                    }
                    column(VendAddr1; VendAddr[1])
                    {
                    }
                    column(CompanyAddr1; VarCompanyAddr1)
                    {
                    }
                    column(VendAddr2; VendAddr[2])
                    {
                    }
                    column(CompanyAddr2; VarCompanyAddr2)
                    {
                    }
                    column(VendAddr3; VendAddr[3])
                    {
                    }
                    column(CompanyAddr3; VarCompanyAddr3)
                    {
                    }
                    column(VendAddr4; VendAddr[4])
                    {
                    }
                    column(CompanyAddr4; VarCompanyAddr4)
                    {
                    }
                    column(VendAddr5; VendAddr[5])
                    {
                    }
                    column(CompanyInfoPhNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(VendAddr6; VendAddr[6])
                    {
                    }
                    column(CompanyInfoVatRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoRegMerc; CompanyInfo."Registro mercantil")
                    {
                    }
                    column(PayToVendNo_PurchHdr; "Cabecera contrato"."Buy-from Vendor No.")
                    {
                    }
                    column(DocumentDate_PurchHdr; Format("Cabecera contrato"."Document Date", 0, 4))
                    {
                    }
                    column(ExpDate_PurchHdr; Format("Cabecera contrato"."Fecha de vencimiento", 0, 4))
                    {
                    }
                    column(VATNoText; VarVATNoText)
                    {
                    }
                    column(VATRegNo_PurchHdr; VarVendor."VAT Registration No.")
                    {
                    }
                    column(ExpRcptDate_PurchHdr; Format("Cabecera contrato"."Expected Receipt Date"))
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(No1_PurchHdr; "Cabecera contrato"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_PurchHdr; 'PRUEBA')
                    {
                    }
                    column(VendAddr7; VendAddr[7])
                    {
                    }
                    column(VendAddr8; VendAddr[8])
                    {
                    }
                    column(CompanyAddr5; VarCompanyAddr5)
                    {
                    }
                    column(CompanyAddr6; VarCompanyAddr6)
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PayTermsDesc; PaymentTerms.Description)
                    {
                    }
                    column(ShptMethodDesc; ShipmentMethod.Description)
                    {
                    }
                    column(ShipMetCodeDesc; "Cabecera contrato"."Shipment Method Code")
                    {
                    }
                    column(ShipTransExp; VarVendor."Shipment Method Code")
                    {
                    }
                    column(EntryPointDesc; WExtEntP)
                    {
                    }
                    column(CompanyInfoPhNoCaption; CompanyInfoPhNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoVatRegNoCaption; CompanyInfoVatRegNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankNameCaption; CompanyInfoBankNameCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankAccNoCaption; CompanyInfoBankAccNoCaptionLbl)
                    {
                    }
                    column(ExpectedDateCaption; ExpectedDateCaptionLbl)
                    {
                    }
                    column(BlanketPurchOrderNoCaption; BlanketPurchOrderNoCaptionLbl)
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(UOM_PurchLineCaption; "Líneas contrato".FieldCaption("Unit of Measure Code"))
                    {
                    }
                    column(Quantity_PurchLineCaption; "Líneas contrato".FieldCaption(Quantity))
                    {
                    }
                    column(Description_PurchLineCaption; "Líneas contrato".FieldCaption(Description))
                    {
                    }
                    column(ShipmentMethodDescCaption; ShipmentMethodDescCaptionLbl)
                    {
                    }
                    column(PurchLineExpectedReceiptDateCaption; PurchLineExpectedReceiptDateCaptionLbl)
                    {
                    }
                    column(PurchLineNoCaption; PurchLineNoCaptionLbl)
                    {
                    }
                    column(PurchLineVendItemNoCaption; PurchLineVendItemNoCaptionLbl)
                    {
                    }
                    column(PayToVendNo_PurchHdrCaption; "Cabecera contrato".FieldCaption("Buy-from Vendor No."))
                    {
                    }
                    column(UCCaption; UnitCostLbl)
                    {
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Cabecera contrato";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(Number1_IntegerLine; Number)
                        {
                        }
                        column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry1.FindSet then
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := DimText;
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until DimSetEntry1.Next() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();
                        end;
                    }
                    // dataitem(TMHeader; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMHeader_Number; TMHeader.Number)
                    //     {
                    //     }
                    //     // column(TMHeader_Text;TempTMLine.Text)
                    //     // {
                    //     // }
                    //     // column(TMHeader_Italic;TempTMLine.Italic)
                    //     // {
                    //     // }
                    //     // column(TMHeader_Bold;TempTMLine.Bold)
                    //     // {
                    //     // }
                    //     // column(TMHeader_Underline;TempTMLine.Underline)
                    //     // {
                    //     // }
                    //     // column(TMHeader_Color;TempTMLine.Color)
                    //     // {
                    //     // }

                    //     // trigger OnAfterGetRecord()
                    //     // begin
                    //     //     // >> #TMW17.00:A001
                    //     //     IF Number = 1 THEN
                    //     //       TempTMLine.FINDFIRST
                    //     //     ELSE
                    //     //       TempTMLine.NEXT;
                    //     //     // << #TMW17.00:A001
                    //     // end;

                    //     trigger OnPreDataItem()
                    //     begin
                    //         // // >> #TMW17.00:A001
                    //         // IF TestLicPermissionTM THEN BEGIN
                    //         //     //   // >> #TMW17.10.01:T100
                    //         //     //   // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Purchase Header", "Purchase Header", CurrReport.OBJECTID(FALSE));
                    //         //     //   TMEngine.GetTextSetForReport(TempTMLine,"Purchase Header"."Text Set ID Header",CurrReport.OBJECTID(FALSE));
                    //         //     //   // << #TMW17.10.01:T100
                    //         //     //   SETRANGE(Number, 1, TempTMLine.COUNT);
                    //         // END ELSE BEGIN
                    //         //     CurrReport.BREAK;
                    //         // END;
                    //         // << #TMW17.00:A001
                    //     end;
                    // }
                    dataitem("Líneas contrato"; "Líneas contrato")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Cabecera contrato";
                        DataItemTableView = SORTING("Document No.", "Line No.");

                        trigger OnPreDataItem()
                        begin
                            CurrReport.Break();
                        end;
                    }
                    dataitem(RoundLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(ShowInternalInfo; ShowInternalInfo)
                        {
                        }
                        column(Type_PurchLine; Format("Líneas contrato".Type, 0, 2))
                        {
                        }
                        column(Description_PurchLine; "Líneas contrato".Description)
                        {
                        }
                        column(Quantity_PurchLine; "Líneas contrato".Quantity)
                        {
                        }
                        column(UOM_PurchLine; "Líneas contrato"."Unit of Measure")
                        {
                        }
                        column(UP_PurchLine; "Líneas contrato"."Direct Unit Cost")
                        {
                            //IncludeCaption = true;
                        }
                        column(CUrr_PurchLine; "Líneas contrato"."Currency Code")
                        {
                        }
                        column(ExpRcptDate_PurchLine; Format("Líneas contrato"."Expected Receipt Date"))
                        {
                        }
                        column(No_PurchLine; "Líneas contrato"."No.")
                        {
                        }
                        column(VendItemNo_PurchLine; "Líneas contrato"."Buy-from Vendor No.")
                        {
                        }
                        column(NCas_PurchLine; "Líneas contrato"."Nº CAS")
                        {
                        }
                        column(DirectUnitCost_PurchLine; "Líneas contrato"."Direct Unit Cost")
                        {
                            AutoFormatExpression = "Cabecera contrato"."Currency Code";
                            AutoFormatType = 2;
                        }
                        column(LineAmt_PurchLine; "Líneas contrato"."Line Amount")
                        {
                            AutoFormatExpression = "Cabecera contrato"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(CurrencyCode_PurchHeader; Currency_Var)
                        {
                        }
                        // column(LineAmtIclVAT_PurchLine; "Líneas contrato"."Amount Including VAT")
                        // {
                        // }
                        column(FabName_PurchLine; FabNameF)
                        {
                        }
                        column(FabAddr1; FabAddr1F)
                        {
                        }
                        column(FabCity; FabCityF)
                        {
                        }
                        column(FabCP; FabCPF)
                        {
                        }
                        column(FabCounty; FabCountyF)
                        {
                        }
                        column(FabCountry; FabCountryF)
                        {
                        }
                        column(FabName_PurchLineCaption; FabNameTxt)
                        {
                        }
                        column(TMLine_Number; 1)
                        {

                        }
                        column(TMLine_Italic; 1)
                        {
                        }
                        column(TMLine_Text; 1)
                        {
                        }

                        column(TMLine_Bold; 1)
                        {
                        }
                        column(TMLine_Underline; 1)
                        {
                        }
                        column(TMLine_Color; 1)
                        {
                        }
                        // dataitem(TMLine; 2000000026)
                        // {
                        //     DataItemTableView = SORTING(Number);
                        //     column(TMLine_Number; TMLine.Number)
                        //     {
                        //     }
                        //     // column(TMLine_Text;TempTMLine.Text)
                        //     // {
                        //     // }
                        //     // column(TMLine_Italic;TempTMLine.Italic)
                        //     // {
                        //     // }
                        //     // column(TMLine_Bold;TempTMLine.Bold)
                        //     // {
                        //     // }
                        //     // column(TMLine_Underline;TempTMLine.Underline)
                        //     // {
                        //     // }
                        //     // column(TMLine_Color;TempTMLine.Color)
                        //     // {
                        //     // }

                        //     // trigger OnAfterGetRecord()
                        //     // begin
                        //     //     // >> #TMW17.00:A001
                        //     //     IF Number = 1 THEN
                        //     //       TempTMLine.FINDFIRST
                        //     //     ELSE
                        //     //       TempTMLine.NEXT;
                        //     //     // << #TMW17.00:A001
                        //     // end;

                        //     trigger OnPreDataItem()
                        //     begin
                        //         // >> #TMW17.00:A001
                        //         // IF TestLicPermissionTM THEN BEGIN
                        //         //     // >> #TMW17.10.01:T100
                        //         //     // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Purchase Line", "Purchase Line", CurrReport.OBJECTID(FALSE));
                        //         //     //   TMEngine.GetTextSetForReport(TempTMLine,"Purchase Line"."Text Set ID",CurrReport.OBJECTID(FALSE));
                        //         //     // << #TMW17.10.01:T100
                        //         //     //   SETRANGE(Number, 1, TempTMLine.COUNT);
                        //         // END ELSE BEGIN
                        //         //     CurrReport.BREAK;
                        //         // END;
                        //         // << #TMW17.00:A001
                        //     end;
                        // }
                        dataitem(DimensionLoop2; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(DimText1; DimText)
                            {
                            }
                            column(Number2_IntegerLine; Number)
                            {
                            }
                            column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.FindSet then
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1; %2 - %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until DimSetEntry2.Next() = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            //-011
                            FabNameF := '';
                            Fabcode := '';
                            //+011

                            if Number = 1 then
                                PurchLine.Find('-')
                            else
                                PurchLine.Next;
                            "Líneas contrato" := PurchLine;

                            // //-011
                            FabNameF := 'NOMBRE Fabricante';
                            Fabcode := PurchLine."Manufacturer Code";

                            IF Fabricante.GET(PurchLine."Manufacturer Code") THEN BEGIN
                                FabNameF := Fabricante.Name;
                                FabAddr1F := Fabricante.Address;
                                FabCityF := Fabricante.City;
                                FabCPF := Fabricante."Post Code";
                                FabCountyF := Fabricante.County;
                                FabCountryF := Fabricante."Country/Region Code";
                                FabNameTxt := FabNameLbl;
                            END ELSE BEGIN
                                FabNameF := '';
                                FabAddr1F := '';
                                FabCityF := '';
                                FabCPF := '';
                                FabCountyF := '';
                                FabCountryF := '';
                                FabNameTxt := '';
                            END;
                            // //+011

                            DimSetEntry2.SetRange("Dimension Set ID", "Líneas contrato"."Dimension Set ID");
                        end;

                        trigger OnPostDataItem()
                        begin
                            //PurchLine.DeleteAll();
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := PurchLine.Find('+');
                            while MoreLines and (PurchLine.Description = '') and (PurchLine."Description 2" = '') and
                                  (PurchLine."No." = '') and (PurchLine.Quantity = 0) and
                                  (PurchLine."Line Amount" = 0)
                            do
                                MoreLines := PurchLine.Next(-1) <> 0;
                            if not MoreLines then
                                CurrReport.Break();
                            PurchLine.SetRange("Line No.", 0, PurchLine."Line No.");
                            SetRange(Number, 1, PurchLine.Count);
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    }
                    dataitem(Total2; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(BuyFrmVendNo_PurchHdr; "Cabecera contrato"."Buy-from Vendor No.")
                        {
                            IncludeCaption = false;
                        }
                        column(BuyFrmVendNo_PurchHdrCaption; "Cabecera contrato".FieldCaption("Buy-from Vendor No."))
                        {
                        }

                        // trigger OnPreDataItem()
                        // begin
                        //     if "Cabecera contrato"."Buy-from Vendor No." = "Cabecera contrato"."Pay-to Vendor No." then
                        //         CurrReport.Break();
                        // end;
                    }
                    dataitem(Total3; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(SelltoCustNo_PurchHdr; "Cabecera contrato"."Buy-from Vendor No.")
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
                        column(ShiptoAddressCaption; ShiptoAddressCaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if ("Cabecera contrato"."Buy-from Vendor No." = '') and (ShipToAddr[1] = '') then
                                CurrReport.Break();
                        end;
                    }
                    // dataitem(TMFooter; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMFooter_Number; TMFooter.Number)
                    //     {
                    //     }
                    //     //     column(TMFooter_Text;TempTMLine.Text)
                    //     //     {
                    //     //     }
                    //     //     column(TMFooter_Italic;TempTMLine.Italic)
                    //     //     {
                    //     //     }
                    //     //     column(TMFooter_Bold;TempTMLine.Bold)
                    //     //     {
                    //     //     }
                    //     //     column(TMFooter_Underline;TempTMLine.Underline)
                    //     //     {
                    //     //     }
                    //     //     column(TMFooter_Color;TempTMLine.Color)
                    //     //     {
                    //     //     }

                    //     // trigger OnAfterGetRecord()
                    //     // begin
                    //     //     // >> #TMW17.00:A001
                    //     //     IF Number = 1 THEN
                    //     //       TempTMLine.FINDFIRST
                    //     //     ELSE
                    //     //       TempTMLine.NEXT;
                    //     //     // << #TMW17.00:A001
                    //     // end;

                    //     // trigger OnPreDataItem()
                    //     // begin
                    //     //     // >> #TMW17.00:A001
                    //     //     IF TestLicPermissionTM THEN BEGIN
                    //     //       // >> #TMW17.10.01:T100
                    //     //       // TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Purchase Header", "Purchase Header", CurrReport.OBJECTID(FALSE));
                    //     //       TMEngine.GetTextSetForReport(TempTMLine,"Purchase Header"."Text Set ID Footer",CurrReport.OBJECTID(FALSE));
                    //     //       // << #TMW17.10.01:T100
                    //     //       SETRANGE(Number, 1, TempTMLine.COUNT);
                    //     //     END ELSE BEGIN
                    //     //       CurrReport.BREAK;
                    //     //     END;
                    //     //     // << #TMW17.00:A001
                    //     // end;
                    // }
                }

                trigger OnAfterGetRecord()
                begin
                    Clear(PurchLine);
                    Clear(PurchPost);
                    //PurchLine.DeleteAll();
                    //GetPurchLines("Cabecera contrato", PurchLine, 0);
                    LineasContrato.Reset();
                    LineasContrato.SetRange("Document No.", "Cabecera contrato"."No.");
                    if LineasContrato.FindSet() then begin
                        repeat
                            PurchLine.Init();
                            PurchLine.TransferFields(LineasContrato);
                            PurchLine.Insert();
                        until LineasContrato.next = 0;
                    end;

                    if Number > 1 then begin
                        CopyText := FormatDocument.GetCOPYText;
                        OutputNo += 1;
                    end;
                end;

                trigger OnPostDataItem()
                begin
                    // if not IsReportInPreviewMode then
                    //     CODEUNIT.Run(CODEUNIT::"Purch.Header-Printed", "Cabecera contrato");
                end;

                trigger OnPreDataItem()
                begin
                    OutputNo := 1;

                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var

            begin
                CurrReport.Language := Languagev.GetLanguageIdOrDefault(format(Idioma));

                if RecRegionCode.get(CompanyInfo."Country/Region Code") then
                    RegionCode := RecRegionCode.Name;
                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                FormatAddressFields("Cabecera contrato");
                FormatDocumentFields("Cabecera contrato");
                if BuyFromContact.Get("Buy-from Vendor No.") then;
                //if PayToContact.Get("Pay-to Contact No.") then;

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");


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
                group("Selección de idioma")
                {
                    field(Idioma; Idioma)
                    {
                        ApplicationArea = All;
                        Caption = 'Idioma';

                    }
                }
                group(Options)
                {
                    Caption = 'Options';

                    field(NoOfCopies; NoOfCopies)
                    {
                        ApplicationArea = Suite;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies how many copies of the document to print.';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies if you want the printed report to show information that is only for internal use.';
                    }
                    field(ArchiveDocument; ArchiveDocument)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Archive Document';
                        ToolTip = 'Specifies whether to archive the order.';

                        trigger OnValidate()
                        begin
                            if not ArchiveDocument then
                                LogInteraction := false;
                        end;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies if you want the program to log this interaction.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable := true;
            ArchiveDocument := PurchSetup."Archive Blanket Orders";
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
        CompanyInfo.Get();
        PurchSetup.Get
    end;



    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage then
            InitLogInteraction;
    end;

    var
        Text002: Label 'Contract %1';
        ShipmentMethod: Record "Shipment Method";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        PurchLine: Record "Líneas contrato" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        LicPermission: Record 2000000043;
        RespCenter: Record "Responsibility Center";
        PurchSetup: Record "Purchases & Payables Setup";
        BuyFromContact: Record Contact;
        PayToContact: Record Contact;
        Languagev: Codeunit Language;
        PurchPost: Codeunit "Purch.-Post";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        RecRegionCode: Record "Country/Region";
        RegionCode: Text[50];
        SegManagement: Codeunit SegManagement;
        //TotalText: Text[50];
        TextoFijo: Label 'This order confirmation involves the acceptance of quantities, price and quality according Moehs''s requeriments';
        TextFijo2: Label 'INDICATE ORDER NO. IN INVOICE AND DELIVERY NOTE';
        TextFijo3: Label 'DELIVER IN: PENDING CONFIRMATION';
        TextFijo4: Label 'INVOICE ADDRESS: PENDING CONFIRMATION';
        ArchiveManagement: Codeunit ArchiveManagement;
        VendAddr: array[8] of Text[100];
        ShipToAddr: array[8] of Text[100];
        CompanyAddr: array[8] of Text[100];
        Currency_Var: Text[10];
        PurchaserText: Text[30];
        VATNoText: Text[80];
        VarVATNoText: Label 'CIF/NIF';
        ReferenceText: Text[80];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        Fabricante: Record 5050;
        FabAddr1F: Text[100];
        FabNameLbl: Label 'Manufacturer Name:';
        FabCityF: Text[30];
        FabCPF: Text[20];
        FabCountyF: Text[30];
        FabCountryF: Text[10];
        FabNameTxt: Text[30];
        DimText: Text[120];
        FabNameF: Text[100];
        Fabcode: Code[20];
        UnitCostLbl: Label 'Unit Price';
        OldDimText: Text[75];
        PaymentTermsCaptionLbl: Label 'Payment Terms';
        PaymentTerms: Record 3;
        ShowInternalInfo: Boolean;
        LineasContrato: Record "Líneas contrato";
        Continue: Boolean;
        LogInteraction: Boolean;
        Idioma: Option ESP,ENU;
        OutputNo: Integer;
        ArchiveDocument: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        CompanyInfoPhNoCaptionLbl: Label 'Phone No.';
        WExtEntP: Text[50];
        // PaymentTermsCaptionLbl: Label 'Payment Terms';
        CompanyInfoVatRegNoCaptionLbl: Label 'VAT Registration No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoBankAccNoCaptionLbl: Label 'Account No.';
        ExpectedDateCaptionLbl: Label 'Expected Date';
        BlanketPurchOrderNoCaptionLbl: Label 'Contract No.';
        PageCaptionLbl: Label 'Page';
        TempPurchLineGlobal: Record "Líneas contrato" temporary;
        VarCompanyAddr1: Label 'Moehs Ibérica, S.L.';
        VarCompanyAddr2: Label 'C/.Roma, 8-12 NAU';
        VarCompanyAddr3: Label 'Administración, ventas y social';
        VarCompanyAddr4: Label '08191 Rubí';
        VarCompanyAddr5: Label 'Barcelona';
        VarCompanyAddr6: Label 'SPAIN';
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        TotalExclVATText: Text[50];
        ShipmentMethodDescCaptionLbl: Label 'Shipment Method';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        PurchLineExpectedReceiptDateCaptionLbl: Label 'Expected Date';
        PurchLineNoCaptionLbl: Label 'Our No.';
        PurchLineVendItemNoCaptionLbl: Label 'No.';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        DocumentDateCaptionLbl: Label 'Document Date';
        ExpDateCaptionLbl: Label 'Valid until date';
        HomePageCaptionLbl: Label 'Home Page';
        EMailCaptionLbl: Label 'Email';
        BuyFromContactPhoneNoLbl: Label 'Buy-from Contact Phone No.';
        BuyFromContactMobilePhoneNoLbl: Label 'Buy-from Contact Mobile Phone No.';
        BuyFromContactEmailLbl: Label 'Buy-from Contact E-Mail';
        PayToContactPhoneNoLbl: Label 'Pay-to Contact Phone No.';
        PayToContactMobilePhoneNoLbl: Label 'Pay-to Contact Mobile Phone No.';
        PayToContactEmailLbl: Label 'Pay-to Contact E-Mail';
        VarVendor: Record Vendor;

    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
    end;

    local procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(12) <> '';
    end;

    local procedure IsReportInPreviewMode(): Boolean
    var
        MailManagement: Codeunit "Mail Management";
    begin
        exit(CurrReport.Preview or MailManagement.IsHandlingGetEmailBody);
    end;

    local procedure FormatAddressFields(PurchaseHeader: Record "Cabecera contrato")
    begin
        FormatAddr.GetCompanyAddr('', RespCenter, CompanyInfo, CompanyAddr);

        VarVendor.get("Cabecera contrato"."Buy-from Vendor No.");
        FormatAddr.Vendor(VendAddr, VarVendor);
    end;

    local procedure FormatDocumentFields(PurchaseHeader: Record "Cabecera contrato")
    var
        LineaContrato: Record "Líneas contrato";
    begin
        with PurchaseHeader do begin
            //FormatDocument.SetPurchaser(SalesPurchPerson, "Purchaser Code", PurchaserText);
            FormatDocument.SetShipmentMethod(ShipmentMethod, "Shipment Method Code", format(Idioma));
            //ReferenceText := FormatDocument.SetText("Your Reference" <> '', FieldCaption("Your Reference"));
            VATNoText := FormatDocument.SetText("VAT Registration No." <> '', FieldCaption("VAT Registration No."));
            // //-011
            FormatDocument.SetPaymentTerms(PaymentTerms, "Payment Terms Code", format(Idioma));
            // FormatDocument.SetTotalLabels("Currency Code", TotalText, TotalInclVATText, TotalExclVATText);
            //+011
            //-011
            LineaContrato.Reset();
            LineaContrato.SetRange("Document No.", "No.");
            if LineaContrato.FindFirst() then begin
                IF LineaContrato."Currency Code" = '' THEN BEGIN
                    Currency_Var := 'EUR'
                END ELSE BEGIN
                    Currency_Var := LineaContrato."Currency Code";
                END;
            end;
            FormatDocument.SetTotalLabels(Currency_Var, TotalText, TotalInclVATText, TotalExclVATText);
            // //+011
        end;
    end;

    //PROCEDIMIENTOS EXTRAS





    procedure "--- Text Module ---"()
    begin
    end;

    // procedure TestLicPermissionTM(): Boolean
    // begin
    //     // >> #TMW17.00:A001
    //     // IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
    //     //    (LicPermission."Object Number" <> CODEUNIT::"Text Module Engine")  // #TMW17.10.01:T100
    //     // THEN BEGIN
    //     //   LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Engine");  // #TMW17.10.01:T100
    //     // END;

    //     IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
    //         EXIT(TRUE);
    //     END ELSE BEGIN
    //         EXIT(FALSE);
    //     END;
    //     // << #TMW17.00:A001
    // end;
}

