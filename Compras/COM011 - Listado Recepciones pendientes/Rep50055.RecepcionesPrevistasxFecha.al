report 50055 "Recepciones previstas x fecha"
{
    // 029 12.02.19 VCC: Listado de recepciones pendientes ordenado por fecha de recepcion.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Compras/COM011 - Listado Recepciones pendientes/RecepcionesPrevistasxFecha.rdl';

    Caption = 'Planned receptions by date';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Purchase Line"; 39)
        {
            DataItemTableView = SORTING("Document Type", "Type", "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date")
                                WHERE(Type = CONST(Item),
                                      "Document Type" = CONST(Order),
                                      "Outstanding Quantity" = FILTER(<> 0));
            RequestFilterFields = "Expected Receipt Date";
            column(CompanyName; COMPANYNAME)
            {
            }
            column(TableCaptFilter; TABLECAPTION + ': ' + PurchLineFilter)
            {
            }
            column(PurchLineFilter; PurchLineFilter)
            {
            }
            column(InventoryPurchaseOrdersCaption; InventoryPurchaseOrdersCaptionLbl)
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
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(DocumentNo_PurchaseLine; "Document No.")
            {
                IncludeCaption = true;
            }
            column(PattoName_PurchaseLine; PurchHeader."Pay-to Name")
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
            column(ItemNo; "Purchase Line"."No.")
            {
            }
            column(VariantCode; "Purchase Line"."Variant Code")
            {

            }
            column(Description1_Item; Item.Description)
            {
            }
            column(txtEntrega; txtEntrega)
            {
            }
            column(ProductoLbl; ProductoLbl)
            {
            }

            trigger OnAfterGetRecord()
            var
                PurchLineComentario: Record 39;
            begin
                PurchHeader.GET("Document Type", "Document No.");
                IF NOT Item.GET("Purchase Line"."No.") THEN
                    CurrReport.SKIP;

                txtEntrega := '';
                PurchLineComentario.RESET;
                PurchLineComentario.SETRANGE("Document Type", "Document Type");
                PurchLineComentario.SETRANGE("Document No.", "Document No.");
                PurchLineComentario.SETRANGE(Type, PurchLineComentario.Type::" ");
                PurchLineComentario.SETRANGE("No.", 'HD');
                IF PurchLineComentario.FINDFIRST THEN
                    txtEntrega := PurchLineComentario.Description;
            end;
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
        PurchLineFilter := "Purchase Line".GETFILTERS;
    end;

    var
        PurchHeader: Record 38;
        PurchLineFilter: Text[250];
        txtEntrega: Text[50];
        InventoryPurchaseOrdersCaptionLbl: Label 'Estimated delivery order list';
        CurrReportPageNoCaptionLbl: Label 'Page';
        PurchHeaderPaytoNameCaptionLbl: Label 'Vendor';
        PurchaseLineExpectedReceiptDateCaptionLbl: Label 'Expected Receipt Date';
        TotalCaptionLbl: Label 'Total';
        Item: Record 27;
        ProductoLbl: Label 'Item';
}

