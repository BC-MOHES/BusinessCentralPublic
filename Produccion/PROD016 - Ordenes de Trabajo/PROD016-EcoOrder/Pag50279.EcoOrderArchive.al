/// <summary>
/// Page ECo Order Archive (ID 50279).
/// DTM 25042022 . Las Eco Orders son order type=6
/// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
/// </summary>
page 50279 "Eco Order Archive"
{
    Caption = 'Eco Order Archive';
    Editable = false;
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order Archive"), "Order Type" = FILTER(Ecologia)); //DTM 25042022  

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
            part(EcoOrderLines; "Eco Order Archiv Subf.")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                SubPageView = SORTING("Document Type", "Document No.", "Line No.");
            }
            /// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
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

    /// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
    /*
    trigger OnAfterGetRecord()
    begin
        "Prod. Order StatusHideValue" := FALSE;
        ProdOrderStatusOnFormat;
    end;
    */

    var
        EcoOrder: Record "Maintenance Order";
    /// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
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

