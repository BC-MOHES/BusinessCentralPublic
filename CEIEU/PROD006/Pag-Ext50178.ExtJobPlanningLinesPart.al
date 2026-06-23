pageextension 50178 ExtJobPlanningLinesPart extends "Job Planning Lines Part"
{


    actions
    {
        addafter(CreatePurchaseOrder)
        {
            action("Revertir movimiento")
            {
                ApplicationArea = All;
                Image = Undo;
                Promoted = true;
                Caption = 'Undo Movement';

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

                    SelectedJobPlanningLine: Record "Job Planning Line";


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
                    Recurso: Code[50];
                    NombreRecurso: Text;
                    Departamento: Code[50];
                    Text007: Label 'You cannot undo hours that you have not entered yourself.';
                begin
                    //COMPROBAR QUE SE ESTÁ REVIRTIENDO HORAS PROPIAS
                    if IntroducirRFID.RunModal() = Action::OK then begin
                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                            Error(Text003_1)
                        else begin
                            g_codUsuario := UsuarioRFID."Identification Code";

                            //MIRAR SI EXISTE RECURSO
                            RecRecurso.Reset();
                            if not RecRecurso.Get(g_codUsuario) then
                                Error(Text005, g_codUsuario);

                        end;
                    end;

                    CurrPage.SetSelectionFilter(SelectedJobPlanningLine);

                    if SelectedJobPlanningLine.FindSet() then begin
                        repeat
                            if SelectedJobPlanningLine."No." <> g_codUsuario then
                                Error(Text007);
                            ConfFabr.Get();
                            JobJnlLine2.Reset();
                            JobJnlLine2.SetRange("Journal Template Name", ConfFabr."Libro diario Proyecto");
                            JobJnlLine2.SetRange("Journal Batch Name", ConfFabr."Sección diario Proyecto");
                            if not JobJnlLine2.IsEmpty then
                                JobJnlLine2.DeleteAll();

                            JobPlanningLine.Reset();
                            JobPlanningLine.SetRange("Job No.", SelectedJobPlanningLine."Job No.");
                            JobPlanningLine.SetRange("Job Task No.", SelectedJobPlanningLine."Job Task No.");
                            if JobPlanningLine.FindLast() then
                                NLine := JobPlanningLine."Line No." + 10000
                            else
                                NLine := 10000;
                            if SelectedJobPlanningLine.Type = SelectedJobPlanningLine.Type::Resource then begin
                                //INSERTAR LÍNEA DE PLANIFICACIÓN
                                RecJobPlanningLine.Init();
                                RecJobPlanningLine.Validate("Job No.", SelectedJobPlanningLine."Job No.");
                                RecJobPlanningLine.Validate("Job Task No.", SelectedJobPlanningLine."Job Task No.");
                                RecJobPlanningLine.Validate("Line No.", NLine);
                                RecJobPlanningLine.Validate(Type, RecJobPlanningLine.Type::Resource);
                                RecJobPlanningLine.Validate("No.", SelectedJobPlanningLine."No.");
                                RecJobPlanningLine.Validate("Quantity (Base)", -abs(SelectedJobPlanningLine."Quantity (Base)"));
                                RecJobPlanningLine.Validate("Planning Date", SelectedJobPlanningLine."Planning Date");
                                RecJobPlanningLine.Validate("Planning Due Date", SelectedJobPlanningLine."Planning Due Date");
                                RecJobPlanningLine.Validate("Qty. to Transfer to Journal", -abs(SelectedJobPlanningLine."Quantity (Base)"));

                                //MOVIMIENTO DE PROYECTO
                                JobTransferLine.FromPlanningLineToJnlLine(RecJobPlanningLine, SelectedJobPlanningLine."Planning Date", ConfFabr."Libro diario Proyecto", ConfFabr."Sección diario Proyecto", JobJnlLine);
                                JobJnlLine.Validate("Document No.", 'RECURSO');
                                JobJnlLine.Validate("Entry Type", JobJnlLine."Entry Type"::Usage);
                                JobJnlLine.Validate("Line Type", JobJnlLine."Line Type"::Budget);
                                JobJnlLine.Modify();
                                CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", JobJnlLine);
                            end;
                            if Rec.Type = Rec.Type::Item then begin
                                //INSERTAR LÍNEA DE PLANIFICACIÓN
                                RecJobPlanningLine.Init();
                                RecJobPlanningLine.Validate("Job No.", SelectedJobPlanningLine."Job No.");
                                RecJobPlanningLine.Validate("Job Task No.", SelectedJobPlanningLine."Job Task No.");
                                RecJobPlanningLine.Validate("Line No.", NLine);
                                RecJobPlanningLine.Validate(Type, RecJobPlanningLine.Type::Item);
                                RecJobPlanningLine.Validate("No.", SelectedJobPlanningLine."No.");
                                RecJobPlanningLine.Validate("Variant Code", SelectedJobPlanningLine."Variant Code");
                                RecJobPlanningLine.Validate("Quantity (Base)", -abs(SelectedJobPlanningLine."Quantity (Base)"));
                                RecJobPlanningLine.Validate("Planning Date", SelectedJobPlanningLine."Planning Date");
                                RecJobPlanningLine.Validate("Planning Due Date", SelectedJobPlanningLine."Planning Due Date");
                                RecJobPlanningLine.Validate("Location Code", SelectedJobPlanningLine."Location Code");
                                RecJobPlanningLine.Validate("Bin Code", SelectedJobPlanningLine."Bin Code");
                                RecJobPlanningLine.Validate("Qty. to Transfer to Journal", -abs(SelectedJobPlanningLine."Quantity (Base)"));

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
                                MovReserva.VALIDATE("Item No.", SelectedJobPlanningLine."No.");
                                MovReserva.VALIDATE("Variant Code", SelectedJobPlanningLine."Variant Code");
                                MovReserva.VALIDATE("Location Code", SelectedJobPlanningLine."Location Code");
                                MovReserva.VALIDATE("Quantity (Base)", SelectedJobPlanningLine."Quantity (Base)");
                                MovReserva.VALIDATE("Lot No.", SelectedJobPlanningLine."Lot No.");
                                MovReserva."Creation Date" := WORKDATE;
                                MovReserva.INSERT;
                                CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", JobJnlLine);
                            end;
                        until SelectedJobPlanningLine.Next() = 0;
                    end;



                end;
            }
        }
    }
}