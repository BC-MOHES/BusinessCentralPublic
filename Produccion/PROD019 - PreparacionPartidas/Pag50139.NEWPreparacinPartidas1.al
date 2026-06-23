page 50139 "NEW Preparación Partidas 1"
{
    // 167 12.05.20 VCC: Nuevo circuito preparación de partidas.
    // 245 05.02.21 VCC: Asognar Nº partida a la OP.

    Caption = 'Released Production Orders';
    PromotedActionCategories = 'Picking Actions';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = 5405;
    SourceTableView = WHERE(Status = CONST(Released), "Order Structure Type" = Const("Manufacturing Structure"));

    layout
    {
        area(content)
        {
            repeater(Repeater1)
            {
                field("No."; "No.")
                {
                    Lookup = false;
                    ToolTip = 'Specifies the number of the production order.';
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies the description of the production order.';
                    ApplicationArea = All;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        //MOEHS UPGRADE
                    end;
                }
                field("Source No."; "Source No.")
                {
                    ToolTip = 'Specifies the source number of the production order.';
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Starting Date"; "Starting Date")
                {
                    ToolTip = 'Specifies the starting date of the production order.';
                    ApplicationArea = All;
                }
                field("Starting Time"; "Starting Time")
                {
                    ToolTip = 'Specifies the starting time of the production order.';
                    Visible = false;
                }
                field("Routing No."; "Routing No.")
                {
                    ToolTip = 'Specifies the routing number used for this production order.';
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies how many units of the item or the family to produce (production quantity).';
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for the dimension associated with the production order.';
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for the dimension associated with the production order.';
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location code to which you want to post the finished product from this production order.';
                    Visible = false;
                }
                field("Ending Time"; "Ending Time")
                {
                    ToolTip = 'Specifies the ending time of the production order.';
                    Visible = false;
                }
                field("Ending Date"; "Ending Date")
                {
                    ToolTip = 'Specifies the ending date of the production order.';
                    ApplicationArea = All;
                }
                field("Due Date"; "Due Date")
                {
                    ToolTip = 'Specifies the due date of the production order.';
                    ApplicationArea = All;
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    ToolTip = 'Specifies the ID of the user who is responsible for the document.';
                    ApplicationArea = All;
                }
                field("Finished Date"; "Finished Date")
                {
                    ToolTip = 'Specifies the actual finishing date of a finished production order.';
                    Visible = false;
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies the status of the production order.';
                    ApplicationArea = All;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies the search description.';
                    ApplicationArea = All;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the production order card was last modified.';
                    Visible = false;
                }
                field("Bin Code"; "Bin Code")
                {
                    ToolTip = 'Specifies a bin to which you want to post the finished items.';
                    Visible = false;
                }

                field("Nº Partida"; "Nº Partida")
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(Aceptar)
                {
                    Caption = 'Accept';
                    Image = NextSet;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ProductionOrder: Record 5405;
                        CabeceraPartida: Record 50063;
                        PartidasOP: Record 50064;
                        Text001: Label 'Production Order %1 has no lot, therefore cannot be prepared';
                        Text002: Label 'Picking %1 already exists for Production Order %2';
                    begin
                        CurrPage.SETSELECTIONFILTER(ProductionOrder);

                        //CONTROL Nº LOTE EN OP PARA PODER CONTINUAR
                        if ProductionOrder.FindSet() then begin
                            repeat
                                if ProductionOrder."Lot No." = '' then
                                    Error(Text001, ProductionOrder."No.");
                            until ProductionOrder.Next() = 0;
                        end;

                        //crear Ficha partida
                        CabeceraPartida.INIT;
                        CabeceraPartida."Nº Partida" := '';
                        CabeceraPartida.INSERT(TRUE);
                        if g_codUsuario <> '' then begin
                            CabeceraPartida.Usuario := g_codUsuario;
                            CabeceraPartida.Modify();
                        end;

                        //recorrer OP's
                        IF ProductionOrder.FINDSET THEN BEGIN
                            REPEAT
                                //mirar si esa OP ya está en otra partida.
                                PartidasOP.RESET;
                                PartidasOP.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                                IF PartidasOP.FINDFIRST THEN
                                    ERROR(STRSUBSTNO(Text002, PartidasOP."Nº Partida", PartidasOP."Prod. Order No."));
                                PartidasOP.INIT;
                                PartidasOP."Nº Partida" := CabeceraPartida."Nº Partida";
                                PartidasOP."Prod. Order No." := ProductionOrder."No.";
                                PartidasOP.INSERT;
                                //-245
                                ProductionOrder."Nº Partida" := CabeceraPartida."Nº Partida";
                                ProductionOrder.MODIFY;
                            //+245
                            UNTIL ProductionOrder.NEXT = 0;
                        END;

                        COMMIT;

                        //Ejecutar page
                        PAGE.RUNMODAL(50176, CabeceraPartida);
                    end;
                }
            }
        }
    }

    var
        ProductionOrder: Record 5405;
        g_codUsuario: code[50];

    procedure SetUsuario(codUsuario: code[20])
    begin
        g_codUsuario := codUsuario;
    end;
}

