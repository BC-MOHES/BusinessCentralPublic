page 50140 "NEW Preparación Partidas 0"
{
    // 167 VCC 18.05.20: Creación page selección partida.
    // 222 VCC 13.11.20: Lookup para escoger partida.
    // 268 VCC 08.03.21: Nueva lista para seleccionar partida.

    Caption = 'PICKING';
    PromotedActionCategories = 'Picking Actions';
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Card;

    layout
    {
        area(content)
        {
            field(NoPartida; NoPartida)
            {
                Caption = 'Picking No.';
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                var
                    Cabpreparacionpartidas: Record 50063;
                begin
                    //-222
                    //-268
                    //IF PAGE.RUNMODAL(0,Cabpreparacionpartidas) = ACTION::LookupOK THEN
                    IF PAGE.RUNMODAL(50183, Cabpreparacionpartidas) = ACTION::LookupOK THEN
                        //+268
                        NoPartida := Cabpreparacionpartidas."Nº Partida";
                    //+222
                end;

                trigger OnValidate()
                var
                    PurchaseHeader: Record 38;
                    PartidaComponentes: Record 50065;
                    CabPartida: Record 50063;
                begin
                    IF NoPartida <> '' THEN BEGIN
                        IF NOT CabPartida.GET(NoPartida) THEN
                            ERROR(Text001, NoPartida);
                        /* PartidaComponentes.RESET;
                          PartidaComponentes.SETRANGE("Nº Partida",NoPartida);
                          IF PartidaComponentes.FINDSET THEN BEGIN
                            REPEAT
                            IF THEN
                              ERROR(Text002,NoPartida);
                            UNTIL PartidaComponentes.NEXT = 0;*/
                    END;

                end;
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
                        NEWPreparacionPartidas1: Page 50139;
                        NEWPreparacionPartidas2: Page 50176;
                        Cabpreparacionpartidas: Record 50063;
                    begin
                        IF NoPartida = '' THEN BEGIN
                            NEWPreparacionPartidas1.SetUsuario(g_codUsario);
                            NEWPreparacionPartidas1.LOOKUPMODE := TRUE;
                            NEWPreparacionPartidas1.RUN();
                        END ELSE BEGIN
                            Cabpreparacionpartidas.RESET;
                            Cabpreparacionpartidas.SETRANGE("Nº Partida", NoPartida);
                            if Cabpreparacionpartidas.FindSet() then begin
                                Cabpreparacionpartidas.Usuario := g_codUsario;
                                Cabpreparacionpartidas.modify;
                            end;
                            NEWPreparacionPartidas2.SetUsuario(g_codUsario);
                            NEWPreparacionPartidas2.LOOKUPMODE := TRUE;
                            NEWPreparacionPartidas2.SETTABLEVIEW := Cabpreparacionpartidas;
                            NEWPreparacionPartidas2.RUN();
                        END;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        IntroducirRFID: Page "Introducir RFID";
        UsuarioRFID: Record "Usuarios RFID";
        Text003_RFID: Label 'You are not authorized';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options: ';
        Text003: Label 'Process cancelled';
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
                        g_codUsario := ScannerPage.GetUsuario();

                    end;
                    if g_codUsario = '' then begin
                        Error(Text003);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);
                            g_codUsario := UsuarioRFID."User Name";
                        end
                        else
                            Error(Text004);
                    end
                    else begin
                        if g_codUsario = '' then
                            Error(Text004);
                    end;
                end;
            end
            else begin
                g_codUsario := UserId;
            end;
        end;
    end;

    var
        NoPartida: Code[20];
        Text001: Label 'Picking %1 does not exist.';
        Text002: Label 'Picking %1 is fully processed.';
        g_codUsario: Code[50];

    procedure GetNoPartida(): Code[20]
    begin
        EXIT(NoPartida);
    end;
}

