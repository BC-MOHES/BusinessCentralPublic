/// <summary>
/// Page Maintenance Order Archive (ID 50011).
/// DTM 07042022 . Las Mermas son order type=1
/// </summary>
page 50011 "Maintenance Order Archive"
{

    Caption = 'Maintenance Order Archive';
    Editable = false;
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order Archive"), "Order Type" = FILTER(Mantenimiento)); //DTM 07042022  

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
            part(MaintenanceLines; "Maintenance Order Archiv Subf.")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                SubPageView = SORTING("Document Type", "Document No.", "Line No.");
            }
            group(Manufacturing)
            {
                Caption = 'Manufacturing';
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = false;
                    ApplicationArea = all;
                }

            }
        }
        area(factboxes)
        {

        }
    }

    actions
    {


    }

    trigger OnAfterGetRecord()
    begin
        "Prod. Order StatusHideValue" := FALSE;
        ProdOrderStatusOnFormat;
    end;

    var
        MaintenanceOrder: Record "Maintenance Order";
        [InDataSet]
        "Prod. Order StatusHideValue": Boolean;

    local procedure ProdOrderStatusOnFormat()
    begin
        IF "Prod. Order No." = '' THEN BEGIN
            "Prod. Order StatusHideValue" := TRUE;
        END;
    end;
}

