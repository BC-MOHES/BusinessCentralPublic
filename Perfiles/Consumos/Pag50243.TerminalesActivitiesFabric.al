page 50243 "Terminales Activities Fabric."
{
    // 001 VCC : creación.
    // 002 VCC 03.10.18: Iinicializar envases almacenamiento.
    // 058 VCC 21.03.19

    Caption = ' ';
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("")
            {
                actions
                {
                    action(R1)
                    {
                        Caption = 'CONSUMPTION REGISTRATION';
                        Image = TileBlue;
                        trigger OnAction()
                        var
                            RegistroConsumos2: Page 50138;
                            ProductionOrder: Record 5405;
                            CalcConsumption: Report 50081;
                            ProdOrderLine: Record 5406;
                            ProductionJrnlMgt: Codeunit 5510;
                            ProductionOrderPage: Record 5405;
                            PreparacionPartidas3: Page 50122;
                            PostConsumption: Report 50083;
                            ConsumosDisponibles: Record 50055;

                            ScannerPage: Page "BC Scanner";
                            Options: Text[80];
                            Selected: Integer;
                            Text000: Label 'Scan with camera, RFID Scanner';
                            Text001: Label 'You selected option %1.';
                            Text002: Label 'Choose one of the options :';
                            UsuarioRFID: Record "Usuarios RFID";
                            IntroducirRFID: Page "Introducir RFID";
                            Text003: Label 'You are not authorized to consume';
                            Text004: Label 'Welcome %1';
                            g_codUsuario: Code[50];
                        begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::None then
                                    ScannerPage.Close();
                                ScannerPage.Close();
                            end;
                            if Selected = 2 then begin
                                if IntroducirRFID.RunModal() = Action::OK then begin
                                    if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                        Error(Text003)
                                    else begin
                                        Message(Text004, UsuarioRFID."Full Name");

                                        g_codUsuario := UsuarioRFID."User Name";

                                        //-058
                                        RegistroConsumos2.SetUsuario(g_codUsuario);
                                        RegistroConsumos2.LOOKUPMODE := false;
                                        IF RegistroConsumos2.RUNMODAL <> ACTION::LookupOK THEN
                                            EXIT;

                                        //se traspasa al botón de la page e RegsitroConsumos2
                                        ProductionOrder.GET(ProductionOrder.Status::Released, RegistroConsumos2.GetOP);
                                        ProdOrderLine.GET(ProductionOrder.Status::Released, RegistroConsumos2.GetOP, 10000);
                                        COMMIT;

                                        PreparacionPartidas3.NumeroOrdenProduccion(ProductionOrder."No.");
                                        PreparacionPartidas3.LOOKUPMODE := TRUE;
                                        IF PreparacionPartidas3.RUNMODAL <> ACTION::LookupOK THEN
                                            EXIT;

                                        //+058

                                    end;
                                end;
                            end;

                        end;
                    }
                    action(R2)
                    {
                        Caption = 'BULK CONSUMPTION';
                        Image = TileBlue;
                        trigger OnAction()
                        var
                            RegistroConsumos1: Page 50149;
                            ProductionOrder: Record 5405;
                            CalcConsumption: Report 50081;
                            ProdOrderLine: Record 5406;
                            ProductionJrnlMgt: Codeunit 5510;
                            ManufacturingSetup: Record 99000765;

                            ScannerPage: Page "BC Scanner";
                            Options: Text[80];
                            Selected: Integer;
                            Text000: Label 'Scan with camera, RFID Scanner';
                            Text001: Label 'You selected option %1.';
                            Text002: Label 'Choose one of the options :';
                            UsuarioRFID: Record "Usuarios RFID";
                            IntroducirRFID: Page "Introducir RFID";
                            Text003: Label 'You are not authorized to consume';
                            Text004: Label 'Welcome %1';
                            g_codUsuario: code[50];

                            ProductionJnl: Page "Consumo cubas";
                        begin
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(false);
                                if ScannerPage.RunModal() = Action::None then
                                    ScannerPage.Close();
                                ScannerPage.Close();
                            end;
                            if Selected = 2 then begin
                                if IntroducirRFID.RunModal() = Action::OK then begin
                                    if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                        Error(Text003)
                                    else begin
                                        Message(Text004, UsuarioRFID."Full Name");
                                        //-058
                                        g_codUsuario := UsuarioRFID."User Name";
                                        RegistroConsumos1.SetUsuario(g_codUsuario);
                                        RegistroConsumos1.LOOKUPMODE := false;
                                        IF RegistroConsumos1.RUNMODAL <> ACTION::LookupOK THEN
                                            EXIT;


                                        //AÑADIR FUNCIONALIDAD AL BOTÓN DE ACEPTAR DE LA PÁGINA
                                        ProductionOrder.GET(ProductionOrder.Status::Released, RegistroConsumos1.GetOP);
                                        ProdOrderLine.GET(ProductionOrder.Status::Released, RegistroConsumos1.GetOP, 10000);
                                        COMMIT;

                                        //VERIFICAR SI ESTÁ VALIDADA LA OP
                                        if ProductionOrder."Verificado por" = '' then
                                            Error(Text001);

                                        //calcular los consumos
                                        ManufacturingSetup.GET;
                                        CLEAR(CalcConsumption);
                                        //CalcConsumption.InitializeRequestTABLETS(WORKDATE,1,ManufacturingSetup."Almacén producción",ProductionOrder."No.");
                                        CalcConsumption.InitializeRequestTABLETS(WORKDATE, 1, ManufacturingSetup."Components at Location", ProductionOrder."No.", TRUE, g_codUsuario);
                                        CalcConsumption.SetTemplateAndBatchNameComsuption(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", ProdOrderLine."Line No.", ProductionOrder."No.");
                                        CalcConsumption.USEREQUESTPAGE(FALSE);
                                        CalcConsumption.RUNMODAL;
                                        COMMIT;

                                        //ejecutar diario consumos
                                        CLEAR(ProductionJrnlMgt);
                                        //ProductionJrnlMgt.HandlingPostComsuptionTABLETS(ProductionOrder,ProdOrderLine."Line No.",ManufacturingSetup."Libro diario Consumos Cubas",ManufacturingSetup."Sección diario Consumos Cubas");
                                        ManufacturingSetup.GET;
                                        CLEAR(ProductionJnl);
                                        ProductionJnl.Setup(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", ProductionOrder, ProdOrderLine."Line No.", WORKDATE);
                                        ProductionJnl.RUNMODAL;
                                        CurrPage.CLOSE;



                                    end;
                                end;
                            end;

                        end;
                    }
                    action(R3)
                    {
                        Caption = 'ITEM CONSULTATION';
                        Image = TileBlue;
                        trigger OnAction()
                        var
                            EstadoMateriales: Page "Estado Materiales";
                        begin
                            EstadoMateriales.Run();
                        end;
                    }
                    action(R4)
                    {
                        Caption = 'VALIDATE PICKING PREPARATION';
                        Image = TileBlue;
                        trigger OnAction()
                        var
                            EstadoMateriales: Page "Validar Preparación Partidas";
                        begin
                            EstadoMateriales.Run();
                        end;
                    }
                    action(R5)
                    {
                        Caption = 'PRODUCTION HOURS';
                        Image = TileBlue;

                        trigger OnAction()
                        var
                            EntradaHoras: Page 50077;
                            ProductionOrder: Record 5405;

                            ScannerPage: Page "BC Scanner";
                            Options: Text[80];
                            Selected: Integer;
                            Text000: Label 'Scan with camera, RFID Scanner';
                            Text001: Label 'You selected option %1.';
                            Text002: Label 'Choose one of the options :';
                            UsuarioRFID: Record "Usuarios RFID";
                            IntroducirRFID: Page "Introducir RFID";
                            Text003: Label 'You are not authorized to consume';
                            Text004: Label 'Welcome %1';
                            g_codUsuario: code[50];
                            RecEntradaHoras: Record "Entrada Horas";
                            Recurso: Record Resource;
                            WorkShift: Record "Work Shift";
                            Text005: Label 'The user with RIFD %1 registered as a Person has not been found';
                            TypeHelper: Codeunit "Type Helper";
                            TiempoCambioTurno: Time;
                            TiempoCambioTurno2: Time;

                            FechaRegistro: Date;
                            TurnoRegistro: Code[20];
                        begin
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(false);
                                if ScannerPage.RunModal() = Action::None then
                                    ScannerPage.Close();
                                ScannerPage.Close();
                            end;
                            if Selected = 2 then begin
                                if IntroducirRFID.RunModal() = Action::OK then begin
                                    if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                        Error(Text003)
                                    else begin

                                        //-058
                                        g_codUsuario := UsuarioRFID."Identification Code";
                                        //EntradaHoras.SetUsuario(g_codUsuario);
                                        //EntradaHoras.LOOKUPMODE := TRUE;
                                        Recurso.Reset();
                                        if Recurso.Get(g_codUsuario) then begin
                                            Message(Text004, UsuarioRFID."Full Name");
                                            RecEntradaHoras.Init();
                                            RecEntradaHoras.Resource := Recurso."No.";
                                            RecEntradaHoras."Resource Name" := Recurso.Name;

                                            CalcularFechaRegistro(FechaRegistro, TurnoRegistro);
                                            RecEntradaHoras.Date := FechaRegistro;
                                            RecEntradaHoras.Turno := TurnoRegistro;

                                            RecEntradaHoras.Insert();
                                        end
                                        else
                                            Error(Text005, g_codUsuario);

                                        Commit();
                                        EntradaHoras.SetNormal();
                                        EntradaHoras.SetRecord(RecEntradaHoras);
                                        IF EntradaHoras.RUNMODAL <> ACTION::LookupOK THEN
                                            EXIT;
                                    end;
                                end;
                            end;

                        end;
                    }
                    action(R7)
                    {
                        Caption = 'PRODUCTION PENDING HOURS';
                        Image = TileYellow;
                        Visible = BoolVisibility;
                        // Visible = false;

                        trigger OnAction()
                        var
                            EntradaHoras: Page 50077;
                            ProductionOrder: Record 5405;

                            ScannerPage: Page "BC Scanner";
                            Options: Text[80];
                            Selected: Integer;
                            Text000: Label 'Scan with camera, RFID Scanner';
                            Text001: Label 'You selected option %1.';
                            Text002: Label 'Choose one of the options :';
                            UsuarioRFID: Record "Usuarios RFID";
                            IntroducirRFID: Page "Introducir RFID";
                            Text003: Label 'You are not authorized to consume';
                            Text004: Label 'Welcome %1';
                            g_codUsuario: code[50];
                            RecEntradaHoras: Record "Entrada Horas";
                            Recurso: Record Resource;
                            WorkShift: Record "Work Shift";
                            Text005: Label 'The user with RIFD %1 registered as a Person has not been found';
                            TypeHelper: Codeunit "Type Helper";
                            TiempoCambioTurno: Time;
                            TiempoCambioTurno2: Time;

                            FechaRegistro: Date;
                            TurnoRegistro: Code[20];
                            Text006: Label 'You are entering the pending hours log. Are you sure you want to log pending hours?';
                        begin
                            if Confirm(Text006, false) then begin
                                Options := Text000;
                                Selected := Dialog.StrMenu(Options, 1, Text002);
                                if Selected = 1 then begin
                                    ScannerPage.SetConsumo(false);
                                    if ScannerPage.RunModal() = Action::None then
                                        ScannerPage.Close();
                                    ScannerPage.Close();
                                end;
                                if Selected = 2 then begin
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003)
                                        else begin

                                            //-058
                                            g_codUsuario := UsuarioRFID."Identification Code";
                                            //EntradaHoras.SetUsuario(g_codUsuario);
                                            //EntradaHoras.LOOKUPMODE := TRUE;
                                            Recurso.Reset();
                                            if Recurso.Get(g_codUsuario) then begin
                                                Message(Text004, UsuarioRFID."Full Name");
                                                RecEntradaHoras.Init();
                                                RecEntradaHoras.Resource := Recurso."No.";
                                                RecEntradaHoras."Resource Name" := Recurso.Name;

                                                CalcularFechaRegistro(FechaRegistro, TurnoRegistro);
                                                RecEntradaHoras.Date := FechaRegistro;
                                                RecEntradaHoras.Turno := TurnoRegistro;
                                                RecEntradaHoras.Pending := true;

                                                RecEntradaHoras.Insert();
                                            end
                                            else
                                                Error(Text005, g_codUsuario);

                                            Commit();
                                            EntradaHoras.SetPendiente();
                                            EntradaHoras.SetRecord(RecEntradaHoras);
                                            IF EntradaHoras.RUNMODAL <> ACTION::LookupOK THEN
                                                EXIT;
                                        end;
                                    end;
                                end;
                            end;

                        end;
                    }
                    action(R6)
                    {
                        Caption = 'PROJECT HOURS ENTRY';
                        Visible = false;

                        trigger OnAction()
                        var
                            EstadoMateriales: Page "Entrada Horas Proyecto";
                        begin
                            EstadoMateriales.Run();
                        end;
                    }
                    action(R8)
                    {
                        Caption = 'ROOM CLEANING';
                        Image = TileBlue;
                        trigger OnAction()
                        var
                            LimpiezaSalas: Page CleaningRooms_List;
                        begin
                            LimpiezaSalas.Run();
                        end;
                    }
                }

            }
        }
    }

    actions
    {
    }

    var
        R1: Integer;
        R2: Integer;
        R3: Integer;
        R4: Integer;
        R5: Integer;
        R6: Integer;
        R7: Integer;
        R8: Integer;
        BoolVisibility: Boolean;

    trigger OnOpenPage()
    var
        recUserSetup: Record 91;
        CompanyInfo: Record "Company Information";
    begin
        CompanyInfo.get();
        If CompanyInfo.HorasPendientes then
            BoolVisibility := true;
    end;

    var
        Text001: Label 'The warehouse receipt document could not be created, review order.';
        Text002: Label 'The warehouse shipping document could not be created, review order.';
        OcultarConsultas: Boolean;

    local procedure BorrarSeguimiento(NoPedido: Code[20])
    var
        ReservationEntry: Record 337;
    begin
        ReservationEntry.SETCURRENTKEY("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");
        ReservationEntry.SETRANGE("Source ID", NoPedido);
        ReservationEntry.SETRANGE("Source Type", DATABASE::"Purchase Line");
        ReservationEntry.SETRANGE("Source Subtype", 1);
        ReservationEntry.DELETEALL(FALSE);
    end;

    local procedure RecuperarPrePacking(var WhseShptHeader: Record 7320; var CodPedido: Code[20])
    var
        CabPrepacking: Record "Cab. Pre-Packing List";
        LinPrePacking: Record "Lineas Pre-Packing List";
        Cabpacking: Record "Cab. Packing List";
        LinPacking: Record "Lineas Packing List";
        MOEHS004: Label 'The packing list has been generated';
    begin
        CabPrepacking.RESET;
        CabPrepacking.SETRANGE(CabPrepacking."Tipo Registro", 0);
        CabPrepacking.SETRANGE(CabPrepacking."Nº Pedido", CodPedido);
        IF CabPrepacking.FINDFIRST THEN BEGIN
            Cabpacking.INIT;
            Cabpacking.TRANSFERFIELDS(CabPrepacking);
            Cabpacking.Envío := WhseShptHeader."No.";
            Cabpacking.INSERT;

            LinPrePacking.RESET;
            LinPrePacking.SETRANGE(LinPrePacking."Nº Pedido", CodPedido);
            IF LinPrePacking.FINDFIRST THEN
                REPEAT
                    LinPacking.INIT;
                    LinPacking.TRANSFERFIELDS(LinPrePacking);
                    LinPacking.Envío := WhseShptHeader."No.";
                    LinPacking."Nº Linea envío" := LinPrePacking."Nº Linea Prepacking";
                    ;
                    LinPacking.INSERT;
                UNTIL LinPrePacking.NEXT = 0;
        END;
    end;

    procedure CalcularFechaRegistro(var RecFechaRegistro: Date; var RecTurno: Code[20])
    var
        HoraActual: Time;
        FechaActual: Date;
        FechaRegistro: Date;
        TurnoRec: Record "Work Shift";
        TurnoNocheInicio: Time;
        TurnoNocheFin: Time;
        Text001: Label 'There are no work shifts';
    begin
        HoraActual := Time();
        FechaActual := Today();
        FechaRegistro := FechaActual;

        if TurnoRec.FindSet() then begin
            repeat
                if (TurnoRec."Start Time" < TurnoRec."End Time") then begin
                    // Turno sin cruzar medianoche (mañana o tarde)
                    if (HoraActual >= TurnoRec."Start Time") and (HoraActual < TurnoRec."End Time") then begin
                        FechaRegistro := FechaActual;
                        RecFechaRegistro := FechaRegistro;
                        RecTurno := TurnoRec.Code;
                    end;
                end else begin
                    // Turno que cruza medianoche (turno de noche)
                    if (HoraActual >= TurnoRec."Start Time") or (HoraActual < TurnoRec."End Time") then begin
                        if HoraActual < TurnoRec."End Time" then begin
                            FechaRegistro := CalcDate('<-1D', FechaActual); // Ajusta al día anterior
                            RecTurno := TurnoRec.Code;
                        end
                        else begin
                            FechaRegistro := FechaActual;
                            RecTurno := TurnoRec.Code;
                        end;
                        RecFechaRegistro := FechaRegistro;
                    end;
                end;
            until TurnoRec.Next() = 0;
        end;

        // Si no se encuentra un turno válido, devolver la fecha actual (manejo de errores).
        RecFechaRegistro := FechaRegistro;


    end;
}

