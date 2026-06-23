report 50197 "Pedido compra BC"
{
    // #TMW17.00:A001 30.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:T001 15.08.12 DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // #TMW17.10.01:T100 03.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    // 
    // #MOEHS 210916
    // 
    // //>> MOEHS 070218 Punto de Entrada
    //   Se crean dos nuevas variables ExtEntP (Record) y WExtEntP (text) para imprimir la descripción del Punto de Entrada.
    // //>> MOEHS 070218
    // 
    // //>> MOEHS 290618
    //   Alternar entre Nombre Quimico o descripción
    // //<< MOEHS 290618
    // 
    // 018 28.01.19 VCC Mostrar texto  "Entrega diferida" cuando hay varias fechas de entrega. Cambiar Layout para utilizar correctamente campos ShipMetCodeDess, EntryPointDesc y ReqDate_PurchHeader (al imprimir varios documentos
    //                  tomaban valor del primero.
    // 032 19.02.19 VCC Mover columna fecha entrega y añadir descripción de la variante.
    // 035 22.02.19 VCC Corrección en la impresión de la descripción de líneas que no sean producto.
    // 037 26.02.10 VCC Cambios Layout, reducir columnas CAS y ampliar columnas unidad de medida.
    // 063 28.03.19 VCC Añadir comentario.
    // 071 26.04.19 VCC Cambiar fecha recepción solicitada por fecha recepción prometida.
    // 096 07.06.19 VCC AñadirDireccion 2 fabricante.
    // 208 16.09.20 VCC Corrección páis envío facturas Info empresa no está cogiendo campo correcto:  CompanyInfo."Country/Region Code" debe ser CompanyInfo."Ship-to Country/Region Code".
    // 211 02.10.20 VCC Pie de paágina registro mercantil unificar diseño con ventas.
    // 331 27.07.22 VCC: Cambiar en report 405 fecha emisión documento que coja el valor de fecha registro.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Compras/COMREP_PedidoCompra/PedidoCompraBC.rdl';

    Caption = 'Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; 38)
        {
            DataItemTableView = SORTING("Document Type", "No.")
                                WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Order';
            column(DocType_PurchHeader; "Document Type")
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
            column(No_PurchHeader; "No.")
            {
            }
            column(HomepageCaption; HomepageCaptionLbl)
            {
            }
            column(EmailCaption; EmailCaptionLbl)
            {
            }
            column(AmtCaption; AmtCaptionLbl)
            {
            }
            column(PaymentTermsCaption; PaymentTermsCaptionLbl)
            {
            }
            column(ShpMethodCaption; ShpMethodCaptionLbl)
            {
            }
            column(PrePmtTermsDescCaption; PrePmtTermsDescCaptionLbl)
            {
            }
            column(DocDateCaption; DocDateCaptionLbl)
            {
            }
            column(AllowInvDiscCaption; AllowInvDiscCaptionLbl)
            {
            }
            column(CommentText; CommentText)
            {
            }
            dataitem(CopyLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; 2000000026)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(OrderCopyText; STRSUBSTNO(Text004, CopyText))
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
                    column(CompanyInfoHomepage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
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
                    column(CompanyInfoBankAccNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(CompanyInfoRegMerc; CompanyInfo."Registro mercantil")
                    {
                    }
                    column(CompanyInfoShiptoName; CompanyInfo."Ship-to Name")
                    {
                    }
                    column(CompanyInfoShiptoAddres; CompanyInfo."Ship-to Address")
                    {
                    }
                    column(CompanyInfoShiptoCity; CompanyInfo."Ship-to City")
                    {
                    }
                    column(CompanyInfoShiptoPC; CompanyInfo."Ship-to Post Code")
                    {
                    }
                    column(CompanyInfoShiptoCounty; CompanyInfo."Ship-to County")
                    {
                    }
                    column(CompanyInfoShiptoCountry; CompanyInfo."Ship-to Country/Region Code")
                    {
                    }
                    column(ComInfFactName; CompanyInfo."Comunitation Name")
                    {
                    }
                    column(ComInfFactAddr; CompanyInfo."Com. Address")
                    {
                    }
                    column(ComInfFactCP; CompanyInfo."Com. Post Code")
                    {
                    }
                    column(ComInfFactCity; CompanyInfo."Com.City")
                    {
                    }
                    column(ComInfFactProv; CompanyInfo."Com. County")
                    {
                    }
                    column(ComInfFactPais; CompanyInfo."Com. Country/Region Code")
                    {
                    }
                    column(ReqDate_PurchHeader; ReqDate_PurchHeader)
                    {
                    }
                    column(DocDate_PurchHeader; FORMAT("Purchase Header"."Posting Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_PurchHeader; "Purchase Header"."VAT Registration No.")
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
                    column(YourReference_PurchHeader; "Purchase Header"."Your Reference")
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(BuyfromVenNo_PurchHeader; "Purchase Header"."Buy-from Vendor No.")
                    {
                    }
                    column(BuyFromAddr1; BuyFromAddr[1])
                    {
                    }
                    column(BuyFromAddr2; BuyFromAddr[2])
                    {
                    }
                    column(BuyFromAddr3; BuyFromAddr[3])
                    {
                    }
                    column(BuyFromAddr4; BuyFromAddr[4])
                    {
                    }
                    column(BuyFromAddr5; BuyFromAddr[5])
                    {
                    }
                    column(BuyFromAddr6; BuyFromAddr[6])
                    {
                    }
                    column(BuyFromAddr7; BuyFromAddr[7])
                    {
                    }
                    column(BuyFromAddr8; BuyFromAddr[8])
                    {
                    }
                    column(PricesIncludingVAT_PurchHeader; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(VATBaseDisc_PurchHeader; "Purchase Header"."VAT Base Discount %")
                    {
                    }
                    column(PricesInclVATtxt; PricesInclVATtxt)
                    {
                    }
                    column(ShowInternalInfo; ShowInternalInfo)
                    {
                    }
                    column(PrepmtPayTermsDesc; PrepmtPaymentTerms.Description)
                    {
                    }
                    column(PayTermsDesc; PaymentTerms.Description)
                    {
                    }
                    column(ShipMethodDesc; ShipmentMethod.Description)
                    {
                    }
                    column(ShipMetCodeDesc; "Purchase Header"."Transport Method")
                    {
                    }
                    column(EntryPointDesc; WExtEntP)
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
                    column(BankCaption; BankCaptionLbl)
                    {
                    }
                    column(BankAccNoCaption; BankAccNoCaptionLbl)
                    {
                    }
                    column(OrderNoCaption; OrderNoCaptionLbl)
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(BuyfromVenNo_PurchHeaderCaption; "Purchase Header".FIELDCAPTION("Buy-from Vendor No."))
                    {
                    }
                    column(PricesIncludingVAT_PurchHeaderCaption; "Purchase Header".FIELDCAPTION("Prices Including VAT"))
                    {
                    }
                    column(CACCaption; CACCaptionLbl)
                    {
                    }
                    column(Invto_Caption; InvtoCaptionLbl)
                    {
                    }
                    column(SendInvto_Caption; SendInvtoCaptionLbl)
                    {
                    }
                    column(ReqDate_Caption; ReqRecDateCaptionLbl)
                    {
                    }
                    dataitem(DimensionLoop1; 2000000026)
                    {
                        DataItemLinkReference = "Purchase Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(HdrDimsCaption; HdrDimsCaptionLbl)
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
                    dataitem(TMHeader; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(TMHeader_Number; TMHeader.Number)
                        {
                        }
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

                        trigger OnPreDataItem()
                        begin
                            // >> #TMW17.00:A001
                            IF TestLicPermissionTM THEN BEGIN
                                // >> #TMW17.10.01:T100
                                // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Purchase Header",
                                //                                    "Purchase Header", CurrReport.OBJECTID(FALSE));
                                //TMEngine.GetTextSetForReport(TempTMLine,"Purchase Header"."Text Set ID Header",CurrReport.OBJECTID(FALSE));
                                // << #TMW17.10.01:T100
                                //SETRANGE(Number, 1, TempTMLine.COUNT);
                            END ELSE BEGIN
                                CurrReport.BREAK;
                            END;
                            // >> #TMW17.00:A001
                        end;
                    }
                    dataitem("Purchase Line"; 39)
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"),
                                       "Document No." = FIELD("No.");
                        DataItemLinkReference = "Purchase Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");

                        trigger OnPreDataItem()
                        begin
                            CurrReport.BREAK;
                        end;
                    }
                    dataitem(RoundLoop; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(CurrencyCode_PurchHeader; Currency_Var)
                        {
                        }
                        column(CurrencyCodeCaptionLbl; CurrencyCodeCaptionLbl)
                        {
                        }
                        column(PurchLineLineAmt; PurchLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Desc_PurchLine; IDecription)
                        {
                        }
                        column(LineNo_PurchLine; "Purchase Line"."Line No.")
                        {
                        }
                        column(AllowInvDisctxt; AllowInvDisctxt)
                        {
                        }
                        column(Type_PurchLine; FORMAT("Purchase Line".Type, 0, 2))
                        {
                        }
                        column(No_PurchLine; "Purchase Line"."No.")
                        {
                        }
                        column(Variant_PurchLine; "Purchase Line"."Variant Code")
                        {
                        }
                        column(NCas_PurchLine; "Purchase Line"."Nº CAS")
                        {
                        }
                        column(HSCode_PurchLine; HSCode)
                        {
                        }
                        column(Quantity_PurchLine; "Purchase Line".Quantity)
                        {
                            //-->INC0000148
                            DecimalPlaces = 3 :;
                            //<--INC0000148
                        }
                        column(UnitofMeasure_PurchLine; "Purchase Line"."Unit of Measure")
                        {
                        }
                        column(DirectUnitCost_PurchLine; "Purchase Line"."Direct Unit Cost")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 2;
                        }
                        column(LineDisc_PurchLine; "Purchase Line"."Line Discount %")
                        {
                        }
                        column(LineAmt_PurchLine; "Purchase Line"."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(AllowInvDisc_PurchLine; "Purchase Line"."Allow Invoice Disc.")
                        {
                        }
                        column(VATIdentifier_PurchLine; "Purchase Line"."VAT Identifier")
                        {
                        }
                        column(InvDiscAmt_PurchLine; -PurchLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(LineAmtInvDiscAmt_PurchLine; -PurchLine."Pmt. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(LineReqDate; "Purchase Line"."Promised Receipt Date")
                        {
                            IncludeCaption = true;
                        }
                        column(LineReqDate_Caption; ReqDateLbl)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(VATAmtLineText; VATAmountLine.VATAmountText)
                        {
                        }
                        column(VATAmt; VATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(VATDiscAmt; -VATDiscountAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBaseAmt; VATBaseAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmtInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalSubTotal; TotalSubTotal)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalInvDiscAmt; TotalInvoiceDiscountAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmt; TotalAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DirectUnitCostCaption; DirectUnitCostCaptionLbl)
                        {
                        }
                        column(DiscountPercentCaption; DiscountPercentCaptionLbl)
                        {
                        }
                        column(InvDiscAmtCaption; InvDiscAmtCaptionLbl)
                        {
                        }
                        column(SubtotalCaption; SubtotalCaptionLbl)
                        {
                        }
                        column(TotalText; TotalTextLbl)
                        {
                        }
                        column(VATDiscountAmtCaption; VATDiscountAmtCaptionLbl)
                        {
                        }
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
                        column(Desc_PurchLineCaption; "Purchase Line".FIELDCAPTION(Description))
                        {
                        }
                        column(No_PurchLineCaption; "Purchase Line".FIELDCAPTION("No."))
                        {
                        }
                        column(Quantity_PurchLineCaption; "Purchase Line".FIELDCAPTION(Quantity))
                        {
                        }
                        column(UnitofMeasure_PurchLineCaption; "Purchase Line".FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(VATIdentifier_PurchLineCaption; "Purchase Line".FIELDCAPTION("VAT Identifier"))
                        {
                        }
                        column(NCas_PurchLineCaption; "Purchase Line".FIELDCAPTION("Nº CAS"))
                        {
                        }
                        column(HSCode_PurchLineCaption; 'HS Code')
                        {
                        }
                        column(FabName_PurchLineCaption; FabNameTxt)
                        {
                        }
                        dataitem(DimensionLoop2; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText1; DimText)
                            {
                            }
                            column(LineDimsCaption; LineDimsCaptionLbl)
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

                                DimSetEntry2.SETRANGE("Dimension Set ID", "Purchase Line"."Dimension Set ID");
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            ItemVariant: Record 5401;
                            VarItem: Record Item;
                            ItemTranslation: Record "Item Translation";
                        begin
                            //ini MOEHS - Upgrade 2017
                            FabNameF := '';
                            Fabcode := '';
                            HSCode := '';
                            //fin MOEHS - Upgrade 2017

                            IF Number = 1 THEN
                                PurchLine.FIND('-')
                            ELSE
                                PurchLine.NEXT;
                            "Purchase Line" := PurchLine;

                            IF NOT "Purchase Header"."Prices Including VAT" AND
                               (PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Full VAT")
                            THEN
                                PurchLine."Line Amount" := 0;

                            IF (PurchLine.Type = PurchLine.Type::"G/L Account") AND (NOT ShowInternalInfo) THEN
                                "Purchase Line"."No." := '';
                            AllowInvDisctxt := FORMAT("Purchase Line"."Allow Invoice Disc.");
                            TotalSubTotal += "Purchase Line"."Line Amount";
                            TotalInvoiceDiscountAmount -= "Purchase Line"."Inv. Discount Amount";
                            TotalAmount += "Purchase Line".Amount;

                            //>> MOEHS 290618
                            IDecription := "Purchase Line".Description;
                            IF "Purchase Line"."No." <> '' THEN BEGIN
                                IDecription := '';
                                IF WItem.GET("Purchase Line"."No.") THEN BEGIN
                                    IF WItem."Chemical Name" = '' THEN
                                        IDecription := "Purchase Line".Description
                                    ELSE
                                        IDecription := WItem."Chemical Name";
                                END;
                            END;

                            //<< MOEHS 290618
                            //-032
                            IF "Purchase Line"."Variant Code" <> '' THEN BEGIN
                                IF ItemVariant.GET("Purchase Line"."No.", "Purchase Line"."Variant Code") THEN BEGIN
                                    IF ItemVariant."MOEHS Description" <> '' THEN
                                        IDecription := ItemVariant."MOEHS Description"
                                    ELSE
                                        IDecription := ItemVariant.Description;
                                END;
                            END;
                            //+032

                            if ItemTranslation.Get("Purchase Line"."No.", "Purchase Line"."Variant Code", Idioma) then begin
                                IDecription := ItemTranslation.Description;
                            end;

                            //-035
                            IF "Purchase Line".Type <> "Purchase Line".Type::Item THEN
                                IDecription := "Purchase Line".Description;
                            //+035
                            // >> XGG MOEHS
                            FabNameF := 'NOMBRE Fabricante';
                            Fabcode := PurchLine."Manufacturer Code";

                            //FUNCIONALIDAD HSCODE DESDE EL PRODUCTO
                            VarItem.Reset();
                            if VarItem.Get(PurchLine."No.") then begin
                                HSCode := VarItem."Tariff No.";
                            end;

                            IF Fabricante.GET(PurchLine."Manufacturer Code") THEN BEGIN
                                FabNameF := Fabricante.Name;
                                //-096
                                //FabAddr1F:= Fabricante.Address;
                                FabAddr1F := Fabricante.Address + ' ' + Fabricante."Address 2";
                                //+096
                                FabCityF := Fabricante.City;
                                FabCPF := Fabricante."New Post Code";
                                //FabCountyF := Fabricante.County;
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
                            // << XGG MOEHS
                        end;

                        trigger OnPostDataItem()
                        begin
                            PurchLine.DELETEALL;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := PurchLine.FIND('+');
                            WHILE MoreLines AND (PurchLine.Description = '') AND (PurchLine."Description 2" = '') AND
                                  (PurchLine."No." = '') AND (PurchLine.Quantity = 0) AND
                                  (PurchLine.Amount = 0)
                            DO
                                MoreLines := PurchLine.NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK;
                            PurchLine.SETRANGE("Line No.", 0, PurchLine."Line No.");
                            SETRANGE(Number, 1, PurchLine.COUNT);
                            //CurrReport.CREATETOTALS(PurchLine."Line Amount",PurchLine."Inv. Discount Amount",PurchLine."Pmt. Disc. Rcd. Amount ");
                        end;
                    }
                    dataitem(VATCounter; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmtLineVATECBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVATAmt; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineLineAmt; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscBaseAmt; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscAmtPmtDiscGivenAmt; VATAmountLine."Invoice Discount Amount" + VATAmountLine."Pmt. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineECAmt; VATAmountLine."EC Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVAT1; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 6;
                        }
                        column(VATAmtLineVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATAmtLineInvDiscAmt1; VATAmountLine."Invoice Discount Amount" + VATAmountLine."Pmt. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineEC; VATAmountLine."EC %")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATPercentCaption; VATPercentCaptionLbl)
                        {
                        }
                        column(VATBaseCaption; VATBaseCaptionLbl)
                        {
                        }
                        column(VATAmtCaption; VATAmtCaptionLbl)
                        {
                        }
                        column(VATAmtSpecCaption; VATAmtSpecCaptionLbl)
                        {
                        }
                        column(VATIdentCaption; VATIdentCaptionLbl)
                        {
                        }
                        column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                        {
                        }
                        column(LineAmtCaption; LineAmtCaptionLbl)
                        {
                        }
                        column(InvDiscAmt1Caption; InvDiscAmt1CaptionLbl)
                        {
                        }
                        column(ECAmtCaption; ECAmtCaptionLbl)
                        {
                        }
                        column(ECCaption; ECCaptionLbl)
                        {
                        }
                        column(TotalCaption; TotalCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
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
                        column(VALSpecLCYHdr; VALSpecLCYHeader)
                        {
                        }
                        column(VALVATAmtLCY; VALVATAmountLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATBaseLCY; VALVATBaseLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVAT2; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmtLineVATIdentifier3; VATAmountLine."VAT Identifier")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            VALVATBaseLCY :=
                              VATAmountLine.GetBaseLCY(
                                "Purchase Header"."Posting Date", "Purchase Header"."Currency Code", "Purchase Header"."Currency Factor");
                            VALVATAmountLCY :=
                              VATAmountLine.GetAmountLCY(
                                "Purchase Header"."Posting Date", "Purchase Header"."Currency Code", "Purchase Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF (NOT GLSetup."Print VAT specification in LCY") OR
                               ("Purchase Header"."Currency Code" = '') OR
                               (VATAmountLine.GetTotalVATAmount = 0)
                            THEN
                                CurrReport.BREAK;

                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(VALVATBaseLCY, VALVATAmountLCY);

                            IF GLSetup."LCY Code" = '' THEN
                                VALSpecLCYHeader := Text007 + Text008
                            ELSE
                                VALSpecLCYHeader := Text007 + FORMAT(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Purchase Header"."Posting Date", "Purchase Header"."Currency Code", 1);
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
                        column(PaytoVendNo_PurchHeader; "Purchase Header"."Pay-to Vendor No.")
                        {
                        }
                        column(VendAddr8; VendAddr[8])
                        {
                        }
                        column(VendAddr7; VendAddr[7])
                        {
                        }
                        column(VendAddr6; VendAddr[6])
                        {
                        }
                        column(VendAddr5; VendAddr[5])
                        {
                        }
                        column(VendAddr4; VendAddr[4])
                        {
                        }
                        column(VendAddr3; VendAddr[3])
                        {
                        }
                        column(VendAddr2; VendAddr[2])
                        {
                        }
                        column(VendAddr1; VendAddr[1])
                        {
                        }
                        column(PaymentDetailsCaption; PaymentDetailsCaptionLbl)
                        {
                        }
                        column(VendNoCaption; VendNoCaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF "Purchase Header"."Buy-from Vendor No." = "Purchase Header"."Pay-to Vendor No." THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(Total3; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(SelltoCustNo_PurchHeader; "Purchase Header"."Sell-to Customer No.")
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
                        column(ShiptoAddCaption; ShiptoAddCaptionLbl)
                        {
                        }
                        column(SelltoCustNo_PurchHeaderCaption; "Purchase Header".FIELDCAPTION("Sell-to Customer No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF ("Purchase Header"."Sell-to Customer No." = '') AND (ShipToAddr[1] = '') THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(PrepmtLoop; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(PrepmtLineAmt; PrepmtLineAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBufGLAccNo; PrepmtInvBuf."G/L Account No.")
                        {
                        }
                        column(PrepmtInvBufDesc; PrepmtInvBuf.Description)
                        {
                        }
                        column(TotalExclVATText1; TotalExclVATText)
                        {
                        }
                        column(PrepmtVATAmtLineTxt; PrepmtVATAmountLine.VATAmountText)
                        {
                        }
                        column(PrepmtVATAmt; PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalInclVATTxt1; TotalInclVATText)
                        {
                        }
                        column(PrepmtInvBufAmtPrepmtVATAmt; PrepmtInvBuf.Amount + PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtTotalAmtInclVAT; PrepmtTotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Number_IntegerLine; Number)
                        {
                        }
                        column(DescCaption; DescCaptionLbl)
                        {
                        }
                        column(GLAccNoCaption; GLAccNoCaptionLbl)
                        {
                        }
                        column(PrepmtSpecCaption; PrepmtSpecCaptionLbl)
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
                                    IF NOT PrepmtDimSetEntry.FINDSET THEN
                                        CurrReport.BREAK;
                                END ELSE
                                    IF NOT Continue THEN
                                        CurrReport.BREAK;

                                CLEAR(DimText);
                                Continue := FALSE;
                                REPEAT
                                    OldDimText := DimText;
                                    IF DimText = '' THEN
                                        DimText := STRSUBSTNO('%1 %2', PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1, %2 %3', DimText,
                                            PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code");
                                    IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                        DimText := OldDimText;
                                        Continue := TRUE;
                                        EXIT;
                                    END;
                                UNTIL PrepmtDimSetEntry.NEXT = 0;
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
                                PrepmtDimSetEntry.SETRANGE("Dimension Set ID", PrepmtInvBuf."Dimension Set ID");

                            IF "Purchase Header"."Prices Including VAT" THEN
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
                        column(PrepmtVATAmtLineVATAmt; PrepmtVATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmtLineVATBase; PrepmtVATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmtLineLineAmt; PrepmtVATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmtLineVAT; PrepmtVATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(PrepmtVATAmtLineVATIdentifier; PrepmtVATAmountLine."VAT Identifier")
                        {
                        }
                        column(PrepmtVATAmtSpecCaption; PrepmtVATAmtSpecCaptionLbl)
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
                    dataitem(TMFooter; 2000000026)
                    {
                        DataItemTableView = SORTING(Number);
                        column(TMFooter_Number; TMFooter.Number)
                        {
                        }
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
                        column(PrepmtVATPercentCaption; VATPercentCaptionLbl)
                        {
                        }
                        column(PrepmtVATBaseCaption; VATBaseCaptionLbl)
                        {
                        }
                        column(PrepmtVATAmtCaption; VATAmtCaptionLbl)
                        {
                        }
                        column(PrepmtVATIdentCaption; VATIdentCaptionLbl)
                        {
                        }
                        column(PrepmtLineAmtCaption; LineAmtCaptionLbl)
                        {
                        }
                        column(PrepmtTotalCaption; TotalCaptionLbl)
                        {
                        }

                        // trigger OnAfterGetRecord()
                        // begin
                        //     // >> #TMW17.00:A001
                        //     IF Number = 1 THEN
                        //       TempTMLine.FINDFIRST
                        //     ELSE
                        //       TempTMLine.NEXT;
                        //     // << #TMW17.00:A001
                        // end;

                        trigger OnPreDataItem()
                        begin
                            // >> #TMW17.00:A001
                            IF TestLicPermissionTM THEN BEGIN
                                // >> #TMW17.10.01:T100
                                // TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Purchase Header",
                                //                                    "Purchase Header", CurrReport.OBJECTID(FALSE));
                                //TMEngine.GetTextSetForReport(TempTMLine,"Purchase Header"."Text Set ID Footer",CurrReport.OBJECTID(FALSE));
                                // << #TMW17.10.01:T100
                                //SETRANGE(Number, 1, TempTMLine.COUNT);
                            END ELSE BEGIN
                                CurrReport.BREAK;
                            END;
                            // << #TMW17.00:A001
                        end;
                    }
                    dataitem(PrepmtTotal; 2000000026)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        dataitem(TMLine; 2000000026)
                        {
                            DataItemTableView = SORTING(Number);
                            column(TMLine_Number; TMLine.Number)
                            {
                            }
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

                            trigger OnPreDataItem()
                            begin
                                // >> #TMW17.00:A001
                                IF TestLicPermissionTM THEN BEGIN
                                    // >> #TMW17.10.01:T100
                                    // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Purchase Line",
                                    //                                    "Purchase Line", CurrReport.OBJECTID(FALSE));
                                    //TMEngine.GetTextSetForReport(TempTMLine,"Purchase Line"."Text Set ID",CurrReport.OBJECTID(FALSE));
                                    // << #TMW17.10.01:T100
                                    //SETRANGE(Number, 1, TempTMLine.COUNT);
                                END ELSE BEGIN
                                    CurrReport.BREAK;
                                END;
                                // << #TMW17.00:A001
                            end;
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT PrepmtInvBuf.FIND('-') THEN
                                CurrReport.BREAK;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtPurchLine: Record 39 temporary;
                    TempPurchLine: Record 39 temporary;
                begin
                    CLEAR(PurchLine);
                    CLEAR(PurchPost);
                    PurchLine.DELETEALL;
                    VATAmountLine.DELETEALL;
                    PurchPost.GetPurchLines("Purchase Header", PurchLine, 0);
                    PurchLine.CalcVATAmountLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    PurchLine.UpdateVATOnLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;
                    IF (VATAmountLine."VAT Calculation Type" = VATAmountLine."VAT Calculation Type"::"Reverse Charge VAT") AND
                       "Purchase Header"."Prices Including VAT"
                    THEN BEGIN
                        VATBaseAmount := VATAmountLine.GetTotalLineAmount(FALSE, "Purchase Header"."Currency Code");
                        TotalAmountInclVAT := VATAmountLine.GetTotalLineAmount(FALSE, "Purchase Header"."Currency Code");
                    END;

                    PrepmtInvBuf.DELETEALL;
                    PurchPostPrepmt.GetPurchLines("Purchase Header", 0, PrepmtPurchLine);
                    IF NOT PrepmtPurchLine.ISEMPTY THEN BEGIN
                        PurchPostPrepmt.GetPurchLinesToDeduct("Purchase Header", TempPurchLine);
                        IF NOT TempPurchLine.ISEMPTY THEN
                            PurchPostPrepmt.CalcVATAmountLines("Purchase Header", TempPurchLine, PrePmtVATAmountLineDeduct, 1);
                    END;
                    PurchPostPrepmt.CalcVATAmountLines("Purchase Header", PrepmtPurchLine, PrepmtVATAmountLine, 0);
                    PrepmtVATAmountLine.DeductVATAmountLine(PrePmtVATAmountLineDeduct);
                    PurchPostPrepmt.UpdateVATOnLines("Purchase Header", PrepmtPurchLine, PrepmtVATAmountLine, 0);
                    PurchPostPrepmt.BuildInvLineBuffer("Purchase Header", PrepmtPurchLine, 0, PrepmtInvBuf);
                    PrepmtVATAmount := PrepmtVATAmountLine.GetTotalVATAmount;
                    PrepmtVATBaseAmount := PrepmtVATAmountLine.GetTotalVATBase;
                    PrepmtTotalAmountInclVAT := PrepmtVATAmountLine.GetTotalAmountInclVAT;

                    IF Number > 1 THEN
                        CopyText := FormatDocument.GetCOPYText;
                    CurrReport.PAGENO := 1;
                    OutputNo := OutputNo + 1;

                    TotalSubTotal := 0;
                    TotalAmount := 0;
                    TotalInvoiceDiscountAmount := 0;
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        CODEUNIT.RUN(CODEUNIT::"Purch.Header-Printed", "Purchase Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := ABS(NoOfCopies) + 1;
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 0;
                end;
            }

            trigger OnAfterGetRecord()
            var
                recPurchLine: Record 39;
                Diferido: Boolean;
                datFechaAnt: Date;
            begin
                CurrReport.Language := Languagev.GetLanguageIdOrDefault(format(Idioma));

                FormatAddressFields("Purchase Header");
                FormatDocumentFields("Purchase Header");
                PricesInclVATtxt := FORMAT("Prices Including VAT");

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                ShowCashAccountingCriteria("Purchase Header");

                IF NOT CurrReport.PREVIEW THEN BEGIN
                    IF ArchiveDocument THEN
                        ArchiveManagement.StorePurchDocument("Purchase Header", LogInteraction);

                    IF LogInteraction THEN BEGIN
                        CALCFIELDS("No. of Archived Versions");
                        SegManagement.LogDocument(
                          13, "No.", "Doc. No. Occurrence", "No. of Archived Versions", DATABASE::Vendor, "Buy-from Vendor No.",
                          "Purchaser Code", '', "Posting Description", '');
                    END;
                END;

                //>> MOEHS 070218
                IF "Purchase Header"."Entry Point" <> '' THEN BEGIN
                    ExtEntP.GET("Purchase Header"."Entry Point");
                    WExtEntP := ExtEntP.Description;
                END;
                //<< MOEHS 070218
                //-018
                Diferido := FALSE;
                recPurchLine.RESET;
                recPurchLine.SETRANGE("Document Type", "Purchase Header"."Document Type");
                recPurchLine.SETRANGE("Document No.", "Purchase Header"."No.");
                recPurchLine.SETRANGE(Type, recPurchLine.Type::Item);
                IF recPurchLine.FINDSET THEN BEGIN
                    REPEAT
                        IF datFechaAnt = 0D THEN
                            //-071
                            //datFechaAnt := recPurchLine."Requested Receipt Date";
                            datFechaAnt := recPurchLine."Promised Receipt Date";
                        //+071
                        //-071
                        //IF datFechaAnt <> recPurchLine."Requested Receipt Date" THEN
                        IF datFechaAnt <> recPurchLine."Promised Receipt Date" THEN
                            //+071
                            Diferido := TRUE;
                    UNTIL (recPurchLine.NEXT = 0) OR Diferido;
                END;

                IF Diferido THEN
                    ReqDate_PurchHeader := ReqDateText
                ELSE
                    //-071
                    //ReqDate_PurchHeader := FORMAT("Purchase Header"."Requested Receipt Date",0,4);
                    ReqDate_PurchHeader := FORMAT("Purchase Header"."Promised Receipt Date", 0, 4);
                //+071
                //+018

                //-063
                //CommentText := GetComentario;
                //+063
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
                    field(NoofCopies; NoOfCopies)
                    {
                        Caption = 'No. of Copies';
                    }
                    field(ShowInternalInformation; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                    }
                    field(ArchiveDocument; ArchiveDocument)
                    {
                        Caption = 'Archive Document';

                        trigger OnValidate()
                        begin
                            IF NOT ArchiveDocument THEN
                                LogInteraction := FALSE;
                        end;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;

                        trigger OnValidate()
                        begin
                            IF LogInteraction THEN
                                ArchiveDocument := ArchiveDocumentEnable;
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
            ArchiveDocument := PurchSetup."Archive Orders";
            LogInteraction := SegManagement.FindInteractionTemplateCode(13) <> '';

            LogInteractionEnable := LogInteraction;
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
        PurchSetup.GET;
    end;

    var
        Text004: Label 'Order %1';
        GLSetup: Record 98;
        CompanyInfo: Record 79;
        ShipmentMethod: Record 10;
        PaymentTerms: Record 3;
        PrepmtPaymentTerms: Record 3;
        SalesPurchPerson: Record 13;
        VATAmountLine: Record 290 temporary;
        PrepmtVATAmountLine: Record 290 temporary;
        PrePmtVATAmountLineDeduct: Record 290 temporary;
        PurchLine: Record 39 temporary;
        DimSetEntry1: Record 480;
        DimSetEntry2: Record 480;
        PrepmtDimSetEntry: Record 480;
        PrepmtInvBuf: Record 461 temporary;
        RespCenter: Record 5714;
        Languagev: Codeunit Language;
        CurrExchRate: Record 330;
        PurchSetup: Record 312;
        Fabricante: Record 50004;
        PurchCountPrinted: Codeunit 317;
        FormatAddr: Codeunit 365;
        FormatDocument: Codeunit 368;
        PurchPost: Codeunit 90;
        ArchiveManagement: Codeunit 5063;
        SegManagement: Codeunit 5051;
        PurchPostPrepmt: Codeunit 444;
        VendAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        BuyFromAddr: array[8] of Text[50];
        PurchaserText: Text[30];
        VATNoText: Text[80];
        ReferenceText: Text[80];
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        TotalExclVATText: Text[50];
        CurrecyCode: Code[10];
        ShipMethod: Code[10];
        Fabcode: Code[20];
        FabNameF: Text[50];
        HSCode: Code[20];
        FabAddr1F: Text[150];
        FabCityF: Text[30];
        FabCPF: Text[20];
        FabCountyF: Text[30];
        FabCountryF: Text[10];
        FabNameTxt: Text[30];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        OutputNo: Integer;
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
        VALExchRate: Text[50];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        Text009: Label 'Exchange rate: %1/%2';
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtLineAmount: Decimal;
        PricesInclVATtxt: Text[30];
        AllowInvDisctxt: Text[30];
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        PhoneNoCaptionLbl: Label 'Phone No.';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        BankCaptionLbl: Label 'Bank';
        BankAccNoCaptionLbl: Label 'Account No.';
        OrderNoCaptionLbl: Label 'Order No.';
        PageCaptionLbl: Label 'Page';
        HdrDimsCaptionLbl: Label 'Header Dimensions';
        DirectUnitCostCaptionLbl: Label 'Direct Unit Cost';
        CurrencyCodeCaptionLbl: Label 'Currency';
        DiscountPercentCaptionLbl: Label 'Discount %';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        TotalTextLbl: Label 'Payment Discount Received Amount';
        VATDiscountAmtCaptionLbl: Label 'Payment Discount on VAT';
        LineDimsCaptionLbl: Label 'Line Dimensions';
        VATPercentCaptionLbl: Label 'VAT %';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmtCaptionLbl: Label 'VAT Amount';
        VATAmtSpecCaptionLbl: Label 'VAT Amount Specification';
        VATIdentCaptionLbl: Label 'VAT Identifier';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmtCaptionLbl: Label 'Line Amount';
        InvDiscAmt1CaptionLbl: Label 'Invoice and Payment Discounts';
        ECAmtCaptionLbl: Label 'EC Amount';
        ECCaptionLbl: Label 'EC %';
        TotalCaptionLbl: Label 'Total';
        PaymentDetailsCaptionLbl: Label 'Payment Details';
        VendNoCaptionLbl: Label 'Vendor No.';
        ShiptoAddCaptionLbl: Label 'Ship-to Address';
        DescCaptionLbl: Label 'Description';
        GLAccNoCaptionLbl: Label 'G/L Account No.';
        PrepmtSpecCaptionLbl: Label 'Prepayment Specification';
        PrepmtVATAmtSpecCaptionLbl: Label 'Prepayment VAT Amount Specification';
        HomepageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'Email';
        AmtCaptionLbl: Label 'Amount';
        PaymentTermsCaptionLbl: Label 'Payment Terms';
        ShpMethodCaptionLbl: Label 'Shipment Method';
        PrePmtTermsDescCaptionLbl: Label 'Prepayment Payment Terms';
        DocDateCaptionLbl: Label 'Document Date';
        AllowInvDiscCaptionLbl: Label 'Allow Invoice Discount';
        CACCaptionLbl: Text;
        CACTxt: Label 'Régimen especial del criterio de caja';
        "--- TM glob. Vars. ---": Integer;
        LicPermission: Record 2000000043;
        // TMEngine: Codeunit 5060604;
        // TempTMLine: Record 5060613 temporary;
        CurrencyCode_PurchHeader: Text[10];
        Currency_Var: Text[10];
        FabNameLbl: Label 'Manufacturer Name:';
        SendInvtoCaptionLbl: Label 'Send Invoice to';
        ReqRecDateCaptionLbl: Label 'Date of shipment';
        InvtoCaptionLbl: Label 'Invoice to';
        ExtEntP: Record 282;
        WExtEntP: Text[50];
        WItem: Record 27;
        IDecription: Text[250];
        ReqDateLbl: Label 'Date of shipment';
        ReqDate_PurchHeader: Text[50];
        ReqDateText: Label 'In deferred';
        CommentText: Text;
        Idioma: Option ESP,ENU;


    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewArchiveDocument: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ArchiveDocument := NewArchiveDocument;
        LogInteraction := NewLogInteraction;
    end;

    local procedure FormatAddressFields(var PurchaseHeader: Record 38)
    begin
        FormatAddr.GetCompanyAddr(PurchaseHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, PurchaseHeader);
        IF PurchaseHeader."Buy-from Vendor No." <> PurchaseHeader."Pay-to Vendor No." THEN
            FormatAddr.PurchHeaderPayTo(VendAddr, PurchaseHeader);
        FormatAddr.PurchHeaderShipTo(ShipToAddr, PurchaseHeader);
    end;

    local procedure FormatDocumentFields(PurchaseHeader: Record 38)
    begin
        WITH PurchaseHeader DO BEGIN
            FormatDocument.SetTotalLabels("Currency Code", TotalText, TotalInclVATText, TotalExclVATText);
            FormatDocument.SetPurchaser(SalesPurchPerson, "Purchaser Code", PurchaserText);
            FormatDocument.SetPaymentTerms(PaymentTerms, "Payment Terms Code", format(Idioma));
            FormatDocument.SetPaymentTerms(PrepmtPaymentTerms, "Prepmt. Payment Terms Code", format(Idioma));
            FormatDocument.SetShipmentMethod(ShipmentMethod, "Shipment Method Code", format(Idioma));
            // MOEHS 210916
            IF "Currency Code" = '' THEN BEGIN
                Currency_Var := 'EUR'
            END ELSE BEGIN
                Currency_Var := "Currency Code";
            END;
            // MOEHS 210916 /
            ReferenceText := FormatDocument.SetText("Your Reference" <> '', FIELDCAPTION("Your Reference"));
            VATNoText := FormatDocument.SetText("VAT Registration No." <> '', FIELDCAPTION("VAT Registration No."));
        END;
    end;

    procedure "--- Text Module ---"()
    begin
    end;

    procedure TestLicPermissionTM(): Boolean
    begin
        // >> #TMW17.00:A001
        IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) //OR
                                                                                  //(LicPermission."Object Number" <> CODEUNIT::"Text Module Engine")  // #TMW17.10.01:T100
        THEN BEGIN
            //LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Engine");  // #TMW17.10.01:T100
        END;

        IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
            EXIT(TRUE);
        END ELSE BEGIN
            EXIT(FALSE);
        END;
        // << #TMW17.00:A001
    end;

    procedure ShowCashAccountingCriteria(PurchaseHeader: Record 38): Text
    var
        VATPostingSetup: Record 325;
        PurchaseLine: Record 39;
    begin
        GLSetup.GET;
        IF NOT GLSetup."Unrealized VAT" THEN
            EXIT;
        CACCaptionLbl := '';
        PurchaseLine.SETRANGE("Document No.", PurchaseHeader."No.");
        IF PurchaseLine.FINDSET THEN
            REPEAT
                IF VATPostingSetup.GET(PurchaseHeader."VAT Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group") THEN
                    IF VATPostingSetup."VAT Cash Regime" THEN
                        CACCaptionLbl := CACTxt;
            UNTIL (PurchaseLine.NEXT = 0) OR (CACCaptionLbl <> '');
        EXIT(CACCaptionLbl);
    end;
}

