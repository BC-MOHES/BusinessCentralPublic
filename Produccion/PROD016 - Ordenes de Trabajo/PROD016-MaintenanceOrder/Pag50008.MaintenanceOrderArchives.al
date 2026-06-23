/// <summary>
/// Page Maintenance Order Archives (ID 50008).
/// DTM 07042022 . Las MERMAS son de Order Type = 1
/// </summary>
page 50008 "Maintenance Order Archives"
{

    Caption = 'Maintenance Order Archives';
    CardPageID = "Maintenance Order Archive";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order Archive"), "Order Type" = FILTER(Mantenimiento)); //DTM 07042022

    layout
    {
        area(content)
        {
            repeater(GroupName)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = all;
                }
                field(Status; Status)
                {
                    ApplicationArea = all;
                }
                field("Order Type"; "Order Type")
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
                field("Created-by"; "Created-by")
                {
                    ApplicationArea = all;
                }
                field("Approved-by"; "Approved-by")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Order Date"; "Order Date")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
            }
        }

    }

    actions
    {
        area(navigation)
        {

        }
    }

    var
        MaintenanceOrder: Record "Maintenance Order";
}

