page 50128 "Registro Pesadas Producción"
{
    ApplicationArea = All;
    Caption = 'Production Weighing Record';
    PageType = List;
    SourceTable = "Registro pesadas producción";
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
                field("Nº Pesada"; "Nº Pesada")
                {
                    ApplicationArea = All;
                }
                field("Nº OP"; "Nº OP")
                {
                    ApplicationArea = All;
                }
                field("Nº Tambor"; "Nº Tambor")
                {
                    ApplicationArea = All;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                }
                field(Lote; Lote)
                {
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    ApplicationArea = All;
                }
                field(Empresa; Empresa)
                {
                    ApplicationArea = All;
                }
                field("Peso Tara"; "Peso Tara")
                {
                    ApplicationArea = All;
                }
                field("Peso Neto"; "Peso Neto")
                {
                    ApplicationArea = All;
                }
                field(Fecha_Hora; Fecha_Hora)
                {
                    ApplicationArea = All;
                }
                field("Nº Báscula"; "Nº Báscula")
                {
                    ApplicationArea = All;
                }
                field(Variante; Variante)
                {
                    ApplicationArea = All;
                }
                field(Printed; Printed)
                {
                    ApplicationArea = All;
                }
                field(Item; Item)
                {
                    ApplicationArea = All;
                }
                field("Nombre Quimico"; "Nombre Quimico")
                {
                    ApplicationArea = All;
                }
                field(Modul; Modul)
                {
                    ApplicationArea = All;
                }
                field(ADR; ADR)
                {
                    ApplicationArea = All;
                }
                field(Picto; Picto)
                {
                    ApplicationArea = All;
                }
                field(NCopias; NCopias)
                {
                    ApplicationArea = All;
                }
                field("Estado Reimpresion"; "Estado Reimpresion")
                {
                    ApplicationArea = All;
                }
                field(Printer; Printer)
                {
                    ApplicationArea = All;
                }

            }

            group(Control30)
            {
                Caption = 'Totals';
                fixed(Control1901776101)
                {
                    Caption = 'Totals';
                    group("Total Net Weight")
                    {
                        //Caption = 'Turno Seleccionado';
                        field(TotalPesoNeto; TotalPesoNeto)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Total Net Weight';
                            Editable = false;
                            Visible = true;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Cambio estado impresa")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Visible = BoolVisibility;
                Caption = 'Change printed status';

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Registro pesadas producción";
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            if ImprEtiquetas.Printed = true then
                                ImprEtiquetas.Printed := false
                            else
                                ImprEtiquetas.Printed := true;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
            action("Cambiar pesada")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Image = Calculate;
                Caption = 'Change heavy';

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Registro pesadas producción";
                    ProdOrder: Record "Production Order";
                    PagSolCantidad: Page "Solicitar cantidad";
                    NuevaCantidad: Decimal;
                    CabSol: Record "Cab. solicitud aprobación QA";
                    LinSol: Record "Lin. solicitud aprobación QA";
                    Cod50000: Codeunit 50000;
                    Contador: Integer;
                    PesoNeto: Decimal;

                    MotivoCambio: Text;
                    Text001: Label 'Weight change of this weight is in requested status';
                    Text002: Label 'Process cancelled';
                    Text003: Label 'Weight change request sent';
                begin
                    // CurrPage.SetSelectionFilter(ImprEtiquetas);

                    // IF ImprEtiquetas.FINDSET THEN BEGIN
                    //     repeat
                    //         ProdOrder.Reset();
                    //         ProdOrder.SetRange("No.", ImprEtiquetas."Nº OP");
                    //         if ProdOrder.FindFirst() then begin
                    //             ProdOrder."Lote Finalizado" := 0;
                    //             ProdOrder.Modify();
                    //         end;
                    //         PagSolCantidad.SetVisibilidad();
                    //         if PagSolCantidad.RunModal() = Action::OK then begin
                    //             ImprEtiquetas."Peso Neto" := PagSolCantidad.GetNewQty2();
                    //         end;
                    //         ImprEtiquetas.Printed := false;
                    //         ImprEtiquetas.Modify();
                    //     until ImprEtiquetas.Next() = 0;
                    // end;
                    CurrPage.SetSelectionFilter(ImprEtiquetas);
                    if ImprEtiquetas.FindSet() then begin
                        repeat
                            if ImprEtiquetas."Estado Reimpresion" = ImprEtiquetas."Estado Reimpresion"::Solicitado then
                                Error(Text001);
                        until ImprEtiquetas.Next() = 0;
                    end;
                    PagSolCantidad.SetVisibilidad();
                    if PagSolCantidad.RunModal() = Action::OK then begin
                        PesoNeto := PagSolCantidad.GetNewQty2();
                        MotivoCambio := PagSolCantidad.GetMotivoCambioPesada();
                    end
                    else
                        Error(Text002);
                    CabSol.Init();
                    CabSol.No := '';
                    CabSol.Observations := MotivoCambio;
                    CabSol.Insert(true);
                    Contador := 10000;

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            LinSol.Reset();
                            LinSol.Init();
                            LinSol.No := CabSol.No;
                            LinSol."Nº línea" := Contador;
                            LinSol."Type Line" := LinSol."Type Line"::"Change Pesada";
                            //LinSol."Nº línea" := ReprintLims.ORIGREC;
                            LinSol.OP := ImprEtiquetas."Nº OP";
                            LinSol.NPesada := ImprEtiquetas."Nº Pesada";
                            LinSol."Peso Neto" := PesoNeto;
                            Linsol.Observaciones := MotivoCambio;
                            LinSol.Insert(true);
                            Contador += 10000;
                        until ImprEtiquetas.Next() = 0;
                    end;

                    Cod50000.LanzarPropuestaQA(CabSol);
                    Message(Text003);
                    ImprEtiquetas."Estado Reimpresion" := ImprEtiquetas."Estado Reimpresion"::Solicitado;
                    ImprEtiquetas.Modify();

                end;
            }
            action("Reimprimir resumen de pesadas")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Image = Print;

                Caption = 'Reprint summary of weighings';

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Registro pesadas producción";
                    ImprEtiquetas2: Record "Registro pesadas producción";
                    ProdOrder: Record "Production Order";
                    Text001: Label 'There is a weighing in status requested for weight change';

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
                    Options: Text[80];
                    Selected: Integer;
                    UserSetup: Record "User Setup";
                    UserGroup: Record "User Group MOEHS";
                begin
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

                    CurrPage.SetSelectionFilter(ImprEtiquetas);
                    if ImprEtiquetas.FindFirst() then begin
                        ImprEtiquetas2.Reset();
                        ImprEtiquetas2.SetRange("Nº OP", ImprEtiquetas."Nº OP");
                        if ImprEtiquetas2.FindSet() then begin
                            repeat
                                if ImprEtiquetas2."Estado Reimpresion" = ImprEtiquetas2."Estado Reimpresion"::Solicitado then
                                    Error(Text001);
                            until ImprEtiquetas2.Next() = 0;
                        end;
                        ImprEtiquetas2.Reset();
                        ImprEtiquetas2.SetRange("Nº OP", ImprEtiquetas."Nº OP");
                        if ImprEtiquetas2.FindSet() then begin
                            repeat
                                ImprEtiquetas2.Printed := false;
                                ImprEtiquetas2.Modify();
                                ImprEtiquetas2.Printed := true;
                                ImprEtiquetas2.Modify();
                            until ImprEtiquetas2.Next() = 0;
                        end;
                        ProdOrder.Reset();
                        ProdOrder.SetRange("No.", ImprEtiquetas."Nº OP");
                        if ProdOrder.FindFirst() then begin
                            ProdOrder."Lote Finalizado" := 1;
                            ProdOrder.Modify();
                        end;
                    end;
                end;
            }
            action("Eliminar pesadas")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Image = Delete;
                Caption = 'Remove heavy';

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Registro pesadas producción";
                    PesadasEliminar: Record "Registro pesadas producción";

                    //VARIABLES PARA ENVIAR CORREO
                    UserSetup2: Record "User Setup";

                    Body: Text;
                    QALines: Text;
                    Título: Text;
                    Footer: Text;
                    Cont: Integer;

                    Recipients1: List of [Text];
                    Recipients2: List of [Text];
                    ManufSetup: Record "Manufacturing Setup";
                    ExistingBodyText: Text;
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    Text50001: Label 'Heavy No.: %1   Tambor No.: %2   Lot: %3   Net Weight: %4 ';

                    SolicitarMotivoEliminacion: Page "Solicitar observaciones";
                    MotivoEliminacion: Text;
                    TextListaPesadas: Text;

                    RecPorductionOrder: Record "Production Order";
                    Text001: Label 'Reason for deletion:';
                    Text002: Label 'Process cancelled by user';
                    Text003: Label 'Elimination of heavy OP';
                    Text004: Label 'The heavy OP has been removed ';
                    Text005: Label 'List of heavy weights: ';
                    Text006: Label 'Are you sure you want to delete ALL the entries in OP %1?';
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);
                    IF CONFIRM(Text006, TRUE, ImprEtiquetas."Nº OP") THEN BEGIN

                        SolicitarMotivoEliminacion.LOOKUPMODE := TRUE;
                        SolicitarMotivoEliminacion.SetVisibilityMotivoEliminacion();
                        IF SolicitarMotivoEliminacion.RUNMODAL = ACTION::LookupOK THEN begin
                            MotivoEliminacion := Text001 + ' ' + SolicitarMotivoEliminacion.GetMotivoEliminacion();
                        end
                        else
                            Error(Text002);

                        ManufSetup.Get();
                        UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                        if UserSetup2.FindSet() then begin
                            repeat
                                Recipients1.Add(UserSetup2."E-Mail");
                            until UserSetup2.next = 0;
                        end;

                        //Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La solicitud de producción </strong><span style="color:#04D939">' + Rec.No + '</span> requiere su aprobación</h2></br></br><center>';


                        CurrPage.SetSelectionFilter(ImprEtiquetas);
                        if ImprEtiquetas.FindFirst() then begin
                            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text003 + ' </strong><span style="color:#04D939">' + ImprEtiquetas."Nº OP" + '</span></h2></br></br><h2 style="text-align:center"><strong>' + MotivoEliminacion + '</strong></h2></br></br><center>';
                            Título := Text004 + ImprEtiquetas."Nº OP";
                            PesadasEliminar.Reset();
                            PesadasEliminar.SetRange("Nº OP", ImprEtiquetas."Nº OP");
                            PesadasEliminar.SetCurrentKey(Fecha_Hora);
                            if PesadasEliminar.FindSet() then begin
                                repeat
                                    QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, PesadasEliminar."Nº Pesada", PesadasEliminar."Nº Tambor", PesadasEliminar.Lote, PesadasEliminar."Peso Neto") + '</h3>';
                                    PesadasEliminar.Delete();
                                until PesadasEliminar.Next() = 0;
                            end;

                            RecPorductionOrder.Reset();
                            RecPorductionOrder.SetRange("No.", ImprEtiquetas."Nº OP");
                            if RecPorductionOrder.FindFirst() then begin
                                RecPorductionOrder."Lote Finalizado" := 0;
                                RecPorductionOrder.Modify();
                            end;
                        end;

                        TextListaPesadas := '<h2 style="text-align:center"><strong>' + Text005 + ' </strong></h2>';
                        Footer := '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                        EmailMessage.Create(Recipients1, Título, Body + TextListaPesadas + QALines + Footer, true);
                        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                    end;


                end;
            }
        }
    }

    var
        BoolVisibility: Boolean;
        TotalPesoNeto: Decimal;
        LastFilters: Text;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            BoolVisibility := true
        else
            BoolVisibility := false;



        CalcTotalPesoNeto();


    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalcTotalPesoNeto();
    end;


    // trigger OnAfterGetRecord()
    // begin
    //     CalcTotalPesoNeto();
    // end;

    // trigger OnAfterGetCurrRecord()
    // begin
    //     CalcTotalPesoNeto();
    // end;

    // procedure CalcTotalPesoNeto()
    // begin
    //     IF Rec.FINDSET THEN begin
    //         repeat
    //             TotalPesoNeto := TotalPesoNeto + Rec."Peso Neto";
    //         until Rec.Next() = 0;
    //     end;
    // end;

    // local procedure CalcTotalPesoNeto()
    // var
    //     TempRec: Record "Registro pesadas producción";
    // begin
    //     TotalPesoNeto := 0;
    //     TempRec.Copy(Rec);
    //     if TempRec.FindSet() then begin
    //         repeat
    //             TotalPesoNeto += TempRec."Peso Neto";
    //         until TempRec.Next() = 0;
    //     end;
    // end;

    local procedure CalcTotalPesoNeto()
    var
        TempRec: Record "Registro pesadas producción";
        CurrentFilters: Text;
    begin
        Database.SelectLatestVersion();
        TotalPesoNeto := 0;
        CurrentFilters := Rec.GetFilters();

        TempRec.Copy(Rec);
        TempRec.CalcSums("Peso Neto");
        TotalPesoNeto := TempRec."Peso Neto";
    end;





}