/// <summary>
/// Page Eco Orders (ID 50275).
/// DTM 25042022 . Las Eco Orders son de Order Type = 6
/// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
/// </summary>
page 50275 "Eco Orders"
{

    Caption = 'Eco Orders';
    CardPageID = "Eco Order";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order"), "Order Type" = filter(Ecologia)); //DTM 25042022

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
                /// DTM 25-04-2022. Se quita este campo porque las Eco Orders no van ligadas a ordenes de produccion OPs  
                ///  field("Prod. Order No."; "Prod. Order No.")
                ///  {
                ///      Visible = false;
                ///      ApplicationArea = all;
                ///      Caption='Num. Orden Produccion';
                ///  }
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
        /// DTM 25-04-2022. Se quita este campo porque las Eco Orders no van ligadas a ordenes de produccion OPs  
        /// ProductionOrder: Record "Production Order";

        EcoOrder: Record "Maintenance Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Eco Orders (Order TYpe = 6)

    trigger OnInit()
    begin
        "Order Type" := "Order Type"::Ecologia;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Order Type" := "Order Type"::Ecologia;
    end;
}

