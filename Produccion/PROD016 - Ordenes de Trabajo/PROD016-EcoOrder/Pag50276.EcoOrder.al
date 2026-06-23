/// <summary>
/// Page Eco Order (ID 50276). 
/// DTM 25042022 . Las Eco Orders son de Order Type = 6
/// DTM 25042022. Se comenta todo lo que tenga relacion con las Ordenes de Produccion porque las Eco Orders no van ligadas a Ordenes de Produccion
/// </summary>
page 50276 "Eco Order"
{
    Caption = 'Eco Order';
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order"), "Order Type" = FILTER(Ecologia)); //DTM 25042022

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
                field("Order Type"; "Order Type")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Order Description"; "Order Description")
                {
                    ApplicationArea = all;
                }
                field("Order Description 2"; "Order Description 2")
                {
                    ApplicationArea = all;
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Created-by"; "Created-by")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Approved-by"; "Approved-by")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                }

            }
            part(EcoOrderLines; "Eco Order Subform")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                ApplicationArea = all;
            }
            /// DTM 25-04-2022. Se quita este grupo porque las Eco Orders no van ligadas a ordenes de produccion OPs   
            ///   group(Manufacturing)
            ///   {
            ///       Caption = 'Manufacturing';
            ///       field("Prod. Order No."; "Prod. Order No.")
            ///       {
            ///           Editable = true;
            ///           ApplicationArea = all;
            ///           Caption='Num. Orden Produccion';
            ///       }
            ///   }
        }
        area(factboxes)
        {

        }
    }

    actions
    {
        area(navigation)
        {
            group("O&rder")
            {
                Caption = 'O&rder';
                Image = "Order";
                separator(Separador)
                {
                }
                /// DTM 25-04-2022. Se quita este grupo porque las Eco Orders no van ligadas a ordenes de produccion OPs 
                /*
               action("&Prod. Order")
               {
                   Caption = '&Prod. Order';
                   Image = View;
                   Promoted = true;
                   PromotedCategory = Process;
                   ApplicationArea=All;
               }
               */
                separator(Separador2)
                {
                }

            }
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;

                action("Item &Tracking Lines")
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    ShortCutKey = 'Shift+Ctrl+I';
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ReserverItemJnlLine: Codeunit "Item Jnl. Line-Reserve";
                    begin
                        CurrPage.EcoOrderLines.PAGE.GETRECORD(EcoOrderLine);

                        ItemJnlLine.GET(EcoOrderLine."Journal Template Name",
                                        EcoOrderLine."Journal Batch Name",
                                        EcoOrderLine."Journal Line No.");
                        ReserverItemJnlLine.CallItemTracking(ItemJnlLine, false);
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                Image = Post;
                action("P&ost")
                {
                    Caption = 'P&ost';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        MaintenanceManagementMOEHS: Codeunit "Maintenance Management MOEHS";
                    begin
                        MaintenanceManagementMOEHS.PostMaintOrderWithConfirm(Rec);
                    end;

                }
            }

        }
    }

    var
        EcoOrder: Record "Maintenance Order";
        EcoOrderLine: Record "Maintenance Order Line";
        ItemJnlLine: Record "Item Journal Line";

    /// DTM 25-04-2022. Se quita este grupo porque las Eco Orders no van ligadas a ordenes de produccion OPs 
    /// ProductionOrder: Record "Production Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Eco Orders (Order TYpe = 6)

    // trigger OnInit()
    // begin
    //     "Order Type" := "Order Type"::Ecologia;
    //     "Created-by" := UserId;
    // end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        UserSetup: Record "User Setup";
        IntroducirRFID: Page "Introducir RFID";
        UsuarioRFID: Record "Usuarios RFID";
        Text003_RFID: Label 'You are not authorized to receive';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        Text003: Label 'Canceled process';
        Text004: Label 'You must validate yourself as a user';
        ManufacturingSetup: Record "Manufacturing Setup";
    begin
        "Order Type" := "Order Type"::Ecologia;

        //COMPROBACIÓN SI ES USUARIO DE SERVICIO
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        Rec."Created-by" := ScannerPage.GetUsuario();
                        //Rec.Modify();
                    end;
                    if Rec."Created-by" = '' then begin
                        Error(Text003);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);
                            Rec."Created-by" := UsuarioRFID."User Name";
                            //Rec.Modify();
                        end
                        else
                            Error(Text004);
                    end
                    else begin
                        if Rec."Created-by" = '' then
                            Error(Text004);
                    end;
                end;
            end
            else begin
                "Created-by" := UserId;
            end;
        end;
    end;
}

