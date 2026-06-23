page 50082 Salas
{
    Caption = 'Salas';
    PageType = List;
    SourceTable = Salas;
    UsageCategory = Lists;
    // ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Sala; Sala)
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field(Empresa; Empresa)
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Último producto"; "Último producto")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Último Lote"; "Último Lote")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Último producto descripción"; "Último producto descripción")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Fecha último muestreo"; "Fecha último muestreo")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                field("Hora último muestreo"; "Hora último muestreo")
                {
                    ApplicationArea = All;
                    Editable = EditableChangeStatus;
                }
                //CAMPOS FRECUENCIA LIMPIEZA
                field("Frec Suelo"; "Frec Suelo")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza suelo (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Suelo"; "Ult Fecha Suelo")
                {
                    ApplicationArea = All;
                    Caption = 'Última fecha limpieza periódica suelo';
                    Editable = EditableChangeStatus;
                }
                field("Frec Superficies Horizontales"; "Frec Superficies Horizontales")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza superficies horizontales (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Superficies Horiz"; "Ult Fecha Superficies Horiz")
                {
                    ApplicationArea = All;
                    Caption = 'Última fecha limpieza periódica superficies horizontales';
                    Editable = EditableChangeStatus;
                }
                field("Frec Tubo Extraccion"; "Frec Tubo Extraccion")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza tubo extracción (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Tubo Extraccion"; "Ult Fecha Tubo Extraccion")
                {
                    ApplicationArea = All;
                    Caption = 'Última fecha limpieza periódica tubo extracción';
                    Editable = EditableChangeStatus;
                }
                field("Frec Filtro Extraccion"; "Frec Filtro Extraccion")
                {
                    ApplicationArea = All;
                    Caption = 'Filter extraction cleaning frequency (days)';
                    Visible = false;
                }
                field("Ult Fecha Filtro Extraccion"; "Ult Fecha Filtro Extraccion")
                {
                    ApplicationArea = All;
                    Caption = 'Last filter extraction cleaning date';
                    Visible = false;
                }
                field("Frec Parades y Techos"; "Frec Parades y Techos")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza paredes y techos (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Parades y Techos"; "Ult Fecha Parades y Techos")
                {
                    ApplicationArea = All;
                    Caption = 'Última limpieza periódica paredes y techos';
                    Editable = EditableChangeStatus;
                }
                field("Frec Cristales"; "Frec Cristales")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza cristales (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Cristales"; "Ult Fecha Cristales")
                {
                    ApplicationArea = All;
                    Caption = 'Última limpieza periódica cristales';
                    Editable = EditableChangeStatus;
                }
                field("Frec Zona Pesajes"; "Frec Zona Pesajes")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza zona pesajes (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Zona Pesajes"; "Ult Fecha Zona Pesajes")
                {
                    ApplicationArea = All;
                    Caption = 'Última fecha limpieza periódica zona pesajes';
                    Editable = EditableChangeStatus;
                }
                field("Frec Mesa de Utensilios"; "Frec Mesa de Utensilios")
                {
                    ApplicationArea = All;
                    Caption = 'Frecuencia limpieza utensilios (días)';
                    Editable = EditableChangeStatus;
                }
                field("Ult Fecha Mesa de Utensilios"; "Ult Fecha Mesa de Utensilios")
                {
                    ApplicationArea = All;
                    Caption = 'Última fecha limpieza periódica utensilios';
                    Editable = EditableChangeStatus;
                }
                field(Estado; Estado)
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
            action("Cambiar fecha y frecuencia")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeDate;
                Caption = 'Change Date and Frequency';

                trigger OnAction()
                var
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Options2: Text[2048];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    NombreUsuario: Text;
                    RFID: Code[30];
                    Text003: Label 'You must validate yourself as a user';
                    Text004: Label 'You cannot change the cleaning schedule of the rooms';
                    RFID_User: Record "Usuarios RFID";

                    MyInteger: Integer;
                    MyInteger2: Integer;
                    MyInteger3: Integer;
                    Miscelanea: Record "Miscelánea códigos";
                    MiscCount: Integer;
                    EtiqCount: Integer;
                    Text005: Label 'Canceled process';

                    PagFiltro: Page "Fecha Retest";
                    ItemSeleccionado: Code[20];

                    CabSol: Record "Cab. solicitud aprobación QA";
                    LinSol: Record "Lin. solicitud aprobación QA";
                    Cod50000: Codeunit 50000;
                    Contador: Integer;
                    Text006: Label 'Calendar change request sent';
                    Text007: Label 'Process canceled';
                    Salas: Record Salas;
                    Text008: Label 'Request sent to QA';
                begin
                    //COMPROBACIÓN SI ES USUARIO VÁLIDO PARA HACER EL CAMBIO
                    if UserSetup.GET(UserId()) then begin

                        //ENTRADA A TRAVÉS DE RFID
                        Options := Text000;
                        Selected := Dialog.StrMenu(Options, 1, Text002);
                        if Selected = 1 then begin

                            if ScannerPage.RunModal() = Action::OK then begin
                                UsuarioServicio := ScannerPage.UsuarioServicio();
                                NombreUsuario := ScannerPage.GetUsuario();
                                RFID := ScannerPage.GetRFID();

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
                                        Error(Text003_RFID);
                                    RFID := IntroducirRFID.GetRFID();


                                end
                                else
                                    Error(Text003);
                            end
                            else begin

                                Error(Text003);
                            end;
                        end;

                        RFID_User.Reset();
                        if RFID_User.Get(RFID) then begin
                            if not RFID_User."Apto/a Cambio Calendario" then
                                Error(Text004);
                        end;
                    end;
                    //MOSTRAR LISTA CON LOS POSIBLES COMPONENTES A CAMBIAR LA FECHA
                    //SELECCIÓN SALA MUESTREO
                    MyInteger2 := 1;
                    Miscelanea.Reset();
                    Miscelanea.SetRange(Tipo, Miscelanea.Tipo::"Limpieza salas");
                    if Miscelanea.FindSet() then begin
                        MiscCount := Miscelanea.Count;
                        repeat
                            if MyInteger2 = MiscCount then
                                Options2 := Options2 + Miscelanea."Descripción"
                            else
                                Options2 := Options2 + Miscelanea."Descripción" + ', ';
                            MyInteger2 += 1;
                        until Miscelanea.Next() = 0;
                    end;

                    MyInteger := 1;
                    Selected := Dialog.StrMenu(Options2, MyInteger, Text002);

                    Miscelanea.Reset();
                    MyInteger2 := 1;

                    if Selected = 0 then
                        Error(Text005);

                    Miscelanea.SetRange(Tipo, Miscelanea.Tipo::"Limpieza salas");
                    if Miscelanea.FindSet() then begin
                        repeat
                            if Selected = MyInteger2 then begin
                                //EN MISCELANEA TENEMOS EL CÓDIGO DEL CAMPO QUE QUEREMOS CAMBIAR --> PÁGINA PARA COGER ESO Y CAMBIARLO
                                ItemSeleccionado := Miscelanea."Código";
                                PagFiltro.SetVisibilitySalasUno();
                                if PagFiltro.RunModal() = Action::OK then begin
                                    //ENVIAR MAIL A QA PARA QUE APRUEBE/RECHACE CAMBIO
                                    CabSol.Init();
                                    CabSol.No := '';
                                    //CabSol.Observations := MotivoCambio;
                                    CabSol.Insert(true);
                                    Contador := 10000;


                                    LinSol.Reset();
                                    LinSol.Init();
                                    LinSol.No := CabSol.No;
                                    LinSol."Nº línea" := Contador;
                                    LinSol."Type Line" := LinSol."Type Line"::"Change Calendar";
                                    LinSol."Frecuencia Limpieza" := PagFiltro.GetFrecLimpieza();
                                    LinSol."Fecha Ultima Limpieza" := PagFiltro.GetFechaLimpieza();
                                    LinSol.Elemento := Miscelanea."Descripción";
                                    LinSol."Cod Miscelanea Limpieza" := ItemSeleccionado;
                                    CurrPage.SetSelectionFilter(Salas);
                                    if Salas.FindFirst() then
                                        LinSol.Sala := Salas.Sala;
                                    LinSol.Insert(true);

                                    Cod50000.LanzarPropuestaQA(CabSol);
                                    Message(Text008);
                                end
                                else begin
                                    Error(Text007);
                                end;

                            end;

                            MyInteger2 += 1;
                        until Miscelanea.Next() = 0;
                    end;

                end;
            }

            action("Cambiar fecha y frecuencia todos")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeDate;
                Caption = 'Change ALL Date and Frequency';
                Visible = false;

                trigger OnAction()
                var
                    PagFiltros: Page "Fecha Retest";
                    Text001: Label 'Process cancelled';
                    Salas: Record Salas;
                    CabSol: Record "Cab. solicitud aprobación QA";
                    LinSol: Record "Lin. solicitud aprobación QA";
                    Cod50000: Codeunit 50000;
                    Contador: Integer;
                    Text002: Label 'Calendar change request sent';
                begin
                    CurrPage.SetSelectionFilter(Salas);
                    if Salas.FindFirst() then begin
                        PagFiltros.SetVisibilitySalas();
                        PagFiltros.SetSuelo(Salas."Frec Suelo", Salas."Ult Fecha Suelo");
                        PagFiltros.SetSuperficies(Salas."Frec Superficies Horizontales", Salas."Ult Fecha Superficies Horiz");
                        PagFiltros.SetTubo(Salas."Frec Tubo Extraccion", Salas."Ult Fecha Tubo Extraccion");
                        PagFiltros.SetFiltro(Salas."Frec Filtro Extraccion", Salas."Ult Fecha Filtro Extraccion");
                        PagFiltros.SetParedes(Salas."Frec Parades y Techos", Salas."Ult Fecha Parades y Techos");
                        PagFiltros.SetCristales(Rec."Frec Cristales", Salas."Ult Fecha Cristales");
                        PagFiltros.SetPesaje(Salas."Frec Zona Pesajes", Salas."Ult Fecha Zona Pesajes");
                        PagFiltros.SetMesa(Salas."Frec Mesa de Utensilios", Salas."Ult Fecha Mesa de Utensilios");
                        if PagFiltros.RunModal() = Action::OK then begin
                            //ENVIAR MAIL A QA PARA QUE APRUEBE/RECHACE CAMBIO
                            CabSol.Init();
                            CabSol.No := '';
                            //CabSol.Observations := MotivoCambio;
                            CabSol.Insert(true);
                            Contador := 10000;


                            LinSol.Reset();
                            LinSol.Init();
                            LinSol.No := CabSol.No;
                            LinSol."Nº línea" := Contador;
                            LinSol."Type Line" := LinSol."Type Line"::"Change Calendar";
                            //LinSol."Nº línea" := ReprintLims.ORIGREC;
                            // LinSol.OP := ImprEtiquetas."Nº OP";
                            // LinSol.NPesada := ImprEtiquetas."Nº Pesada";
                            // LinSol."Peso Neto" := PesoNeto;
                            // Linsol.Observaciones := MotivoCambio;
                            LinSol.Insert(true);

                            Cod50000.LanzarPropuestaQA(CabSol);
                            Message(Text002);
                            // Salas."Frec Suelo" := PagFiltros.GetFrecSuelo();
                            // Salas."Ult Fecha Suelo" := PagFiltros.GetFechaSuelo();
                            // Salas."Frec Superficies Horizontales" := PagFiltros.GetFrecSuperficies();
                            // Salas."Ult Fecha Superficies Horiz" := PagFiltros.GetFechasuperficies();
                            // Salas."Frec Tubo Extraccion" := PagFiltros.GetFrecTubo();
                            // Salas."Ult Fecha Tubo Extraccion" := PagFiltros.GetFechaTubo();
                            // Salas."Frec Filtro Extraccion" := PagFiltros.GetFrecFiltro();
                            // Salas."Ult Fecha Filtro Extraccion" := PagFiltros.GetFechaFiltro();
                            // Salas."Frec Parades y Techos" := PagFiltros.GetFrecParedes();
                            // Salas."Ult Fecha Parades y Techos" := PagFiltros.GetFechaParedes();
                            // Salas."Frec Cristales" := PagFiltros.GetFrecCristales();
                            // Salas."Ult Fecha Cristales" := PagFiltros.GetFechaCristales();
                            // Salas."Frec Zona Pesajes" := PagFiltros.GetFrecPesaje();
                            // Salas."Ult Fecha Zona Pesajes" := PagFiltros.GetFechaPesaje();
                            // Salas."Frec Mesa de Utensilios" := PagFiltros.GetFrecMesa();
                            // Salas."Ult Fecha Mesa de Utensilios" := PagFiltros.GetFechaMesa();
                            Salas.Modify();
                        end
                        else
                            Error(Text001);
                    end;
                end;
            }
            action("Cambiar estado sala")
            {
                //VISIBLE SOLO PARA IT
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeStatus;
                Caption = 'Change Status';
                Visible = EditableChangeStatus;

                trigger OnAction()
                var
                    OptionString: Text;
                    MyInteger: Integer;
                    Options: Text[2048];
                    Selected: Integer;
                    Text001: Label 'You must select an option';
                    Text002: Label 'Choose one of the options:';
                    RecSalas: Record Salas;
                begin

                    CurrPage.SetSelectionFilter(RecSalas);
                    if RecSalas.FindFirst() then begin
                        Options := 'Not Available,In Process,Available';
                        MyInteger := 1;
                        Selected := Dialog.StrMenu(Options, MyInteger, Text002);


                        if Selected = 1 then begin
                            RecSalas.Estado := RecSalas.Estado::"Not Available";
                            RecSalas.Modify();
                        end
                        else begin
                            if Selected = 2 then begin
                                RecSalas.Estado := RecSalas.Estado::"In Process";
                                RecSalas.Modify();
                            end
                            else begin
                                if Selected = 3 then begin
                                    RecSalas.Estado := RecSalas.Estado::Available;
                                    RecSalas.Modify();
                                end
                                else begin
                                    Error(Text001);
                                end;
                            end;

                        end;
                    end;
                end;
            }
        }
    }

    var
        EditableChangeStatus: Boolean;

    trigger OnOpenPage()
    var
        recUserGroupMember: record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        ManufSetup.Get();
        recUserGroupMember.reset;
        recUserGroupMember.setrange(Departamento, ManufSetup."IT Group");
        recUserGroupMember.SetRange("User ID", UserId);
        if not recUserGroupMember.IsEmpty then begin
            EditableChangeStatus := true;
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        recUserGroupMember: record "User Setup";
        Text001: Label 'You cannot insert a record if you are not a member of the IT group';
        ConfFabr: Record "Manufacturing Setup";
    begin
        ConfFabr.Get();
        recUserGroupMember.reset;
        recUserGroupMember.setrange(Departamento, ConfFabr."IT Group");
        recUserGroupMember.SetRange("User ID", UserId);
        if recUserGroupMember.IsEmpty then begin
            Error(Text001);
        end;
    end;
}