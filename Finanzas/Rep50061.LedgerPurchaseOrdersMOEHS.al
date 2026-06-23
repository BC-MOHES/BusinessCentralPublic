report 50061 "Ledger Purchase Orders MOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Finanzas/LedgerPurchaseOrdersMOEHS.rdl';
    Caption = 'Ledger Purchase Orders MOEHS';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Item; 27)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(CompanyName; COMPANYNAME)
            {
            }
            column(ItemNo; "No.")
            {
            }
            column(Description_Item; Description)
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
            dataitem("Purch. Rcpt. Line"; 121)
            {
                DataItemLink = "No." = FIELD("No."),
                               "Variant Code" = FIELD("Variant Filter");
                DataItemTableView = SORTING("Document No.", "Line No.")
                                    ORDER(Ascending)
                                    WHERE(Type = CONST(Item));
                RequestFilterFields = "Posting Date";
                column(DocumentNo_PurchaseLine; "Purch. Rcpt. Line"."Document No.")
                {
                    IncludeCaption = true;
                }
                column(PattoName_PurchaseLine; VendorName)
                {
                    IncludeCaption = false;
                }
                column(ExpReceiptDt_PurchaseLine; FORMAT("Posting Date"))
                {
                }
                column(Quantity_PurchaseLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(DirectUnitCost_PurchLine; "Purch. Rcpt. Line"."Unit Cost (LCY)")
                {
                    IncludeCaption = true;
                }
                column(QtyInv_PurchaseLine; "Purch. Rcpt. Line"."Quantity Invoiced")
                {
                    IncludeCaption = true;
                }
                column(OrderN; OrdNum)
                {
                }
                column(Description1_Item; "Purch. Rcpt. Line".Description)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    PurchHeader.GET("Document No.");
                    VendorName := PurchHeader."Buy-from Vendor Name";
                    OrdNum := PurchHeader."Order No.";
                end;
            }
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

    var
        CurrExchRate: Record 330;
        PurchHeader: Record 120;
        VendorName: Text[50];
        OrdNum: Code[20];
}

