report 50053 "Fact Interna Gastos Import"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/Cargos_producto/FacturaInternaGastosImportacion.rdl';
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Internal invoice import expenses';



    dataset
    {
        dataitem("Purchase Header"; 38)
        {
            DataItemTableView = SORTING("Document Type", "No.")
                                WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Buy-from Vendor No.";
            RequestFilterHeading = 'Purchase Order';
            column(DocType_PurchHeader; "Document Type")
            {
            }
            column(No_PurchHeader; LblPedido + "No.")
            {
            }
            column(DocDateCaption; DocDateCaptionLbl)
            {
            }
            column(DocDate; LblFechaEntrada + format("Purchase Header"."Posting Date"))
            {

            }
            column(ItemDescription; LblProducto + ItemDescription)
            {

            }
            column(ItemQty; LblCantidad + ItemQty)
            {

            }
            column(ItemUOM; ItemUOM)
            {

            }
            column(NombreProveedor; LblProveedor + "Buy-from Vendor Name")
            {

            }
            column(TituloInforme; TituloInforme)
            {

            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(LblConcepto; LblConcepto)
            {

            }
            column(LblConsignatario; LblConsignatario)
            {

            }
            column(LblImporte; LblImporte)
            {

            }



            dataitem("Cargos producto"; "Cargos producto")
            {
                DataItemLink = "Nº pedido" = FIELD("No.");
                DataItemLinkReference = "Purchase Header";

                trigger OnPreDataItem()
                begin
                    //CurrReport.BREAK;
                    g_intlinenumber := 10000;

                end;

                trigger OnAfterGetRecord()
                begin
                    if Aranzels <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Aranzels';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Aranzels";
                        PurchLineTemp.Aranzels := Aranzels;
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Impost plàstic" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Impost Plástic';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Impost plàstic";
                        PurchLineTemp.Aranzels := "Impost plàstic";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if Consignatari <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Consignatari';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Consignatari";
                        PurchLineTemp.Aranzels := Consignatari;
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if Emmagatzematges <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Emmagatzematges';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Emmagatzematges";
                        PurchLineTemp.Aranzels := Emmagatzematges;
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if Ocupacions <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Ocupacions';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Ocupacions";
                        PurchLineTemp.Aranzels := Ocupacions;
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if Demores <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Demores';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Demores";
                        PurchLineTemp.Aranzels := Demores;
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Consolidació" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Consolidació';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Consolidació";
                        PurchLineTemp.Aranzels := "Consolidació";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Transport Local" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Transport Local';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Transport Local";
                        PurchLineTemp.Aranzels := "Transport Local";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Posicionat Portic" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Posicionat Portic';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Posicionat Portic";
                        PurchLineTemp.Aranzels := "Posicionat Portic";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Varis 1" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Varis 1';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Varis 1";
                        PurchLineTemp.Aranzels := "Varis 1";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Varis 2" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Varis 2';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Varis 2";
                        PurchLineTemp.Aranzels := "Varis 2";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;

                    if "Varis 3" <> 0 then begin
                        PurchLineTemp.init();
                        PurchLineTemp."Nº pedido" := "Purchase Header"."No.";
                        PurchLineTemp."No. Linea" := g_intlinenumber;
                        PurchLineTemp."Nº albarán" := 'Varis 3';
                        PurchLineTemp."Comentario Aranzels" := "Comentario Varis 3";
                        PurchLineTemp.Aranzels := "Varis 3";
                        PurchLineTemp.insert();
                        g_intlinenumber += 10000;
                    end;
                end;
            }
            dataitem(RoundLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);

                column(NPedido; PurchLineTemp."Nº pedido")
                {

                }
                column(NLinea; PurchLineTemp."No. Linea")
                {

                }
                column(Label; PurchLineTemp."Nº albarán")
                {

                }
                column(Comentario; PurchLineTemp."Comentario Aranzels")
                {

                }
                column(Importe; PurchLineTemp.Aranzels)
                {

                }

                trigger OnAfterGetRecord()

                begin

                    IF Number = 1 THEN
                        PurchLineTemp.FIND('-')
                    ELSE
                        PurchLineTemp.NEXT;

                end;

                trigger OnPreDataItem()
                begin

                    SETRANGE(Number, 1, PurchLineTemp.COUNT);

                end;
            }



            trigger OnAfterGetRecord()
            var
                PurchaseLine: Record "Purchase Line";

            begin
                PurchLineTemp.reset();
                PurchLineTemp.DeleteAll();

                PurchaseLine.Reset();
                PurchaseLine.SetRange("Document No.", "Purchase Header"."No.");
                if PurchaseLine.findfirst() then begin
                    ItemDescription := format(PurchaseLine."No.") + ' ' + PurchaseLine.Description;
                    ItemQty := format(PurchaseLine.Quantity) + ' ' + PurchaseLine."Unit of Measure Code";
                end;







            end;
        }

    }


    trigger OnInitReport()
    begin
        GLSetup.GET;
        CompanyInfo.GET;
        PurchSetup.GET;
    end;

    var
        ItemDescription: Text;
        ItemQty: Text;
        ItemUOM: Text;
        PurchLineTemp: Record "Cargos producto" temporary;
        g_intlinenumber: Integer;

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
        TituloInforme: Label 'FACTURA INTERNA GASTOS IMPORTACIÓN';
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
        LblPedido: Label '<b>Pedido:</b> ';
        LblFechaEntrada: Label '<b>Fecha Entrada:</b> ';
        LblProveedor: Label '<b>Proveedor:</b> ';
        LblProducto: Label '<b>Producto:</b> ';
        LblCantidad: Label '<b>Cantidad:</b> ';
        LblConcepto: Label '<b>Concepto</b>';
        LblConsignatario: Label '<b>Consignatario</b>';
        LblImporte: Label '<b>Importe</b>';


}

