page 50123 "Archive Production Structure"
{

    Caption = 'Archive Production Structure';
    PageType = Card;
    SourceTable = "Archive Prod. Structure Header";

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
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the value of the Version No. field.';
                    ApplicationArea = All;
                }
                field("Production Structure Type"; Rec."Production Structure Type")
                {
                    ToolTip = 'Specifies the value of the Production Structure Type field.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field("Lot Size"; Rec."Lot Size")
                {
                    ToolTip = 'Specifies the value of the Lot Size field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field("New Production BOM"; Rec."New Production BOM")
                {
                    ToolTip = 'Specifies the value of the New Production BOM field.';
                    ApplicationArea = All;
                }
                field("New Routing"; Rec."New Routing")
                {
                    ToolTip = 'Specifies the value of the New Routing field.';
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                    ApplicationArea = All;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ToolTip = 'Specifies the value of the Last Date Modified field.';
                    ApplicationArea = All;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the value of the Production BOM No. field.';
                    ApplicationArea = All;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ToolTip = 'Specifies the value of the Production BOM Version Code field.';
                    ApplicationArea = All;
                }
                field("Routing No."; Rec."Routing No.")
                {
                    ToolTip = 'Specifies the value of the Routing No. field.';
                    ApplicationArea = All;
                }
                field("Routing Version Code"; Rec."Routing Version Code")
                {
                    ToolTip = 'Specifies the value of the Routing Version Code field.';
                    ApplicationArea = All;
                }
                field(Observaciones; Observaciones)
                {
                    ApplicationArea = All;
                }
            }
            group("Variante Producción")
            {
                field("Production Variant"; Rec."Production Variant")
                {
                    ToolTip = 'Specifies the value of the Production Variant field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
            }
            group(Líneas)
            {
                part("Archive Prod. Struc. Subform"; "Archive Prod. Struc. Subform")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "Document No." = FIELD("No."), "Version No." = FIELD("Version No.");
                    ApplicationArea = All;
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
                ApplicationArea = All;
                Image = Production;
                Visible = ActionVisibility2;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Create Prod. Order';

                trigger OnAction();
                var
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
                                        Error('Canceled process');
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
                                        Error('You must validate yourself as a user');
                                end
                                else begin

                                    Error('You must validate yourself as a user');
                                end;
                            end;
                        end;
                    end;
                    //<--INTERNA007

                    //CREAR SOLICITUD DE CREACIÓN DE OP DESDE VERSIÓN
                    ProductionStructureMgt.SolicitarCrearOP(Rec);
                    Message('Approval has been requested from QA to create the archived OP');
                    //APROBACIÓN DE QA
                    //CREACIÓN AUTOMÁTICA DE LA OP
                    //ProductionStructureMgt.CreateProductionOrderArchive(Rec, TRUE, FALSE);
                end;
            }
            action("Mostrar Orden Producción")
            {
                ApplicationArea = All;
                Visible = ActionVisibility2;
                Image = ShowSelected;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Show Production Order';

                trigger OnAction();
                begin
                    //ProductionStructureMgt.ShowProductionOrder(Rec);
                end;
            }
            action("Aprobar versión")
            {
                ApplicationArea = All;
                Image = Approve;
                Visible = ActionVisibility;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Approve version';


                trigger OnAction()
                var
                    Email_Usuario: Text[100];
                begin
                    //CREA DIRECTAMENTE LA OP CON LOS DATOS CORRESPONDIENTES --> TAMBIÉN ENVÍA MAIL
                    Email_Usuario := ProductionStructureMgt.AprobarCertificarEstructuraArchivada(Rec, NoPropuesta);
                    ProductionStructureMgt.CreateProductionOrderArchive(Rec, FALSE, FALSE, Email_Usuario);
                end;
            }
            action("Rechazar versión")
            {
                ApplicationArea = All;
                Image = Cancel;
                Visible = ActionVisibility;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Reject version';

                trigger OnAction()
                begin
                    //SE ACTUALIZA LA SOLICITUD Y SE ENVÍA UN MAIL --> LA ESTRUCTURA QUEDA IGUAL
                    ProductionStructureMgt.RechazarCertificarEstructuraArchivada(Rec, NoPropuesta);
                end;
            }
        }
    }
    //variables globales
    var
        g_blnEditable: Boolean;
        ActionVisibility: Boolean;
        ActionVisibility2: Boolean;
        BoolActions: Boolean;
        NoPropuesta: Code[20];
        ProductionStructureMgt: codeunit "Production Structure Mgt.";

    //triggers
    trigger OnOpenPage();
    begin
        g_blnEditable := TRUE;
        if BoolActions then begin
            ActionVisibility := true;
            ActionVisibility2 := false;
        end
        else begin
            ActionVisibility := false;
            ActionVisibility2 := true;
        end;

    end;

    //funciones
    procedure SetVisibility(NewNoPropuesta: Code[20])
    begin
        BoolActions := true;
        NoPropuesta := NewNoPropuesta;
    end;
}
