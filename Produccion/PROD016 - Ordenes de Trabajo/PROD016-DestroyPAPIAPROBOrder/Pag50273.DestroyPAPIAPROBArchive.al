/// <summary>
/// Page DestroyPAPIAPROB Archive (ID 50273).
/// DTM 08042022 . Las DestroyPAPIAPROB Orders son order type=5
/// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
/// </summary>
page 50273 "DestroyPAPIAPROB Archive"
{
    Caption = 'Destroy PA/PI with Aproval Order Archive';
    Editable = true;
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order Archive"), "Order Type" = FILTER(Destruccion)); //DTM 08042022  

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No."; "Document No.")
                {
                    ApplicationArea = all;
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = all;
                }
                field("Order Description"; "Order Description")
                {
                    ApplicationArea = all;
                }
                field("Order Description 2"; "Order Description 2")
                {
                    ApplicationArea = all;
                }
                field("Order Type"; "Order Type")
                {
                    ApplicationArea = all;
                }
                field("Created-by"; "Created-by")
                {
                    ApplicationArea = all;
                }
                field("Approved-by"; "Approved-by")
                {
                    ApplicationArea = all;
                }

                field("Order Date"; "Order Date")
                {
                    ApplicationArea = all;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = all;
                }
            }
            part(DestroyPAPIAPROBOrderLines; "DestroyPAPIAPROB Archiv Subf.")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                SubPageView = SORTING("Document Type", "Document No.", "Line No.");
            }
            /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
            /*
            group(Manufacturing)
            {
                Caption = 'Manufacturing';
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = false;
                    ApplicationArea=All;
                    Caption='Num. Orden Produccion';
                }
            }
            */
        }
        area(factboxes)
        {

        }
    }

    actions
    {


    }

    /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
    /*
        trigger OnAfterGetRecord()
        begin
            "Prod. Order StatusHideValue" := FALSE;
            ProdOrderStatusOnFormat;
        end;
    */
    var
        DestroyPAPIAPROBOrder: Record "Maintenance Order";

    /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
    /*
        [InDataSet]
        "Prod. Order StatusHideValue": Boolean;

    local procedure ProdOrderStatusOnFormat()
    begin
        IF "Prod. Order No." = '' THEN BEGIN
            "Prod. Order StatusHideValue" := TRUE;
        END;
    end;
    */

}

