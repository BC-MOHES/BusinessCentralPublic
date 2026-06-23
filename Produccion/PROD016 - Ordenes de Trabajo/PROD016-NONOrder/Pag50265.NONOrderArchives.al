/// <summary>
/// Page NON Order Archives (ID 50265).
/// DTM 08042022 . Las NON Orders son de Order Type = 4
/// </summary>
page 50265 "NON Order Archives"
{

    Caption = 'Clean Order Archives';
    CardPageID = "Clean Order Archive";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order Archive"), "Order Type" = FILTER(NOenOPS)); //DTM 08042022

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
        NONOrder: Record "Maintenance Order";
}

