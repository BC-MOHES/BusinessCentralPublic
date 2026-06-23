report 50021 "Estimated delivery order list"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Compras/COM011 - Listado Recepciones pendientes/EstimatedDeliveryOrderList.rdl';
    Caption = 'Estimated delivery order list';

    dataset
    {
        dataitem(Item; Item)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Description";
            column(CompanyName; COMPANYNAME)
            {
            }
            column(ItemTableCaptItemFilter; TABLECAPTION + ': ' + ItemFilter)
            {
            }
            column(ItemFilter; ItemFilter)
            {
            }
            column(PurchOrdLnPurchLnFilter; STRSUBSTNO(Text000, PurchLineFilter))
            {
            }
            column(PurchLineFilter; PurchLineFilter)
            {
            }
            column(ItemNo; "No.")
            {
            }
            column(Description_Item; Description)
            {
            }
            column(OutstandingAmt_PurchLine; "Purchase Line"."Outstanding Amount")
            {
            }
            column(VariantFilter_Item; "Variant Filter")
            {
            }
            column(LocationFilter_Item; "Location Filter")
            {
            }
            column(GlobalDim1Filter_Item; "Global Dimension 1 Filter")
            {
            }
            column(GlobalDim2Filter_Item; "Global Dimension 2 Filter")
            {
            }
            column(ItemBinFilter; "Bin Filter")
            {
            }
            column(InventoryPurchaseOrdersCaption; InventoryPurchaseOrdersCaptionLbl)
            {
            }
            column(DocumentNoCaption; DocumentNoCaption)
            {
            }
            column(ProveedorCaption; ProveedorCaption)
            {
            }
            column(Date1Caption; Date1Caption)
            {
            }
            column(Date2Caption; Date2Caption)
            {
            }
            column(QtyCaption; QtyCaption)
            {
            }
            column(Qty2Caption; Qty2Caption)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(PurchHeaderPaytoNameCaption; PurchHeaderPaytoNameCaptionLbl)
            {
            }
            column(PurchaseLineExpectedReceiptDateCaption; PurchaseLineExpectedReceiptDateCaptionLbl)
            {
            }
            column(PurchaseLinePromisedReceiptDateCaption; PurchaseLinePromisedReceiptDateCaptionLbl)
            {
            }
            column(BackOrderQtyCaption; BackOrderQtyCaptionLbl)
            {
            }
            column(PurchaseLineLineDiscountCaption; PurchaseLineLineDiscountCaptionLbl)
            {
            }
            column(PurchaseLineInvDiscountAmountCaption; PurchaseLineInvDiscountAmountCaptionLbl)
            {
            }
            column(PurchaseLineOutstandingAmountCaption; PurchaseLineOutstandingAmountCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "No." = FIELD("No."),
                               "Variant Code" = FIELD("Variant Filter"),
                               "Location Code" = FIELD("Location Filter"),
                               "Shortcut Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                               "Shortcut Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                               "Bin Code" = FIELD("Bin Filter");
                DataItemTableView = SORTING("Expected Receipt Date", "Document Type", "Type", "No.", "Variant Code", "Drop Shipment", "Location Code")
                                    WHERE(Type = CONST(Item),
                                          "Document Type" = CONST(Order),
                                          "Outstanding Quantity" = FILTER(<> 0));
                RequestFilterFields = "Promised Receipt Date", "Expected Receipt Date", "Pay-to Vendor No.";
                RequestFilterHeading = 'Purchase Order Line';
                column(DocumentNo_PurchaseLine; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(PattoName_PurchaseLine; PurchHeader."Pay-to Name")
                {
                }
                column(ProReceiptDt_PurchaseLine; FORMAT("Promised Receipt Date"))
                {
                }
                column(ExpReceiptDt_PurchaseLine; FORMAT("Expected Receipt Date"))
                {
                }
                column(Quantity_PurchaseLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(OutStandingQty_PurchLine; "Outstanding Quantity")
                {
                    IncludeCaption = true;
                }
                column(BackOrderQty; BackOrderQty)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(DirectUnitCost_PurchLine; "Direct Unit Cost")
                {
                    IncludeCaption = true;
                }
                column(LineDiscount_PurchaseLine; "Line Discount %")
                {
                }
                column(InvDiscountAmt_PurchLine; "Inv. Discount Amount")
                {
                }
                column(OutstandingAmt1_PurchLine; "Outstanding Amount")
                {
                }
                column(Description1_Item; ItemDescription)
                {
                }
                column(QuanRecNoFact_PurchLine; "Purchase Line"."Qty. Rcd. Not Invoiced")
                {
                }
                column(QtyReceived_PurchLine; "Purchase Line"."Quantity Received")
                {
                }
                column(QtyFact_PurchLine; "Purchase Line"."Quantity Invoiced")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    PurchHeader.GET("Document Type", "Document No.");
                    IF PurchHeader."Currency Factor" <> 0 THEN
                        "Outstanding Amount" :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE, PurchHeader."Currency Code",
                              "Outstanding Amount", PurchHeader."Currency Factor"));
                    IF "Expected Receipt Date" < WORKDATE THEN
                        BackOrderQty := "Outstanding Quantity"
                    ELSE
                        BackOrderQty := 0;

                    Total_sum := Total_sum + "Outstanding Quantity";
                end;

                trigger OnPreDataItem()
                begin
                    Total_sum := 0;
                    CurrReport.CREATETOTALS("Outstanding Amount", BackOrderQty, "Outstanding Quantity");
                end;

            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(Total_sum; Total_sum)
                {

                }
                trigger OnAfterGetRecord()
                begin
                    if Total_sum = 0 then begin
                        Total_sum := 0;
                        CurrReport.Skip();
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                ItemDescription := Description;


            end;

            trigger OnPreDataItem()
            begin
                Total_sum := 0;
                CurrReport.CREATETOTALS("Purchase Line"."Outstanding Amount");
            end;

            // trigger OnPostDataItem()
            // var
            //     auxi: Decimal;
            // begin
            //     "Purchase Line".CalcSums("Outstanding Quantity");
            //     Total_sum := "Purchase Line"."Outstanding Quantity";
            //     Commit();
            //     Message('%1 CALCULATED SALES', "Purchase Line"."Outstanding Quantity");
            // end;
        }
    }

    requestpage
    {

        layout
        {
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
        ItemFilter := Item.GETFILTERS;
        PurchLineFilter := "Purchase Line".GETFILTERS;
    end;

    var
        Text000: Label 'Purchase Order Line: %1';
        CurrExchRate: Record "Currency Exchange Rate";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        ItemFilter: Text[250];
        PurchLineFilter: Text[250];
        BackOrderQty: Decimal;
        ItemDescription: Text[50];
        InventoryPurchaseOrdersCaptionLbl: Label 'Estimated delivery order list';
        CurrReportPageNoCaptionLbl: Label 'Page';
        PurchHeaderPaytoNameCaptionLbl: Label 'Vendor';
        PurchaseLineExpectedReceiptDateCaptionLbl: Label 'Expected Receipt Date';
        PurchaseLinePromisedReceiptDateCaptionLbl: Label 'Expected Receipt Date';
        BackOrderQtyCaptionLbl: Label 'Quantity on Backorder';
        PurchaseLineLineDiscountCaptionLbl: Label 'Line Disc. %';
        PurchaseLineInvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        PurchaseLineOutstandingAmountCaptionLbl: Label 'Amount on Order Incl. VAT';
        DocumentNoCaption: Label 'Document number';
        ProveedorCaption: Label 'Supplier';
        Date1Caption: Label 'Promised receipt date';
        Date2Caption: Label 'Expected receipt date';
        QtyCaption: Label 'Quantity';
        Qty2Caption: Label 'Pending quantity';

        TotalCaptionLbl: Label 'Total';
        Total_sum: Decimal;

}

