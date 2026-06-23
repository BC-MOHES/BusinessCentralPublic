pageextension 50191 "ExtFinishedProductionOrder" extends "Finished Production Order"
{
    layout
    {
        addlast(General)
        {
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
            }
            field("Order Structure Type"; "Order Structure Type")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addlast(Processing)
        {
            action("Registro pesadas OP")
            {
                Caption = 'OP Weighing record';
                Image = MachineCenterLoad;
                ApplicationArea = All;
                RunObject = Page "Registro Pesadas Producción";
                RunPageLink = "Nº OP" = field("No.");
                RunPageMode = View;
            }

            action("Reimprimir etiquetas Muestra")
            {
                ApplicationArea = All;
                Image = Print;
                Caption = 'Reprint sample labels';

                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                    ConsumosDisponibles: Page 50199;
                    ImprEtiqueta: Record "Impresion etiquetas";
                    PagImprEtiqueta: Page "Impresión Etiquetas";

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
                    //RFID

                    //solo se puede aprobar si perteneces a ese grupo de usuarios. QA --> PA, QC --> PI, MP, SUM
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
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
                    end;

                    ImprEtiqueta.Reset();
                    ImprEtiqueta.SetRange("No. producto", Rec."Source No.");
                    ImprEtiqueta.SetRange(Lote, Rec."Lot No.");
                    ImprEtiqueta.SetFilter(Formato, '%1', 'MUESTRA_*');
                    PagImprEtiqueta.SetTableView(ImprEtiqueta);
                    PagImprEtiqueta.SetViewMode();
                    PagImprEtiqueta.RunModal();
                end;
            }
        }
    }
}