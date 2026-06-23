/// <summary>
/// Page Ajustes Consumos Orders (ID 50257).
/// DTM 08042022 . Las Ajustes Consumos Orders son de Order Type = 3
/// </summary>
page 50257 "Ajustes Consumos Orders"
{

    Caption = 'Consumption Adjustment Orders';
    CardPageID = "Ajuste Consumo Order";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order"), "Order Type" = filter(Ajustes)); //DTM 08042022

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

        AjusteConsumoOrder: Record "Maintenance Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Ajustes de Consumo (Order TYpe = 3)

    trigger OnInit()
    begin
        "Order Type" := "Order Type"::Ajustes;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Order Type" := "Order Type"::Ajustes;
    end;
}

