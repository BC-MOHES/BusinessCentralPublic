/// <summary>
/// Page Clean Order (ID 50252). 
/// DTM 08042022 . Las Clean Orders son de Order Type = 2
/// </summary>
page 50252 "Clean Order"
{
    Caption = 'Clean Order';
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order"), "Order Type" = FILTER(Limpieza)); //DTM 08042022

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
            part(MaintenanceLines; "Clean Order Subform")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                ApplicationArea = all;
            }
            // group(Manufacturing)
            // {
            //     Caption = 'Manufacturing';
            //     field("Prod. Order No."; "Prod. Order No.")
            //     {
            //         Editable = true;
            //         ApplicationArea = all;
            //         Caption = 'Num. Orden Produccion';
            //     }
            // }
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
                        CurrPage.MaintenanceLines.PAGE.GETRECORD(CleanOrderLine);

                        ItemJnlLine.GET(CleanOrderLine."Journal Template Name",
                                        CleanOrderLine."Journal Batch Name",
                                        CleanOrderLine."Journal Line No.");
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
        CleanOrder: Record "Maintenance Order";
        CleanOrderLine: Record "Maintenance Order Line";
        ItemJnlLine: Record "Item Journal Line";
        ProductionOrder: Record "Production Order";
        lbl_OrdProdNoExist: Label 'The Production Order number has not been reported.';

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Clean Orders (Order TYpe = 2)

    // trigger OnInit()
    // begin
    //     "Order Type" := "Order Type"::Limpieza;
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
        "Order Type" := "Order Type"::Limpieza;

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

