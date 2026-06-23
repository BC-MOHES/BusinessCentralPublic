report 50000 "MOE_Sales - Invoice"
{
    // #TMW17.00:A001 29.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:T001 15.08.12 DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // #TMW17.10.01:T100 03.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    // #TMW19.00.00.04:T500 16.08.16 DEMSR.SSZ
    //   If no text exists then break dataitem immediately
    // 
    // //>> ASB250914
    // MOEHS, hacer que se impriman los textos de las lineas (en el Layout)
    // 
    // //>> ASB101114
    // MOEHS, sacar nuevos campos en impresion
    // 
    // //>> ASB091214
    // MOEHS, Sacar la descripcion del campo de Metodo transporte
    //     Cambiar Your Reference por Venta a-Atencion', variables  ReferenceText y YourReference_SalesInvHdr, y ponerlo debajo de Condiciones de envío
    // 
    // //>> ASB110315
    // MOEHS, Mejoras Generales II-> Nuevo dato a sacar en la cabecera de Puerto/aeropuerto carga
    //                             Nueva linea para llevar el Nº CAS del producto
    // 
    // //>> ASB120315
    // MOEHS, Mejoras Generales II -> Punto 3, añadir codigos NDC del producto a las lineas
    // 
    // //>> ASB130315
    // MOEHS, Arreglo en diseños estandar para no mostrar lineas si no tiene Textos en el modulo de Textos para el report
    // 
    // //>> ASB070416
    // MOEHS, ajustes despues de testeo de cambios relacionados con el doc :v2.0_Moehs_Peticiones 17marzo2016
    // - Modificaciones en datos de banco:
    //   * Dar mas amplitud al nombre del banco
    //   * Sacar dirección del banco
    //   * Cambiar calculo para el peso bruto (TotalGrossWeight)
    // 
    // //>> ASB230516
    // MOEHS, documento 'v1 0_Moehs_Peticiones 12Mayo2016.docx'
    //       Quitar todo lo relacionado con el Recargo de equivalencia
    //       En DescripCarga cambiar TCarga.Description por "Población Incoterm"
    //       Poner en negrita el codigo y descripcion de las lineas
    //       Añadir Registro mercantil abajo del todo
    //       Añadir varias lineas mas al cuerpo de la factura: Nº Pallets, Nº Packages, Peso Bruto, y Cód. arancelario
    // 
    // //>> MOEHS280818
    //   * MOEHS COUNTRY OP TRIANGULAR
    // 085 15.05.19 VCC: Añadir NumLote y Labels con traduccion.
    // 123 VCC 22.08.19: Logo calculado de info empresa. Fijo derecha.
    // 128 VCC 19.09.19: Nombre largo si está informado.
    // 137 VCC 09.10.19: Corrección layout cuando se imprimen varias repite dato pais del cif.
    // 283 VCC 19.04.21: Igualar pes brut a la factura i al packing list quan el pes es xxx,5. Al packing list arrodoneix al alça i la factura i factura duanera a la baixa. Que els 3 documents funcionin de la mateixa manera.
    //                   Utilizar Rpund del report Builder, que redondea x,5 a la baja, mientras que el de Navision lo redondea al alta.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/LOG015/Sales - Invoice MOEHS.rdl';

    Caption = 'Sales - Invoice';
    EnableHyperlinks = true;
    Permissions = TableData 7190 = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Invoice';
            column(No_SalesInvHdr; "No.")
            {
            }
            column(PaymentTermsDescription; PaymentTerms.Description)
            {
            }
            column(ShipmentMethodDescription; ShipmentMethod.Description)
            {
            }
            column(PaymentMethodDescription; PaymentMethod.Description)
            {
            }
            column(PmtTermsDescCaption; PmtTermsDescCaptionLbl)
            {
            }
            column(ShpMethodDescCaption; ShpMethodDescCaptionLbl)
            {
            }
            column(PmtMethodDescCaption; PmtMethodDescCaptionLbl)
            {
            }
            column(DocDateCaption; DocDateCaptionLbl)
            {
            }
            column(HomePageCaption; HomePageCaptionLbl)
            {
            }
            column(EmailCaption; EmailCaptionLbl)
            {
            }
            column(DisplayAdditionalFeeNote; DisplayAdditionalFeeNote)
            {
            }
            column(ModoTransporteCaption; ModoTransporteLbl)
            {
            }
            column(CondEnvioCaption; CondEnvioLbl)
            {
            }
            //Q15945 -
            //column(MencionValue; ShipmentMethod."Mención CHUBB")
            column(MencionValue; ShipmentMethod."CHUBB Mention")
            //Q15945 +
            {
            }
            column(MencionCaption; MencionCHUBBLbl)
            {
            }
            column(TaxECaption; TextCountryOrigin)
            {
            }
            column(TextBenechim; TextBenechim)
            {

            }
            column(CountryVal; WCountry)
            {
            }
            column(DocumentText; DocumentText) { }  //Q18449 LOG0023
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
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
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(DocumentCaption; STRSUBSTNO(DocumentCaption, CopyText))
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
                    column(CompanyInfoVATRegistrationNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."SWIFT Code")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccountNo; CompanyInfo.IBAN)
                    {
                    }
                    column(CompanyInfoCountry; CompanyCountry)
                    {
                    }
                    column(BancoDirValor; BancoDir)
                    {
                    }
                    column(CPvalor; CP)
                    {
                    }
                    column(ProvinValor; Provin)
                    {
                    }
                    column(PaisValor; Pais)
                    {
                    }
                    column(BancoDirCaption; BancoDirLb)
                    {
                    }
                    column(CPCaption; CPlb)
                    {
                    }
                    column(ProvinCaption; ProvinLb)
                    {
                    }
                    column(PaisCaption; PaisLb)
                    {
                    }
                    column(BilltoCustNo_SalesInvHdr; "Sales Invoice Header"."Bill-to Customer No.")
                    {
                    }
                    column(PostingDate_SalesInvHdr; FORMAT("Sales Invoice Header"."Posting Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesInvHeader; "Sales Invoice Header"."VAT Registration No.")
                    {
                    }
                    column(DueDate_SalesInvHeader; FORMAT("Sales Invoice Header"."Due Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(No_SalesInvoiceHeader1; "Sales Invoice Header"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourReference_SalesInvHdr; "Sales Invoice Header"."Your Reference")
                    {
                    }
                    column(OrderNoText; OrderNoText)
                    {
                    }
                    column(OrderNo_SalesInvHeader; "Sales Invoice Header"."Order No.")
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
                    column(DocDate_SalesInvoiceHdr; FORMAT("Sales Invoice Header"."Document Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                    }
                    column(PricesInclVAT_SalesInvHdr; "Sales Invoice Header"."Prices Including VAT")
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PricesInclVATYesNo; FORMAT("Sales Invoice Header"."Prices Including VAT"))
                    {
                    }
                    column(PageCaption; PageCaptionCap)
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
                    column(BankAccNoCaption; BankAccNoCaptionLbl)
                    {
                    }
                    column(DueDateCaption; DueDateCaptionLbl)
                    {
                    }
                    column(InvoiceNoCaption; InvoiceNoCaptionLbl)
                    {
                    }
                    column(PostingDateCaption; PostingDateCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Bill-to Customer No."))
                    {
                    }
                    column(PricesInclVAT_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Prices Including VAT"))
                    {
                    }
                    column(CACCaption; CACCaptionLbl)
                    {
                    }
                    column(UserID; Usuario)
                    {
                    }
                    column(UserIDCap; TextM001)
                    {
                    }
                    column(CustInv; "Sales Invoice Header"."External Document No.")
                    {
                    }
                    column(CustInvCap; TextM002)
                    {
                    }
                    column(FormaPago; "Sales Invoice Header"."Payment Method Code")
                    {
                    }
                    column(FormaPagoCap; TextM003)
                    {
                    }
                    column(ConfCap; TextM004)
                    {
                    }
                    column(FaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(FaxNoCaption; FaxNoCaptionLbl)
                    {
                    }
                    column(ModoTransporteValor; MetodoTransp.Description)
                    {
                    }
                    column(CondEnvioValor; DescripCarga)
                    {
                    }
                    column(TotalGrossWeightValor; TotalGrossWeight)
                    {
                    }
                    column(PesoBrutoCaption; PesoBrutoLbl)
                    {
                    }
                    column(ArancelCaption; ArancelLbl)
                    {
                    }
                    column(ArancelValor; TItem."Tariff No.")
                    {
                    }
                    column(PedidoCaption; PedidoLbl)
                    {
                    }
                    column(PedVentaValue; PedVenta)
                    {
                    }
                    column(EnvioDireccion; CompanyInfo."Ship-to Address")
                    {
                    }
                    column(EnvioCP; CompanyInfo."Ship-to Post Code")
                    {
                    }
                    column(EnvioPoblacion; CompanyInfo."Ship-to City")
                    {
                    }
                    column(EnvioProvincia; CompanyInfo."Ship-to County")
                    {
                    }
                    column(EnvioPais; TPais2.Name)
                    {
                    }
                    column(CompanyInfoRegMercantil; CompanyInfo."Registro mercantil")
                    {
                    }
                    column(XXMencionLbl; TxtMencion)
                    {
                    }
                    dataitem(DimensionLoop1; Integer)
                    {
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(Number_DimensionLoop1; Number)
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
                    dataitem(TMHeader; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        MaxIteration = 1;
                        column(TMHeader_Number; TMHeader.Number)
                        {
                        }
                        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
                        /*
                                                column(TMHeader_Text; TempTMLine.Text)
                                                {
                                                }
                                                column(TMHeader_Italic; TempTMLine.Italic)
                                                {
                                                }
                                                column(TMHeader_Bold; TempTMLine.Bold)
                                                {
                                                }
                                                column(TMHeader_Underline; TempTMLine.Underline)
                                                {
                                                }
                                                column(TMHeader_Color; TempTMLine.Color)
                                                {
                                                }

                                                trigger OnAfterGetRecord()
                                                begin
                                                    // >> #TMW17.00:A001
                                                    IF Number = 1 THEN
                                                        TempTMLine.FINDFIRST
                                                    ELSE
                                                        TempTMLine.NEXT;
                                                    // << #TMW17.00:A001
                                                end;

                                                trigger OnPreDataItem()
                                                begin
                                                    // >> #TMW17.00:A001
                                                    IF TestLicPermissionTM THEN BEGIN
                                                        // >> #TMW17.10.01:T100
                                                        // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Invoice Header",
                                                        //                                    "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                        TMEngine.GetTextSetForReport(TempTMLine, "Sales Invoice Header"."Text Set ID Header", CurrReport.OBJECTID(FALSE));
                                                        // << #TMW17.10.01:T100
                                                        SETRANGE(Number, 1, TempTMLine.COUNT);
                                                    END ELSE BEGIN
                                                        CurrReport.BREAK;
                                                    END;
                                                    // << #TMW17.00:A001
                                                    // >> #TMW19.00.00.04:T500
                                                    IF TempTMLine.ISEMPTY THEN BEGIN
                                                        CurrReport.BREAK;
                                                    END;
                                                    // << #TMW19.00.00.04:T500
                                                end;
                        */
                        //Q15945 +
                    }
                    dataitem("Sales Inv. Line Comments"; "Sales Invoice Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.") where(Type = filter(''));
                        column(Comment_SalesInvLine; Description)
                        {
                        }
                    }
                    dataitem("Sales Invoice Line"; "Sales Invoice Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.") where(Type = filter(<> ''));
                        column(GetCarteraInvoice; GetCarteraInvoice)
                        {
                        }
                        column(LineAmt_SalesInvoiceLine; "Line Amount")
                        {
                            AutoFormatExpression = GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        //Q15941 -
                        //column(Description_SalesInvLine; Description)
                        column(Description_SalesInvLine; ItemCustomDescription)
                        //Q15941 +
                        {
                        }
                        column(No_SalesInvoiceLine; "No.")
                        {
                        }
                        column(Quantity_SalesInvoiceLine; Quantity)
                        {
                        }
                        column(UOM_SalesInvoiceLine; "Unit of Measure")
                        {
                        }
                        column(UnitPrice_SalesInvLine; "Unit Price")
                        {
                            AutoFormatExpression = GetCurrencyCode;
                            AutoFormatType = 2;
                        }
                        column(LineDisc_SalesInvoiceLine; "Line Discount %")
                        {
                        }
                        column(VATIdent_SalesInvLine; "VAT Identifier")
                        {
                        }
                        column(PostedShipmentDate; FORMAT(PostedShipmentDate, 0, '<Day,2>/<Month,2>/<Year>'))
                        {
                        }
                        column(Type_SalesInvoiceLine; FORMAT(Type))
                        {
                        }
                        column(InvDiscountAmount; -"Inv. Discount Amount")
                        {
                            AutoFormatExpression = GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(TotalSubTotal; TotalSubTotal)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalInvoiceDiscountAmount; TotalInvoiceDiscountAmount)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmount; TotalAmount)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalGivenAmount; TotalGivenAmount)
                        {
                        }
                        column(SalesInvoiceLineAmount; Amount)
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(AmountIncludingVATAmount; "Amount Including VAT" - Amount)
                        {
                            AutoFormatExpression = GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(Amount_SalesInvoiceLineIncludingVAT; "Amount Including VAT")
                        {
                            AutoFormatExpression = GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVATAmtText; VATAmountLine.VATAmountText)
                        {
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(TotalAmountInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountVAT; TotalAmountVAT)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBaseDisc_SalesInvHdr; "Sales Invoice Header"."VAT Base Discount %")
                        {
                            AutoFormatType = 1;
                        }
                        column(TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVATCalcType; VATAmountLine."VAT Calculation Type")
                        {
                        }
                        column(LineNo_SalesInvoiceLine; "Line No.")
                        {
                        }
                        column(PmtinvfromdebtpaidtoFactCompCaption; PmtinvfromdebtpaidtoFactCompCaptionLbl)
                        {
                        }
                        column(UnitPriceCaption; UnitPriceCaptionLbl)
                        {
                        }
                        column(DiscountCaption; DiscountCaptionLbl)
                        {
                        }
                        column(AmtCaption; AmtCaptionLbl)
                        {
                        }
                        column(PostedShpDateCaption; PostedShpDateCaptionLbl)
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
                        column(PmtDiscVATCaption; PmtDiscVATCaptionLbl)
                        {
                        }
                        column(Description_SalesInvLineCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(No_SalesInvoiceLineCaption; FIELDCAPTION("No."))
                        {
                        }
                        column(Quantity_SalesInvoiceLineCaption; FIELDCAPTION(Quantity))
                        {
                        }
                        column(UOM_SalesInvoiceLineCaption; FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(VATIdent_SalesInvLineCaption; FIELDCAPTION("VAT Identifier"))
                        {
                        }
                        column(IsLineWithTotals; LineNoWithTotal = "Line No.")
                        {
                        }
                        column(PIVA_Imp; IVAPorc)
                        {
                        }
                        dataitem(VariosDatosItemPackingList; 2000000026)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1));
                            column(NoPalletsValue; NumPallets)
                            {
                            }
                            column(NoPackagesValue; NumPackages)
                            {
                            }
                            column(PesoBrutoValue; PesoBruto)
                            {
                            }
                            column(CodArancelarioValue; Arancel)
                            {
                            }
                            column(NumLote; NumLote)
                            {
                            }
                            column(NumCASValue; NumCAS)
                            {
                            }
                            column(ChemicalName; ChemicalName)
                            {

                            }
                            column(NumNDCValue; NumNDC)
                            {
                            }
                            column(NAlbCaption; NAblLbl)
                            {
                            }
                            column(NPalletCaption; NPalletLbl)
                            {
                            }
                            column(NPackCaption; NPackLbl)
                            {
                            }
                            column(GrossWCaption; GrossWLbl)
                            {
                            }
                            column(CodCustCaption; CodCustLbl)
                            {
                            }
                            column(LotsCaption; LotsLbl)
                            {
                            }
                            column(PesoBrutoDecimal; PesoBrutoDecimal)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin

                                //>> ASB230516
                                "Sales Invoice Line".CALCFIELDS("Packing List No. Invoice");
                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Order No.");
                                        TPacking.CALCFIELDS("Total Cdad. Pallets");
                                        //-085
                                        //NumPallets := 'Nº Pallets: ' + FORMAT(TPacking."Total Cdad. Pallets");
                                        NumPallets := NPalletLbl + ': ' + FORMAT(TPacking."Total Cdad. Pallets");
                                        //+085
                                    END
                                    ELSE
                                        NumPallets := 'FALSO';
                                END
                                ELSE
                                    NumPallets := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Order No.");
                                        TPacking.CALCFIELDS("Total Cdad. Packages");
                                        //-085
                                        //NumPackages := 'Nº Packages: ' + FORMAT(TPacking."Total Cdad. Packages");
                                        NumPackages := NPackLbl + ': ' + FORMAT(TPacking."Total Cdad. Packages");
                                        //+085
                                    END
                                    ELSE
                                        NumPackages := 'FALSO';
                                END
                                ELSE
                                    NumPackages := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Order No.");
                                        TPacking.CALCFIELDS("Total Peso Bruto (Kg)");
                                        TotalGrossWeight := TotalGrossWeight + TPacking."Total Peso Bruto (Kg)";
                                        //PesoBruto:= 'Peso bruto: ' + FORMAT(TPacking."Total Peso Bruto (Kg)",0,'<Precision,2:2><Standard Format,0>');
                                        //>> XGG MOEHS 120716
                                        //-283
                                        //TotalGrossWeight := ROUND(TotalGrossWeight,1);
                                        PesoBrutoDecimal := round(TotalGrossWeight, 0.01, '=');
                                        //+283
                                        // PesoBruto:= GrossWLbl + ': ' + FORMAT(TPacking."Total Peso Bruto (Kg)",0,'<Precision,2:2><Standard Format,0>');
                                        //-085
                                        //PesoBruto:= 'Peso bruto: ' + FORMAT(TotalGrossWeight,0,'<Precision,2:2><Standard Format,0>');
                                        PesoBruto := GrossWLbl + ': ' + FORMAT(TotalGrossWeight, 0, '<Precision,2:2><Standard Format,0>');
                                        //+085
                                        //<< XGG MOEHS 120716

                                    END
                                    ELSE
                                        PesoBruto := 'FALSO';
                                END
                                ELSE
                                    PesoBruto := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    TItem.GET("Sales Invoice Line"."No.");
                                    IF TItem."Tariff No." <> '' THEN
                                        //-085
                                        //Arancel:='Cód. Arancelario: ' + FORMAT(TItem."Tariff No.")
                                        Arancel := CodCustLbl + ': ' + FORMAT(TItem."Tariff No.")
                                    //+085
                                    ELSE
                                        Arancel := 'FALSO';
                                END
                                ELSE
                                    Arancel := 'FALSO';
                                //<< ASB230516

                                //-085
                                IF NumLote <> '' THEN
                                    NumLote := COPYSTR(NumLote, 1, (STRLEN(NumLote) - 2))
                                ELSE
                                    NumLote := '';
                                //+085


                                //>> ASB110315
                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    TItem.GET("Sales Invoice Line"."No.");
                                    IF TItem."Nº CAS" <> '' THEN
                                        NumCAS := 'CAS: ' + FORMAT(TItem."Nº CAS")
                                    ELSE
                                        NumCAS := 'FALSO';
                                END
                                ELSE
                                    NumCAS := 'FALSO';
                                //<< ASB110315
                                //-->INC0000166
                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    TItem.GET("Sales Invoice Line"."No.");
                                    IF TItem."Chemical Name" <> '' THEN
                                        ChemicalName := ChemNameLbl + FORMAT(TItem."Chemical Name")
                                    ELSE
                                        ChemicalName := '';
                                END
                                ELSE
                                    ChemicalName := '';
                                //<--INC0000166
                                //>> ASB120315
                                IF TNdc.READPERMISSION THEN BEGIN
                                    IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                        TNdc.RESET;
                                        TNdc.SETRANGE("Item No.", "Sales Invoice Line"."No.");
                                        IF TNdc.FINDFIRST THEN
                                            NumNDC := 'NDC: ' + FORMAT(TNdc.Code)
                                        ELSE
                                            NumNDC := 'FALSO';
                                    END
                                    ELSE
                                        NumNDC := 'FALSO';
                                END
                                ELSE
                                    NumNDC := 'FALSO';
                                //<< ASB120315
                            end;
                        }
                        dataitem(TMLine; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            MaxIteration = 1;
                            column(TMLine_Number; TMLine.Number)
                            {
                            }
                            //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
                            /*
                                                        column(TMLine_Text; TempTMLine.Text)
                                                        {
                                                        }
                                                        column(TMLine_Italic; TempTMLine.Italic)
                                                        {
                                                        }
                                                        column(TMLine_Bold; TempTMLine.Bold)
                                                        {
                                                        }
                                                        column(TMLine_Underline; TempTMLine.Underline)
                                                        {
                                                        }
                                                        column(TMLine_Color; TempTMLine.Color)
                                                        {
                                                        }

                                                        trigger OnAfterGetRecord()
                                                        begin
                                                            // >> #TMW17.00:A001
                                                            IF Number = 1 THEN
                                                                TempTMLine.FINDFIRST
                                                            ELSE
                                                                TempTMLine.NEXT;
                                                            // << #TMW17.00:A001
                                                        end;

                                                        trigger OnPreDataItem()
                                                        begin
                                                            // >> #TMW17.00:A001
                                                            IF TestLicPermissionTM THEN BEGIN
                                                                // >> #TMW17.10.01:T100
                                                                // TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Invoice Line",
                                                                //                                    "Sales Invoice Line", CurrReport.OBJECTID(FALSE));
                                                                TMEngine.GetTextSetForReport(TempTMLine, "Sales Invoice Line"."Text Set ID", CurrReport.OBJECTID(FALSE));
                                                                // << #TMW17.10.01:T100
                                                                SETRANGE(Number, 1, TempTMLine.COUNT);
                                                            END ELSE BEGIN
                                                                CurrReport.BREAK;
                                                            END;
                                                            // << #TMW17.00:A001
                                                            // >> #TMW19.00.00.04:T500
                                                            IF TempTMLine.ISEMPTY THEN BEGIN
                                                                CurrReport.BREAK;
                                                            END;
                                                            // << #TMW19.00.00.04:T500
                                                        end;
                            */
                            //Q15945 +
                        }
                        dataitem("Sales Shipment Buffer"; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(PostingDate_SalesShipmentBuffer; FORMAT(SalesShipmentBuffer."Posting Date", 0, '<Day,2>/<Month,2>/<Year>'))
                            {
                            }
                            column(Quantity_SalesShipmentBuffer; SalesShipmentBuffer.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(ShpCaption; ShpCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN
                                    SalesShipmentBuffer.FIND('-')
                                ELSE
                                    SalesShipmentBuffer.NEXT;
                            end;

                            trigger OnPreDataItem()
                            begin
                                SalesShipmentBuffer.SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
                                SalesShipmentBuffer.SETRANGE("Line No.", "Sales Invoice Line"."Line No.");

                                SETRANGE(Number, 1, SalesShipmentBuffer.COUNT);
                            end;
                        }
                        dataitem(DimensionLoop2; Integer)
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

                                DimSetEntry2.SETRANGE("Dimension Set ID", "Sales Invoice Line"."Dimension Set ID");
                            end;
                        }
                        dataitem(AsmLoop; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(TempPostedAsmLineUOMCode; GetUOMText(TempPostedAsmLine."Unit of Measure Code"))
                            {
                            }
                            column(TempPostedAsmLineQuantity; TempPostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineVariantCode; BlanksForIndent + TempPostedAsmLine."Variant Code")
                            {
                            }
                            column(TempPostedAsmLineDescrip; BlanksForIndent + TempPostedAsmLine.Description)
                            {
                            }
                            column(TempPostedAsmLineNo; BlanksForIndent + TempPostedAsmLine."No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            var
                                ItemTranslation: Record "Item Translation";
                                TempPostedAsmLineVariantCode: Decimal;
                            begin
                                IF Number = 1 THEN
                                    TempPostedAsmLine.FINDSET
                                ELSE
                                    TempPostedAsmLine.NEXT;

                                IF ItemTranslation.GET(TempPostedAsmLine."No.",
                                     TempPostedAsmLine."Variant Code",
                                     "Sales Invoice Header"."Language Code")
                                THEN
                                    TempPostedAsmLine.Description := ItemTranslation.Description;
                            end;

                            trigger OnPreDataItem()
                            begin
                                CLEAR(TempPostedAsmLine);
                                IF NOT DisplayAssemblyInformation THEN
                                    CurrReport.BREAK;
                                CollectAsmInformation;
                                CLEAR(TempPostedAsmLine);
                                SETRANGE(Number, 1, TempPostedAsmLine.COUNT);
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            ValueEntryRelation: Record "Value Entry Relation";
                            ValueEntry: Record "Value Entry";
                            ItemLedgEntry: Record "Item Ledger Entry";
                            //Q15941 -
                            Item: Record Item;
                        //Q15941 +
                        begin
                            PostedShipmentDate := 0D;
                            IF Quantity <> 0 THEN
                                PostedShipmentDate := FindPostedShipmentDate;

                            //INI #MOEHS Upgrade
                            //IF (Type = Type::"G/L Account") AND (NOT ShowInternalInfo) THEN
                            //  "No." := '';
                            //FIN #MOEHS Upgrade

                            IF VATPostingSetup.GET("Sales Invoice Line"."VAT Bus. Posting Group", "Sales Invoice Line"."VAT Prod. Posting Group") THEN BEGIN
                                VATAmountLine.INIT;
                                VATAmountLine."VAT Identifier" := "VAT Identifier";
                                VATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                                VATAmountLine."Tax Group Code" := "Tax Group Code";
                                VATAmountLine."VAT %" := VATPostingSetup."VAT %";
                                VATAmountLine."EC %" := VATPostingSetup."EC %";
                                VATAmountLine."VAT Base" := "Sales Invoice Line".Amount;
                                VATAmountLine."Amount Including VAT" := "Sales Invoice Line"."Amount Including VAT";
                                VATAmountLine."Line Amount" := "Line Amount";
                                //Q15945 -
                                //VATAmountLine."Pmt. Disc. Given Amount" := "Pmt. Disc. Given Amount";
                                VATAmountLine."Pmt. Discount Amount" := "Pmt. Discount Amount";
                                //Q15945 +
                                IF "Allow Invoice Disc." THEN
                                    VATAmountLine."Inv. Disc. Base Amount" := "Line Amount";
                                VATAmountLine."Invoice Discount Amount" := "Inv. Discount Amount";
                                VATAmountLine.SetCurrencyCode("Sales Invoice Header"."Currency Code");
                                VATAmountLine."VAT Difference" := "VAT Difference";
                                VATAmountLine."EC Difference" := "EC Difference";
                                IF "Sales Invoice Header"."Prices Including VAT" THEN
                                    VATAmountLine."Prices Including VAT" := TRUE;
                                VATAmountLine."VAT Clause Code" := "VAT Clause Code";
                                VATAmountLine.InsertLine;

                                TotalSubTotal += "Line Amount";
                                TotalInvoiceDiscountAmount -= "Inv. Discount Amount";
                                TotalAmount += Amount;
                                TotalAmountVAT += "Amount Including VAT" - Amount;
                                TotalAmountInclVAT += "Amount Including VAT";
                                //Q15945 -
                                //TotalGivenAmount -= "Pmt. Disc. Given Amount";
                                //TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Pmt. Disc. Given Amount" - "Amount Including VAT");
                                TotalGivenAmount -= "Pmt. Discount Amount";
                                TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Pmt. Discount Amount" - "Amount Including VAT");
                                //Q15945 +
                                IVAPorc := "Sales Invoice Line"."VAT %";
                            END;

                            //-085
                            NumLote := LotsLbl + ': ';
                            ValueEntryRelation.SETCURRENTKEY("Source RowId");
                            ValueEntryRelation.SETRANGE("Source RowId", "Sales Invoice Line".RowID1);
                            IF ValueEntryRelation.FIND('-') THEN BEGIN
                                REPEAT
                                    IF ValueEntry.GET(ValueEntryRelation."Value Entry No.") THEN BEGIN
                                        IF ItemLedgEntry.GET(ValueEntry."Item Ledger Entry No.") THEN
                                            NumLote += ItemLedgEntry."Lot No." + ', ';
                                    END;
                                UNTIL ValueEntryRelation.NEXT = 0;
                            END ELSE
                                NumLote := '';

                            //+085

                            //Q15941 -
                            Clear(ItemCustomDescription);
                            if "Sales Invoice Line".Type <> "Sales Invoice Line".Type::Item then
                                ItemCustomDescription := "Sales Invoice Line".Description
                            else begin
                                Item.GET("Sales Invoice Line"."No.");
                                case ItemNameShown of
                                    ItemNameShown::Tradename:
                                        if item.Tradename <> '' then
                                            ItemCustomDescription := Item.Tradename;
                                    ItemNameShown::ChemicalName:
                                        if item."Chemical Name" <> '' then
                                            ItemCustomDescription := Item."Chemical Name";
                                    ItemNameShown::MixedName:
                                        begin
                                            if Item.Tradename <> '' then
                                                ItemCustomDescription := Item.Tradename
                                            else
                                                ItemCustomDescription := "Sales Invoice Line".Description;
                                            if Item."Chemical Name" <> '' then
                                                ItemCustomDescription := CopyStr(StrSubstNo('%1  -  %2', ItemCustomDescription, Item."Chemical Name"), 1, MaxStrLen(ItemCustomDescription));
                                        end;
                                end;
                                if ItemCustomDescription = '' then
                                    ItemCustomDescription := "Sales Invoice Line".Description;
                            end;
                            //Q15941 +
                        end;

                        trigger OnPreDataItem()
                        begin
                            VATAmountLine.DELETEALL;
                            SalesShipmentBuffer.RESET;
                            SalesShipmentBuffer.DELETEALL;
                            FirstValueEntryNo := 0;
                            MoreLines := FIND('+');
                            WHILE MoreLines AND (Description = '') AND ("No." = '') AND (Quantity = 0) AND (Amount = 0) DO
                                MoreLines := NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK;
                            LineNoWithTotal := "Line No.";
                            SETRANGE("Line No.", 0, "Line No.");
                            //Q15945 -
                            //CurrReport.CREATETOTALS("Line Amount", Amount, "Amount Including VAT", "Inv. Discount Amount", "Pmt. Disc. Given Amount");
                            CurrReport.CREATETOTALS("Line Amount", Amount, "Amount Including VAT", "Inv. Discount Amount", "Pmt. Discount Amount");
                            //Q15945 +
                        end;
                    }
                    dataitem(VATCounter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmountLineVATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineVATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineLineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscBaseAmt; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        //Q15945 -
                        //column(VATAmtLineInvDiscountAmt; VATAmountLine."Invoice Discount Amount" + VATAmountLine."Pmt. Disc. Given Amount")
                        column(VATAmtLineInvDiscountAmt; VATAmountLine."Invoice Discount Amount" + VATAmountLine."Pmt. Discount Amount")
                        //Q15945 +
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineECAmount; VATAmountLine."EC Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLineVAT; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 6;
                        }
                        column(VATAmtLineVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATAmountLineEC; VATAmountLine."EC %")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVATCaption; VATAmtLineVATCaptionLbl)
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
                        column(VATIdentCaption; VATIdentCaptionLbl)
                        {
                        }
                        column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                        {
                        }
                        column(LineAmtCaption1; LineAmtCaption1Lbl)
                        {
                        }
                        column(InvPmtDiscCaption; InvPmtDiscCaptionLbl)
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
                            IF VATAmountLine."VAT Amount" = 0 THEN
                                VATAmountLine."VAT %" := 0;
                            IF VATAmountLine."EC Amount" = 0 THEN
                                VATAmountLine."EC %" := 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(
                              VATAmountLine."Line Amount", VATAmountLine."Inv. Disc. Base Amount",
                              VATAmountLine."Invoice Discount Amount", VATAmountLine."VAT Base", VATAmountLine."VAT Amount",
                              //Q15945 -
                              //VATAmountLine."EC Amount", VATAmountLine."Pmt. Disc. Given Amount");
                              VATAmountLine."EC Amount", VATAmountLine."Pmt. Discount Amount");
                            //Q15945 +
                        end;
                    }
                    dataitem(VATClauseEntryCounter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATClauseVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATClauseCode; VATAmountLine."VAT Clause Code")
                        {
                        }
                        column(VATClauseDescription; VATClause.Description)
                        {
                        }
                        column(VATClauseDescription2; VATClause."Description 2")
                        {
                        }
                        column(VATClauseAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATClausesCaption; VATClausesCap)
                        {
                        }
                        column(VATClauseVATIdentifierCaption; VATIdentifierCaptionLbl)
                        {
                        }
                        column(VATClauseVATAmtCaption; VATAmtCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            IF NOT VATClause.GET(VATAmountLine."VAT Clause Code") THEN
                                CurrReport.SKIP;
                            VATClause.TranslateDescription("Sales Invoice Header"."Language Code");
                        end;

                        trigger OnPreDataItem()
                        begin
                            CLEAR(VATClause);
                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(VATAmountLine."VAT Amount");
                        end;
                    }
                    dataitem(VatCounterLCY; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VALSpecLCYHeader; VALSpecLCYHeader)
                        {
                        }
                        column(VALExchRate; VALExchRate)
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
                        column(VATAmountLineVAT1; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmtLineVATIdentifier1; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VALVATBaseLCYCaption1; VALVATBaseLCYCaption1Lbl)
                        {
                        }
                        //Q15945 -
                        column(VALVATBaseLCYTotal; VALVATBaseLCYTotal)
                        {
                        }
                        column(VALVATAmountLCYTotal; VALVATAmountLCYTotal)
                        {
                        }
                        //Q15945 +

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            VALVATBaseLCY :=
                              VATAmountLine.GetBaseLCY(
                                "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                "Sales Invoice Header"."Currency Factor");
                            VALVATAmountLCY :=
                              VATAmountLine.GetAmountLCY(
                                "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                "Sales Invoice Header"."Currency Factor");
                            //Q15945 -
                            VALVATBaseLCYTotal += VALVATBaseLCY;
                            VALVATAmountLCYTotal += VALVATAmountLCY;
                            //Q15945 +
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF (NOT GLSetup."Print VAT specification in LCY") OR
                               ("Sales Invoice Header"."Currency Code" = '')
                            THEN
                                CurrReport.BREAK;

                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                            CurrReport.CREATETOTALS(VALVATBaseLCY, VALVATAmountLCY);

                            IF GLSetup."LCY Code" = '' THEN
                                VALSpecLCYHeader := Text007 + Text008
                            ELSE
                                VALSpecLCYHeader := Text007 + FORMAT(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code", 1);
                            CalculatedExchRate := ROUND(1 / "Sales Invoice Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                            VALExchRate := STRSUBSTNO(Text009, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");

                            //Q15945 -
                            clear(VALVATBaseLCYTotal);
                            clear(VALVATAmountLCYTotal);
                            //Q15945 +
                        end;
                    }
                    dataitem(PaymentReportingArgument; "Payment Reporting Argument")
                    {
                        DataItemTableView = SORTING(Key);
                        UseTemporary = true;
                        column(PaymentServiceLogo; Logo)
                        {
                        }
                        column(PaymentServiceURLText; "URL Caption")
                        {
                        }
                        column(PaymentServiceURL; GetTargetURL)
                        {
                        }

                        trigger OnPreDataItem()
                        var
                            PaymentServiceSetup: Record "Payment Service Setup";
                        begin
                            PaymentServiceSetup.CreateReportingArgs(PaymentReportingArgument, "Sales Invoice Header");
                            IF ISEMPTY THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(Total; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                    }
                    dataitem(Total2; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(SelltoCustNo_SalesInvHdr; "Sales Invoice Header"."Sell-to Customer No.")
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
                        column(SelltoCustNo_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Sell-to Customer No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowShippingAddr THEN
                                CurrReport.BREAK;
                        end;
                    }
                    dataitem(LineFee; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            ORDER(Ascending)
                                            WHERE(Number = FILTER(1 ..));
                        column(LineFeeCaptionLbl; TempLineFeeNoteOnReportHist.ReportText)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF NOT DisplayAdditionalFeeNote THEN
                                CurrReport.BREAK;

                            IF Number = 1 THEN BEGIN
                                IF NOT TempLineFeeNoteOnReportHist.FINDSET THEN
                                    CurrReport.BREAK
                            END ELSE
                                IF TempLineFeeNoteOnReportHist.NEXT = 0 THEN
                                    CurrReport.BREAK;
                        end;
                    }
                    dataitem(TMFooter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        MaxIteration = 1;
                        column(TMFooter_Number; TMFooter.Number)
                        {
                        }
                        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
                        /*
                                                column(TMFooter_Text; TempTMLine.Text)
                                                {
                                                }
                                                column(TMFooter_Italic; TempTMLine.Italic)
                                                {
                                                }
                                                column(TMFooter_Bold; TempTMLine.Bold)
                                                {
                                                }
                                                column(TMFooter_Underline; TempTMLine.Underline)
                                                {
                                                }
                                                column(TMFooter_Color; TempTMLine.Color)
                                                {
                                                }

                                                trigger OnAfterGetRecord()
                                                begin
                                                    // >> #TMW17.00:A001
                                                    IF Number = 1 THEN
                                                        TempTMLine.FINDFIRST
                                                    ELSE
                                                        TempTMLine.NEXT;
                                                    // << #TMW17.00:A001
                                                end;

                                                trigger OnPreDataItem()
                                                begin
                                                    // >> #TMW17.00:A001
                                                    IF TestLicPermissionTM THEN BEGIN
                                                        // >> #TMW17.10.01:T100
                                                        // TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Sales Invoice Header",
                                                        //                                    "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                        TMEngine.GetTextSetForReport(TempTMLine, "Sales Invoice Header"."Text Set ID Footer", CurrReport.OBJECTID(FALSE));
                                                        // << #TMW17.10.01:T100
                                                        SETRANGE(Number, 1, TempTMLine.COUNT);
                                                    END ELSE BEGIN
                                                        CurrReport.BREAK;
                                                    END;
                                                    // << #TMW17.00:A001
                                                    // >> #TMW19.00.00.04:T500
                                                    IF TempTMLine.ISEMPTY THEN BEGIN
                                                        CurrReport.BREAK;
                                                    END;
                                                    // << #TMW19.00.00.04:T500
                                                end;
                        */
                        //Q15945 +
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := FormatDocument.GetCOPYText;
                        OutputNo += 1;
                    END;
                    CurrReport.PAGENO := 1;

                    TotalSubTotal := 0;
                    TotalInvoiceDiscountAmount := 0;
                    TotalAmount := 0;
                    TotalAmountVAT := 0;
                    TotalAmountInclVAT := 0;
                    TotalGivenAmount := 0;
                    TotalPaymentDiscountOnVAT := 0;
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        CODEUNIT.RUN(CODEUNIT::"Sales Inv.-Printed", "Sales Invoice Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := ABS(NoOfCopies) + Cust."Invoice Copies" + 1;
                    IF NoOfLoops <= 0 THEN
                        NoOfLoops := 1;
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Bank: Record "Bank Account";
                recCustomer: Record Customer;
                CountryRegion: Record "Country/Region";
                CustomerBankAccount: Record "Customer Bank Account";
            begin
                //CurrReport.LANGUAGE := Languagev.GetLanguageID('ENU');
                CurrReport.LANGUAGE := Languagev.GetLanguageIdOrDefault('ENU');

                if CountryRegion.Get(CompanyInfo."Country/Region Code") then
                    CompanyCountry := CountryRegion."EU Country/Region Code";

                // Banco Cobro
                IF ("Receivable Bank" <> '') AND (Bank.GET("Receivable Bank")) THEN BEGIN
                    CompanyInfo."Bank Name" := Bank.Name;
                    CompanyInfo.IBAN := Bank.IBAN;
                    IF Bank.IBAN = '' THEN
                        CompanyInfo.IBAN := Bank."CCC No.";  // por si no se ha informado IBAN
                    CompanyInfo."SWIFT Code" := Bank."SWIFT Code";
                    //>> ASB070416
                    BancoDir := Bank.Address;
                    CP := Bank."Post Code" + ' / ' + Bank.City;
                    Provin := Bank.County;
                    IF TPais.GET(Bank."Country/Region Code") THEN
                        Pais := TPais.Name
                    ELSE
                        Pais := '';
                    //<< ASB070416
                END
                else begin
                    //CASO DE QUE SEA TIPO DE COBRO GIRO
                    CustomerBankAccount.Reset();
                    CustomerBankAccount.SetRange("Customer No.", "Sales Invoice Header"."Sell-to Customer No.");
                    CustomerBankAccount.SetRange(Code, "Sales Invoice Header"."Cust. Bank Acc. Code");
                    if CustomerBankAccount.FindFirst() then begin
                        CompanyInfo."Bank Name" := CustomerBankAccount.Code;
                        CompanyInfo.IBAN := CustomerBankAccount.IBAN;
                        CompanyInfo."SWIFT Code" := CustomerBankAccount."SWIFT Code";
                    end;

                end;
                // MOEHS FIN  Empresa destino Banco cobro

                FormatAddressFields("Sales Invoice Header");
                FormatDocumentFields("Sales Invoice Header");

                //<< MOEHS 280818
                IF "Sales Invoice Header"."EU 3-Party Trade" = TRUE THEN
                    WCountry := ''
                ELSE
                    WCountry := "Sales Invoice Header"."Bill-to Country/Region Code";
                //<< MOEHS 280818

                IF NOT Cust.GET("Bill-to Customer No.") THEN
                    CLEAR(Cust);

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                //>> MOEHS230617
                //IF CompanyInfo."Cód. origen preferente" <> '' THEN
                IF Tpais3.GET("Sales Invoice Header"."Ship-to Country/Region Code") THEN BEGIN
                    //Q15945 -
                    //IF Tpais3."Mención Factura" = TRUE THEN
                    IF Tpais3."Invoice Mention" = TRUE THEN
                        //Q15945 +
                        TxtMencion := Txt1Mencion + CompanyInfo."Cód. origen preferente" + Txt2Mencion
                    ELSE
                        //  TxtMencion := Txt1Mencion + CompanyInfo."Cód. origen preferente" + Txt2Mencion + 'MENCION';
                        TxtMencion := '';
                END;

                //<< MOEHS230617


                //<< ASB101114
                SalesLine.RESET;
                SalesLine.SETRANGE(SalesLine."Document No.", "No.");
                SalesLine.SETFILTER(SalesLine."Shipment No.", '<>%1', '');
                IF SalesLine.FINDFIRST THEN BEGIN
                    IF SalesShipHeader.GET(SalesLine."Shipment No.") THEN BEGIN
                        PedVenta := SalesShipHeader."Order No.";
                    END;
                    //>> ASB070416
                    //TotalGrossWeight := TotalGrossWeight + (SalesLine.Quantity * SalesLine."Gross Weight");
                    //>> ASB230516 IF SalesLine."Packing List No." <> '' THEN BEGIN
                    //>> ASB230516  TPacking.GET(1,SalesLine."Packing List No.");
                    //>> ASB230516  TPacking.CALCFIELDS("Total Peso Bruto (Kg)");
                    //>> ASB230516  TotalGrossWeight := TotalGrossWeight + TPacking."Total Peso Bruto (Kg)";
                    //>> ASB230516 END;
                    //<< ASB070416
                    CLEAR(TItem);
                    IF SalesLine.Type = SalesLine.Type::Item THEN
                        TItem.GET(SalesLine."No.");
                END;
                //<< ASB101114

                GetLineFeeNoteOnReportHist("No.");

                IF LogInteraction THEN
                    IF NOT CurrReport.PREVIEW THEN BEGIN
                        IF "Bill-to Contact No." <> '' THEN
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')

                        ELSE
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Customer, "Bill-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');
                    END;

                // MOEHS
                IF COPYSTR("User ID", 1, 5) = 'MOEHS' THEN
                    Usuario := COPYSTR("User ID", 7, 99)
                ELSE
                    Usuario := "User ID";

                //>> ASB091214
                CLEAR(MetodoTransp);
                IF MetodoTransp.GET("Transport Method") THEN;
                //<< ASB091214

                //>> XG MOEHS Añadir Tax Exemption
                IF "Sales Invoice Header"."VAT Bus. Posting Group" = 'IN' THEN
                    TaxExemptionTxt := TaxExemption
                ELSE
                    TaxExemptionTxt := '';
                //>> XG MOEHS

                //-128
                txtNombreLargoFactura := CustAddr[1];
                IF recCustomer.GET("Bill-to Customer No.") THEN BEGIN
                    IF recCustomer."Extended Name" <> '' THEN
                        txtNombreLargoFactura := recCustomer."Extended Name";
                END;
                //+128

                //+Q18449 LOG0023_01
                DocumentText := '';
                DocumentTexts.Reset();
                DocumentTexts.SetRange(Type, DocumentTexts.Type::Document);
                DocumentTexts.SetRange(Code, "Sales Invoice Header"."Pre-Assigned No.");
                DocumentTexts.Setrange("Document Type", 'Factura venta');
                DocumentTexts.SetRange(Use, 'Factura');
                DocumentTexts.Setfilter(Text, '<>%1', '');
                DocumentTexts.SetCurrentKey("ZY Line Position");
                if DocumentTexts.FindSet() then
                    repeat
                        if DocumentText = '' then
                            DocumentText := DocumentTexts.Text
                        else
                            DocumentText += '<br>' + DocumentTexts.Text;

                    until DocumentTexts.Next() = 0;
                //-Q18449 LOG0023_01

                //CÁLCULO CAMPO TEXTO BENECHIM
                //CÁLCULO CAMPO TEXTO BENECHIM
                if CompanyName = 'BENECHIM, S.R.L.' then begin
                    if "Sales Invoice Header"."VAT Bus. Posting Group" = 'IMPORT' then
                        TextBenechim := 'Free of VAT according to Article 39 code VAT'
                    else
                        if "Sales Invoice Header"."VAT Bus. Posting Group" = 'IN' then
                            TextBenechim := 'Free of VAT according to Article 39bis code VAT';
                end;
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
                    field(LogInteraction; LogInteraction)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies that interactions with the contact are logged.';
                    }
                    field(DisplayAsmInformation; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
                    }
                    field(DisplayAdditionalFeeNote; DisplayAdditionalFeeNote)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Show Additional Fee Note';
                        ToolTip = 'Specifies that any notes about additional fees are included on the document.';
                    }
                    //Q15941 -
                    field(ItemNameShown; ItemNameShown)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Show Item Name as..';
                        ToolTip = 'Specifies how to show the Item Name';
                        OptionCaption = 'Tradename,Chemical Name,Trade + Chemical Name';
                    }
                    //Q15941 +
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
        GLSetup.GET;
        SalesSetup.GET;
        CompanyInfo.GET;
        //-123
        //logo fijo en las derecha
        //FormatDocument.SetLogoPosition(SalesSetup."Logo Position on Documents",CompanyInfo1,CompanyInfo2,CompanyInfo3);
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
        CompanyInfo.CalcFields(NewLogo);
        //+123

        //>> ASB230516
        IF CompanyInfo."Ship-to Country/Region Code" <> '' THEN
            TPais2.GET(CompanyInfo."Ship-to Country/Region Code");
        //<< ASB230516

        if CompanyName = 'Moehs Iberica, SL-Branch Malta' then
            TextCountryOrigin := 'COUNTRY OF ORIGIN MALTA'
        else begin
            if CompanyName = 'BENECHIM, S.R.L.' then begin
                TextCountryOrigin := 'COUNTRY OF ORIGIN BELGIUM';
                //TextBenechim := 'Free of VAT according to Article 39bis code VAT';
            end
            else
                TextCountryOrigin := 'COUNTRY OF ORIGIN SPAIN';
        end;
    end;

    trigger OnPreReport()
    begin
        IF NOT CurrReport.USEREQUESTPAGE THEN
            InitLogInteraction;
    end;

    var
        Text004: Label 'Sales - Invoice %1', Comment = '%1 = Document No.';
        PageCaptionCap: Label 'Page ';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        Cust: Record Customer;
        VATAmountLine: Record "VAT Amount Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        //Q15945 -
        //Language: Record Language;
        Languagev: Codeunit Language;
        //Q15945 +
        CurrExchRate: Record "Currency Exchange Rate";
        TempPostedAsmLine: Record "Posted Assembly Line" temporary;
        VATClause: Record "VAT Clause";
        TempLineFeeNoteOnReportHist: Record "Line Fee Note on Report Hist." temporary;
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        SegManagement: Codeunit SegManagement;
        PostedShipmentDate: Date;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        OrderNoText: Text[80];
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
        NextEntryNo: Integer;
        FirstValueEntryNo: Integer;
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VALSpecLCYHeader: Text[80];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        VALExchRate: Text[50];
        Text009: Label 'Exchange rate: %1/%2';
        CalculatedExchRate: Decimal;
        Text010: Label 'Sales - Prepayment Invoice %1';
        OutputNo: Integer;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalAmountVAT: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        TotalPaymentDiscountOnVAT: Decimal;
        VATPostingSetup: Record "VAT Posting Setup";
        PaymentMethod: Record "Payment Method";
        TotalGivenAmount: Decimal;
        [InDataSet]
        LogInteractionEnable: Boolean;
        DisplayAssemblyInformation: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        GiroNoCaptionLbl: Label 'SWIFT Code';
        BankNameCaptionLbl: Label 'Bank';
        BankAccNoCaptionLbl: Label 'IBAN';
        DueDateCaptionLbl: Label 'Due Date';
        InvoiceNoCaptionLbl: Label 'Invoice No.';
        PostingDateCaptionLbl: Label 'Posting Date';
        HdrDimsCaptionLbl: Label 'Header Dimensions';
        PmtinvfromdebtpaidtoFactCompCaptionLbl: Label 'The payment of this invoice, in order to be released from the debt, has to be paid to the Factoring Company.';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Discount %';
        AmtCaptionLbl: Label 'Amount';
        VATClausesCap: Label 'VAT Clause';
        PostedShpDateCaptionLbl: Label 'Posted Shipment Date';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        PmtDiscGivenAmtCaptionLbl: Label 'Payment Disc Given Amount';
        PmtDiscVATCaptionLbl: Label 'Payment Discount on VAT';
        ShpCaptionLbl: Label 'Shipment';
        LineDimsCaptionLbl: Label 'Line Dimensions';
        VATAmtLineVATCaptionLbl: Label 'VAT %';
        VATECBaseCaptionLbl: Label 'VAT+EC Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmtSpecCaptionLbl: Label 'VAT Amount Specification';
        VATIdentCaptionLbl: Label 'VAT Identifier';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmtCaption1Lbl: Label 'Line Amount';
        InvPmtDiscCaptionLbl: Label 'Invoice and Payment Discounts';
        ECAmtCaptionLbl: Label 'EC Amount';
        ECCaptionLbl: Label 'EC %';
        TotalCaptionLbl: Label 'Total';
        VALVATBaseLCYCaption1Lbl: Label 'VAT Base';
        VATAmtCaptionLbl: Label 'VAT Amount';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        PmtTermsDescCaptionLbl: Label 'Payment Terms';
        ShpMethodDescCaptionLbl: Label 'Shipment Method';
        PmtMethodDescCaptionLbl: Label 'Payment Method';
        DocDateCaptionLbl: Label 'Document Date';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'Email';
        CACCaptionLbl: Text;
        CACTxt: Label 'Régimen especial del criterio de caja';
        DisplayAdditionalFeeNote: Boolean;
        LineNoWithTotal: Integer;
        "--- TM glob. Vars. ---": Integer;
        LicPermission: Record "License Permission";
        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
        /*
                TMEngine: Codeunit "5060604";
                TempTMLine: Record "5060613" temporary;
        */
        //Q15945 +
        ReferenceTextLbl: Label 'Your Reference';
        Usuario: Text[30];
        "//>> MOEHS GLOBALES": Integer;
        TotalGrossWeight: Decimal;
        CodArancel: Code[20];
        TItem: Record Item;
        PedVenta: Code[20];
        SalesShipHeader: Record "Sales Shipment Header";
        SalesLine: Record "Sales Invoice Line";
        MetodoTransp: Record "Transport Method";
        TCarga: Record "Entry/Exit Point";
        DescripCarga: Text[63];
        NumCAS: Text[50];
        ChemicalName: Text[500];
        TNdc: Record "National Drug Code";
        NumNDC: Text[35];
        BancoDir: Text[50];
        CP: Text[55];
        Provin: Text[30];
        Pais: Text[50];
        TPais: Record "Country/Region";
        TPacking: Record "Cab. Pre-Packing List";
        NumPallets: Text[30];
        NumPackages: Text[30];
        PesoBruto: Text[30];
        Arancel: Text[50];
        TPais2: Record "Country/Region";
        TIncoterm: Record "Población Incoterm";
        TaxExemptionTxt: Text[50];
        TxtMencion: Text[255];
        Tpais3: Record "Country/Region";
        ModoTransporteLbl: Label 'Shipment by';
        CondEnvioLbl: Label 'Delivery';
        PesoBrutoLbl: Label 'Gross weight';
        ArancelLbl: Label 'Custom tariff';
        PedidoLbl: Label 'Order';
        MencionCHUBBLbl: Label 'CHUBB Mention';
        BancoDirLb: Label 'Address';
        CPlb: Label 'P.C.- City';
        ProvinLb: Label 'County';
        PaisLb: Label 'Country';
        TaxExemption: Label 'TAX EXEMPTION ''INTRA-COMMUNITY SUPPLY''';
        TextCountryOrigin: Text;
        TextBenechim: Text;
        Txt1Mencion: Label 'The exporter of the products covered by this document customs authorization No.';
        Txt2Mencion: Label ', declares that, except where otherwise clearly indicated, these products are of European community preferential origin.';
        TextM001: Label 'User';
        TextM002: Label 'External Document No.';
        TextM003: Label 'Payment Method Code';
        TextM004: Label 'Payment Compliance';
        FaxNoCaptionLbl: Label 'Fax No.';
        WCountry: Code[10];
        NumLote: Text[250];
        NAblLbl: Label 'Delivery Note Number';
        NPalletLbl: Label 'Number of Pallets';
        NPackLbl: Label 'Number of Packages';
        GrossWLbl: Label 'Gross Weight';
        CodCustLbl: Label 'Customs Code';
        LotsLbl: Label 'Batch No.';
        ChemNameLbl: Label 'Chemical Name: ';
        TTracking: Record "Reservation Entry";
        txtNombreLargoFactura: Text[250];
        IVAPorc: Decimal;
        PesoBrutoDecimal: Decimal;
        CompanyCountry: Text[50];
        //Q15941 -
        ItemNameShown: Option Tradename,ChemicalName,MixedName;
        ItemCustomDescription: Text[500];
        //Q15941 +
        //Q15945 -
        VALVATBaseLCYTotal: Decimal;
        VALVATAmountLCYTotal: Decimal;
        //Q15945 +

        //+Q18449 LOG0023_01
        DocumentText: Text;
        DocumentTexts: Record "Document Texts";
    //-Q18449 LOG0023_01

    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(4) <> '';
    end;

    local procedure FindPostedShipmentDate(): Date
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        IF "Sales Invoice Line"."Shipment No." <> '' THEN
            IF SalesShipmentHeader.GET("Sales Invoice Line"."Shipment No.") THEN
                EXIT(SalesShipmentHeader."Posting Date");

        IF "Sales Invoice Header"."Order No." = '' THEN
            EXIT("Sales Invoice Header"."Posting Date");

        CASE "Sales Invoice Line".Type OF
            "Sales Invoice Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Invoice Line");
            "Sales Invoice Line".Type::"G/L Account", "Sales Invoice Line".Type::Resource,
          "Sales Invoice Line".Type::"Charge (Item)", "Sales Invoice Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Invoice Line");
            "Sales Invoice Line".Type::" ":
                EXIT(0D);
        END;

        SalesShipmentBuffer.RESET;
        SalesShipmentBuffer.SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
        SalesShipmentBuffer.SETRANGE("Line No.", "Sales Invoice Line"."Line No.");
        IF SalesShipmentBuffer.FIND('-') THEN BEGIN
            SalesShipmentBuffer2 := SalesShipmentBuffer;
            IF SalesShipmentBuffer.NEXT = 0 THEN BEGIN
                SalesShipmentBuffer.GET(
                  SalesShipmentBuffer2."Document No.", SalesShipmentBuffer2."Line No.", SalesShipmentBuffer2."Entry No.");
                SalesShipmentBuffer.DELETE;
                EXIT(SalesShipmentBuffer2."Posting Date");
            END;
            SalesShipmentBuffer.CALCSUMS(Quantity);
            IF SalesShipmentBuffer.Quantity <> "Sales Invoice Line".Quantity THEN BEGIN
                SalesShipmentBuffer.DELETEALL;
                EXIT("Sales Invoice Header"."Posting Date");
            END;
        END ELSE
            EXIT("Sales Invoice Header"."Posting Date");
    end;

    local procedure GenerateBufferFromValueEntry(SalesInvoiceLine2: Record "Sales Invoice Line")
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := SalesInvoiceLine2."Quantity (Base)";
        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", SalesInvoiceLine2."Document No.");
        ValueEntry.SETRANGE("Posting Date", "Sales Invoice Header"."Posting Date");
        ValueEntry.SETRANGE("Item Charge No.", '');
        ValueEntry.SETFILTER("Entry No.", '%1..', FirstValueEntryNo);
        IF ValueEntry.FIND('-') THEN
            REPEAT
                IF ItemLedgerEntry.GET(ValueEntry."Item Ledger Entry No.") THEN BEGIN
                    IF SalesInvoiceLine2."Qty. per Unit of Measure" <> 0 THEN
                        Quantity := ValueEntry."Invoiced Quantity" / SalesInvoiceLine2."Qty. per Unit of Measure"
                    ELSE
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesInvoiceLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity + ValueEntry."Invoiced Quantity";
                END;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            UNTIL (ValueEntry.NEXT = 0) OR (TotalQuantity = 0);
    end;

    local procedure GenerateBufferFromShipment(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine2: Record "Sales Invoice line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesInvoiceHeader.SETCURRENTKEY("Order No.");
        SalesInvoiceHeader.SETFILTER("No.", '..%1', "Sales Invoice Header"."No.");
        SalesInvoiceHeader.SETRANGE("Order No.", "Sales Invoice Header"."Order No.");
        IF SalesInvoiceHeader.FIND('-') THEN
            REPEAT
                SalesInvoiceLine2.SETRANGE("Document No.", SalesInvoiceHeader."No.");
                SalesInvoiceLine2.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
                SalesInvoiceLine2.SETRANGE(Type, SalesInvoiceLine.Type);
                SalesInvoiceLine2.SETRANGE("No.", SalesInvoiceLine."No.");
                SalesInvoiceLine2.SETRANGE("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
                IF SalesInvoiceLine2.FIND('-') THEN
                    REPEAT
                        TotalQuantity := TotalQuantity + SalesInvoiceLine2.Quantity;
                    UNTIL SalesInvoiceLine2.NEXT = 0;
            UNTIL SalesInvoiceHeader.NEXT = 0;

        SalesShipmentLine.SETCURRENTKEY("Order No.", "Order Line No.");
        SalesShipmentLine.SETRANGE("Order No.", "Sales Invoice Header"."Order No.");
        SalesShipmentLine.SETRANGE("Order Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SETRANGE(Type, SalesInvoiceLine.Type);
        SalesShipmentLine.SETRANGE("No.", SalesInvoiceLine."No.");
        SalesShipmentLine.SETRANGE("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
        SalesShipmentLine.SETFILTER(Quantity, '<>%1', 0);

        IF SalesShipmentLine.FIND('-') THEN
            REPEAT
                IF "Sales Invoice Header"."Get Shipment Used" THEN
                    CorrectShipment(SalesShipmentLine);
                IF ABS(SalesShipmentLine.Quantity) <= ABS(TotalQuantity - SalesInvoiceLine.Quantity) THEN
                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity
                ELSE BEGIN
                    IF ABS(SalesShipmentLine.Quantity) > ABS(TotalQuantity) THEN
                        SalesShipmentLine.Quantity := TotalQuantity;
                    Quantity :=
                      SalesShipmentLine.Quantity - (TotalQuantity - SalesInvoiceLine.Quantity);

                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity;
                    SalesInvoiceLine.Quantity := SalesInvoiceLine.Quantity - Quantity;

                    IF SalesShipmentHeader.GET(SalesShipmentLine."Document No.") THEN
                        AddBufferEntry(
                          SalesInvoiceLine,
                          Quantity,
                          SalesShipmentHeader."Posting Date");
                END;
            UNTIL (SalesShipmentLine.NEXT = 0) OR (TotalQuantity = 0);
    end;

    local procedure CorrectShipment(var SalesShipmentLine: Record "Sales Shipment Line")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.SETCURRENTKEY("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SETRANGE("Shipment No.", SalesShipmentLine."Document No.");
        SalesInvoiceLine.SETRANGE("Shipment Line No.", SalesShipmentLine."Line No.");
        IF SalesInvoiceLine.FIND('-') THEN
            REPEAT
                SalesShipmentLine.Quantity := SalesShipmentLine.Quantity - SalesInvoiceLine.Quantity;
            UNTIL SalesInvoiceLine.NEXT = 0;
    end;

    local procedure AddBufferEntry(SalesInvoiceLine: Record "Sales Invoice Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        SalesShipmentBuffer.SETRANGE("Document No.", SalesInvoiceLine."Document No.");
        SalesShipmentBuffer.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentBuffer.SETRANGE("Posting Date", PostingDate);
        IF SalesShipmentBuffer.FIND('-') THEN BEGIN
            SalesShipmentBuffer.Quantity := SalesShipmentBuffer.Quantity + QtyOnShipment;
            SalesShipmentBuffer.MODIFY;
            EXIT;
        END;

        WITH SalesShipmentBuffer DO BEGIN
            "Document No." := SalesInvoiceLine."Document No.";
            "Line No." := SalesInvoiceLine."Line No.";
            "Entry No." := NextEntryNo;
            Type := SalesInvoiceLine.Type;
            "No." := SalesInvoiceLine."No.";
            Quantity := QtyOnShipment;
            "Posting Date" := PostingDate;
            INSERT;
            NextEntryNo := NextEntryNo + 1
        END;
    end;

    local procedure DocumentCaption(): Text[250]
    begin
        IF "Sales Invoice Header"."Prepayment Invoice" THEN
            EXIT(Text010);
        EXIT(Text004);
    end;

    local procedure GetCarteraInvoice(): Boolean
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
    begin
        WITH CustLedgEntry DO BEGIN
            SETCURRENTKEY("Document No.", "Document Type", "Customer No.");
            SETRANGE("Document Type", "Document Type"::Invoice);
            SETRANGE("Document No.", "Sales Invoice Header"."No.");
            SETRANGE("Customer No.", "Sales Invoice Header"."Bill-to Customer No.");
            SETRANGE("Posting Date", "Sales Invoice Header"."Posting Date");
            IF FINDFIRST THEN
                IF "Document Situation" = "Document Situation"::" " THEN
                    EXIT(FALSE)
                ELSE
                    EXIT(TRUE)
            ELSE
                EXIT(FALSE);
        END;
    end;

    local procedure ShowCashAccountingCriteria(SalesInvoiceHeader: Record "Sales Invoice Header"): Text
    var
        VATEntry: Record "VAT Entry";
    begin
        GLSetup.GET;
        IF NOT GLSetup."Unrealized VAT" THEN
            EXIT;
        CACCaptionLbl := '';
        VATEntry.SETRANGE("Document No.", SalesInvoiceHeader."No.");
        VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::Invoice);
        IF VATEntry.FINDSET THEN
            REPEAT
                IF VATEntry."VAT Cash Regime" THEN
                    CACCaptionLbl := CACTxt;
            UNTIL (VATEntry.NEXT = 0) OR (CACCaptionLbl <> '');
        EXIT(CACCaptionLbl);
    end;

    local procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    local procedure FormatDocumentFields(SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        WITH SalesInvoiceHeader DO BEGIN
            FormatDocument.SetTotalLabels("Currency Code", TotalText, TotalInclVATText, TotalExclVATText);
            FormatDocument.SetSalesPerson(SalesPurchPerson, "Salesperson Code", SalesPersonText);
            FormatDocument.SetPaymentTerms(PaymentTerms, "Payment Terms Code", 'ENU');
            FormatDocument.SetShipmentMethod(ShipmentMethod, "Shipment Method Code", 'ENU');
            IF "Payment Method Code" = '' THEN
                PaymentMethod.INIT
            ELSE
                PaymentMethod.GET("Payment Method Code");

            PaymentMethod.TranslateDescription('ENU');

            OrderNoText := FormatDocument.SetText("Order No." <> '', FIELDCAPTION("Order No."));
            //>> ASB091214
            //ReferenceText := FormatDocument.SetText("Your Reference" <> '',FIELDCAPTION("Your Reference"));
            IF "Sell-to Contact" = '' THEN
                ReferenceText := ''
            ELSE
                ReferenceText := ReferenceTextLbl;
            //<< ASB061214

            //>> ASB110315
            DescripCarga := '';
            IF "Shipment Method Code" <> '' THEN
                DescripCarga := FORMAT("Shipment Method Code");

            //>> ASB230516 IF "Sales Invoice Header"."Exit Point" <> '' THEN
            //>> ASB230516 BEGIN
            //>> ASB230516  TCarga.GET("Sales Invoice Header"."Exit Point");
            //>> ASB230516  DescripCarga:=DescripCarga + ' - ' +  TCarga.Description
            //>> ASB230516 END;
            IF "Población Incoterm" <> '' THEN BEGIN
                TIncoterm.GET("Población Incoterm");
                DescripCarga := DescripCarga + ' - ' + TIncoterm.Description;
            END;
            //<< ASB230516

            //<< ASB110315

            VATNoText := FormatDocument.SetText("VAT Registration No." <> '', FIELDCAPTION("VAT Registration No."));
        END;
    end;

    local procedure FormatAddressFields(SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        FormatAddr.GetCompanyAddr(SalesInvoiceHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesInvBillTo(CustAddr, SalesInvoiceHeader);
        ShowShippingAddr := FormatAddr.SalesInvShipTo(ShipToAddr, CustAddr, SalesInvoiceHeader);
    end;

    local procedure CollectAsmInformation()
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        TempPostedAsmLine.DELETEALL;
        IF "Sales Invoice Line".Type <> "Sales Invoice Line".Type::Item THEN
            EXIT;
        WITH ValueEntry DO BEGIN
            SETCURRENTKEY("Document No.");
            SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
            SETRANGE("Document Type", "Document Type"::"Sales Invoice");
            SETRANGE("Document Line No.", "Sales Invoice Line"."Line No.");
            SETRANGE(Adjustment, FALSE);
            IF NOT FINDSET THEN
                EXIT;
        END;
        REPEAT
            IF ItemLedgerEntry.GET(ValueEntry."Item Ledger Entry No.") THEN
                IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
                    SalesShipmentLine.GET(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                    IF SalesShipmentLine.AsmToShipmentExists(PostedAsmHeader) THEN BEGIN
                        PostedAsmLine.SETRANGE("Document No.", PostedAsmHeader."No.");
                        IF PostedAsmLine.FINDSET THEN
                            REPEAT
                                TreatAsmLineBuffer(PostedAsmLine);
                            UNTIL PostedAsmLine.NEXT = 0;
                    END;
                END;
        UNTIL ValueEntry.NEXT = 0;
    end;

    local procedure TreatAsmLineBuffer(PostedAsmLine: Record "Posted Assembly Line")
    begin
        CLEAR(TempPostedAsmLine);
        TempPostedAsmLine.SETRANGE(Type, PostedAsmLine.Type);
        TempPostedAsmLine.SETRANGE("No.", PostedAsmLine."No.");
        TempPostedAsmLine.SETRANGE("Variant Code", PostedAsmLine."Variant Code");
        TempPostedAsmLine.SETRANGE(Description, PostedAsmLine.Description);
        TempPostedAsmLine.SETRANGE("Unit of Measure Code", PostedAsmLine."Unit of Measure Code");
        IF TempPostedAsmLine.FINDFIRST THEN BEGIN
            TempPostedAsmLine.Quantity += PostedAsmLine.Quantity;
            TempPostedAsmLine.MODIFY;
        END ELSE BEGIN
            CLEAR(TempPostedAsmLine);
            TempPostedAsmLine := PostedAsmLine;
            TempPostedAsmLine.INSERT;
        END;
    end;

    local procedure GetUOMText(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        IF NOT UnitOfMeasure.GET(UOMCode) THEN
            EXIT(UOMCode);
        EXIT(UnitOfMeasure.Description);
    end;

    local procedure BlanksForIndent(): Text[10]
    begin
        EXIT(PADSTR('', 2, ' '));
    end;

    local procedure GetLineFeeNoteOnReportHist(SalesInvoiceHeaderNo: Code[20])
    var
        LineFeeNoteOnReportHist: Record "Line Fee Note on Report Hist.";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
    begin
        TempLineFeeNoteOnReportHist.DELETEALL;
        CustLedgerEntry.SETRANGE("Document Type", CustLedgerEntry."Document Type"::Invoice);
        CustLedgerEntry.SETRANGE("Document No.", SalesInvoiceHeaderNo);
        IF NOT CustLedgerEntry.FINDFIRST THEN
            EXIT;

        IF NOT Customer.GET(CustLedgerEntry."Customer No.") THEN
            EXIT;

        LineFeeNoteOnReportHist.SETRANGE("Cust. Ledger Entry No", CustLedgerEntry."Entry No.");
        LineFeeNoteOnReportHist.SETRANGE("Language Code", Customer."Language Code");
        IF LineFeeNoteOnReportHist.FINDSET THEN BEGIN
            REPEAT
                TempLineFeeNoteOnReportHist.INIT;
                TempLineFeeNoteOnReportHist.COPY(LineFeeNoteOnReportHist);
                TempLineFeeNoteOnReportHist.INSERT;
            UNTIL LineFeeNoteOnReportHist.NEXT = 0;
        END ELSE BEGIN
            //Q15945 -
            //LineFeeNoteOnReportHist.SETRANGE("Language Code", Language.GetUserLanguage);
            LineFeeNoteOnReportHist.SETRANGE("Language Code", Languagev.GetUserLanguageCode);
            //Q15945 +
            IF LineFeeNoteOnReportHist.FINDSET THEN
                REPEAT
                    TempLineFeeNoteOnReportHist.INIT;
                    TempLineFeeNoteOnReportHist.COPY(LineFeeNoteOnReportHist);
                    TempLineFeeNoteOnReportHist.INSERT;
                UNTIL LineFeeNoteOnReportHist.NEXT = 0;
        END;
    end;

    local procedure "--- Text Module ---"()
    begin
    end;

    local procedure TestLicPermissionTM(): Boolean
    begin
        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
        /*
                // >> #TMW17.00:A001
                IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
                   (LicPermission."Object Number" <> CODEUNIT::"Text Module Engine")  // #TMW17.10.01:T100
                THEN BEGIN
                    LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Engine");  // #TMW17.10.01:T100
                END;

                IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
                    EXIT(TRUE);
                END ELSE BEGIN
                    EXIT(FALSE);
                END;
                // << #TMW17.00:A001
        */
        //Q15945 +
    end;
}