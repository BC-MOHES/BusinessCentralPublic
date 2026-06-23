/// <summary>
/// Page Eco Order Archives (ID 50277).
/// DTM 25042022 . Las Eco Orders son de Order Type = 6
/// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
/// </summary>
page 50277 "Eco Order Archives"
{

    Caption = 'Eco Order Archives';
    CardPageID = "Eco Order Archive";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order Archive"), "Order Type" = FILTER(Ecologia)); //DTM 25042022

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
                /// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
                /*
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                */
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
        EcoOrder: Record "Maintenance Order";
}

