/// <summary>
/// Page DestroyPAPIAPROB Order (ID 50270). 
/// DTM 08042022 . Las DestroyPAPIAPROB Orders son de Order Type = 5
/// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
/// </summary>
page 50270 "DestroyPAPIAPROB Order"
{
    Caption = 'Destroy PA/PI with Aproval Order';
    PageType = ListPlus;
    SourceTable = "Maintenance Order";
    SourceTableView = WHERE("Document Type" = FILTER("Maint. Order"), "Order Type" = FILTER(Destruccion)); //DTM 08042022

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
                    Editable = BoolOrden;
                    trigger OnValidate()
                    begin
                        BoolOrden := false;
                    end;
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
                    Editable = false;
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
                    Visible = BoolAcciones;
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
                    Visible = BoolAcciones;
                }

            }
            part(DestroyPAPIAPROBOrderLines; "DestroyPAPIAPROB Order Subform")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Document Type" = FIELD("Document Type");
                ApplicationArea = all;

            }

            /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
            /*
            group(Manufacturing)
            {
                Caption = 'Manufacturing';
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = true;
                    ApplicationArea = all;
                    Caption='Num. Orden Produccion';
                }
            }
            */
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
                /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
                /*
                action("&Prod. Order")
                {
                    Caption = '&Prod. Order';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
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

                    trigger OnAction()
                    var
                        ReserverItemJnlLine: Codeunit "Item Jnl. Line-Reserve";
                    begin
                        CurrPage.DestroyPAPIAPROBOrderLines.PAGE.GETRECORD(DestroyPAPIAPROBOrderLine);

                        ItemJnlLine.GET(DestroyPAPIAPROBOrderLine."Journal Template Name",
                                        DestroyPAPIAPROBOrderLine."Journal Batch Name",
                                        DestroyPAPIAPROBOrderLine."Journal Line No.");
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
                        Text001: Label 'You cannot register a destruction order if it is not approved';
                    begin
                        if "Order Description 2" <> 'QC' then begin
                            if Rec.Status = Rec.Status::Approved then
                                MaintenanceManagementMOEHS.PostMaintOrderWithConfirm(Rec)
                            else
                                Error(Text001);
                        end
                        else begin
                            MaintenanceManagementMOEHS.PostMaintOrderWithConfirm(Rec)
                        end;
                    end;

                }

                action("Solicitar Aprobar Orden")
                {
                    ApplicationArea = All;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = BoolAcciones;

                    trigger OnAction();
                    var
                        Text001: Label 'Can''t perform action if Order is in closed state';
                        Text002: Label 'You cannot relaunch the validation proposal';
                        ProductionStructureMgt: Codeunit 50001;
                        Text50000: Label 'Do you confirm that you wish to submit the request for approval? Once submitted, no changes can be made.';
                        Text50001: Label 'Do you confirm that you wish to resubmit the request for approval?';
                    begin
                        if Rec.Status = Rec.Status::Released then begin
                            if Confirm(Text50001, true) then begin
                                ProductionStructureMgt.SolicitarReAprobarOrdenDestruccion(Rec);
                            end;
                        end
                        else begin

                            if Confirm(Text50000, true) then begin

                                ProductionStructureMgt.SolicitarAprobarOrdenDestruccion(Rec);
                                Rec.Validate(Status, Rec.Status::Released);
                                Rec.Modify();
                            end;
                        end;

                    end;
                }

                action("Aprobar Orden")
                {
                    ApplicationArea = All;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = BoolAcciones;

                    trigger OnAction();
                    var
                        Text001: Label 'Can''t perform action if Order is in closed state';
                        ProductionStructureMgt: Codeunit 50001;
                        UserSetup: Record "User Setup";
                        ManufSetup: Record "Manufacturing Setup";
                        Text002: Label 'Not authorized to approve destruction orders';
                    begin
                        // if Rec.Status <> Rec.Status::Closed then begin
                        //     Rec.VALIDATE(Status, Rec.Status::Certified);
                        //     Rec.Modify();
                        //     ProductionStructureMgt.AprobarCertificarEstructura(Rec, NoPropuesta);
                        // end
                        // else
                        //     Error(Text001);

                        UserSetup.get(UserId);
                        UserSetup.CalcFields(Departamento);
                        ManufSetup.Get();
                        if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                            Error(Text002);


                        ProductionStructureMgt.AprobarOrdenDestruccion(Rec, NoPropuesta);
                        // Rec.VALIDATE(Status, Rec.Status::Approved);
                        // Rec.Modify();


                    end;
                }
                action("Rechazar Orden")
                {
                    ApplicationArea = All;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = BoolAcciones;

                    trigger OnAction();
                    var
                        Text001: Label 'Can''t perform action if Order is in closed state';
                        ProductionStructureMgt: Codeunit 50001;
                        UserSetup: Record "User Setup";
                        ManufSetup: Record "Manufacturing Setup";
                        Text002: Label 'No está autorizado para rechazar órdenes de destrucción';
                    begin
                        // if Rec.Status <> Rec.Status::Closed then begin
                        //     Rec.VALIDATE(Status, Rec.Status::"En edición");
                        //     Rec.Modify();
                        //     ProductionStructureMgt.RechazarCertificarEstructura(Rec, NoPropuesta);
                        // end
                        // else
                        //     Error(Text001);

                        UserSetup.get(UserId);
                        UserSetup.CalcFields(Departamento);
                        ManufSetup.Get();
                        if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                            Error(Text002);


                        ProductionStructureMgt.RechazarOrdenDestruccion(Rec, NoPropuesta);
                        // Rec.VALIDATE(Status, Rec.Status::Rejected);
                        // Rec.Modify();
                    end;
                }
            }


        }
    }

    var
        DestroyPAPIAPROBOrder: Record "Maintenance Order";
        DestroyPAPIAPROBOrderLine: Record "Maintenance Order Line";
        ItemJnlLine: Record "Item Journal Line";
        NoPropuesta: Code[20];
        BoolEditable: Boolean;
        BoolOrden: Boolean;
        BoolAcciones: Boolean;
        QCDept: Boolean;

    /// DTM 25042022. Se comenta toda vinculacion con Ordenes de Produccion porque las DestroyPAPIAPROB Orders no van ligadas a OPs
    /// ProductionOrder: Record "Production Order";

    // DTM 20220601 - PROD016 - Al entrar , se le asigna por defecto el tipo de Orden que le corresponde por ser del tipo Ordenes de Destroy Orders (Order TYpe = 5)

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
        "Order Type" := "Order Type"::Destruccion;
        BoolOrden := true;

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

            //COMPROBACIÓN SI ES USUARIO DE QC
            UserSetup.CalcFields(Departamento);
            ManufacturingSetup.Get();
            if UserSetup.Departamento = ManufacturingSetup."Approving QC Group" then begin
                QCDept := true;
                "Order Description 2" := 'QC';
            end
            else begin
                BoolAcciones := true;
            end;
        end;


        if Rec.status = Rec.status::Released then
            BoolEditable := false;

    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.status = Rec.status::Released then
            BoolEditable := false;
        if Rec."Document No." <> '' then
            BoolOrden := false;
    end;

    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     "Order Type" := "Order Type"::Destruccion;
    //     "Created-by" := UserId;
    //     BoolOrden := true;
    // end;

    trigger OnOpenPage()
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
        //COMPROBACIÓN SI ES USUARIO DE QC
        UserSetup.CalcFields(Departamento);
        ManufacturingSetup.Get();
        if UserSetup.Departamento <> ManufacturingSetup."Approving QC Group" then begin
            BoolAcciones := true;
        end;
    end;

    procedure SetNoPropuesta(NewNoPropuesta: Code[20])
    begin
        NoPropuesta := NewNoPropuesta;
    end;

    procedure SetVisibilityActions()
    begin
        BoolAcciones := true;
    end;


}

