page 50286 "Lista Entradas Horas Editable"
{
    Caption = 'Lista Entradas Horas';
    PageType = List;
    SourceTable = "Entrada Horas";
    UsageCategory = Lists;
    DeleteAllowed = false;
    ModifyAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    StyleExpr = Style;
                }
                field(Resource; Rec.Resource)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Resource Name"; Rec."Resource Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Date"; Rec."Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Work Center"; Rec."Work Center")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Center field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Turno; Turno)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Horas; Horas)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Minutos; Minutos)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Batch No"; Rec."Batch No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch No field.';
                    Editable = false;
                    StyleExpr = Style;

                }
                field("Production Order"; Rec."Production Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Production Order field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Stop Code"; "Stop Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Verified; Verified)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Verify Date"; "Verify Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("User Verify"; "User Verify")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Register; Register)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Register Date"; "Register Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("User Register"; "User Register")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }

            }

            group(Control30)
            {
                Caption = 'Filters';
                fixed(Control1901776101)
                {
                    Caption = 'Filters';
                    group("Sección Seleccionada")
                    {
                        //Caption = 'Turno Seleccionado';
                        field(VarSeccionSeleccionada; VarSeccionSeleccionada)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Selected Section';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Turno Seleccionado")
                    {
                        //Caption = 'Turno Seleccionado';
                        field(VarTurnoSeleccionado; VarTurnoSeleccionado)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Selected Shift';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Fecha Seleccionada")
                    {
                        //Caption = 'Fecha Seleccionada';
                        field(VarFechaSeleccionada; VarFechaSeleccionada)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Selected Date';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Producto Seleccionado")
                    {
                        //Caption = 'Fecha Seleccionada';
                        field(VarProductoSeleccionado; VarProductoSeleccionado)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Selected Item';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Lote Seleccionado")
                    {
                        //Caption = 'Fecha Seleccionada';
                        field(VarLoteSeleccionado; VarLoteSeleccionado)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Selected Lot';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Horas Totales")
                    {
                        //Caption = 'Tiempo Total';
                        field(TiempoTotal; TiempoTotal)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Total Time';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group("Personal Total")
                    {
                        //Caption = 'Tiempo Total';
                        field(PersonalTotal; PersonalTotal)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Total Staff';
                            Editable = false;
                            // Visible = false;
                        }
                    }
                    group("Personal Total Turno")
                    {
                        //Caption = 'Tiempo Total';
                        field(PersonalTotalTurno; PersonalTotalTurno)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Number of staff on shift';
                            Editable = false;
                            // Visible = false;
                        }
                    }
                    group("Horas Restantes")
                    {
                        //Caption = 'Tiempo Total';
                        field(TiempoRestante; TiempoRestante)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Remaining Time';
                            Editable = false;
                            // Visible = false;
                        }
                    }

                }
            }
        }
        area(factboxes)
        {
            part("Jornada Empleado"; "Jornada Empleado")
            {
                ApplicationArea = All;
                SubPageLink = Date = field(Date);
                Visible = true;
                Editable = false;

            }

        }

    }

    actions
    {
        area(Processing)
        {
            action("Entrada Horas Capataz")
            {
                ApplicationArea = All;
                Image = Entries;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EntradaHoras: Page 50077;
                    ProductionOrder: Record 5405;

                    PagSeleccion: Page "Fecha Retest";
                    Recurso: Record Resource;

                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003: Label 'You are not authorized to register hours';
                    Text004: Label 'Welcome %1';
                    g_codUsuario: code[50];
                    //RecEntradaHoras: Record "Entrada Horas";
                    // Recurso: Record Resource;
                    Text005: Label 'The time entry has already been verified';
                    Text006: Label 'Canceled process';
                    Text007: Label 'You are not suitable to verify time entry';
                    RFID: Record "Usuarios RFID";
                    RecEntradaHoras: Record "Entrada Horas";
                    WorkShift: Record "Work Shift";
                begin
                    //VALIDARSE COMO USUARIO
                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin
                        ScannerPage.SetConsumo(false);
                        if ScannerPage.RunModal() = Action::None then
                            g_codUsuario := ScannerPage.GetRFID();
                        ScannerPage.Close();
                    end;
                    if Selected = 2 then begin
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003);

                            g_codUsuario := UsuarioRFID."Identification Code";
                        end
                        else
                            Error(Text006);

                    end;
                    if g_codUsuario = '' then
                        Error(Text006);

                    RFID.Reset();
                    if RFID.Get(g_codUsuario) then begin
                        if not RFID."Apto/a Entrada Horas" then
                            Error(Text007);
                    end;

                    //ELEGIR USUARIO MEDIANTE PÁGINA INTERMEDIA --> FECHA RETEST QUE SE UTILIZA PARA LOS FILTROS
                    PagSeleccion.SetVisibilitySelecUsuario();
                    if PagSeleccion.RunModal() = Action::OK then begin
                        Recurso.Reset();
                        if Recurso.get(PagSeleccion.GetSelecUsuarioCode()) then begin
                            RecEntradaHoras.Init();
                            RecEntradaHoras.Resource := Recurso."No.";
                            RecEntradaHoras."Resource Name" := Recurso.Name;
                            RecEntradaHoras.Date := Today;
                            WorkShift.Reset();
                            if WorkShift.Get('TOTAL') then
                                RecEntradaHoras.Turno := WorkShift.Code;
                            RecEntradaHoras.Insert();

                            Commit();
                            EntradaHoras.SetNormal();
                            EntradaHoras.SetRecord(RecEntradaHoras);
                            IF EntradaHoras.RUNMODAL <> ACTION::LookupOK THEN
                                EXIT;


                        end;

                    end
                    else
                        Error(Text006);

                end;
            }
            action("Entrada Horas Pendientes Capataz")
            {
                ApplicationArea = All;
                Image = Entries;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EntradaHoras: Page 50077;
                    ProductionOrder: Record 5405;

                    PagSeleccion: Page "Fecha Retest";
                    Recurso: Record Resource;

                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003: Label 'You are not authorized to register hours';
                    Text004: Label 'Welcome %1';
                    g_codUsuario: code[50];
                    //RecEntradaHoras: Record "Entrada Horas";
                    // Recurso: Record Resource;
                    Text005: Label 'The time entry has already been verified';
                    Text006: Label 'Canceled process';
                    Text007: Label 'You are not suitable to verify time entry';
                    RFID: Record "Usuarios RFID";
                    RecEntradaHoras: Record "Entrada Horas";
                    WorkShift: Record "Work Shift";
                    Text008: Label 'You are entering the pending hours log. Are you sure you want to log pending hours?';
                begin
                    if Confirm(Text008, false) then begin
                        //VALIDARSE COMO USUARIO
                        Options := Text000;
                        Selected := Dialog.StrMenu(Options, 1, Text002);
                        if Selected = 1 then begin
                            ScannerPage.SetConsumo(false);
                            if ScannerPage.RunModal() = Action::None then
                                g_codUsuario := ScannerPage.GetRFID();
                            ScannerPage.Close();
                        end;
                        if Selected = 2 then begin
                            if IntroducirRFID.RunModal() = Action::OK then begin
                                if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                    Error(Text003);

                                g_codUsuario := UsuarioRFID."Identification Code";
                            end
                            else
                                Error(Text006);

                        end;
                        if g_codUsuario = '' then
                            Error(Text006);

                        RFID.Reset();
                        if RFID.Get(g_codUsuario) then begin
                            if not RFID."Apto/a Entrada Horas" then
                                Error(Text007);
                        end;

                        //ELEGIR USUARIO MEDIANTE PÁGINA INTERMEDIA --> FECHA RETEST QUE SE UTILIZA PARA LOS FILTROS
                        PagSeleccion.SetVisibilitySelecUsuario();
                        if PagSeleccion.RunModal() = Action::OK then begin
                            Recurso.Reset();
                            if Recurso.get(PagSeleccion.GetSelecUsuarioCode()) then begin
                                RecEntradaHoras.Init();
                                RecEntradaHoras.Resource := Recurso."No.";
                                RecEntradaHoras."Resource Name" := Recurso.Name;
                                RecEntradaHoras.Date := Today;
                                RecEntradaHoras.Pending := true;
                                WorkShift.Reset();
                                if WorkShift.Get('TOTAL') then
                                    RecEntradaHoras.Turno := WorkShift.Code;
                                RecEntradaHoras.Insert();

                                Commit();
                                EntradaHoras.SetPendiente();
                                EntradaHoras.SetRecord(RecEntradaHoras);
                                IF EntradaHoras.RUNMODAL <> ACTION::LookupOK THEN
                                    EXIT;


                            end;

                        end
                        else
                            Error(Text006);

                    end;

                end;
            }
            action("Verificar Entrada")
            {
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecEntradaHoras: Record "Entrada Horas";
                    RFID: Record "Usuarios RFID";

                    EntradaHoras: Page 50077;
                    ProductionOrder: Record 5405;

                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003: Label 'You are not authorized to register hours';
                    Text004: Label 'Welcome %1';
                    g_codUsuario: code[50];
                    //RecEntradaHoras: Record "Entrada Horas";
                    Recurso: Record Resource;
                    Text005: Label 'The time entry has already been verified';
                    Text006: Label 'Canceled process';
                    Text007: Label 'You are not suitable to verify time entry';
                    Text008: Label 'You are about to confirm a pending time. Are you sure?';
                begin
                    // if Rec.Verified then
                    //     Error(Text005);
                    //CONTROL REVISAR QUE NINGUN REGISTRO ESTÉ A 0
                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.FindSet() then begin
                        repeat
                            if RecEntradaHoras.Pending = false then
                                CheckEmptyHours(RecEntradaHoras);
                        until RecEntradaHoras.Next() = 0;
                    end;
                    //CONTROL PARA REVISAR SI TIENE TODAS LAS HORAS ENTRADAS DE ESE DÍA LAS HORAS MARCADAS
                    //SI ES UNA HORA PENDIENTE NO HACE FALTA ENTRAR EN LA COMPROBACIÓN
                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.FindSet() then begin
                        repeat
                            if RecEntradaHoras.Pending = false then
                                CheckTodasHoras(RecEntradaHoras);
                        until RecEntradaHoras.Next() = 0;
                    end;


                    //MIRAR SI USUARIO PUEDE VALIDAR ENTRADAS --> NUEVO CAMPO EN RFID
                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin
                        ScannerPage.SetConsumo(false);
                        if ScannerPage.RunModal() = Action::None then
                            g_codUsuario := ScannerPage.GetRFID();
                        ScannerPage.Close();
                    end;
                    if Selected = 2 then begin
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003);

                            g_codUsuario := UsuarioRFID."Identification Code";
                        end;

                    end;

                    if g_codUsuario = '' then
                        Error(Text006);

                    RFID.Reset();
                    if RFID.Get(g_codUsuario) then begin
                        if not RFID."Apto/a Entrada Horas" then
                            Error(Text007);
                    end;

                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.FindSet() then
                        repeat
                            if not RecEntradaHoras.Verified then begin
                                RecEntradaHoras.Verified := true;
                                RecEntradaHoras."Verify Date" := Today;
                                RecEntradaHoras."User Verify" := RFID."Full Name";
                                RecEntradaHoras.Modify();
                            end;
                        until RecEntradaHoras.Next() = 0;
                end;
            }

            action("Editar Entrada")
            {
                ApplicationArea = All;
                Image = Edit;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Edit Entry';

                trigger OnAction()
                var
                    RecEntradaHoras: Record "Entrada Horas";
                    RFID: Record "Usuarios RFID";

                    EntradaHoras: Page 50077;
                    ProductionOrder: Record 5405;

                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003: Label 'You are not authorized to register hours';
                    Text004: Label 'Welcome %1';
                    g_codUsuario: code[50];
                    //RecEntradaHoras: Record "Entrada Horas";
                    Recurso: Record Resource;
                    PagEntradaHoras: Page "Entrada Horas Producción";
                    Text005: Label 'Canceled process';
                    Text006: Label 'You have not been validated as a user';
                    Text007: Label 'You are not suitable to edit time entry';
                    Text008: Label 'You cannot edit a time entry if it has already been registered.';
                begin
                    //MIRAR SI USUARIO PUEDE VALIDAR ENTRADAS --> NUEVO CAMPO EN RFID
                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.Findfirst() then begin
                        if RecEntradaHoras.Register then
                            Error(Text008);
                    end;

                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin
                        ScannerPage.SetConsumo(false);
                        if ScannerPage.RunModal() = Action::None then
                            g_codUsuario := ScannerPage.GetRFID();
                        // ScannerPage.Close();
                        ScannerPage.Close();
                    end;
                    if Selected = 2 then begin
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003);

                            g_codUsuario := UsuarioRFID."Identification Code";
                        end;

                    end
                    else
                        Error(Text005);

                    if g_codUsuario = '' then
                        Error(Text006);

                    RFID.Reset();
                    if RFID.Get(g_codUsuario) then begin
                        if not RFID."Apto/a Entrada Horas" then
                            Error(Text007);
                    end;

                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.Findfirst() then begin
                        PagEntradaHoras.SetRecord(RecEntradaHoras);
                        IF PagEntradaHoras.RUNMODAL = ACTION::LookupOK THEN begin

                        end;
                        RecEntradaHoras.Verified := false;
                        RecEntradaHoras."Verify Date" := 0D;
                        RecEntradaHoras."User Verify" := '';
                        RecEntradaHoras.Modify();
                    end;
                    Commit();
                    CalcHoras();


                end;
            }
            action("Filtrar por sección")
            {
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WorkCenter: Record "Work Center";
                    MyInteger: Integer;
                    Options: Text[2048];
                    Selected: Integer;
                    Text002: Label 'Escoge la sección al que filtrar:';
                    TextOptions: Text;
                    NumberOptions: Text;
                    Len: Integer;

                    EntradaHoras: Record "Entrada Horas";
                    Encontrado: Boolean;
                    Seleccionado: Integer;
                    TurnoSeleccionado: Code[20];
                begin

                    if WorkCenter.FindSet() then begin
                        repeat
                            TextOptions := TextOptions + WorkCenter."No." + ', ';
                        until WorkCenter.Next() = 0;
                    end;
                    if TextOptions <> '' then begin
                        Len := StrLen(TextOptions) - 2;
                        Options := PadStr(TextOptions, Len);
                    end;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    Seleccionado := 1;
                    if WorkCenter.FindSet() then begin
                        repeat
                            if Seleccionado = Selected then begin
                                Encontrado := true;
                                TurnoSeleccionado := WorkCenter."No.";
                            end;
                            Seleccionado := Seleccionado + 1;
                        until (WorkCenter.Next() = 0) or (Encontrado);
                    end;

                    Rec.SetFilter("Work Center", TurnoSeleccionado);
                    VarSeccionSeleccionada := TurnoSeleccionado;
                    CalcHoras();

                end;
            }
            action("Filtrar por turno")
            {
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WorkShift: Record "Work Shift";
                    MyInteger: Integer;
                    Options: Text[80];
                    Selected: Integer;
                    Text002: Label 'Escoge el turno al que filtrar:';
                    TextOptions: Text;
                    NumberOptions: Text;
                    Len: Integer;

                    EntradaHoras: Record "Entrada Horas";
                    Encontrado: Boolean;
                    Seleccionado: Integer;
                    TurnoSeleccionado: Code[20];
                    JornadaEmpleado: Record "Jornada Empleado";
                    RegistroEntrada: Record "Entrada Horas";
                begin

                    if WorkShift.FindSet() then begin
                        repeat
                            TextOptions := TextOptions + WorkShift.Code + ', ';
                        until WorkShift.Next() = 0;
                    end;
                    if TextOptions <> '' then begin
                        Len := StrLen(TextOptions) - 2;
                        Options := PadStr(TextOptions, Len);
                    end;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    Seleccionado := 1;
                    if WorkShift.FindSet() then begin
                        repeat
                            if Seleccionado = Selected then begin
                                Encontrado := true;
                                TurnoSeleccionado := WorkShift.Code;
                            end;
                            Seleccionado := Seleccionado + 1;
                        until (WorkShift.Next() = 0) or (Encontrado);
                    end;

                    Rec.SetFilter(Turno, TurnoSeleccionado);
                    VarTurnoSeleccionado := TurnoSeleccionado;
                    CalcHoras();

                    //CÁLCULO DE LA TABLA DE JORNADA EMPLEADO
                    JornadaEmpleado.Reset();
                    JornadaEmpleado.DeleteAll();

                    //BUCLE CÁLCULO JORNADA EMPLEADO
                    RegistroEntrada.Reset();
                    RegistroEntrada.SetRange(Date, Rec.Date);
                    RegistroEntrada.SetRange(Turno, TurnoSeleccionado);
                    IF RegistroEntrada.FINDSET THEN begin
                        repeat
                            if JornadaEmpleado.Get(RegistroEntrada.Resource) then begin
                                //SI ENCUENTRA REGISTRO SUMA HORAS
                                JornadaEmpleado.TiempoDecimal += RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                                JornadaEmpleado.Modify();
                            end
                            else begin
                                //SI NO ENCUENTRA REGISTRO CREA UNO NUEVO
                                JornadaEmpleado.Reset();
                                JornadaEmpleado.Init();
                                JornadaEmpleado.Resource := RegistroEntrada.Resource;
                                JornadaEmpleado."Resource Name" := RegistroEntrada."Resource Name";
                                JornadaEmpleado.Date := RegistroEntrada.Date;
                                JornadaEmpleado.Turno := RegistroEntrada.Turno;
                                JornadaEmpleado.TiempoDecimal := RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                                JornadaEmpleado.Insert();
                            end;

                        until RegistroEntrada.Next() = 0;
                    end;

                end;
            }

            action("Filtrar por fecha")
            {
                ApplicationArea = All;
                Image = DateRange;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WorkShift: Record "Work Shift";
                    MyInteger: Integer;
                    Options: Text[80];
                    Selected: Integer;
                    Text002: Label 'Escoge el turno al que filtrar:';
                    TextOptions: Text;
                    NumberOptions: Text;
                    Len: Integer;

                    EntradaHoras: Record "Entrada Horas";
                    Encontrado: Boolean;
                    Seleccionado: Integer;
                    TurnoSeleccionado: Code[20];

                    Fecha: Page "Fecha Retest";
                    JornadaEmpleado: Record "Jornada Empleado";
                    RegistroEntrada: Record "Entrada Horas";
                begin
                    Fecha.SetVisibility2();
                    if Fecha.RunModal() = Action::OK then begin
                        Rec.SetFilter(Date, '=%1', Fecha.GetDate2());
                        VarFechaSeleccionada := Fecha.GetDate2();
                        CalcHoras();

                        //BUCLE CÁLCULO JORNADA EMPLEADO
                        //CÁLCULO DE LA TABLA DE JORNADA EMPLEADO
                        JornadaEmpleado.Reset();
                        JornadaEmpleado.DeleteAll();

                        RegistroEntrada.Reset();
                        RegistroEntrada.SetRange(Date, VarFechaSeleccionada);
                        RegistroEntrada.SetRange(Turno, Rec.Turno);
                        IF RegistroEntrada.FINDSET THEN begin
                            repeat
                                if JornadaEmpleado.Get(RegistroEntrada.Resource) then begin
                                    //SI ENCUENTRA REGISTRO SUMA HORAS
                                    JornadaEmpleado.TiempoDecimal += RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                                    JornadaEmpleado.Modify();
                                end
                                else begin
                                    //SI NO ENCUENTRA REGISTRO CREA UNO NUEVO
                                    JornadaEmpleado.Reset();
                                    JornadaEmpleado.Init();
                                    JornadaEmpleado.Resource := RegistroEntrada.Resource;
                                    JornadaEmpleado."Resource Name" := RegistroEntrada."Resource Name";
                                    JornadaEmpleado.Date := RegistroEntrada.Date;
                                    JornadaEmpleado.Turno := RegistroEntrada.Turno;
                                    JornadaEmpleado.TiempoDecimal := RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                                    JornadaEmpleado.Insert();
                                end;

                            until RegistroEntrada.Next() = 0;
                        end;
                    end;


                end;
            }

            action("Filtrar por producto")
            {
                ApplicationArea = All;
                Image = Item;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WorkShift: Record "Work Shift";
                    MyInteger: Integer;
                    Options: Text[80];
                    Selected: Integer;
                    Text002: Label 'Escoge el turno al que filtrar:';
                    TextOptions: Text;
                    NumberOptions: Text;
                    Len: Integer;

                    EntradaHoras: Record "Entrada Horas";
                    Encontrado: Boolean;
                    Seleccionado: Integer;
                    TurnoSeleccionado: Code[20];

                    Filtro: Page "Fecha Retest";
                begin
                    Filtro.SetVisibilityProducto();
                    if Filtro.RunModal() = Action::OK then begin
                        Rec.SetFilter(Item, '=%1', Filtro.GetItem());
                        VarProductoSeleccionado := Filtro.GetItem();
                        CalcHoras();
                    end;


                end;
            }

            action("Filtrar por lote")
            {
                ApplicationArea = All;
                Image = Lot;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WorkShift: Record "Work Shift";
                    MyInteger: Integer;
                    Options: Text[80];
                    Selected: Integer;
                    Text002: Label 'Escoge el turno al que filtrar:';
                    TextOptions: Text;
                    NumberOptions: Text;
                    Len: Integer;

                    EntradaHoras: Record "Entrada Horas";
                    Encontrado: Boolean;
                    Seleccionado: Integer;
                    TurnoSeleccionado: Code[20];

                    Filtro: Page "Fecha Retest";
                begin
                    Filtro.SetVisibilityLote();
                    if Filtro.RunModal() = Action::OK then begin
                        Rec.SetFilter("Batch No", '=%1', Filtro.GetLote());
                        VarLoteSeleccionado := Filtro.GetLote();
                        CalcHoras();
                    end;


                end;
            }

            group("Borrar filtros")
            {

                action("Borrar filtro sección")
                {
                    ApplicationArea = All;
                    Image = ClearFilter;


                    trigger OnAction()
                    begin
                        Rec.SetRange("Work Center");
                        VarSeccionSeleccionada := '';
                        CalcHoras();
                    end;
                }
                action("Borrar filtro turno")
                {
                    ApplicationArea = All;
                    Image = ClearFilter;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Turno);
                        VarTurnoSeleccionado := '';
                        CalcHoras();
                    end;
                }
                action("Borrar filtro fecha")
                {
                    ApplicationArea = All;
                    Image = ClearFilter;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Date);
                        VarFechaSeleccionada := 0D;
                        CalcHoras();
                    end;
                }
                action("Borrar filtro producto")
                {
                    ApplicationArea = All;
                    Image = ClearFilter;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Item);
                        VarProductoSeleccionado := '';
                        CalcHoras();
                    end;
                }
                action("Borrar filtro lote")
                {
                    ApplicationArea = All;
                    Image = ClearFilter;

                    trigger OnAction()
                    begin
                        Rec.SetRange("Batch No");
                        VarLoteSeleccionado := '';
                        CalcHoras();
                    end;
                }
            }

            group("Informes")
            {
                action("Horas pendientes de registrar")
                {
                    ApplicationArea = All;
                    Image = Report;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReportEntradaHoras: Report "Horas Pendientes Registrar";
                    begin
                        ReportEntradaHoras.Run();
                    end;
                }
                action("Horas registradas")
                {
                    ApplicationArea = All;
                    Image = Report;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReportEntradaHoras: Report "Horas Registradas";
                    begin
                        ReportEntradaHoras.Run();
                    end;
                }
            }


        }
    }

    var
        HorasTotales: Integer;
        MinutosTotales: Integer;
        TiempoTotal: Text;
        PersonalTotal: Integer;
        PersonalTotalTurno: Integer;
        TiempoRestante: Text;
        VarTurnoSeleccionado: Code[20];
        VarFechaSeleccionada: Date;
        VarSeccionSeleccionada: Code[20];
        VarProductoSeleccionado: Code[20];
        VarLoteSeleccionado: Code[20];
        Style: Text;
        LineStyle: Text;

    trigger OnOpenPage()
    var
        SumaHoras: Decimal;
        DecimalFinal: Integer;
        HorasFinales: Integer;
        MinutosFinales: Integer;

        Turnos: Record "Work Shift";
        JornadaEmpleado: Record "Jornada Empleado";
        RegistroEntrada: Record "Entrada Horas";
    begin
        //CÁLCULO DE LAS HORAS Y MINUTOS TOTALES DE LO QUE SE VE POR PANTALLA
        //Rec.SetFilter(Date, '=%1', Today);

        if Turnos.FindFirst() then begin
            Rec.SetFilter(Turno, Turnos.Code);
            VarTurnoSeleccionado := Turnos.Code;
        end;
        Rec.SetFilter(Date, format(Today));
        CalcHoras();

        //CÁLCULO DE LA TABLA DE JORNADA EMPLEADO
        JornadaEmpleado.Reset();
        JornadaEmpleado.DeleteAll();

        //BUCLE CÁLCULO JORNADA EMPLEADO
        RegistroEntrada.Reset();
        RegistroEntrada.SetRange(Date, Today);
        RegistroEntrada.SetRange(Turno, VarTurnoSeleccionado);
        IF RegistroEntrada.FINDSET THEN begin
            repeat
                if JornadaEmpleado.Get(RegistroEntrada.Resource) then begin
                    //SI ENCUENTRA REGISTRO SUMA HORAS
                    JornadaEmpleado.TiempoDecimal += RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                    JornadaEmpleado.Modify();
                end
                else begin
                    //SI NO ENCUENTRA REGISTRO CREA UNO NUEVO
                    JornadaEmpleado.Reset();
                    JornadaEmpleado.Init();
                    JornadaEmpleado.Resource := RegistroEntrada.Resource;
                    JornadaEmpleado."Resource Name" := RegistroEntrada."Resource Name";
                    JornadaEmpleado.Date := RegistroEntrada.Date;
                    JornadaEmpleado.Turno := RegistroEntrada.Turno;
                    JornadaEmpleado.TiempoDecimal := RegistroEntrada.Horas + ((RegistroEntrada.Minutos / 0.6) / 100);
                    JornadaEmpleado.Insert();
                end;

            until RegistroEntrada.Next() = 0;
        end;

    end;

    trigger OnAfterGetRecord()
    begin
        UpdateLineColor();
    end;

    procedure CalcHoras()
    var
        SumaHoras: Decimal;
        DecimalFinal: Integer;
        HorasFinales: Integer;
        MinutosFinales: Integer;

        RecList: List of [Code[50]];
        Recurso: Record Resource;
        CalculoHoras: Decimal;
        DecimalIntermedio: Integer;
        HorasIntermedia: Integer;
        MinutosIntermedia: Integer;
        AuxDecimal: Decimal;
        Turnos: Record "Work Shift";

    begin
        IF Rec.FINDSET THEN begin
            repeat
                SumaHoras := SumaHoras + Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                if not RecList.Contains(Rec.Resource) then
                    RecList.Add(Rec.Resource);
            until Rec.Next() = 0;
        end;

        DecimalFinal := round(SumaHoras * 60, 1, '>');
        HorasTotales := DecimalFinal DIV 60;
        MinutosTotales := DecimalFinal MOD 60;
        TiempoTotal := format(HorasTotales) + ' horas ' + Format(MinutosTotales) + ' minutos';

        //CÁLCULO DE LAS HORAS TOTALES SEGÚN EL RECURSO
        PersonalTotal := RecList.Count;
        Recurso.Reset();
        if Recurso.FindFirst() then begin
            CalculoHoras := PersonalTotal * Recurso."Hours day";
        end;

        AuxDecimal := CalculoHoras - SumaHoras;
        DecimalIntermedio := round(AuxDecimal * 60, 1, '<');
        HorasIntermedia := DecimalIntermedio DIV 60;
        MinutosIntermedia := DecimalIntermedio MOD 60;
        TiempoRestante := format(HorasIntermedia) + ' horas ' + Format(MinutosIntermedia) + ' minutos';

        //CÁLCULO DE PERSONAL POR TURNO
        Turnos.Reset();
        if Turnos.Get(Rec.Turno) then begin
            PersonalTotalTurno := Turnos."Number of Staff";
        end;

    end;

    procedure CheckTodasHoras(VarEntradaHora: Record "Entrada Horas")
    var
        Recurso: Record Resource;
        EntradasHoras: Record "Entrada Horas";
        SumaHoras: Decimal;
        Text001: Label 'User %1 has not generated all the hours for the day %2 (Hours recorded: %3 - Hours per day: %4). Do you wish to validate it anyway?';
        Text002: Label 'Process cancelled';
    begin
        //CONTROL DE TODAS LAS ENTRADAS PARA ESA FECHA DE UN MISMO USUARIO
        SumaHoras := VarEntradaHora.Horas + ((VarEntradaHora.Minutos / 0.6) / 100);
        Recurso.Reset();
        if Recurso.Get(VarEntradaHora.Resource) then begin
            EntradasHoras.Reset();
            EntradasHoras.SetRange(Resource, VarEntradaHora.Resource);
            EntradasHoras.SetRange(Date, VarEntradaHora.Date);
            EntradasHoras.SetRange(Pending, false);
            if EntradasHoras.FindSet() then begin
                repeat
                    if VarEntradaHora."No." <> EntradasHoras."No." then
                        SumaHoras := SumaHoras + EntradasHoras.Horas + ((EntradasHoras.Minutos / 0.6) / 100);
                until EntradasHoras.Next() = 0;
            end;
            SumaHoras := round(SumaHoras, 0.01, '<');

            if SumaHoras < Recurso."Hours day" then begin
                IF not CONFIRM(Text001, false, VarEntradaHora."Resource Name", VarEntradaHora.Date, SumaHoras, Recurso."Hours day") then begin
                    Error(Text002);
                end;

            end;

        end;

    end;

    procedure CheckEmptyHours(VarEntradaHora: Record "Entrada Horas")
    var
        Recurso: Record Resource;
        EntradasHoras: Record "Entrada Horas";
        SumaHoras: Decimal;
        Text001: Label 'You cannot validate the hours because there is a record with 0 hours: USER: %1 , DATE: %2, WORK CENTER: %3, TURNO: %4, BATCH NO: %5, PRODUCTION ORDER: %6. Delete the record to continue.';
        Text002: Label 'Process cancelled';
    begin
        SumaHoras := VarEntradaHora.Horas + ((VarEntradaHora.Minutos / 0.6) / 100);
        if SumaHoras = 0 then begin
            Error(Text001, VarEntradaHora."Resource Name", VarEntradaHora.Date, VarEntradaHora."Work Center", VarEntradaHora.Turno, VarEntradaHora."Batch No", VarEntradaHora."Production Order")
        end;
    end;

    procedure UpdateLineColor()
    var
        LotSerialNoStatus: Record "Lot-/ Serial No. Status";
        ColorCode: Record "Color Code";
    begin
        if Rec.Pending then
            Style := 'Ambiguous'
        else
            Style := 'None';
    end;
}