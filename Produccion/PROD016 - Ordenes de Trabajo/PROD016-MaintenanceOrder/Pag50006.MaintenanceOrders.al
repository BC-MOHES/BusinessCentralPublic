/// <summary>
/// Page Maintenance Orders (ID 50006).
/// DTM 07042022 . Las MERMAS son de Order Type = 1
/// </summary>
page 50006 "Maintenance Orders"
{

    Caption = 'Maintenance Orders';
    CardPageID = "Maintenance Order";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order"), "Order Type" = filter(Mantenimiento)); //DTM 07042022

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
        ProductionOrder: Record "Production Order";

        MaintenanceOrder: Record "Maintenance Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Mantenimiento (Order TYpe = 1)

    trigger OnInit()
    begin
        "Order Type" := "Order Type"::Mantenimiento;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Order Type" := "Order Type"::Mantenimiento;
    end;
}

