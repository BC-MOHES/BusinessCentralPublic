page 50284 "Entrada Horas Proyecto"
{
    Caption = 'Entrada Horas Proyecto';
    PageType = Card;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Recurso; Recurso)
                {
                    ApplicationArea = All;
                    TableRelation = Resource."No.";
                    Visible = BoolRecurso;
                    Editable = false;

                    trigger OnValidate()
                    var
                        RecItem: Record Item;
                        RecRecurso: Record Resource;
                    begin
                        RecRecurso.Reset();
                        RecRecurso.Get(Recurso);
                        NombreRecurso := RecRecurso.Name;
                    end;
                }
                field(NombreRecurso; NombreRecurso)
                {
                    ApplicationArea = All;
                    Visible = BoolRecurso;
                    Editable = false;
                    Caption = 'Resource Name';
                }
                field(ItemNo; ItemNo)
                {
                    ApplicationArea = All;
                    TableRelation = Item."No.";
                    Visible = BoolItem;
                    Editable = false;
                    Caption = 'Resource No.';

                    trigger OnValidate()
                    var
                        RecItem: Record Item;
                    begin
                        RecItem.Reset();
                        RecItem.Get(ItemNo);
                        ItemDescription := RecItem.Description;
                    end;
                }
                field(ItemDescription; ItemDescription)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                    Editable = false;
                    Caption = 'Item Description';
                }
                field(Variant; Variant)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                    Editable = false;
                    Caption = 'Variant';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PageTareas: page "Job Task Lines";
                        Tarea: Record "Job Task";
                        Tarea2: Record "Job Task";

                        ItemVariant: Record "Item Variant";
                    begin
                        ItemVariant.Reset();
                        ItemVariant.SetRange("Item No.", ItemNo);
                        if Page.RunModal(Page::"Item Variants", ItemVariant) = Action::LookupOK then
                            Variant := ItemVariant.Code;
                    end;
                }
                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }
                field(NProyecto; NProyecto)
                {
                    ApplicationArea = All;
                    TableRelation = Job."No." where(Blocked = const(" "));
                    Caption = 'Project No.';

                    trigger OnValidate()
                    var
                        RecProyecto: Record Job;
                    begin
                        RecProyecto.Reset();
                        if RecProyecto.get(NProyecto) then
                            NombreProyecto := RecProyecto.Description;
                        NFase := '';
                    end;
                }
                field(NombreProyecto; NombreProyecto)
                {
                    ApplicationArea = All;
                    Caption = 'Project Description';
                    Editable = false;
                }
                field(NFase; NFase)
                {
                    ApplicationArea = All;
                    Caption = 'Phase No.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PageTareas: page "Job Task Lines";
                        Tarea: Record "Job Task";
                        Tarea2: Record "Job Task";
                        Text001: Label 'You must select the project';
                        RFID: Record "Usuarios RFID";
                        RecJob: Record Job;
                    begin
                        if NProyecto <> '' then begin
                            if RecJob.get(NProyecto) then begin
                                if not RecJob.Global then
                                    CalculateDept(NProyecto)
                                else
                                    LetraTarea := '';
                            end;
                            //CalculateDept(NProyecto);
                            Tarea.Reset();
                            Tarea.SetRange("Job No.", NProyecto);
                            Tarea.SetRange("Job Task Type", Tarea."Job Task Type"::"Begin-Total");
                            Tarea.SetRange(Indentation, 1);
                            Tarea.SETFILTER(Tarea."Job Task No.", LetraTarea);
                            if Page.RunModal(Page::"Job Task Lines", Tarea) = Action::LookupOK then begin
                                Nfase := Tarea."Job Task No.";
                                NombreFase := Tarea.Description;
                                NTarea := '';
                            end;
                        end
                        else begin
                            Error(Text001);
                        end;
                    end;
                }
                field(NombreFase; NombreFase)
                {
                    ApplicationArea = All;
                    Caption = 'Phase Description';
                    Editable = false;
                }
                field(NTarea; NTarea)
                {
                    ApplicationArea = All;
                    Caption = 'Task No.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PageTareas: page "Job Task Lines";
                        Tarea: Record "Job Task";
                        Tarea2: Record "Job Task";
                        Text001: Label 'You must select the phase';
                    begin
                        if NFase <> '' then begin
                            //CalculateDept(NProyecto);
                            Tarea.Reset();
                            Tarea.SetRange("Job No.", NProyecto);
                            Tarea.SetRange("Job Task Type", Tarea."Job Task Type"::Posting);
                            Tarea.SETFILTER(Tarea."Job Task No.", NFase + '*');
                            if Page.RunModal(Page::"Job Task Lines", Tarea) = Action::LookupOK then begin
                                NTarea := Tarea."Job Task No.";
                                NombreTarea := Tarea.Description;
                            end;
                        end
                        else begin
                            Error(Text001);
                        end;
                    end;


                }
                field(NombreTarea; NombreTarea)
                {
                    ApplicationArea = All;
                    Caption = 'Task Description';
                    Editable = false;
                }
                field(Horas; Horas)
                {
                    ApplicationArea = All;
                    Visible = BoolRecurso;

                    trigger OnValidate()
                    var
                        RecRecurso: Record Resource;
                        EntradaHoras: Record "Entrada Horas";
                        SumaHoras: Decimal;
                        Text001: Label 'You cant do more hours';
                        RecJobLedgerEntry: Record "Job Ledger Entry";
                    begin
                        SumaHoras := Horas;
                        RecRecurso.Reset();
                        //SI SON HORAS PENDIENTES NO TENER EN CUENTA LA CANTIDAD DE HORAS

                        if RecRecurso.Get(Recurso) then begin
                            RecJobLedgerEntry.Reset();
                            RecJobLedgerEntry.SetRange("No.", Recurso);
                            RecJobLedgerEntry.SetRange("Posting Date", Fecha);
                            if RecJobLedgerEntry.FindSet() then begin
                                repeat
                                    SumaHoras := SumaHoras + RecJobLedgerEntry.Quantity;
                                until RecJobLedgerEntry.Next() = 0;
                            end;

                            SumaHoras := round(SumaHoras, 0.01, '<');

                            if SumaHoras > RecRecurso."Hours day" then
                                Error(Text001);

                        end;

                    end;
                }
                field(Cantidad; Cantidad)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                }
                field(Almacen; Almacen)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                    TableRelation = Location.Code;
                    Editable = false;
                }
                field(Ubicacion; Ubicacion)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    var

                        Inventario: Record "Inventory Overview";

                        Bin: Record Bin;
                        Text001: Label 'You must inform the warehouse';
                    begin
                        if Almacen = '' then
                            Error(Text001);


                        Bin.Reset();
                        Bin.SetRange("Location Code", Almacen);
                        if Page.RunModal(Page::"Bin List", Bin) = Action::LookupOK then
                            Ubicacion := Bin.Code;
                    end;

                }
                field(Lote; Lote)
                {
                    ApplicationArea = All;
                    Visible = BoolItem;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    var

                        Inventario: Record "Inventory Overview";
                        Text001: Label 'You must inform Item';
                        Text002: Label 'You must inform the warehouse';
                    begin
                        if ItemNo = '' then
                            Error(Text001);
                        if Almacen = '' then
                            Error(Text002);


                        Inventario.Reset();
                        Inventario.SetRange("Item No.", ItemNo);
                        Inventario.SetRange("Location Code", Almacen);
                        Inventario.SetRange("Variant Code", Variant);
                        if Page.RunModal(Page::"Inventory Overview", Inventario) = Action::LookupOK then
                            Lote := Inventario."Lot No.";
                    end;
                }

                field(Type; Type)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Type';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Registrar")
            {
                ApplicationArea = All;
                Image = Register;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Post';

                trigger OnAction()
                var
                    JobPlanningLine: Record "Job Planning Line";
                    RecJobPlanningLine: Record "Job Planning Line";
                    NLine: Integer;
                    JobJnlLine: Record "Job Journal Line";
                    JobJnlLine2: Record "Job Journal Line";
                    JobTransferLine: Codeunit "Job Transfer Line";
                    JobTransferJobPlanningLine: Page "Job Transfer Job Planning Line";
                    ConfFabr: Record "Manufacturing Setup";
                    MovReserva: Record 337;
                    NumMov: Integer;
                    Text001: Label 'You must inform Resource';
                    Text002: Label 'You must inform Item';
                    Text003: Label 'Information about the associated project or task is missing';
                begin
                    ConfFabr.Get();
                    JobJnlLine2.Reset();
                    JobJnlLine2.SetRange("Journal Template Name", ConfFabr."Libro diario Proyecto");
                    JobJnlLine2.SetRange("Journal Batch Name", ConfFabr."Sección diario Proyecto");
                    if not JobJnlLine2.IsEmpty then
                        JobJnlLine2.DeleteAll();

                    if Type = Type::Recurso then begin
                        if Recurso = '' then
                            Error(Text001);
                    end;

                    if Type = Type::Producto then begin
                        if ItemNo = '' then
                            Error(Text002);
                    end;

                    if (NProyecto <> '') and (NFase <> '') and (NTarea <> '') then begin
                        JobPlanningLine.Reset();
                        JobPlanningLine.SetRange("Job No.", NProyecto);
                        JobPlanningLine.SetRange("Job Task No.", NTarea);
                        if JobPlanningLine.FindLast() then
                            NLine := JobPlanningLine."Line No." + 10000
                        else
                            NLine := 10000;
                        if Type = Type::Recurso then begin
                            //INSERTAR LÍNEA DE PLANIFICACIÓN
                            RecJobPlanningLine.Init();
                            RecJobPlanningLine.Validate("Job No.", NProyecto);
                            RecJobPlanningLine.Validate("Job Task No.", NTarea);
                            RecJobPlanningLine.Validate("Line No.", NLine);
                            RecJobPlanningLine.Validate(Type, RecJobPlanningLine.Type::Resource);
                            RecJobPlanningLine.Validate("No.", Recurso);
                            RecJobPlanningLine.Validate("Quantity (Base)", Horas);
                            RecJobPlanningLine.Validate("Planning Date", Fecha);
                            RecJobPlanningLine.Validate("Planning Due Date", Fecha);
                            RecJobPlanningLine.Validate("Qty. to Transfer to Journal", Horas);

                            //MOVIMIENTO DE PROYECTO
                            JobTransferLine.FromPlanningLineToJnlLine(RecJobPlanningLine, Fecha, ConfFabr."Libro diario Proyecto", ConfFabr."Sección diario Proyecto", JobJnlLine);
                            JobJnlLine.Validate("Document No.", 'RECURSO');
                            JobJnlLine.Validate("Entry Type", JobJnlLine."Entry Type"::Usage);
                            JobJnlLine.Validate("Line Type", JobJnlLine."Line Type"::Budget);
                            JobJnlLine.Modify();
                            CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", JobJnlLine);
                        end;
                        if Type = Type::Producto then begin
                            //INSERTAR LÍNEA DE PLANIFICACIÓN
                            RecJobPlanningLine.Init();
                            RecJobPlanningLine.Validate("Job No.", NProyecto);
                            RecJobPlanningLine.Validate("Job Task No.", NTarea);
                            RecJobPlanningLine.Validate("Line No.", NLine);
                            RecJobPlanningLine.Validate(Type, RecJobPlanningLine.Type::Item);
                            RecJobPlanningLine.Validate("No.", ItemNo);
                            RecJobPlanningLine.Validate("Variant Code", Variant);
                            RecJobPlanningLine.Validate("Quantity (Base)", Cantidad);
                            RecJobPlanningLine.Validate("Planning Date", Fecha);
                            RecJobPlanningLine.Validate("Planning Due Date", Fecha);
                            RecJobPlanningLine.Validate("Location Code", Almacen);
                            RecJobPlanningLine.Validate("Bin Code", Ubicacion);
                            RecJobPlanningLine.Validate("Qty. to Transfer to Journal", Cantidad);

                            //MOVIMIENTO DE PROYECTO
                            JobTransferLine.FromPlanningLineToJnlLine(RecJobPlanningLine, Today, ConfFabr."Libro diario Proyecto", ConfFabr."Sección diario Proyecto", JobJnlLine);
                            JobJnlLine.Validate("Document No.", 'PRODUCTO');
                            JobJnlLine.Validate("Entry Type", JobJnlLine."Entry Type"::Usage);
                            JobJnlLine.Validate("Line Type", JobJnlLine."Line Type"::Budget);
                            JobJnlLine.Modify();

                            //GENERAR MOVIMIENTO DE RESERVA
                            MovReserva.RESET;
                            IF MovReserva.FINDLAST THEN
                                NumMov := MovReserva."Entry No." + 1;

                            MovReserva.INIT;
                            MovReserva."Entry No." := NumMov;
                            MovReserva.Positive := FALSE;
                            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                            MovReserva.VALIDATE("Source Type", 210);
                            MovReserva.VALIDATE("Source Subtype", 0);
                            MovReserva.VALIDATE("Source ID", ConfFabr."Libro diario Proyecto");
                            MovReserva.VALIDATE("Source Batch Name", ConfFabr."Sección diario Proyecto");
                            MovReserva.VALIDATE("Source Ref. No.", 10000);
                            MovReserva.VALIDATE("Item No.", ItemNo);
                            MovReserva.VALIDATE("Variant Code", Variant);
                            MovReserva.VALIDATE("Location Code", Almacen);
                            MovReserva.VALIDATE("Quantity (Base)", -Cantidad);
                            MovReserva.VALIDATE("Lot No.", Lote);
                            MovReserva."Creation Date" := WORKDATE;
                            MovReserva.INSERT;
                            CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", JobJnlLine);
                        end;

                        //LIMPIAR CAMPOS DE PROYECTO, FASE Y TAREA
                        NProyecto := '';
                        NFase := '';
                        NTarea := '';
                        Horas := 0;
                        NombreProyecto := '';
                        NombreFase := '';
                        NombreTarea := '';
                    end
                    else begin
                        Error(Text003);
                    end;
                end;
            }
            action("Registrar Todos Proyectos")
            {
                ApplicationArea = All;
                Image = Register;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Post All Projects';
                Visible = false;

                trigger OnAction()
                var
                    JobPlanningLine: Record "Job Planning Line";
                    RecJobPlanningLine: Record "Job Planning Line";
                    NLine: Integer;
                    JobJnlLine: Record "Job Journal Line";
                    JobJnlLine2: Record "Job Journal Line";
                    JobTransferLine: Codeunit "Job Transfer Line";
                    JobTransferJobPlanningLine: Page "Job Transfer Job Planning Line";
                    ConfFabr: Record "Manufacturing Setup";
                    MovReserva: Record 337;
                    NumMov: Integer;
                    Text001: Label 'You must inform Resource';
                    Text002: Label 'You must inform Item';
                    Text003: Label 'Information about the associated project or task is missing';
                    AllProjects: Record Job;
                begin

                    //COMPROBACIONES
                    ConfFabr.Get();
                    JobJnlLine2.Reset();
                    JobJnlLine2.SetRange("Journal Template Name", ConfFabr."Libro diario Proyecto");
                    JobJnlLine2.SetRange("Journal Batch Name", ConfFabr."Sección diario Proyecto");
                    if not JobJnlLine2.IsEmpty then
                        JobJnlLine2.DeleteAll();

                    if Type = Type::Recurso then begin
                        if Recurso = '' then
                            Error(Text001);
                    end;

                    if Type = Type::Producto then begin
                        if ItemNo = '' then
                            Error(Text002);
                    end;

                    if (NProyecto <> '') and (NFase <> '') and (NTarea <> '') then begin
                        AllProjects.Reset();
                        if AllProjects.FindSet() then begin
                            repeat
                                JobPlanningLine.Reset();
                                JobPlanningLine.SetRange("Job No.", AllProjects."No.");
                                JobPlanningLine.SetRange("Job Task No.", NTarea);
                                if JobPlanningLine.FindLast() then
                                    NLine := JobPlanningLine."Line No." + 10000
                                else
                                    NLine := 10000;
                                if Type = Type::Recurso then begin
                                    //INSERTAR LÍNEA DE PLANIFICACIÓN
                                    RecJobPlanningLine.Init();
                                    RecJobPlanningLine.Validate("Job No.", AllProjects."No.");
                                    RecJobPlanningLine.Validate("Job Task No.", NTarea);
                                    RecJobPlanningLine.Validate("Line No.", NLine);
                                    RecJobPlanningLine.Validate(Type, RecJobPlanningLine.Type::Resource);
                                    RecJobPlanningLine.Validate("No.", Recurso);
                                    RecJobPlanningLine.Validate("Quantity (Base)", Horas);
                                    RecJobPlanningLine.Validate("Planning Date", Fecha);
                                    RecJobPlanningLine.Validate("Planning Due Date", Fecha);
                                    RecJobPlanningLine.Validate("Qty. to Transfer to Journal", Horas);

                                    //MOVIMIENTO DE PROYECTO
                                    JobTransferLine.FromPlanningLineToJnlLine(RecJobPlanningLine, Fecha, ConfFabr."Libro diario Proyecto", ConfFabr."Sección diario Proyecto", JobJnlLine);
                                    JobJnlLine.Validate("Document No.", 'RECURSO');
                                    JobJnlLine.Validate("Entry Type", JobJnlLine."Entry Type"::Usage);
                                    JobJnlLine.Validate("Line Type", JobJnlLine."Line Type"::Budget);
                                    JobJnlLine.Modify();
                                    CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", JobJnlLine);
                                end;
                            until AllProjects.Next() = 0;
                        end;


                        //LIMPIAR CAMPOS DE PROYECTO, FASE Y TAREA
                        NProyecto := '';
                        NFase := '';
                        NTarea := '';
                        Horas := 0;
                        NombreProyecto := '';
                        NombreFase := '';
                        NombreTarea := '';
                    end
                    else begin
                        Error(Text003);
                    end;
                end;
            }
            action("Actualizar desde Inventario")
            {
                ApplicationArea = All;
                Image = Inventory;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = BoolItem;
                Caption = 'Update from Inventory';

                trigger OnAction()
                var
                    RecInvetario: Record "Inventory Overview";
                begin
                    if Page.RunModal(Page::"Inventory Overview", RecInvetario) = Action::LookupOK then begin
                        ItemNo := RecInvetario."Item No.";
                        ItemDescription := RecInvetario."Item Description";
                        Variant := RecInvetario."Variant Code";
                        Almacen := RecInvetario."Location Code";
                        if RecInvetario."Location Code" = 'MOEHS' then
                            Ubicacion := 'GENERAL'
                        else
                            Ubicacion := RecInvetario."Bin Code";
                        Lote := RecInvetario."Lot No.";
                    end;
                end;
            }
        }
    }

    var
        Recurso: Code[50];
        NombreRecurso: Text;
        Departamento: Code[50];
        ItemNo: Code[20];
        ItemDescription: Text;
        Fecha: Date;
        NProyecto: Code[20];
        NFase: Code[20];
        NTarea: Code[20];
        NombreProyecto: Text;
        NombreFase: Text;
        NombreTarea: Text;
        Type: Option "Recurso","Producto";
        BoolRecurso: Boolean;
        BoolItem: Boolean;
        Horas: Decimal;
        Cantidad: Decimal;
        Almacen: Code[20];
        Ubicacion: Code[20];
        Lote: Code[20];
        Variant: Code[20];
        LetraTarea: Code[20];

    trigger OnOpenPage()
    var
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Resource hours, Product consumption';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        Text003: Label 'Option not selected';



        EntradaHoras: Page 50077;
        ProductionOrder: Record 5405;

        ScannerPage: Page "RFID Scanner";
        Options1: Text[80];
        Selected1: Integer;
        Text000_1: Label 'Scan with camera, RFID Scanner';
        Text001_1: Label 'You selected option %1.';
        Text002_1: Label 'Choose one of the options :';
        UsuarioRFID: Record "Usuarios RFID";
        IntroducirRFID: Page "Introducir RFID";
        Text003_1: Label 'You are not authorized to enter';
        Text004: Label 'Welcome %1';
        Text006: Label 'Process canceled';
        g_codUsuario: code[50];
        RecEntradaHoras: Record "Entrada Horas";
        RecRecurso: Record Resource;
        WorkShift: Record "Work Shift";
        Text005: Label 'The user with RIFD %1 registered as a Person has not been found';
        TypeHelper: Codeunit "Type Helper";
        TiempoCambioTurno: Time;
        TiempoCambioTurno2: Time;
        UserSetup: Record "User Setup";
    begin
        Options := Text000;
        Selected := Dialog.StrMenu(Options, 1, Text002);
        if Selected = 1 then begin
            Type := Type::Recurso;
            BoolRecurso := true;
            BoolItem := false;
        end
        else begin
            if Selected = 2 then begin
                Type := Type::Producto;
                BoolRecurso := false;
                BoolItem := true;
            end
            else
                Error(Text003);
        end;

        Fecha := Today;

        if IntroducirRFID.RunModal() = Action::OK then begin
            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                Error(Text003_1)
            else begin
                g_codUsuario := UsuarioRFID."Identification Code";

                //MIRAR SI EXISTE RECURSO
                RecRecurso.Reset();
                if RecRecurso.Get(g_codUsuario) then begin
                    Message(Text004, UsuarioRFID."Full Name");
                    Recurso := RecRecurso."No.";
                    NombreRecurso := RecRecurso.Name;
                    Departamento := RecRecurso."Job Title";
                end
                else
                    Error(Text005, g_codUsuario);

            end;
        end;

    end;

    //MÉTODO PARA CALCULAR DEPARTAMENTO SEGÚN RECURSO (QUE A SU VEZ LO COGE DE RFID)
    procedure CalculateDept(RecNProyecto: Code[20])
    var
        RecJobTask: Record "Job Task";
        Text001: Label 'There is no department that you belong to in this project. Would you like to see the other departments?';
        Text002: Label 'Process canceled';
        ControlLetra: Boolean;
    begin
        RecJobTask.Reset();
        RecJobTask.SetRange("Job No.", RecNProyecto);
        RecJobTask.SetRange("Job Task Type", RecJobTask."Job Task Type"::"Begin-Total");
        RecJobTask.SetRange(Indentation, 0);
        RecJobTask.SetFilter(Description, Departamento);
        if RecJobTask.Findset() then begin
            repeat
                if not ControlLetra then begin
                    LetraTarea := RecJobTask."Job Task No." + '*';
                    ControlLetra := true;
                end
                else
                    LetraTarea := LetraTarea + '|' + RecJobTask."Job Task No." + '*';
            until RecJobTask.Next() = 0;
        end
        else begin
            if Confirm(Text001, false) then
                LetraTarea := ''
            else
                Error(Text002);
        end;
    end;

}