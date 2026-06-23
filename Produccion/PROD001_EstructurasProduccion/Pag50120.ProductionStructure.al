page 50120 "Production Structure"
{

    Caption = 'Production Structure';
    PageType = Card;
    SourceTable = "Production Structure Header M";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Production Structure Type"; Rec."Production Structure Type")
                {
                    ToolTip = 'Specifies the value of the Production Structure Type field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Lot Size"; Rec."Lot Size")
                {
                    ToolTip = 'Specifies the value of the Lot Size field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field("New Production BOM"; Rec."New Production BOM")
                {
                    ToolTip = 'Specifies the value of the New Production BOM field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("New Routing"; Rec."New Routing")
                {
                    ToolTip = 'Specifies the value of the New Routing field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ToolTip = 'Specifies the value of the Last Date Modified field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the value of the Production BOM No. field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ToolTip = 'Specifies the value of the Production BOM Version Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Routing No."; Rec."Routing No.")
                {
                    ToolTip = 'Specifies the value of the Routing No. field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Routing Version Code"; Rec."Routing Version Code")
                {
                    ToolTip = 'Specifies the value of the Routing Version Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Estructura padre"; "Estructura padre")
                {
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field(Observaciones; Observaciones)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    Editable = LinesEditable;
                }
            }
            group("Variante Producción")
            {
                field("Production Variant"; Rec."Production Variant")
                {
                    ToolTip = 'Specifies the value of the Production Variant field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }

            }
            group(Líneas)
            {
                part("Production Structure Subform"; "Production Structure Subform")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "Document No." = FIELD("No.");
                    ApplicationArea = all;
                    Editable = LinesEditable;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Crear ord. prod.")
            {
                Image = Production;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Create prod. ord.';

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                begin
                    if Rec.Status <> Rec.Status::Closed then
                        ProductionStructureMgt.CreateProductionOrder(Rec, TRUE, FALSE)
                    else
                        Error(Text001);
                end;
            }
            action("Mostrar Orden Producción")
            {

                Image = ShowChart;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Show Production Order';

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                begin
                    if Rec.Status <> Rec.Status::Closed then
                        ProductionStructureMgt.ShowProductionOrder(Rec)
                    else
                        Error(Text001);
                end;
            }
            action("Solicitar certificar estructura")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Request to certify structure';

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                    Text50000: Label 'Do you confirm that you wish to submit the request for approval? Once submitted, no changes can be made.';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    Text003: Label 'Process cancelled';
                    Text004: Label 'You must validate yourself as a user';
                begin
                    //-->INTERNA007
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.StructureValidation() then
                                        Error(Text005_RFID);
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    if UsuarioServicio = false then begin
                                        Error(Text003);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Apto/a Estructuras Producción" then
                                                Error(Text005_RFID);
                                            UsuarioServicio := ScannerPage.UsuarioServicio();
                                        end;
                                    end
                                    else
                                        Error(Text004);
                                end
                                else begin

                                    Error(Text004);
                                end;
                            end;
                        end;
                    end;
                    //<--INTERNA007

                    if Rec.Status <> Rec.Status::Closed then begin
                        if Confirm(Text50000, true) then begin
                            ProductionStructureMgt.SolicitarCertificarEstructura(Rec);
                            Rec.VALIDATE(Status, Rec.Status::"En aprobación");
                            Rec.Modify();
                        end;
                    end
                    else
                        Error(Text001);
                end;
            }
            action("Aprobar certificar estructura")
            {
                Image = Approve;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Approve certify structure';

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                    CompanyInfo: Record "Company Information";
                begin
                    CompanyInfo.get();
                    if not CompanyInfo."Saltar aprobacion estructuras" then begin
                        if Rec.Status <> Rec.Status::Closed then begin

                            ProductionStructureMgt.AprobarCertificarEstructura(Rec, NoPropuesta);
                        end
                        else
                            Error(Text001);
                    end
                    else begin
                        if Rec.Status <> Rec.Status::Closed then begin
                            Rec.Validate(Status, Rec.Status::Certified);
                        end
                        else
                            Error(Text001);
                    end;
                end;
            }
            action("Rechazar certificar estructura")
            {
                Image = Cancel;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Reject to certify structure';
                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                    CompanyInfo: Record "Company Information";
                begin
                    CompanyInfo.get();
                    if not CompanyInfo."Saltar aprobacion estructuras" then begin
                        if Rec.Status <> Rec.Status::Closed then begin

                            ProductionStructureMgt.RechazarCertificarEstructura(Rec, NoPropuesta);
                        end
                        else
                            Error(Text001);
                    end
                    else begin
                        if Rec.Status <> Rec.Status::Closed then begin
                            Rec.Validate(Status, Rec.Status::"Under Development");
                        end
                        else
                            Error(Text001);
                    end;
                end;
            }
            action("Archivar versión")
            {
                image = Filed;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Archive version';

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    Text003: Label 'Process cancelled';
                    Text004: Label 'You must validate yourself as a user';
                begin
                    //-->INTERNA007
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.StructureValidation() then
                                        Error(Text005_RFID);
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                end;
                                if UsuarioServicio = false then begin
                                    Error(Text003);
                                end;
                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Apto/a Estructuras Producción" then
                                                Error(Text005_RFID);
                                            UsuarioServicio := ScannerPage.UsuarioServicio();
                                        end;
                                    end
                                    else
                                        Error(Text004);
                                end
                                else begin

                                    Error(Text004);
                                end;
                            end;
                        end;
                    end;
                    //<--INTERNA007

                    if Rec.Status <> Rec.Status::Closed then
                        ProductionStructureMgt.ArchivarVersion(Rec)
                    else
                        Error(Text001);
                end;
            }
            action("Lista de versiones")
            {
                Image = Versions;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'List of versions';

                trigger OnAction();
                begin
                    ProductionStructureMgt.MostrarVersiones(Rec);
                end;
            }
            action("Imprimir")
            {
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Print';

                trigger OnAction();
                begin
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Production Structure", true, true, Rec);
                end;
            }
            action("Abrir estructura")
            {
                Image = Open;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Open structure';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text000: Label 'Escanear con cámara, Escáner RFID';
                    Text003: Label '¿Seguro/a que desea abrir la estructura?';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[200];
                    Selected: Integer;
                    Text001: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    Text004: Label 'Process cancelled';
                    Text005: Label 'You must validate yourself as a user';
                begin
                    //-->INTERNA007
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.StructureValidation() then
                                        Error(Text005_RFID);
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    if UsuarioServicio = false then begin
                                        Error(Text004);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Apto/a Estructuras Producción" then
                                                Error(Text005_RFID);
                                            UsuarioServicio := ScannerPage.UsuarioServicio();
                                        end;
                                    end
                                    else
                                        Error(Text005);
                                end
                                else begin

                                    Error(Text005);
                                end;
                            end;
                        end;
                    end;
                    //<--INTERNA007

                    //CREAR VERSIÓN ARCHIVADA
                    // UserSetup.get(UserId);
                    // UserSetup.CalcFields(Departamento);
                    // ManufSetup.Get();
                    // if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                    //     Error('No está autorizado para aprobar estructuras de producción');
                    if Dialog.Confirm(Text003) then begin

                        if Rec.Status = Rec.Status::Certified then
                            ProductionStructureMgt.ArchivarVersion(Rec);
                        //CAMBIAR ESTADO DE ESTRUCTURA DE PRODUCCIÓN
                        Rec.Status := Status::"Under Development";
                        LinesEditable := True;
                        Rec.Modify();
                    end;
                end;
            }

            action("Cerrar estructura")
            {
                Image = Open;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Close Structure';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    Text004: Label 'Process cancelled';
                    Text005: Label 'You must validate yourself as a user';
                    Text006: Label 'Not authorized to approve production structures';
                begin
                    //-->INTERNA007
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.StructureValidation() then
                                        Error(Text005_RFID);
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    if UsuarioServicio = false then begin
                                        Error(Text004);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Apto/a Estructuras Producción" then
                                                Error(Text005_RFID);
                                            UsuarioServicio := ScannerPage.UsuarioServicio();
                                        end;
                                    end
                                    else
                                        Error(Text005);
                                end
                                else begin

                                    Error(Text005);
                                end;
                            end;
                        end;
                    end;
                    //<--INTERNA007

                    UserSetup.get(UserId);
                    UserSetup.CalcFields(Departamento);
                    ManufSetup.Get();
                    if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                        Error(Text006);
                    Rec.Status := Status::Closed;
                    LinesEditable := false;
                    Rec.Modify();
                end;
            }

        }
    }
    //variables globales
    var
        g_blnEditable: Boolean;
        ProductionStructureMgt: codeunit "Production Structure Mgt.";
        LinesEditable: Boolean;
        NoPropuesta: Code[20];

    //triggers
    trigger OnOpenPage();
    begin
        g_blnEditable := TRUE;
        LinesEditable := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        if Status = Status::Certified then
            LinesEditable := False;
        if Status = Status::"En aprobación" then
            LinesEditable := False;
    end;

    //funciones
    procedure SetNoPropuesta(NewNoPropuesta: Code[20])
    begin
        NoPropuesta := NewNoPropuesta;
    end;
}
