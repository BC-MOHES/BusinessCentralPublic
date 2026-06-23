codeunit 50055 BCDevelopment
{

    //CALCULA EL NÚMERO DE SERIE BASANDOSE EN UNO GLOBAL DEFINIDO EN EMPRESA MAESTRA
    procedure NextGlobalNo(SeriesCode: Code[20]): Code[20]
    var
        NoSeriesLine: Record "No. Series Line";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        NewNo: Code[20];
        EmpresaMaestra: Text[30];
        Text001: Label 'Serial number %1 does not exist in master company %2';
    begin
        //MANTENEMOS EL NÚMERO DE SERIE EN UNA EMPRESA QUE ES DONDE EL RESTO DE EMPRESAS IRÁ A VER
        EmpresaMaestra := 'MOEHS CATALANA, S.L.';

        // ACCESO A EMPRESA MAESTRA
        NoSeriesLine.CHANGECOMPANY(EmpresaMaestra);
        NoSeriesLine.LOCKTABLE();

        if not NoSeriesLine.Get(SeriesCode, 10000) then
            Error(Text001, SeriesCode, EmpresaMaestra);

        //COGEMOS EL ÚLTIMO NÚMERO UTILIZADO SEGÚN SI ES LA PRIMERA VEZ O SI NO, INCREMENTAMOS EN 1
        if NoSeriesLine."Last No. Used" = '' then
            NewNo := NoSeriesLine."Starting No."
        else
            NewNo := IncStr(NoSeriesLine."Last No. Used");

        //MODIFICAMOS EL ÚLTIMO NÚMERO UTILIZADO
        NoSeriesLine."Last No. Used" := NewNo;
        NoSeriesLine.Modify(true);

        exit(NewNo);
    end;

    procedure ChangeStatus(TaskNo: Code[10]; InitialStatus: Enum DevelopmentStatus; FinalStatus: Enum DevelopmentStatus; VarUserId: Text)
    var
        VarTask: Record "Cab. Gestion Tareas MOEHS";
        VarAuditTask: Record "Audit Task";
        intMov: Integer;
    begin
        //CAMBIAR EL ESTADO DE LA PETICIÓN Y GENERAR REGISTRO CAMBIO DESARROLLO
        if VarTask.get(TaskNo) then begin
            VarTask."Estado Peticion New" := FinalStatus;
            VarTask."Fecha Ult.Actualización" := Today;
            VarTask.Modify();

            VarAuditTask.Reset();
            VarAuditTask.Init();
            IF VarAuditTask.FINDLAST THEN
                intMov := VarAuditTask."Entry No." + 1
            ELSE
                intMov := 1;

            VarAuditTask."Entry No." := intMov;
            VarAuditTask."Task No." := TaskNo;
            VarAuditTask.Date := Today;
            VarAuditTask."Entry DateTime" := CurrentDateTime();
            VarAuditTask.User := VarUserId;
            VarAuditTask."Initial Status" := InitialStatus;
            VarAuditTask."Final Status" := FinalStatus;
            VarAuditTask.Insert();
        end;

    end;

    //SEGÚN EL ESTADO EN EL QUE ESTÁ LA TAREA SE PODRÁ VISUALIZAR UNAS ACCIONES U OTRAS
    procedure ActionVisibility(Status: Enum DevelopmentStatus; var ShowLaunch: Boolean; var ShowViable: Boolean; var ShowApprove: Boolean; var ShowProgram: Boolean; var ShowTest: Boolean; var ShowImplTest: Boolean; var ShowVerify: Boolean; var ShowImplProd: Boolean; var ShowClose: Boolean)
    begin
        case Status of
            Status::Nuevo:
                ShowLaunch := true;

            Status::Lanzado:
                ShowViable := true;

            Status::Viable:
                ShowApprove := true;

            Status::Aprobado:
                ShowProgram := true;

            Status::Programando:
                ShowTest := true;

            Status::Testeando:
                ShowImplTest := true;

            Status::ImplementadoTest:
                ShowVerify := true;

            Status::Verificado:
                ShowImplProd := true;

            Status::ImplementadoProduccion:
                ShowClose := true;
        end;
    end;

    //SEGÚN EL DEPARTMANETO AL QUE PERTENEZCA SE PODRÁ VISUALIZAR UNAS ACCIONES U OTRAS

    procedure ActionVisibilityDepartment(CreatorUserId: Code[50]; var ShowLaunch: Boolean; var ShowViable: Boolean; var ShowApprove: Boolean; var ShowProgram: Boolean; var ShowTest: Boolean; var ShowImplTest: Boolean; var ShowVerify: Boolean; var ShowImplProd: Boolean; var ShowClose: Boolean)
    var
        ManufSetup: Record "Manufacturing Setup";
        UserSetup: Record "User Setup";
        IsQA: Boolean;
        IsIT: Boolean;
        IsCreator: Boolean;
    begin
        ManufSetup.Get();

        // DETERMINAR SI USUARIO ACTUAL ES EL USUARIO CREADOR
        IsCreator := (UserId = CreatorUserId);

        // DETERMINAR SI EL USUARIO ES DE QA
        UserSetup.Reset();
        UserSetup.SetRange(Departamento, ManufSetup."Approving QA Group");
        UserSetup.SetRange("User ID", UserId);
        IsQA := UserSetup.FindFirst();

        // DETERMINAR SI EL USUARIO ES DE IT
        UserSetup.Reset();
        UserSetup.SetRange(Departamento, ManufSetup."IT Group");
        UserSetup.SetRange("User ID", UserId);
        IsIT := UserSetup.FindFirst();

        // -------------------------
        // 1) QA
        // -------------------------
        if IsQA then begin
            // QA SOLO PUEDE VER APROBAR/RECHAZAR
            ShowViable := false;
            ShowProgram := false;
            ShowTest := false;
            ShowImplTest := false;
            ShowImplProd := false;

            // Mantener aprobar/rechazar
            // (ShowApprove ya viene activado por estado si corresponde)

            // SI ES CREADOR TAMBIÉN VE VERIFICAR/NO VERIFICAR/CERRAR
            if not IsCreator then begin
                ShowVerify := false;
                ShowClose := false;
            end;

            exit;
        end;

        // -------------------------
        // 2) IT
        // -------------------------
        if IsIT then begin
            // IT SIEMPRE PUEDE VER ESTAS ACCIONES
            // NO PUEDE VER APROBAR/RECHAZAR NI VERIFICAR/NO VERIFICAR NI CERRAR
            ShowApprove := false;
            ShowVerify := false;
            ShowClose := false;

            exit;
        end;

        // -------------------------
        // 3) USUARIO GENERAL
        // -------------------------
        if not IsCreator then begin
            // SI NO ES EL CREADOR NO VER NADA
            // ShowLaunch := false;
            ShowViable := false;
            ShowApprove := false;
            ShowProgram := false;
            ShowTest := false;
            ShowImplTest := false;
            ShowVerify := false;
            ShowImplProd := false;
            ShowClose := false;
            exit;
        end;

        // SI ES CREADOR PUEDE VER VERIFICAR/NO VERIFICAR/CERRAR
        ShowViable := false;
        ShowApprove := false;
        ShowProgram := false;
        ShowTest := false;
        ShowImplTest := false;
        ShowImplProd := false;

    end;

    procedure SendMail(VarDept: Code[100]; VarTitle: Text; VarText: Text; VarTaskNo: Code[10]; VarTaskDescription: Text; VarUserId: Text)
    var
        CabTarea: Record "Cab. Gestion Tareas MOEHS";
        UserSetup: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        URLText: text;
        RecordURL: record "Cab. Gestion Tareas MOEHS";
        Recipients: List of [Text];
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
        Body: Text;
        Title: Text;

        Text001: Label 'Click to open the task';
        BodyMessage: Text;
    begin
        CabTarea.Reset();
        CabTarea.SetRange("Nº Tarea", VarTaskNo);
        if CabTarea.FindFirst() then begin

            //URL DE LA TAREA
            RecordURL.GET(CabTarea."Nº Tarea");
            URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50161, RecordURL) + '">' + Text001 + '</a>';

            //AÑADIMOS TODOS LOS USUARIOS QUE RECIBIRÁN EL CORREO EN CASO QUE SEA DEPARTAMENTAL
            if VarDept <> '' then begin
                GroupMember.Reset();
                GroupMember.SetRange(Departamento, VarDept);
                if GroupMember.FindSet() then begin
                    repeat
                        Recipients.Add(GroupMember."E-Mail");
                    until GroupMember.Next() = 0;
                end;
            end
            else begin
                //AÑADIMOS USUARIO CREADOR DE TAREA QUE RECIBIRÁ EL CORREO
                UserSetup2.Reset();
                UserSetup2.SetRange("User ID", CabTarea."Solicitado/Usuario");
                if UserSetup2.FindFirst() then
                    Recipients.Add(UserSetup2."E-Mail");
            end;




            //TITULO DEL CORREO
            Title := STRSUBSTNO(VarTitle, VarTaskDescription);

            //BODY DEL CORREO
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + VarText + ' </strong><span style="color:#04D939">' + VarTaskNo + '</span> </h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

            //ENVIAR CORREO
            EmailMessage.Create(Recipients, Title, Body, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Default);

        end;
    end;
}