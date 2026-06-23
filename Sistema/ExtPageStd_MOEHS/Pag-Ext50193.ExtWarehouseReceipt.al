// 

pageextension 50193 "ExtWarehouseReceipt" extends "Warehouse Receipt"
{
    layout
    {

    }

    actions
    {
        modify("Post Receipt")
        {
            trigger OnBeforeAction()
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
            begin
                if UserSetup.GET(UserId) then begin
                    if UserSetup."Usuario de Servicio" then begin
                        //ENTRADA A TRAVÉS DE RFID
                        Options := Text000;
                        Selected := Dialog.StrMenu(Options, 1, Text002);
                        if Selected = 1 then begin
                            ScannerPage.SetConsumo(true);
                            if ScannerPage.RunModal() = Action::OK then begin
                                Rec."Usuario RFID" := ScannerPage.GetUsuario();
                                Rec.Modify();
                            end;
                            if Rec."Usuario RFID" = '' then begin
                                Error(Text003);
                            end;
                        end
                        else begin
                            if Selected = 2 then begin
                                //ENTRADA A TRAVÉS DE RFID
                                if IntroducirRFID.RunModal() = Action::OK then begin
                                    if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                        Error(Text003_RFID);

                                    Rec."Usuario RFID" := UsuarioRFID."User Name";
                                end
                                else
                                    Error(Text004);
                            end
                            else begin
                                if Rec."Usuario RFID" = '' then
                                    Error(Text004);
                            end;
                        end;
                    end;
                end;
            end;
        }
    }
}