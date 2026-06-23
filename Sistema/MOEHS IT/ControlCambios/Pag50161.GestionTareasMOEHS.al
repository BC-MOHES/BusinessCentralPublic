/// <summary>
/// Page Gestion Tareas MOEHS (ID 50161).
/// </summary>
page 50161 "Gestion Tareas MOEHS"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Cab. Gestion Tareas MOEHS";
    Caption = 'Gestión Desarrollos BC';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                Caption = '';
                field("Nº Tarea"; "Nº Tarea")
                {
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }

                field(Descripcion; Descripcion)
                {
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Descripción Extendida"; "Descripción Extendida")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    Editable = BoolEditable;
                }

                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Solicitado/Usuario"; "Solicitado/Usuario")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field(Departamento; Departamento)
                {
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Tipo petición"; "Tipo petición")
                {
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field(Mejora; Mejora)
                {
                    ApplicationArea = All;

                    Editable = BoolEditable;
                }
                field(Comentarios; Comentarios)
                {
                    ApplicationArea = All;
                    Editable = BoolRejectionReason;
                    MultiLine = true;
                }
                field("Fecha Límite"; "Fecha Límite")
                {
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Estado Peticion New"; "Estado Peticion New")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Fecha Ult.Actualización"; "Fecha Ult.Actualización")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Fecha Fin"; "Fecha Fin")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Release; Release)
                {
                    ApplicationArea = All;
                    Editable = ShowImplProd;
                }


            }
            part(Lineas; "Lin. Gestion Tareas MOEHS")
            {
                SubPageView = sorting("Nº Tarea", "Nº Linea") order(ascending);
                SubPageLink = "Nº Tarea" = field("Nº Tarea");
            }
        }
        area(FactBoxes)
        {
            // part("Imagen Linea Incidencia"; "Imagen Linea Incidencia")
            // {
            //     ApplicationArea = All;
            //     Provider = "Lin. incidencia";
            //     SubPageLink = "No." = FIELD("No."), "No. línea" = field("No. línea");
            // }
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(50050), "Source No. Filter" = field("Nº Tarea");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("No GMP")
            {
                Caption = 'No GMP';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = "8ball";

                // trigger OnAction()
                // begin
                //     //afegir accio per afegir tarea.
                //     Mejora := 'NO GMP';
                // end;
            }
            action("Abrir Cambio ShareMe")
            {
                Caption = 'Open Change in ShareMe';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = OpenJournal;

                trigger OnAction()
                begin
                    //afegir accio per afegir tarea.
                    Hyperlink('http://srvshp2019/App_PortalCalidad/App_ControlCambios/default.aspx');
                end;
            }
            action("Auditoria cambios")
            {
                Caption = 'Status change audit';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeBatch;

                trigger OnAction()
                var
                    RecAudit: Record "Audit Task";
                    PagAudit: Page "Audit Task";
                begin
                    RecAudit.Reset();
                    RecAudit.SetRange("Task No.", Rec."Nº Tarea");
                    PagAudit.SetTableView(RecAudit);
                    PagAudit.SetViewMode();
                    PagAudit.RunModal();
                end;
            }
            action(Lanzar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ReleaseDoc;
                Caption = 'Release';
                Visible = ShowLaunch;
                trigger OnAction()
                var
                    Text001: Label 'You cannot release the task unless you are the user who created it';
                    Text002: Label 'In order to launch a new task, the "Request Status" must be "New"';

                begin

                    if UserId <> "Solicitado/Usuario" then
                        Error(Text001);

                    // if Mejora = '' then
                    //     Error('No puede lanzar la tarea si el campo "Cód. Control de Cambios" está vacío');

                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Nuevo then
                        Error(Text002);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Lanzado, UserId);

                    //ENVIAR MAIL
                    CodeunitDevelopment.SendMail(ITDept, LaunchTitle, LaunchText, Rec."Nº Tarea", Rec.Descripcion, '');

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Lanzado);

                end;
            }
            action(Viable)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ReleaseDoc;
                Visible = ShowViable;
                Caption = 'Viable';
                trigger OnAction()
                var
                    Text001: Label 'For a task to be considered "Viable", its "Request Status" must be "Launched"';
                begin

                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Lanzado then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Viable, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(QADept, ViableTitle, ViableText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', ViableTitle, ViableText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Viable);

                end;
            }

            action(NoViable)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ReleaseDoc;
                Visible = ShowViable;
                Caption = 'No Viable';
                trigger OnAction()
                var
                    Text001: Label 'For a task to be considered "No Viable", its "Request Status" must be "Launched"';
                begin

                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Lanzado then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::NoViable, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(QADept, NoViableTitle, NoViableText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', NoViableTitle, NoViableText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::NoViable);

                end;
            }
            action(Aprobar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = ShowApprove;
                Caption = 'Approve';
                trigger OnAction()
                var
                    Text001: Label 'In order for a task to be approved, the "Request Status" must be "Viable"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Viable then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Aprobado, UserId);


                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(ITDept, ApproveTitle, ApproveText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', ApproveTitle, ApproveText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Aprobado);
                end;
            }
            action(Rechazar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Cancel;
                Visible = ShowApprove;
                Caption = 'Reject';

                trigger OnAction()
                var
                    Text001: Label 'In order for a task to be approved, the "Request Status" must be "Viable"';
                    Text002: Label 'In order to reject the task, the "Rejection reason" field must contain data';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Viable then
                        Error(Text001);

                    //Comprobar campo comentario con datos
                    if Rec.Comentarios = '' then
                        Error(Text002);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Rechazado, UserId);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Cerrado, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(ITDept, RejectTitle, RejectText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', RejectTitle, RejectText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Cerrado);
                end;
            }
            action(Programar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowProgram;
                Caption = 'Program';
                trigger OnAction()
                var
                    Text001: Label 'In order to program a task, the "Request Status" must be "Approved"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Aprobado then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Programando, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail('', ProgramTitle, ProgramText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Programando);
                end;
            }
            action(Testear)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowTest;
                Caption = 'Test';
                trigger OnAction()
                var
                    Text001: Label 'In order to test a task, the "Request Status" must be "Programmed"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Programando then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Testeando, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail('', TestTitle, TestText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Testeando);

                end;
            }
            action(ImplementarTest)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowImplTest;
                Caption = 'Implement in test';
                trigger OnAction()
                var
                    Text001: Label 'In order to implement in test a task, the "Request Status" must be "Test"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Testeando then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::ImplementadoTest, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail('', ImplementTestTitle, ImplementTestText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::ImplementadoTest);
                end;
            }
            action(Verificar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowVerify;
                Caption = 'Verify';
                trigger OnAction()
                var
                    Text001: Label 'In order to verify a task, the "Request Status" must be "Implemented in test"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::ImplementadoTest then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Verificado, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(ITDept, VerifyTitle, VerifyText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', VerifyTitle, VerifyText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Verificado);
                end;
            }
            action(NoVerificar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowVerify;
                Caption = 'No verify';
                trigger OnAction()
                var
                    Text001: Label 'In order to no verify a task, the "Request Status" must be "Implemented in test"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::ImplementadoTest then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Programando, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(ITDept, NoVerifyTitle, NoVerifyText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', NoVerifyTitle, NoVerifyText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Programando);
                end;
            }
            action(ImplementarProduccion)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Open;
                Visible = ShowImplProd;
                Caption = 'Implement in production';
                trigger OnAction()
                var
                    Text001: Label 'In order to implement in production a task, the "Request Status" must be "Verified"';
                    Text002: Label 'In order to implement to production, the "Release" field must be informed';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::Verificado then
                        Error(Text001);

                    if Release = '' then
                        Error(Text002);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::ImplementadoProduccion, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail('', ImplementProductionTitle, ImplementProductionText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::ImplementadoProduccion);
                end;
            }
            action(Cerrar)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Close;
                Visible = ShowClose;
                Caption = 'Close';

                trigger OnAction()
                var
                    Text001: Label 'In order to close a task, the "Request Status" must be "Implemented in production"';
                begin
                    if "Estado Peticion New" <> Rec."Estado Peticion New"::ImplementadoProduccion then
                        Error(Text001);

                    //CAMBIAR EL ESTADO DE LA PETICIÓN, GENERAR REGISTRO CAMBIO DESARROLLO Y ENVIAR MAIL
                    CodeunitDevelopment.ChangeStatus(Rec."Nº Tarea", Rec."Estado Peticion New", Rec."Estado Peticion New"::Cerrado, UserId);

                    //ENVIAR MAILS
                    CodeunitDevelopment.SendMail(ITDept, CloseTitle, CloseText, Rec."Nº Tarea", Rec.Descripcion, '');
                    CodeunitDevelopment.SendMail('', CloseTitle, CloseText, Rec."Nº Tarea", Rec.Descripcion, Rec."Solicitado/Usuario");

                    //ACTUALIZAR VISIBILIDAD Y EDICIÓN DE CAMPOS Y ACCIONES
                    SetVisibilityAndEditable(Rec."Estado Peticion New"::Cerrado);
                end;
            }
        }
        area(Navigation)
        {

        }
    }

    trigger OnAfterGetRecord()
    var
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
    begin

        ManufSetup.get();
        ITDept := ManufSetup."IT Group";
        QADept := ManufSetup."Approving QA Group";

    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetVisibilityAndEditable(Rec."Estado Peticion New");
    end;

    trigger OnOpenPage()
    begin
        SetVisibilityAndEditable(Rec."Estado Peticion New");
    end;



    trigger OnNewRecord(BelowxRec: Boolean)
    var
        ManufSetup: Record "Manufacturing Setup";
        NoSeries: Record "No. Series";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
        CodBCDevelopment: Codeunit BCDevelopment;
    begin
        "Solicitado/Usuario" := UserId;
        Fecha := Today;

        if "Nº Tarea" = '' then begin
            ManufSetup.Get();
            ManufSetup.TestField("No. serie Tareas IT");
            NoSeries.GET(ManufSetup."No. serie Tareas IT");
            "Nº Tarea" := CodBCDevelopment.NextGlobalNo(NoSeries.Code);
        end;
    end;


    var
        myInt: Integer;
        BoolQA: Boolean;
        BoolIT: Boolean;
        BoolEditable: Boolean;
        BoolRejectionReason: Boolean;

        Bool1: Boolean;
        Bool2: Boolean;
        Bool3: Boolean;
        Bool4: Boolean;
        Bool5: Boolean;
        Bool6: Boolean;
        Bool7: Boolean;
        Bool8: Boolean;
        Bool9: Boolean;

        ShowLaunch: Boolean;        // Bool1
        ShowViable: Boolean;        // Bool2
        ShowApprove: Boolean;       // Bool3
        ShowProgram: Boolean;       // Bool4
        ShowTest: Boolean;          // Bool5
        ShowImplTest: Boolean;      // Bool6
        ShowVerify: Boolean;        // Bool7
        ShowImplProd: Boolean;      // Bool8
        ShowClose: Boolean;       // Bool9

        CodeunitDevelopment: Codeunit BCDevelopment;
        ManufSetup: Record "Manufacturing Setup";
        ITDept: Code[100];
        QADept: Code[100];

        //TITULOS Y TEXTOS DE LOS MAILS
        //LANZAR
        LaunchTitle: Label 'New task: %1';
        LaunchText: Label 'The task has been launched ';

        //VIABLE
        ViableTitle: Label 'Viable task: %1';
        ViableText: Label 'IT has marked the task as viable ';

        //NO VIABLE
        NoViableTitle: Label 'No viable task: %1';
        NoViableText: Label 'IT has marked the task as no viable ';

        //APROBAR
        ApproveTitle: Label 'Task approved: %1';
        ApproveText: Label 'QA has approved the task ';

        //RECHAZAR
        RejectTitle: Label 'Task rejected: %1';
        RejectText: Label 'QA has rejected the task';

        //PROGRAMAR
        ProgramTitle: Label 'Task in programmation: ';
        ProgramText: Label 'IT has started programming the task ';

        //TESTEAR
        TestTitle: Label 'Task in testing: %1';
        TestText: Label 'IT has started testing the task ';

        //IMPLEMENTAR TEST
        ImplementTestTitle: Label 'Task implemented in test: ';
        ImplementTestText: Label 'IT has implemented in test the task ';

        //VERIFICAR
        VerifyTitle: Label 'Task verified: %1';
        VerifyText: Label 'The user has verified the task ';

        //NO VERIFICAR
        NoVerifyTitle: Label 'Task not verified: %1';
        NoVerifyText: Label 'The user has not verified the task ';

        //IMPLEMENTAR PRODUCCION
        ImplementProductionTitle: Label 'Task implemented in production: %1';
        ImplementProductionText: Label 'IT has implemented in production the task';

        //CERRAR
        CloseTitle: Label 'Task closed: %1';
        CloseText: Label 'The user has closed the task ';

    procedure SetVisibilityAndEditable(StatusTask: Enum DevelopmentStatus)
    var
        GroupMember: Record "User Setup";
    begin
        ManufSetup.get();
        ITDept := ManufSetup."IT Group";
        QADept := ManufSetup."Approving QA Group";

        // Bool1 := false;
        // Bool2 := false;
        // Bool3 := false;
        // Bool4 := false;
        // Bool5 := false;
        // Bool6 := false;
        // Bool7 := false;
        // Bool8 := false;
        // Bool9 := false;

        ShowLaunch := false;
        ShowViable := false;
        ShowApprove := false;
        ShowProgram := false;
        ShowTest := false;
        ShowImplTest := false;
        ShowVerify := false;
        ShowImplProd := false;
        ShowClose := false;

        CodeunitDevelopment.ActionVisibility(StatusTask, ShowLaunch, ShowViable, ShowApprove, ShowProgram, ShowTest, ShowImplTest, ShowVerify, ShowImplProd, ShowClose);
        CodeunitDevelopment.ActionVisibilityDepartment(Rec."Solicitado/Usuario", ShowLaunch, ShowViable, ShowApprove, ShowProgram, ShowTest, ShowImplTest, ShowVerify, ShowImplProd, ShowClose);

        if "Estado Peticion New" = "Estado Peticion New"::Nuevo then
            BoolEditable := true
        else
            BoolEditable := false;

        if "Estado Peticion New" = "Estado Peticion New"::Viable then begin
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, QADept);
            GroupMember.SetRange("User ID", UserId);
            if GroupMember.FindFirst() then
                BoolRejectionReason := true
            else
                BoolRejectionReason := false;
        end
        else
            BoolRejectionReason := false;

    end;
}