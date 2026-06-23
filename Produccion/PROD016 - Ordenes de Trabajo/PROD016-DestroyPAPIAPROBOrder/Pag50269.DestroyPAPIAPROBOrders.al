/// <summary>
/// Page DestroyPAPIAPROB Orders (ID 50269).
/// DTM 08042022 . Las DestroyPAPIAPROB Orders son de Order Type = 5
/// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
/// </summary>
page 50269 "DestroyPAPIAPROB Orders"
{

    Caption = 'Destroy PA/PI with Aproval Orders';
    CardPageID = "DestroyPAPIAPROB Order";
    Editable = false;
    PageType = List;
    SourceTable = "Maintenance Order";
    SourceTableView = SORTING("Document Type", "Document No.") ORDER(ascending)
                      WHERE("Document Type" = CONST("Maint. Order"), "Order Type" = filter(Destruccion)); //DTM 08042022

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
                /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
                /*
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Visible = false;
                    ApplicationArea = all;
                    Caption='Num. Orden Produccion';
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
        /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
        /// ProductionOrder: Record "Production Order";

        DestroyPAPIAProbOrder: Record "Maintenance Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Destroy Orders (Order TYpe = 5)

    trigger OnInit()
    begin
        "Order Type" := "Order Type"::Destruccion;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Order Type" := "Order Type"::Destruccion;
    end;
}

