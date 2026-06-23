report 50003 "MOH_Sales - Customs Pre-Inv"
{
    // <changelog>
    //   <add id="ES0001" dev="VGARCA" date="2004-08-27" area="EQUIVCHRG"  request="ES-START-40"
    //     releaseversion="ES4.00">Equivalence Charge</add>
    //   <add id="ES0002" dev="VGARCA" date="2004-08-27" area="PAYDISC"  request="ES-START-40"
    //     releaseversion="ES4.00">Payment Discount</add>
    //   <add id="ES0003" dev="VGARCA" date="2004-08-27" area="VATECCALC"  request="ES-START-40"
    //     releaseversion="ES4.00">VAT+EC % calculation</add>
    //   <add id="ES0004" dev="VGARCA" date="2004-08-27" area="PAYTERMS"  request="ES-START-40"
    //     releaseversion="ES4.00">Payment Terms &amp; Payment Methods</add>
    //   <add id="ES0005" dev="VGARCA" date="2004-08-27" area="CARTERA"  request="ES-START-40"
    //     releaseversion="ES4.00">Cartera Add-On (Spanish)</add>
    //   <change id="ES0006" dev="VGARCA" date="2005-10-21" area="PAYTERMS" feature="ES-START-4.00.02"
    //     baseversion="ES4.00.A" releaseversion="ES4.00.02">Payment Terms &amp; Payment Methods</change>
    //   <change id="ES0007" dev="AUGMENTUM" date="2008-06-13" area="PAYTERMS" feature="PSCORS1140"
    //     baseversion="ES4.00.02" releaseversion="ES6.00">Report transformation</change>
    // </changelog>
    // 
    // #TMW17.00:A001 29.05.2012 DEBIE.NKA
    //   #Inserted Text Module
    // #TMW17.00:T001 15.08.12 DEMSR.SSZ
    //   #New fields to format the text: Italic, Bold, Underline, Color
    // 
    // //>> ASB191114
    // MOEHS, Añadidos cambios para ADUANAS y todo lo relacionado en el Layout
    // 
    // //>> ASB091214
    // MOEHS, Sacar la descripcion del campo de Metodo transporte
    //        Cambiar Your Reference por Venta a-Atencion', variables  ReferenceText y YourReference_SalesInvHdr, y ponerlo debajo de Condiciones de envío
    // 
    // //>> ASB110315
    // MOEHS, Mejoras Generales II-> Nuevo dato a sacar en la cabecera de Puerto/aeropuerto carga
    //                               Nueva linea para llevar el Nº CAS del producto
    // 
    // //>> ASB120315
    // MOEHS, Mejoras generales II Punto 9 -> Cambiar el campo "Sales Invoice Line"."Importe Flete (Divisa)" por el de la cabecera
    // 
    // //>> ASB120315
    // MOEHS, Mejoras Generales II -> Punto 3, añadir codigos NDC del producto a las lineas
    // 
    // //>> ASB130315
    // MOEHS, Arreglo en diseños estandar para no mostrar lineas si no tiene Textos en el modulo de Textos para el report
    // 
    // //>> ASB110216
    // MOEHS, Añadir detalle con Lotes
    // 
    // //>> ASB070416
    // MOEHS, ajustes despues de testeo de cambios relacionados con el doc :v2.0_Moehs_Peticiones 17marzo2016
    // - Modificaciones en datos de banco:
    //   * Dar mas amplitud al nombre del banco
    //   * Sacar dirección del banco
    //   * Cambiar calculo para el peso bruto (TotalGrossWeight)
    // 
    // //>> ASB240516
    // MOEHS, documento 'v1 0_Moehs_Peticiones 12Mayo2016.docx'
    //       Quitar todo lo relacionado con el Recargo de equivalencia
    //       En DescripCarga cambiar TCarga.Description por "Población Incoterm"
    //       Poner en negrita el codigo y descripcion de las lineas
    //       Añadir Registro mercantil abajo del todo
    //       Añadir varias lineas mas al cuerpo de la factura: Nº Pallets, Nº Packages, Peso Bruto, y Cód. arancelario
    //       LLevar el Valor del FOB a Euros en caso de que la factura esté hecha en divisa distinta
    //       La factura aduanera siempre debe ir en español
    // //>> MOEHS230617
    // Mención Info en Factura
    // 
    // //>> MOEHS UPGRADE 
    //   * Pasar parametro por cambio en funcion
    //   * Sustituir el código relacionado con el modulo de textos de la version anterior por el de la nueva version
    // 123 VCC 22.08.19: Logo calculado de info empresa. Fijo derecha. //PARCHEADO RELENTIZA IMPRESIÓN
    // 128 VCC 19.09.19: Nombre largo si está informado.
    // 169 VCC 25.05.20: Impresión dirección de envío.
    // 283 VCC 02.06.21: Igualar pes brut a la factura i al packing list quan el pes es xxx,5. Al packing list arrodoneix al alça i la factura i factura duanera a la baixa. Que els 3 documents funcionin de la mateixa manera.
    //                    Utilizar Rpund del report Builder, que redondea x,5 a la baja, mientras que el de Navision lo redondea al alta.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/LOG0023/SalesCustomsPre-InvoiceMOEHS.rdl';

    Caption = 'Sales - Customs Pre-Invoice';
    Permissions = TableData 7190 = rimd;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Invoice';
            column(No_SalesInvoiceHeader; "Posting No.")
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
                IncludeCaption = false;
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
            column(ModoTransporteCaption; ModoTransporteLbl)
            {
            }
            column(CondEnvioCaption; CondEnvioLbl)
            {
            }
            column(MencionValue; ShipmentMethod."CHUBB Mention")
            {
            }
            column(MencionCaption; MencionCHUBBLbl)
            {
            }
            column(CountryVal; "Sales Invoice Header"."Bill-to Country/Region Code")
            {
            }
            column(CompanyInfoPicture; CompanyInfo.Picture)
            {
                IncludeCaption = true;
            }
            column(DocumentText; DocumentText) { }  //Q18249 LOG0023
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
                    column(No_SalesInvoiceHeader1; "Sales Invoice Header"."Posting No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourReference_SalesInvHdr; "Sales Invoice Header"."Sell-to Contact")
                    {
                    }
                    column(OrderNoText; OrderNoText)
                    {
                    }
                    column(OrderNo_SalesInvHeader; OrderNoText)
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
                    column(PageCaption; STRSUBSTNO(Text005, ''))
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
                    column(FactorDivisaValor; "Sales Invoice Header"."Currency Factor")
                    {
                    }
                    column(XXMencionLbl; TextoCountry)
                    {
                    }
                    column(TextFooter; TextFooter)
                    {

                    }
                    column(TextBenechim; TextBenechim)
                    {

                    }
                    column(ShipToAddr1Cab; ShipToAddr[1])
                    {
                    }
                    column(ShipToAddr2Cab; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr3Cab; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr4Cab; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr5Cab; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr6Cab; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr7Cab; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8Cab; ShipToAddr[8])
                    {
                    }
                    column(ShiptoAddressCaptionCab; ShiptoAddressCaptionLbl)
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
                                                    //>> MOEHS UPGRADE
                                                    // // >> #TMW17.00:A001
                                                    // IF TestLicPermissionTM THEN BEGIN
                                                    //   //>> ASB101114
                                                    //   {
                                                    //   TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Invoice Header",
                                                    //                                      "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                    //   }
                                                    //   TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Header",
                                                    //                                      "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                    //   //<< ASB101114
                                                    //   SETRANGE(Number, 1, TempTMLine.COUNT);
                                                    // END ELSE BEGIN
                                                    //   CurrReport.BREAK;
                                                    // END;
                                                    // // << #TMW17.00:A001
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
                                                    //<< MOEHS UPGRADE

                                                end;
                        */
                        //Q15945 +
                    }
                    dataitem("Sales Inv. Line Comments"; "Sales Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.") where(Type = filter(''));
                        column(Comment_SalesInvLine; Description)
                        {
                        }
                    }
                    dataitem("Sales Invoice Line"; "Sales Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.") where(Type = filter(<> ''));
                        column(GetCarteraInvoice; GetCarteraInvoice)
                        {
                        }
                        column(LineAmt_SalesInvoiceLine; "Line Amount")
                        {
                            AutoFormatType = 1;
                        }
                        column(Description_SalesInvLine; ItemCustomDescription)
                        {
                        }
                        column(No_SalesInvoiceLine; "No.")
                        {
                        }
                        column(Quantity_SalesInvoiceLine; Quantity)
                        {
                        }
                        column(UOM_SalesInvoiceLine; "Unit of Measure Code")
                        {
                        }
                        column(UnitPrice_SalesInvLine; "Unit Price")
                        {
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
                        column(Type_SalesInvoiceLine; FORMAT("Sales Invoice Line".Type))
                        {
                        }
                        column(InvDiscountAmount; -"Inv. Discount Amount")
                        {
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
                            AutoFormatType = 1;
                        }
                        column(AmountIncludingVATAmount; "Amount Including VAT" - Amount)
                        {
                            AutoFormatType = 1;
                        }
                        column(Amount_SalesInvoiceLineIncludingVAT; "Amount Including VAT")
                        {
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
                        column(TotalAmountInclVATEUR; TotalAmountInclVATEUR)
                        {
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
                        column(ImporteFleteValor; FleteVar)
                        {
                        }
                        column(ImporteFleteValorEUR; "Sales Invoice Header"."Importe Flete")
                        {
                        }
                        column(ImporteSeguroValor; "Sales Invoice Line"."Importe Seguro (Divisa)")
                        {
                        }
                        column(ImporteSeguroValorEUR; ImporteSeguroValorEUR)
                        {
                        }

                        column(GastosAduanaValor; "Sales Invoice Header"."Gastos Aduana Destino (Divisa)")
                        {
                        }

                        column(GastosAduanaValorEUR; GastosAduanaValorEUR)
                        {
                        }
                        column(ValorFOBCaption; ValorFOBLb)
                        {
                        }
                        column(ValorFOBdivisaCaption; ValorFOBdivisaLb)
                        {
                        }
                        column(FleteCaption; FleteLb)
                        {
                        }
                        column(SeguroCaption; SeguroLb)
                        {
                        }
                        column(GstosAduanaCaption; GastosAduanaLb)
                        {
                        }
                        column(TOTALaduanaCaption; TOTALLb2)
                        {
                        }
                        column(ContraEurCaption; ContraEurText)
                        {
                        }
                        column(ValorFOBTextCaption; ValorFOBText)
                        {
                        }
                        column(CambioEtiqCaption; CambioEtiq)
                        {
                        }
                        column(Separador; SeparadorLbl)
                        {
                        }
                        dataitem(LotesNoCASNoNDC; Integer)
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

                            trigger OnPreDataItem()
                            begin
                                "Sales Invoice Line".CalcFields("Packing List No. Invoice");
                                //>> ASB240516
                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Nº pedido");
                                        TPacking.CALCFIELDS("Total Cdad. Pallets");
                                        //>> XGG MOEHS 120716
                                        NumPallets := NPalletLbl + ': ' + FORMAT(TPacking."Total Cdad. Pallets");
                                        //<< XGG MOEHS 120716
                                        // NumPallets := 'N´Š¢ Pallets: ' + FORMAT(TPacking."Total Cdad. Pallets");
                                    END
                                    ELSE
                                        NumPallets := 'FALSO';
                                END
                                ELSE
                                    NumPallets := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Nº pedido");
                                        TPacking.CALCFIELDS("Total Cdad. Packages");
                                        //>> XGG MOEHS 120716
                                        NumPackages := NPackLbl + ': ' + FORMAT(TPacking."Total Cdad. Packages");
                                        //<< XGG MOEHS 120716
                                        //NumPackages := 'N´Š¢ Packages: ' + FORMAT(TPacking."Total Cdad. Packages");
                                    END
                                    ELSE
                                        NumPackages := 'FALSO';
                                END
                                ELSE
                                    NumPackages := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    IF "Sales Invoice Line"."Packing List No. Invoice" <> '' THEN BEGIN
                                        TPacking.GET(0, "Sales Invoice Line"."Packing List No. Invoice", "Sales Invoice Header"."Nº pedido");
                                        TPacking.CALCFIELDS("Total Peso Bruto (Kg)");
                                        TotalGrossWeight := TotalGrossWeight + TPacking."Total Peso Bruto (Kg)";

                                        //>> XGG MOEHS 120716
                                        //-283
                                        //TotalGrossWeight := ROUND(TotalGrossWeight,1);
                                        PesoBrutoDecimal := round(TotalGrossWeight, 0.01, '=');

                                        //+283
                                        // PesoBruto:= GrossWLbl + ': ' + FORMAT(TPacking."Total Peso Bruto (Kg)",0,'<Precision,2:2><Standard Format,0>');
                                        PesoBruto := GrossWLbl + ': ' + FORMAT(TotalGrossWeight, 0, '<Precision,2:2><Standard Format,0>');
                                        //<< XGG MOEHS 120716

                                        //PesoBruto:= 'Peso bruto: ' + FORMAT(TPacking."Total Peso Bruto (Kg)",0,'<Precision,2:2><Standard Format,0>');
                                    END
                                    ELSE
                                        PesoBruto := 'FALSO';
                                END
                                ELSE
                                    PesoBruto := 'FALSO';

                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    TItem.GET("Sales Invoice Line"."No.");
                                    IF TItem."Tariff No." <> '' THEN
                                        //>> XGG MOEHS 120716
                                        Arancel := CodCustLbl + ': ' + FORMAT(TItem."Tariff No.")
                                    //<< XGG MOEHS 120716
                                    // Arancel:='C´Š¢d. Arancelario: ' + FORMAT(TItem."Tariff No.")
                                    ELSE
                                        Arancel := 'FALSO';
                                END
                                ELSE
                                    Arancel := 'FALSO';
                                //<< ASB240516

                                //>> ASB110216
                                IF NumLote <> '' THEN
                                    NumLote := COPYSTR(NumLote, 1, (STRLEN(NumLote) - 2))
                                ELSE
                                    NumLote := '';
                                //<< ASB110216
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
                                IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item THEN BEGIN
                                    TItem.RESET;
                                    TItem.GET("Sales Invoice Line"."No.");
                                    IF TItem.NDC <> '' then
                                        NumNDC := 'NCD: ' + FORMAT(TItem.NDC)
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
                                                            //>> MOEHS UPGRADE
                                                            // // >> #TMW17.00:A001
                                                            // IF TestLicPermissionTM THEN BEGIN
                                                            //   //>> ASB101114
                                                            //   {
                                                            //   TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Invoice Line",
                                                            //                                      "Sales Invoice Line", CurrReport.OBJECTID(FALSE));
                                                            //   }
                                                            //   TMFunctions.GetTMReportLinesHeader(TempTMLine, DATABASE::"Sales Line",
                                                            //                                      "Sales Invoice Line", CurrReport.OBJECTID(FALSE));
                                                            //   //<< ASB101114
                                                            //   SETRANGE(Number, 1, TempTMLine.COUNT);
                                                            // END ELSE BEGIN
                                                            //   CurrReport.BREAK;
                                                            // END;
                                                            // // << #TMW17.00:A001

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
                                                            //<< MOEHS UPGRADE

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
                            begin
                                IF Number = 1 THEN
                                    TempPostedAsmLine.FINDSET
                                ELSE
                                    TempPostedAsmLine.NEXT;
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
                            Item: Record Item;
                            ItemTranslation: Record "Item Translation";
                        begin
                            PostedShipmentDate := 0D;
                            IF Quantity <> 0 THEN
                                PostedShipmentDate := FindPostedShipmentDate;

                            // IF (Type = Type::"G/L Account") AND (NOT ShowInternalInfo) THEN
                            //  "No." := '';

                            //>> ASB240516
                            IF "Sales Invoice Header"."Currency Code" <> '' THEN BEGIN
                                ImporteSeguroValorEUR :=
                                 ROUND(
                                  CurrExchRate.ExchangeAmtFCYToLCY(
                                  "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                  "Importe Seguro (Divisa)", "Sales Invoice Header"."Currency Factor"),
                                  Currency2."Amount Rounding Precision");
                            END;
                            //<< ASB240516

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
                                VATAmountLine.InsertLine;

                                TotalSubTotal += "Line Amount";
                                TotalInvoiceDiscountAmount -= "Inv. Discount Amount";
                                TotalAmount += Amount;
                                TotalAmountVAT += "Amount Including VAT" - Amount;
                                TotalAmountInclVAT += "Amount Including VAT";

                                //>> ASB240516
                                IF "Sales Invoice Header"."Currency Code" <> '' THEN
                                    TotalAmountInclVATEUR :=
                                     ROUND(
                                      CurrExchRate.ExchangeAmtFCYToLCY(
                                      "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                      TotalAmountInclVAT, "Sales Invoice Header"."Currency Factor"),
                                      Currency2."Amount Rounding Precision");
                                //<< ASB240516

                                //es0007.begin
                                //Q15945 -
                                //TotalGivenAmount -= "Pmt. Disc. Given Amount";
                                //TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Pmt. Disc. Given Amount" - "Amount Including VAT");
                                TotalGivenAmount -= "Pmt. Discount Amount";
                                TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Pmt. Discount Amount" - "Amount Including VAT");
                                //Q15945 +
                                //es0007.end
                            END;

                            Clear(ItemCustomDescription);
                            if "Sales Invoice Line".Type <> "Sales Invoice Line".Type::Item then
                                ItemCustomDescription := "Sales Invoice Line".Description
                            else begin
                                Item.GET("Sales Invoice Line"."No.");
                                ItemTranslation.SetRange("Item No.", "Sales Invoice Line"."No.");
                                ItemTranslation.SetRange("Language Code", 'ENU');
                                if item.Tradename <> '' then begin
                                    if ItemTranslation.findfirst() then
                                        ItemCustomDescription := ItemTranslation.Description
                                    else
                                        ItemCustomDescription := Item.Tradename;
                                end;
                                if ItemCustomDescription = '' then begin
                                    if ItemTranslation.findfirst() then
                                        ItemCustomDescription := ItemTranslation.Description
                                    else
                                        ItemCustomDescription := "Sales Invoice Line".Description;
                                end;
                            end;

                            //FLETE VACÍO
                            if "Sales Invoice Header"."Importe Flete (Divisa)" = 0 then
                                FleteVar := "Sales Invoice Header"."Importe Flete"
                            else
                                FleteVar := "Sales Invoice Header"."Importe Flete (Divisa)";


                            //>> ASB110216
                            //para el numero de lote
                            // Used when calling Item Tracking from invoiced documents:
                            //NumLote := '';
                            //NumLote:='Lotes: ';
                            //>> XGG MOEHS 120716
                            NumLote := LotsLbl + ': ';
                            //<< XGG MOEHS 120716
                            TTracking.RESET;
                            TTracking.SETRANGE("Source Type", 37);
                            TTracking.SETRANGE("Source Subtype", 2);
                            TTracking.SETRANGE("Source ID", "Sales Invoice Header"."No.");
                            TTracking.SETRANGE("Source Ref. No.", "Sales Invoice Line"."Line No.");
                            IF TTracking.FIND('-') THEN BEGIN
                                REPEAT
                                    NumLote += TTracking."Lot No." + ', ';
                                UNTIL TTracking.NEXT = 0;
                            END
                            ELSE
                                NumLote := '';
                            //<< ASB110216
                        end;

                        trigger OnPostDataItem()
                        begin
                            //>XGG MOEHS
                            TotalGrossWeight := 0;
                            //<XGG MOEHS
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
                            SETRANGE("Line No.", 0, "Line No.");
                            //Q15945 -
                            //CurrReport.CREATETOTALS("Line Amount", Amount, "Amount Including VAT", "Inv. Discount Amount", "Pmt. Disc. Given Amount");
                            CurrReport.CREATETOTALS("Line Amount", Amount, "Amount Including VAT", "Inv. Discount Amount", "Pmt. Discount Amount");
                            //Q15945 +

                            //>> ASB191114
                            CurrReport.CREATETOTALS("Importe Seguro (Divisa)");
                        end;
                    }
                    dataitem(VATCounter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmountLineVATBase; VATAmountLine."VAT Base")
                        {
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
                            //es0007.begin
                            IF VATAmountLine."VAT Amount" = 0 THEN
                                VATAmountLine."VAT %" := 0;
                            IF VATAmountLine."EC Amount" = 0 THEN
                                VATAmountLine."EC %" := 0;
                            //es0007.end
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

                            VALVATBaseLCY := ROUND(VATAmountLine."VAT Base" / "Sales Invoice Header"."Currency Factor");
                            VALVATAmountLCY := ROUND(VATAmountLine."VAT Amount" / "Sales Invoice Header"."Currency Factor");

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
                    dataitem(Total; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        //Q15945 -
                        column(CustomDCYAmount; CustomDCYAmount)
                        {
                        }
                        column(CustomLCYAmount; CustomLCYAmount)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            //                            CustomDCYAmount := TotalAmountInclVAT - "Sales Invoice Header"."Importe Flete (Divisa)" - "Sales Invoice Header"."Importe Seguro (Divisa)" - "Sales Invoice Header"."Gastos Aduana Destino (Divisa)";
                            CustomLCYAmount := TotalAmountInclVATEUR - ImporteFleteValorEUR - ImporteSeguroValorEUR - GastosAduanaValorEUR;
                        end;
                        //Q15945 +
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
                                                    //>> MOEHS UPGRADE
                                                    // // >> #TMW17.00:A001
                                                    // IF TestLicPermissionTM THEN BEGIN
                                                    //   //>> ASB101114
                                                    //   {
                                                    //   TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Sales Invoice Header",
                                                    //                                      "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                    //   }
                                                    //   TMFunctions.GetTMReportLinesFooter(TempTMLine, DATABASE::"Sales Header",
                                                    //                                      "Sales Invoice Header", CurrReport.OBJECTID(FALSE));
                                                    //   //<< ASB101114
                                                    //   SETRANGE(Number, 1, TempTMLine.COUNT);
                                                    // END ELSE BEGIN
                                                    //   CurrReport.BREAK;
                                                    // END;
                                                    // // << #TMW17.00:A001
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
                                                    //<< MOEHS UPGRADE
                                                end;
                        */
                        //Q15945 +
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := Text003;
                        OutputNo += 1;
                    END;
                    CurrReport.PAGENO := 1;

                    TotalSubTotal := 0;
                    TotalInvoiceDiscountAmount := 0;
                    TotalAmount := 0;
                    TotalAmountVAT := 0;
                    TotalAmountInclVAT := 0;
                    // es0007.begin
                    TotalGivenAmount := 0;
                    TotalPaymentDiscountOnVAT := 0;
                    // es0007.end
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        SalesInvCountPrinted.RUN("Sales Invoice Header");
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
            begin
                "Language Code" := 'ENU';
                //CurrReport.LANGUAGE := Languagev.GetLanguageID('ENU');
                CurrReport.LANGUAGE := Languagev.GetLanguageIdOrDefault('ENU');

                if CountryRegion.Get(CompanyInfo."Country/Region Code") then
                    CompanyCountry := CountryRegion.Code;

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

                END;
                // MOEHS FIN  Empresa destino Banco cobro

                IF RespCenter.GET("Responsibility Center") THEN BEGIN
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                END ELSE BEGIN
                    FormatAddr.Company(CompanyAddr, CompanyInfo);
                END;

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                //>> MOEHS230617
                //IF CompanyInfo."C´Š¢d. origen preferente" <> '' THEN
                IF Tpais3.GET("Sales Invoice Header"."Ship-to Country/Region Code") THEN BEGIN
                    IF Tpais3."Invoice Mention" = TRUE THEN
                        TxtMencion := Txt1Mencion + CompanyInfo."Cód. origen preferente" + Txt2Mencion
                    ELSE
                        //  TxtMencion := Txt1Mencion + CompanyInfo."C´Š¢d. origen preferente" + Txt2Mencion + 'MENCION';
                        TxtMencion := '';
                END;

                //<< MOEHS230617

                //>> ASB101114
                /*
                IF "Order No." = '' THEN
                  OrderNoText := ''
                ELSE
                  OrderNoText := FIELDCAPTION("Order No.");
                */
                PedVenta := "Sales Invoice Header"."Nº pedido";
                OrderNoText := '';
                SalesLine.RESET;
                SalesLine.SETRANGE(SalesLine."Document Type", "Document Type");
                SalesLine.SETRANGE(SalesLine."Document No.", "No.");
                SalesLine.SETFILTER(SalesLine."Shipment No.", '<>%1', '');
                IF SalesLine.FINDFIRST THEN BEGIN
                    // IF SalesShipHeader.GET(SalesLine."Shipment No.") THEN BEGIN
                    //     PedVenta := SalesShipHeader."Order No.";
                    // END;

                    //>> ASB070416
                    //TotalGrossWeight := TotalGrossWeight + (SalesLine.Quantity * SalesLine."Gross Weight");
                    //>> ASB240516 IF SalesLine."Packing List No." <> '' THEN BEGIN
                    //>> ASB240516  TPacking.GET(1,SalesLine."Packing List No.");
                    //>> ASB240516  TPacking.CALCFIELDS("Total Peso Bruto (Kg)");
                    //>> ASB240516  TotalGrossWeight := TotalGrossWeight + TPacking."Total Peso Bruto (Kg)";
                    //>> ASB240516 END;
                    //<< ASB070416

                    CLEAR(TItem);
                    IF SalesLine.Type = SalesLine.Type::Item THEN
                        TItem.GET(SalesLine."No.");
                END;
                //<< ASB101114
                IF "Salesperson Code" = '' THEN BEGIN
                    SalesPurchPerson.INIT;
                    SalesPersonText := '';
                END ELSE BEGIN
                    SalesPurchPerson.GET("Salesperson Code");
                    SalesPersonText := Text000;
                END;
                //>> ASB091214
                /*
                IF "Your Reference" = '' THEN
                  ReferenceText := ''
                ELSE
                  ReferenceText := FIELDCAPTION("Your Reference");
                */
                IF "Sales Invoice Header"."Sell-to Contact" = '' THEN
                    ReferenceText := ''
                ELSE
                    ReferenceText := ReferenceTextLbl;
                //<< ASB061214

                //>> ASB110315
                DescripCarga := '';
                IF "Shipment Method Code" <> '' THEN
                    DescripCarga := FORMAT("Shipment Method Code");
                //>> ASB240516 IF "Sales Invoice Header"."Exit Point" <> '' THEN
                //>> ASB240516 BEGIN
                //>> ASB240516  TCarga.GET("Sales Invoice Header"."Exit Point");
                //>> ASB240516  DescripCarga:=DescripCarga + ' - ' +  TCarga.Description
                //>> ASB240516 END;
                IF "Población Incoterm" <> '' THEN BEGIN
                    TIncoterm.GET("Población Incoterm");
                    DescripCarga := DescripCarga + ' - ' + TIncoterm.Description;
                END;
                //<< ASB240516
                //<< ASB110315

                IF "VAT Registration No." = '' THEN
                    VATNoText := ''
                ELSE
                    VATNoText := FIELDCAPTION("VAT Registration No.");
                IF "Currency Code" = '' THEN BEGIN
                    GLSetup.TESTFIELD("LCY Code");
                    TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                    //>> ASB101214
                    TOTALLb2 := STRSUBSTNO(TOTALLb, GLSetup."LCY Code");
                    //<< ASB101214
                    TotalInclVATText := STRSUBSTNO(Text1100000, GLSetup."LCY Code");
                    TotalExclVATText := STRSUBSTNO(Text1100001, GLSetup."LCY Code");
                END ELSE BEGIN
                    TotalText := STRSUBSTNO(Text001, "Currency Code");
                    //>> ASB101214
                    TOTALLb2 := STRSUBSTNO(TOTALLb, "Currency Code");
                    //<< ASB101214
                    TotalInclVATText := STRSUBSTNO(Text1100000, "Currency Code");
                    TotalExclVATText := STRSUBSTNO(Text1100001, "Currency Code");
                END;
                //>> ASB101114 FormatAddr.SalesInvBillTo(CustAddr,"Sales Invoice Header");
                FormatAddr.SalesHeaderBillTo(CustAddr, "Sales Invoice Header");

                IF NOT Cust.GET("Bill-to Customer No.") THEN
                    CLEAR(Cust);
                //-128
                txtNombreLargoFactura := CustAddr[1];
                IF recCustomer.GET("Bill-to Customer No.") THEN BEGIN
                    IF recCustomer."Extended Name" <> '' THEN
                        txtNombreLargoFactura := recCustomer."Extended Name";
                END;
                //+128
                IF "Payment Terms Code" = '' THEN
                    PaymentTerms.INIT
                ELSE BEGIN
                    PaymentTerms.GET("Payment Terms Code");
                    PaymentTerms.TranslateDescription(PaymentTerms, 'ENU');
                END;

                IF "Payment Method Code" = '' THEN
                    PaymentMethod.INIT
                ELSE begin
                    PaymentMethod.GET("Payment Method Code");
                    PaymentMethod.TranslateDescription('ENU');
                end;
                IF "Shipment Method Code" = '' THEN
                    ShipmentMethod.INIT
                ELSE BEGIN
                    ShipmentMethod.GET("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, 'ENU');
                END;
                //>> ASB101114 FormatAddr.SalesInvShipTo(ShipToAddr,"Sales Invoice Header");
                //>> MOEHS UPGRADE FormatAddr.SalesHeaderShipTo(ShipToAddr,"Sales Invoice Header");
                FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, "Sales Invoice Header");

                ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                FOR i := 1 TO ARRAYLEN(ShipToAddr) DO
                    IF ShipToAddr[i] <> CustAddr[i] THEN
                        ShowShippingAddr := TRUE;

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

                //>> ASB101114
                /*
                // MOEHS
                IF COPYSTR("User ID",1,5) = 'MOEHS' THEN
                   Usuario := COPYSTR("User ID",7,99)
                ELSE
                   Usuario := "User ID";
                */
                //<< ASB101114

                //>> ASB091214
                CLEAR(MetodoTransp);
                IF MetodoTransp.GET("Transport Method") THEN;
                //<< ASB091214

                //>> ASB240516
                IF "Sales Invoice Header"."Currency Code" <> '' THEN BEGIN
                    ImporteFleteValorEUR :=
                     ROUND(
                      CurrExchRate.ExchangeAmtFCYToLCY(
                      "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                      "Importe Flete (Divisa)", "Sales Invoice Header"."Currency Factor"),
                      Currency2."Amount Rounding Precision");
                    //                    GastosAduanaValorEUR :=
                    //                     ROUND(
                    //                      CurrExchRate.ExchangeAmtFCYToLCY(
                    //                      "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                    //                      "Gastos Aduana Destino (Divisa)", "Sales Invoice Header"."Currency Factor"),
                    //                      Currency2."Amount Rounding Precision");
                    GLSetup.TESTFIELD("LCY Code");
                    ContraEurText := STRSUBSTNO(ContraEur, GLSetup."LCY Code");
                    ValorFOBText := ValorFOBdivisaLb; //STRSUBSTNO(ValorFOBdivisaLb,"Currency Code");
                END;
                //<< ASB240516

                //Q15945 -
                CLEAR(CustomDCYAmount);
                CLEAR(CustomLCYAmount);
                //Q15945 +

                //+Q18249 LOG0023
                DocumentText := '';
                DocumentTexts.Reset();
                DocumentTexts.SetRange(Type, DocumentTexts.Type::Document);
                DocumentTexts.SetRange(Code, "Sales Invoice Header"."No.");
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
                //-Q18249 LOG0023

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
                        Caption = 'No. of Copies';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                    }
                    field(DisplayAsmInformation; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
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

    trigger OnInitReport()
    begin
        GLSetup.GET;
        CompanyInfo.GET;
        SalesSetup.GET;

        //>> ASB240516
        IF CompanyInfo."Ship-to Country/Region Code" <> '' THEN
            TPais2.GET(CompanyInfo."Ship-to Country/Region Code");

        //Country of origin
        // if CompanyName = 'Moehs Iberica, SL-Branch Malta' then
        //     TextoCountry := 'COUNTRY OF ORIGIN MALTA'
        // else
        //     TextoCountry := 'COUNTRY OF ORIGIN SPAIN';


        if CompanyName = 'Moehs Iberica, SL-Branch Malta' then
            TextoCountry := 'COUNTRY OF ORIGIN MALTA'
        else begin
            if CompanyName = 'BENECHIM, S.R.L.' then begin
                TextoCountry := 'COUNTRY OF ORIGIN BELGIUM';
                //TextBenechim := 'Free of VAT according to Article 39bis code VAT';
            end
            else
                TextoCountry := 'COUNTRY OF ORIGIN SPAIN';
        end;
        //<< ASB240516

        // CASE SalesSetup."Logo Position on Documents" OF
        //  SalesSetup."Logo Position on Documents"::"No Logo":;
        //  SalesSetup."Logo Position on Documents"::Left:
        //    BEGIN
        //      CompanyInfo3.GET;
        //      CompanyInfo3.CALCFIELDS(Picture);
        //    END;
        //  SalesSetup."Logo Position on Documents"::Center:
        //    BEGIN
        //      CompanyInfo1.GET;
        //      CompanyInfo1.CALCFIELDS(Picture);
        //    END;
        //  SalesSetup."Logo Position on Documents"::Right:
        //    BEGIN
        //      CompanyInfo2.GET;
        //      CompanyInfo2.CALCFIELDS(Picture);
        //    END;
        // END;
        //-123
        //logo fijo derecha
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
        CompanyInfo.CalcFields(NewLogo);
        //+123
    end;

    trigger OnPreReport()
    begin
        IF NOT CurrReport.USEREQUESTPAGE THEN
            InitLogInteraction;
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'Total %1';
        ItemCustomDescription: Text[500];
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text004: Label 'Sales - Invoice %1';
        Text005: Label 'Page ';
        FleteVar: Decimal;
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        TextoCountry: Text;
        TextBenechim: Text;
        SalesSetup: Record "Sales & Receivables Setup";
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
        SalesInvCountPrinted: Codeunit "Sales-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        SalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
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
        i: Integer;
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
        Text1100000: Label 'Total %1 Incl. VAT';
        Text1100001: Label 'Total %1 Excl. VAT';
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
        PostedShpDateCaptionLbl: Label 'Posted Shipment Date';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        PmtDiscGivenAmtCaptionLbl: Label 'Payment Disc Given Amount';
        PmtDiscVATCaptionLbl: Label 'Payment Discount on VAT';
        ShpCaptionLbl: Label 'Shipment';
        LineDimsCaptionLbl: Label 'Line Dimensions';
        VATAmtLineVATCaptionLbl: Label 'VAT %';
        VATECBaseCaptionLbl: Label 'VAT Base';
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
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        PmtTermsDescCaptionLbl: Label 'Payment Terms';
        ShpMethodDescCaptionLbl: Label 'Shipment Method';
        PmtMethodDescCaptionLbl: Label 'Payment Method';
        DocDateCaptionLbl: Label 'Document Date';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'E-Mail';
        FaxNoCaptionLbl: Label 'Fax No.';
        TextM001: Label 'User';
        TextM002: Label 'External Document No.';
        TextM003: Label 'Payment Method Code';
        TextM004: Label 'Payment Compliance';
        "--- TM glob. Vars. ---": Integer;
        LicPermission: Record "License Permission";
        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
        /*
                TMEngine: Codeunit "5060604";
                TempTMLine: Record "5060613" temporary;
        */
        //Q15945 +
        Usuario: Text[30];
        ModoTransporteLbl: Label 'Shipment by';
        CondEnvioLbl: Label 'Delivery';
        //>> MOEHS GLOBALES": Integer;
        TotalGrossWeight: Decimal;
        PesoBrutoLbl: Label 'Gross weight';
        CodArancel: Code[20];
        TItem: Record Item;
        ArancelLbl: Label 'Custom tariff';
        PedVenta: Code[20];
        PedidoLbl: Label 'Order';
        SalesShipHeader: Record "Sales Shipment Line";
        SalesLine: Record "Sales Line";
        ValorFOB: Decimal;
        ValorFOBLb: Label 'FOB Value';
        FleteLb: Label 'Freight';
        SeguroLb: Label 'Insurance';
        GastosAduanaLb: Label 'Customs Dest Fees';
        TOTALLb: Label 'TOTAL %1';
        MetodoTransp: Record "Transport Method";
        ReferenceTextLbl: Label 'Your Reference';
        MencionCHUBBLbl: Label 'CHUBB Mention';
        SeparadorLbl: Label '----------------------------------------------------------';
        TOTALLb2: Text[20];
        TCarga: Record "Entry/Exit Point";
        DescripCarga: Text[63];
        NumCAS: Text[50];
        ChemicalName: Text[500];
        TNdc: Record "National Drug Code";
        NumNDC: Text[35];
        NumLote: Text[250];
        TTracking: Record "Reservation Entry";
        BancoDir: Text[50];
        CP: Text[55];
        Provin: Text[30];
        Pais: Text[50];
        TPais: Record "Country/Region";
        BancoDirLb: Label 'Address';
        CPlb: Label 'P.C.- City';
        ProvinLb: Label 'County';
        PaisLb: Label 'Country';
        TPacking: Record "Cab. Pre-Packing List";
        NumPallets: Text[30];
        NumPackages: Text[30];
        PesoBruto: Text[30];
        Arancel: Text[50];
        ContraEurText: Text[30];
        TotalAmountInclVATEUR: Decimal;
        Currency2: Record Currency;
        ImporteFleteValorEUR: Decimal;
        GastosAduanaValorEUR: Decimal;
        ImporteSeguroValorEUR: Decimal;
        ValorFOBText: Text[30];
        ContraEur: Label 'Equivalent %1: ';
        CambioEtiq: Label 'Exch.rate: ';
        ValorFOBdivisaLb: Label 'FOB Value:';
        TPais2: Record "Country/Region";
        TIncoterm: Record "Población Incoterm";
        NAblLbl: Label 'Delivery Note Number';
        NPalletLbl: Label 'Number of Pallets';
        NPackLbl: Label 'Number of Packages';
        GrossWLbl: Label 'Gross Weight';
        CodCustLbl: Label 'Customs Code';
        LotsLbl: Label 'Batch No.';
        ChemNameLbl: Label 'Chemical Name: ';
        TxtMencion: Text[255];
        Txt1Mencion: Label 'The exporter of the products covered by this document customs authorization No.';
        Txt2Mencion: Label ', declares that, except where otherwise clearly indicated, these products are of European community preferential origin.';
        Tpais3: Record "Country/Region";
        txtNombreLargoFactura: Text[250];
        PesoBrutoDecimal: Decimal;
        CompanyCountry: Text[50];
        //Q15945 -
        CustomDCYAmount: Decimal;
        CustomLCYAmount: Decimal;
        VALVATBaseLCYTotal: Decimal;
        VALVATAmountLCYTotal: Decimal;
        //Q15945 +
        //+Q18249 LOG0023
        DocumentText: Text;
        DocumentTexts: Record "Document Texts";
        TextFooter: Label 'Please note that, returns are accepted within 1 year, in accordance with our current policy.';
    //-Q18249 LOG0023

    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(4) <> '';
    end;

    procedure FindPostedShipmentDate(): Date
    var
        SalesShipmentHeader: Record "Sales Shipment Line";
        SalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        IF "Sales Invoice Line"."Shipment No." <> '' THEN
            IF SalesShipmentHeader.GET("Sales Invoice Line"."Shipment No.") THEN
                EXIT(SalesShipmentHeader."Posting Date");

        //>> ASB101114 IF "Sales Invoice Header"."Order No."='' THEN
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

    procedure GenerateBufferFromValueEntry(SalesInvoiceLine2: Record "Sales Line")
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

    procedure GenerateBufferFromShipment(SalesInvoiceLine: Record "Sales Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine2: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesInvoiceHeader.SETCURRENTKEY("Order No.");
        SalesInvoiceHeader.SETFILTER("No.", '..%1', "Sales Invoice Header"."No.");
        //>> ASB101114 SalesInvoiceHeader.SETRANGE("Order No.","Sales Invoice Header"."Order No.");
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
        //>> ASB101114 SalesShipmentLine.SETRANGE("Order No.","Sales Invoice Header"."Order No.");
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

                    IF SalesShipmentHeader.GET(SalesShipmentLine."Document No.") THEN BEGIN
                        AddBufferEntry(
                          SalesInvoiceLine,
                          Quantity,
                          SalesShipmentHeader."Posting Date");
                    END;
                END;
            UNTIL (SalesShipmentLine.NEXT = 0) OR (TotalQuantity = 0);
    end;

    procedure CorrectShipment(var SalesShipmentLine: Record "Sales Shipment Line")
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

    procedure AddBufferEntry(SalesInvoiceLine: Record "Sales Line"; QtyOnShipment: Decimal; PostingDate: Date)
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
        //>> ASB101114 IF "Sales Invoice Header"."Prepayment Invoice" THEN
        IF ("Sales Invoice Header"."Prepayment No." <> '') AND ("Sales Invoice Header"."Prepayment No. Series" <> '') THEN
            EXIT(Text010);
        EXIT(Text004);
    end;

    procedure GetCarteraInvoice(): Boolean
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
    begin
        WITH CustLedgEntry DO BEGIN
            SETCURRENTKEY("Document No.", "Document Type", "Customer No.");
            SETRANGE("Document Type", "Document Type"::Invoice);
            SETRANGE("Document No.", "Sales Invoice Header"."No.");
            SETRANGE("Customer No.", "Sales Invoice Header"."Bill-to Customer No.");
            SETRANGE("Posting Date", "Sales Invoice Header"."Posting Date");
            IF FIND('-') THEN
                IF CustLedgEntry."Document Situation" = CustLedgEntry."Document Situation"::" " THEN
                    EXIT(FALSE)
                ELSE
                    EXIT(TRUE)
            ELSE
                EXIT(FALSE);
        END;
    end;

    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    procedure CollectAsmInformation()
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
            IF NOT FINDSET THEN
                EXIT;
        END;
        REPEAT
            IF ItemLedgerEntry.GET(ValueEntry."Item Ledger Entry No.") THEN BEGIN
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
            END;
        UNTIL ValueEntry.NEXT = 0;
    end;

    procedure TreatAsmLineBuffer(PostedAsmLine: Record "Posted Assembly Line")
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

    procedure GetUOMText(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        IF NOT UnitOfMeasure.GET(UOMCode) THEN
            EXIT(UOMCode);
        EXIT(UnitOfMeasure.Description);
    end;

    procedure BlanksForIndent(): Text[10]
    begin
        EXIT(PADSTR('', 2, ' '));
    end;

    procedure "--- Text Module ---"()
    begin
    end;

    procedure TestLicPermissionTM(): Boolean
    begin
        //Q15945 - Código comentado para que MOEHS realice los cambios pertinente
        /*
                // >> #TMW17.00:A001
                IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
                   (LicPermission."Object Number" <> CODEUNIT::"Text Module Functions")
                THEN BEGIN
                    LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Functions");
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