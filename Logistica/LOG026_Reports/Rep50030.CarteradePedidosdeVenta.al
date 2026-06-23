report 50030 "Cartera de Pedidos de Venta"
{
    //  Nuevo report duplicado del 708
    // //>> ASB280515
    // MOEHS, Filtrar Ofertas por el campo 'Tipo Oferta'
    // 
    // //>> ASB101115
    // MOEHS, Añadir DataItem de cabecera para filtrar por campo 'Empresa destino oferta' y mostrar campo 'Estado'
    // 
    // //>> ASB200716
    // MOEHS, cambiar la clave 'Document Type,No.' por 'Shipment Date,Document Type,No.' del Sales Header
    // 
    // 
    // //>> MOEHS280918
    // MOEHS, Se añade la información de la compañia para imprimir en la cabera del informe.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/Log026_Reports/CarteraPedidosVenta.rdl';
    UsageCategory = ReportsAndAnalysis;

    Caption = 'Cartera de Pedidos de Venta';

    dataset
    {
        dataitem("Sales Header"; 36)
        {
            DataItemTableView = SORTING("Shipment Date", "Document Type", "No.")
                                WHERE("Document Type" = FILTER(Quote | Order));
            RequestFilterFields = "Order Company Target", Muestra;
            column(CompanyTitle; CompanyName)
            {
            }
            column(EmpresaDestino; "Order Company Target")
            {
            }
            column(EstadoValor; Status)
            {
                IncludeCaption = true;
            }
            column(InvntryOrderDetailCapt; InvntryOrderDetailCaptLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(SalesHeaderBilltoNameCapt; SalesHeaderBilltoNameCaptLbl)
            {
            }
            column(SalesLineShipDateCaption; SalesLineShipDateCaptionLbl)
            {
            }
            column(SalesLineOutstngAmtCapt; SalesLineOutstngAmtCaptLbl)
            {
            }
            column(ImporteDivisaLocalCapt; ImporteDivisaLocal)
            {
            }
            column(DivisaCapt; DivisaLb)
            {
            }
            column(DocumentTypeCapt; DocumentTypeLb)
            {
            }
            column(SalesHeaderBilltoNameFinalCapt; SalesHeaderBilltoNameFinalCaptLbl)
            {
            }
            column(CantidadPendCapt; CantidadPendLb)
            {
            }
            column(CartaDreditoCapt; CartaDreditoCaptLbl)
            {
            }
            column(NumDocumentoCapt; NumDocumento)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(AgrupMes; AgrupFecha)
            {
            }
            column(ViaCapt; ViaCaptLbl)
            {
            }
            column(InterComCapt; InterComCaptLb)
            {
            }
            column(TipoProdCapt; TipoProd)
            {
            }
            column(StOrdValor; SalesHeader."Status order")
            {
                IncludeCaption = true;
            }
            column(StrSbStNoSalOdrLnSalLnFlt; STRSUBSTNO(Text000, SalesLineFilter))
            {
            }
            column(Pais; "Sales Header"."Ship-to Country/Region Code")
            {
                IncludeCaption = true;
            }
            dataitem("Sales Line"; 37)
            {
                DataItemLink = "Document Type" = FIELD("Document Type"),
                               "Document No." = FIELD("No.");
                DataItemTableView = SORTING("Shipment Date", "Type", "No.")
                                    WHERE(Type = CONST(Item),
                                          "Outstanding Quantity" = FILTER(<> 0));
                RequestFilterFields = "Shipment Date";
                RequestFilterHeading = 'Sales Order Line';
                column(SalesLineDocumentNo; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(SalesHeaderBilltoName; SalesHeader."Bill-to Name")
                {
                }
                column(ShipmentDate_SalesLine; "Shipment Date")
                {
                }
                column(Quantity_SalesLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(OutstandingQty_SalesLine; "Outstanding Quantity")
                {
                    IncludeCaption = true;
                }
                column(BackOrderQty; BackOrderQty)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(SalesLineUnitPrice; "Unit Price")
                {
                }
                column(PrecioLB; Precio)
                {
                }
                column(SalesLineLineDiscount; "Line Discount %")
                {
                }
                column(InvDiscountAmt_SalesLine; "Inv. Discount Amount")
                {
                }
                column(OutstandingAmt1_SalesLine; "Outstanding Amount")
                {
                }
                column(SalesLineDescription; Description)
                {
                }
                column(CartaCredito; CartaCreditText)
                {
                }
                column(SalesHeaderSellToName; ClienteFinal)
                {
                }
                column(DocumentType; "Document Type")
                {
                }
                column(OutstandingAmt1_SalesLineLCY; ImportePendiente)
                {
                }
                column(CondicionesEnvio; SalesHeader."Shipment Method Code")
                {
                }
                column(ModoTransporte; ModoTransporte.Description)
                {
                }
                column(CodDivisa; SalesHeader."Currency Code")
                {
                }
                column(CompanyName; COMPANYNAME)
                {
                }
                column(ItemTableCaptItemFilter; TABLECAPTION + ': ' + ItemFilter)
                {
                }
                column(ItemFilter; ItemFilter)
                {
                }
                column(SalesLineFilter; SalesLineFilter)
                {
                }
                column(No_Item; "No.")
                {
                }
                column(Description_Item; Description)
                {
                }
                column(OutstandingAmt_SalesLine; "Sales Line"."Outstanding Amount")
                {
                }
                column(TipoProductoField; "Sales Line"."Calc. Description Item Type")
                {
                }

                trigger OnAfterGetRecord()
                var
                    SalesShipmentLine: Record "Sales Shipment Line";
                    QtySent: Decimal;
                    QtyReturned: Decimal;
                begin

                    //SI LA LÍNEA TIENE UNA LÍNEA DE ALBARÁN DE VENTA (CASO DE GENERACIÓN DE ABONO DE VENTA Y QUE EL SISTEMA NO DETECTE QUE HAY CANTIDAD ENVIADA) SE SALTA ESA LÍNEA.
                    // QtySent := 0;
                    // QtyReturned := 0;

                    // // SE BUSCAN LAS LINEAS DE ALBARÁN
                    // SalesShipmentLine.Reset();
                    // SalesShipmentLine.SetRange("Order No.", "Document No.");
                    // SalesShipmentLine.SetRange("Order Line No.", "Line No.");
                    // SalesShipmentLine.SetCurrentKey("Order No.", "Order Line No.");

                    // if SalesShipmentLine.FindSet() then
                    //     repeat
                    //         if SalesShipmentLine.Quantity > 0 then
                    //             QtySent += SalesShipmentLine.Quantity
                    //         else
                    //             QtyReturned += Abs(SalesShipmentLine.Quantity);
                    //     until SalesShipmentLine.Next() = 0;

                    // // SI HAY ENVIO REAL NO REVERTIDO TOTALMENTE, NO APARECE EN EL REPORT
                    // if QtySent > QtyReturned then
                    //     CurrReport.Skip();

                    if "Completely Shipped" then
                        CurrReport.Skip();


                    SalesHeader.GET("Document Type", "Document No.");
                    IF SalesHeader."Sell-to Customer No." <> SalesHeader."Bill-to Customer No." THEN
                        ClienteFinal := SalesHeader."Sell-to Customer Name"
                    ELSE
                        ClienteFinal := '';

                    if FormaPago.GET(SalesHeader."Payment Method Code") then begin
                        IF FormaPago."Carta Crédito" = TRUE THEN
                            CartaCreditText := CartaCredit
                        ELSE
                            CartaCreditText := '';
                    end;

                    IF SalesHeader."Transport Method" <> '' THEN
                        ModoTransporte.GET(SalesHeader."Transport Method");
                    IF SalesHeader."Currency Factor" <> 0 THEN
                        "Outstanding Amount" :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE, SalesHeader."Currency Code", "Outstanding Amount",
                              SalesHeader."Currency Factor"));

                    IF SalesHeader."Currency Factor" <> 0 THEN
                        ImportePendiente :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE, SalesHeader."Currency Code", ("Sales Line"."Outstanding Quantity" * "Sales Line"."Unit Price"),
                              SalesHeader."Currency Factor"))
                    ELSE
                        ImportePendiente := ("Sales Line"."Outstanding Quantity" * "Sales Line"."Unit Price");
                    Mes := DevolverMes(DATE2DMY("Sales Line"."Shipment Date", 2));
                    AgrupFecha := FORMAT(DATE2DMY("Sales Line"."Shipment Date", 3)) + '-' + Mes;


                end;

                trigger OnPreDataItem()
                begin
                    CurrReport.CREATETOTALS("Outstanding Amount", BackOrderQty, "Outstanding Quantity");
                end;
            }
            trigger OnAfterGetRecord()
            begin

                //>> ASB280515 Añadido de lineas
                IF TipoOferta = TipoOferta::Informativa THEN BEGIN
                    IF ("Document Type" = "Document Type"::Quote) AND ("Tipo Oferta" = "Tipo Oferta"::Vinculante) THEN
                        CurrReport.SKIP;
                    if ("Document Type" = "Document Type"::Order) then
                        CurrReport.Skip();
                END
                ELSE
                    IF TipoOferta = TipoOferta::Vinculante THEN BEGIN
                        IF ("Document Type" = "Document Type"::Quote) AND ("Tipo Oferta" = "Tipo Oferta"::Informativa) THEN
                            CurrReport.SKIP;
                        if ("Document Type" = "Document Type"::Order) then
                            CurrReport.Skip();
                    END;
            end;


        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(TipoOferta; TipoOferta)
                    {
                        Caption = 'Quote Type';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        //ItemFilter := Item.GETFILTERS;
        //SalesLineFilter := "Sales Line".GETFILTERS;
        SalesLineFilter := "Sales Header".GETFILTERS + "Sales Line".GETFILTERS;
    end;

    var
        Text000: label 'Sales Order: %1';
        CurrExchRate: Record 330;
        SalesHeader: Record 36;
        BackOrderQty: Decimal;
        ItemFilter: Text[250];
        SalesLineFilter: Text[250];
        TipoDoc: Text;
        InvntryOrderDetailCaptLbl: Label 'Sales Order Book';
        CurrReportPageNoCaptionLbl: Label 'Page';
        SalesHeaderBilltoNameCaptLbl: Label 'Customer';
        SalesLineShipDateCaptionLbl: Label 'Shipment Date';
        SalesLineOutstngAmtCaptLbl: Label 'Amount on Order Inclusive VAT';
        TotalCaptionLbl: Label 'Total';
        FormaPago: Record 289;
        ModoTransporte: Record 259;
        ClienteFinal: Text[50];
        ImportePendiente: Decimal;
        ImporteDivisaLocal: Label 'Contrav. EUROS';
        DivisaLb: Label 'Currency';
        DocumentTypeLb: Label 'Doc Type';
        SalesHeaderBilltoNameFinalCaptLbl: Label 'Final Customer';
        CantidadPendLb: Label 'Qty.';
        CartaDreditoCaptLbl: Label 'Credit Card';
        NumDocumento: Label 'Document No.';
        Mes: Text[30];
        AgrupFecha: Text[30];
        CartaCredit: Label 'Yes';
        CartaCreditText: Text[3];
        ViaCaptLbl: Label 'Vía';
        InterComCaptLb: Label 'Incoterm';
        TipoProd: Label 'Item Type';
        Precio: Label 'Price';
        TipoOferta: Option " ",Informativa,Vinculante;
        NumDoc: Label 'Document No.';
        Cant: Label 'Quantity';
        CantPdte: Label 'Outstanding Quantity';
        CompanyInfo: Record 79;

    procedure DevolverMes(NumMes: Integer): Text[30]
    begin
        CASE NumMes OF
            1:
                EXIT('Enero');
            2:
                EXIT('Febrero');
            3:
                EXIT('Marzo');
            4:
                EXIT('Abril');
            5:
                EXIT('Mayo');
            6:
                EXIT('Junio');
            7:
                EXIT('Julio');
            8:
                EXIT('Agosto');
            9:
                EXIT('Septiembre');
            10:
                EXIT('Octubre');
            11:
                EXIT('Noviembre');
            12:
                EXIT('Diciembre');
        END;
    end;
}

