/// <summary>
/// Page Maintenance Order (ID 50007). 
/// DTM 07042022 . Las MERMAS son de Order Type = 1
/// </summary>
page 50007 "Maintenance Order"
{
    Caption = 'Maintenance Order';
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order"), "Order Type" = FILTER(Mantenimiento)); //DTM 07042022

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
                    Visible = false;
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
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

            }
            part(MaintenanceLines; "Maintenance Order Subform")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                ApplicationArea = all;
            }
            group(Manufacturing)
            {
                Caption = 'Manufacturing';
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = true;
                    ApplicationArea = all;

                    trigger OnValidate()
                    var
                        ProdOrder: Record "Production Order";
                        CompanyInfo: Record "Company Information";
                        Text001: Label 'It can only be associated with a manufacturing or development type order.';
                        Text002: Label 'Can only be associated with a manufacturing type order';
                    begin
                        ProdOrder.Reset();
                        ProdOrder.SetRange("No.", "Prod. Order No.");
                        if ProdOrder.FindFirst() then begin
                            ProdOrder.CalcFields("Order Structure Type");
                            if ProdOrder."Order Structure Type" <> ProdOrder."Order Structure Type"::"Manufacturing Structure" then begin
                                if ProdOrder."Order Structure Type" <> ProdOrder."Order Structure Type"::"External Work Structure" then begin
                                    if ProdOrder."Order Structure Type" <> ProdOrder."Order Structure Type"::"Development Structure" then begin
                                        CompanyInfo.Reset();
                                        CompanyInfo.SetRange(Name, CompanyName);
                                        if CompanyInfo.FindFirst() then begin
                                            if CompanyInfo."Empresa I+D New" then begin
                                                if ProdOrder."Order Structure Type" <> ProdOrder."Order Structure Type"::"Development Structure" then
                                                    Error(Text001);
                                            end
                                            else
                                                Error(Text002);
                                        end;
                                    end;
                                end;

                            end;
                        end;
                    end;
                }
            }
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
                action("&Prod. Order")
                {
                    Caption = '&Prod. Order';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    //DTM . Para mostrar la orden de produccion asociada
                    trigger OnAction()
                    var
                        vbleTablaOP: record 5405; //tabla de Ordenes de Produccion 
                    begin
                        IF StrLen(Rec."Prod. Order No.") = 0 THEN begin
                            Error(lbl_OrdProdNoExist);
                        end
                        else begin
                            TestField(Rec."Prod. Order No.");

                            vbleTablaOP.Reset();
                            vbleTablaOP.SetRange("No.", "Prod. Order No.");
                            Rec.CalcFields("Order status");
                            //vbleTablaOP.Status := Rec."Order status";
                            case Rec."Order status" of
                                Rec."Order status"::Released:
                                    begin
                                        PAGE.RUNMODAL(PAGE::"Released Production Order", vbleTablaOP);
                                    end;
                                Rec."Order status"::Finished:
                                    begin
                                        PAGE.RUNMODAL(PAGE::"Finished Production Order", vbleTablaOP);
                                    end;
                                Rec."Order status"::"Firm Planned":
                                    begin
                                        PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", vbleTablaOP);
                                    end;
                                Rec."Order status"::Planned:
                                    begin
                                        PAGE.RUNMODAL(PAGE::"Planned Production Order", vbleTablaOP);
                                    end;
                                Rec."Order status"::Simulated:
                                    begin
                                        PAGE.RUNMODAL(PAGE::"Simulated Production Order", vbleTablaOP);
                                    end;
                            end;
                        end;
                    end;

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
                        CurrPage.MaintenanceLines.PAGE.GETRECORD(MaintenanceOrderLine);

                        ItemJnlLine.GET(MaintenanceOrderLine."Journal Template Name",
                                        MaintenanceOrderLine."Journal Batch Name",
                                        MaintenanceOrderLine."Journal Line No.");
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

                // action("Fecha Inicio Desde OP")
                // {
                //     Caption = 'Copiar la Fecha de Inicio desde la Orden de Produccion';
                //     Visible = false;
                //     ApplicationArea = All;

                //     trigger OnAction()
                //     var
                //         MaintenanceManagementMOEHS: Codeunit "Maintenance Management MOEHS";
                //     begin
                //         IF StrLen(Rec."Prod. Order No.") = 0 THEN begin
                //             Error(lbl_OrdProdNoExist);
                //         end
                //         else begin
                //             // 20220523 DTM . FALTA Codigo de CodeUnit 50007 que pasara VC a BC. Por eso esta comentado  
                //             // MaintenanceManagementMOEHS.TransferValuesFromProdOrder(Rec);  
                //         end;
                //     end;
                // }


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
                        LotInfo: Record "Lot No. Information";
                        MovReserva: Record 337;
                        Text001: Label 'The batch status of the tracking line must be in AVAILABLE status';
                    begin
                        IF StrLen(Rec."Prod. Order No.") = 0 THEN begin
                            Error(lbl_OrdProdNoExist);
                        end
                        else begin
                            // 20220523 DTM .
                            //COMPROBAR QUE EL LOTE UTILIZADO EN EL SGUIMIENTO TIENE ESTADO DISPONIBLE --> MEDIANTE TABLA 337 MOV. RESERVA
                            // CurrPage.MaintenanceLines.PAGE.GETRECORD(MaintenanceOrderLine);
                            // MovReserva.SetRange("Item No.", MaintenanceOrderLine."No.");
                            // MovReserva.SetRange("Location Code", MaintenanceOrderLine."Location Code");
                            // MovReserva.SetRange("Reservation Status", MovReserva."Reservation Status"::Prospect);
                            // MovReserva.SetRange("Source Type", 83);
                            // MovReserva.SetRange(Quantity, -MaintenanceOrderLine.Quantity);
                            // if MovReserva.FindLast() then begin
                            //     LotInfo.SetRange("Lot No.", MovReserva."Lot No.");
                            //     if LotInfo.FindFirst() then begin
                            //         if LotInfo.Status <> '2' then
                            //             Error(Text001);
                            //     end;
                            // end;
                            MaintenanceManagementMOEHS.PostMaintOrderWithConfirm(Rec);
                        end;
                    end;
                }
            }

        }
    }

    var
        MaintenanceOrder: Record "Maintenance Order";
        MaintenanceOrderLine: Record "Maintenance Order Line";
        ItemJnlLine: Record "Item Journal Line";
        ProductionOrder: Record "Production Order";

        lbl_OrdProdNoExist: Label 'The Production Order number has not been reported.';

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Mantenimiento (Order TYpe = 1)

    // trigger OnInit()
    // begin
    //     "Order Type" := "Order Type"::Mantenimiento;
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
        "Order Type" := "Order Type"::Mantenimiento;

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

