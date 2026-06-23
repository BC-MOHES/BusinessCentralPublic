page 50127 "Impresión Etiquetas"
{
    ApplicationArea = All;
    Caption = 'Impresión Etiquetas';
    PageType = List;
    SourceTable = "Impresion etiquetas";
    UsageCategory = Lists;
    //Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {

                field("No. impresion"; "No. impresion")
                {
                    ApplicationArea = All;
                }
                field("No. producto"; "No. producto")
                {
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }
                field(Lote; Lote)
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("No. etiqueta"; "No. etiqueta")
                {
                    ApplicationArea = All;
                }
                field(Impresa; Impresa)
                {
                    ApplicationArea = All;
                }
                field(Formato; Formato)
                {
                    ApplicationArea = All;
                }
                field(Descripcion; Descripcion)
                {
                    ApplicationArea = All;
                }
                field("Total etiquetas"; "Total etiquetas")
                {
                    ApplicationArea = All;
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                }
                field(TextEtiqueta; TextEtiqueta)
                {
                    Caption = 'TextEtiqueta';
                    ApplicationArea = All;
                }
                field(TextMuestra; TextMuestra)
                {
                    Caption = 'TextMuestra';
                    ApplicationArea = All;
                }
                field(Variante; Variante)
                {
                    Caption = 'Variante';
                    ApplicationArea = All;
                }
                field(OP; OP)
                {
                    Caption = 'OP';
                    ApplicationArea = All;
                }
                field("Posición OP"; "Posición OP")
                {
                    Caption = 'Posición OP';
                    ApplicationArea = All;
                }
                field("Nº pedido venta"; "Nº pedido venta")
                {
                    Caption = 'Nº pedido venta';
                    Description = '150';
                    ApplicationArea = All;
                }
                field(Destino; Destino)
                {
                    Caption = 'Destino';
                    Description = '150';
                    ApplicationArea = All;
                }
                field(Empresa; Empresa)
                {
                    Caption = 'Empresa';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Dirección empresa"; "Dirección empresa")
                {
                    Caption = 'Direccion empresa';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Dirección envío"; "Dirección envío")
                {
                    Caption = 'Dirección envío';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Telefono empresa"; "Telefono empresa")
                {
                    Caption = 'Telefono empresa';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Texto producto ADR ENU"; "Texto producto ADR ENU")
                {
                    Caption = 'Texto producto ADR ENU';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Texto producto ADR ESP"; "Texto producto ADR ESP")
                {
                    Caption = 'Texto producto ADR ESP';
                    Description = '150';
                    ApplicationArea = All;
                }
                field(Peso; Peso)
                {
                    Caption = 'Peso';
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Retest Date"; "Retest Date")
                {
                    Caption = 'Fecha Retest';
                    ApplicationArea = All;
                }
                field("Mov Date"; "Mov Date")
                {
                    Caption = 'Fecha Mov';
                    ApplicationArea = All;
                }
                field("Nº solicitud reimpresión"; "Nº solicitud reimpresión")
                {
                    Description = '159';
                    ApplicationArea = All;
                }
                field("Telefono destino"; "Telefono destino")
                {
                    Description = '150';
                    ApplicationArea = All;
                }
                field("Peso Total"; "Peso Total")
                {
                    Description = '150';
                    ApplicationArea = All;
                }
                field(USA; USA)
                {
                    ApplicationArea = All;
                }
                field("Texto USA"; "Texto USA")
                {
                    ApplicationArea = All;
                }
                field("Código barras"; "Código barras")
                {
                    ApplicationArea = All;
                }
                field(Image; Image)
                {
                    ApplicationArea = All;
                }
                field(Letra; Letra)
                {
                    ApplicationArea = All;
                }
                field(Homologacion; Homologacion)
                {
                    ApplicationArea = All;
                }
                field("QR Code"; "QR Code")
                {
                    ApplicationArea = All;
                }
                field(Printer; Printer)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Cambio estado impresa")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Visible = VisibleIT;

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Impresion etiquetas";
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            if ImprEtiquetas.Impresa = true then
                                ImprEtiquetas.Impresa := false
                            else
                                ImprEtiquetas.Impresa := true;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
            action("Reimprimir etiqueta")
            {
                //ACCIÓN PARA REIMPRIMIR ETIQUETAS
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Impresion etiquetas";

                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Recover from OP weighings';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose the state to change to:';
                    TextOptions: Text;
                    LotSerialStatus: Record "Lot-/ Serial No. Status";
                    AuxPesoNeto: Decimal;
                    aux: Integer;
                    cod50000: Codeunit 50000;
                    UserSetup: Record "User Setup";
                    UserGroup: Record "User Group MOEHS";
                    Item: Record Item;
                    LotInfo: Record "Lot No. Information";
                    MyInteger: Integer;
                    Aux1: Integer;
                    Text003: Label 'You cannot change the batch status because the product classification is %1 and you belong to the department of %2';

                    Options_RFID: Text[80];
                    Selected_RFID: Integer;
                    Text000_RFID: Label 'Scan with camera, RFID scanner';
                    Text001_RFID: Label 'You selected option %1.';
                    Text002_RFID: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options_1: Text[80];
                    Selected_1: Integer;
                    Text000_1: Label 'Scan with camera, RFID scanner';
                    Text001_1: Label 'You selected option %1.';
                    Text002_1: Label 'Choose one of the options:';
                    Text004: Label 'You must validate yourself as a user';
                    Text005: Label 'You cannot reprint labels.';
                begin
                    //solo se puede aprobar si perteneces a ese grupo de usuarios. QA --> PA, QC --> PI, MP, SUM
                    if UserSetup.GET(UserId) then begin
                        //ENTRADA A TRAVÉS DE RFID
                        Options := Text000_1;
                        Selected := Dialog.StrMenu(Options, 1, Text002_1);
                        if Selected = 1 then begin
                            ScannerPage.SetConsumo(true);
                            if ScannerPage.RunModal() = Action::OK then begin
                                UsuarioServicio := ScannerPage.UsuarioServicio();
                                UsuarioRFID := ScannerPage.GetUsuarioRFID();
                                if not UsuarioRFID."Apto/a Reimprimir Etiquetas" then
                                    Error(Text005);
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
                                        Error(Text003_RFID);

                                    UsuarioServicio := true;
                                    if not UsuarioRFID."Apto/a Reimprimir Etiquetas" then
                                        Error(Text005);
                                end
                                else
                                    Error(Text004);
                            end
                            else begin
                                if UsuarioServicio = false then
                                    Error(Text004);
                            end;
                        end;
                    end;

                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            ImprEtiquetas.Impresa := false;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        VisibleIT: Boolean;

    trigger OnOpenPage()
    var
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            VisibleIT := true;


    end;

    procedure SetSelection(var ImprEtiq: Record "Impresion etiquetas")
    begin
        CurrPage.SetSelectionFilter(ImprEtiq);
    end;

    procedure SetViewMode()
    begin
        CurrPage.Editable(false);
    end;

    procedure GetSelectedIDs(): List of [Integer]
    var
        RecSelected: Record "Impresion etiquetas";
        Result: List of [Integer];
    begin
        CurrPage.SetSelectionFilter(RecSelected);

        if RecSelected.FindSet() then begin
            repeat
                Result.Add(RecSelected."No. impresion");
            until RecSelected.Next() = 0;
        end;

        exit(Result);
    end;
}