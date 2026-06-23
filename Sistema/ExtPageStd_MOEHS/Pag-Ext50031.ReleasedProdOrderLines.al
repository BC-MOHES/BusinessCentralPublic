pageextension 50031 "Released Prod. Order Lines" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter(Control1)
        {
            field("Net Weight Container"; "Net Weight Container")
            {
                ApplicationArea = All;
            }
            field("Net Weight Rest"; "Net Weight Rest")
            {
                ApplicationArea = All;
            }
            field("Gross Weight Container"; "Gross Weight Container")
            {
                ApplicationArea = All;
            }
            field("Gross Weight Rest"; "Gross Weight Rest")
            {
                ApplicationArea = All;
            }
        }
        modify("Variant Code")
        {
            trigger OnBeforeValidate()
            var
                ProdOrder: Record "Production Order";
                Text001: Label 'Unable to set variant on a production order';
                Text002: Label 'Cannot put variant';
            begin
                ProdOrder.SetRange(Status, ProdOrder.Status::Released);
                ProdOrder.SetRange("No.", Rec."Prod. Order No.");
                if ProdOrder.FindFirst() then begin
                    ProdOrder.CalcFields("Order Structure Type");
                    if ProdOrder."Order Structure Type" = ProdOrder."Order Structure Type"::"Manufacturing Structure" then
                        Error(Text002);
                end;
            end;
        }
    }
    actions
    {
        modify(ProductionJournal)
        {
            trigger OnBeforeAction()
            var
                RecProductionOrder: Record "Production Order";
                RecProdOrderLines: Record "Prod. Order Line";
                Text001: Label 'Production output must be recorded from the packaging order';
                recUserGroupMember: record "User Setup";
                RecProductionOrder2: Record "Production Order";
                ManufSetup: Record "Manufacturing Setup";
                Int1: Integer;
                Text002: Label 'It is not possible to consume an OP with an "External Work Structure" structure if it does not have a finish type';
                Text003: Label 'The gross weight is 0. Check whether it needs to be changed.';
                Text004: Label 'The gross weight rest is 0. Check whether it needs to be changed.';
                CompanyInfo: Record "Company Information";
            begin
                //COMPROBAR QUE SI ES EXTERNAL WORK TENGA TIPO DE ACABADO
                RecProductionOrder2.Reset();
                RecProductionOrder2.get(Status, "Prod. Order No.");
                RecProductionOrder2.CalcFields("Order Structure Type");
                if RecProductionOrder2."Order Structure Type" = RecProductionOrder2."Order Structure Type"::"External Work Structure" then begin
                    if RecProductionOrder2."Type of finish" = '' then begin
                        if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                            Error(Text002);
                    end
                    else begin
                        if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                            Error(Text002);
                    end;
                end;

                //COMPROBAR QUE SI ES MANUFACTURING Y TIENE ENVASADO ASOCIADO
                ManufSetup.Get();
                recUserGroupMember.reset;
                recUserGroupMember.setrange(Departamento, ManufSetup."IT Group");
                recUserGroupMember.SetRange("User ID", UserId);
                if recUserGroupMember.IsEmpty then begin
                    RecProductionOrder.Reset();
                    RecProductionOrder.SetRange("Origin Production Order", Rec."Prod. Order No.");
                    RecProductionOrder.SetRange("Order Structure Type", RecProductionOrder."Order Structure Type"::"Bottling Structure");
                    if RecProductionOrder.FindFirst() then
                        Error(Text001);
                end;

                //SI SE HACE SALIDA DE PA SIN VARIANTE (RESEARCH) AVISO DE QUE LOS PESOS NO ESTÁN DEFINIDOS EN CASO DE QUE ASÍ SEA
                CompanyInfo.Reset();
                CompanyInfo.get();
                if CompanyInfo."Salidas sin variantes" then begin
                    RecProdOrderLines.Reset();
                    RecProdOrderLines.SetRange("Prod. Order No.", "Prod. Order No.");
                    if RecProdOrderLines.FindFirst() then begin
                        if RecProdOrderLines."Gross Weight Container" = 0 then
                            Message(Text003);
                        if RecProdOrderLines."Gross Weight Rest" = 0 then
                            Message(Text004);
                    end;
                end;
            end;
        }
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast("&Line")
        {
            action(DiarioDeCosnumos)
            {
                Caption = 'Consumption Journal';
                Image = Journal;
                ApplicationArea = All;

                trigger OnAction();
                var
                    RecProductionOrder: Record "Production Order";
                    RecProductionOrder2: Record "Production Order";
                    DiarioDeConsumo: Page "Diario de Consumos";
                    Int1: Integer;
                    Text001: Label 'It is not possible to consume an OP with an "External Work Structure" structure if it does not have a finish type';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    g_codUsario: Text;
                    Partidas: Record "Partidas OP";
                    ExistePartida: Boolean;
                    Text003: Label 'There is a picking prepared for this OP. Do you want to make the consumptions?';
                    Text004: Label 'Canceled process';
                    Text005: Label 'You must validate yourself as a user';
                begin
                    //-->INC0000212
                    Partidas.Reset();
                    Partidas.SetRange("Prod. Order No.", "Prod. Order No.");
                    if Partidas.FindFirst() then begin
                        ExistePartida := true;
                    end;

                    if ExistePartida then begin
                        if Confirm(Text003, false) then begin
                            //-->INTERNA007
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
                                            Error(Text004);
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
                                                Error(Text005);
                                        end
                                        else begin
                                            if g_codUsario = '' then
                                                Error(Text005);
                                        end;
                                    end;
                                end
                                else begin
                                    g_codUsario := UserId;
                                end;
                            end;
                            //<--INTERNA007

                            //COMPROBAR QUE SI ES EXTERNAL WORK TENGA TIPO DE ACABADO
                            RecProductionOrder2.Reset();
                            RecProductionOrder2.get(Status, "Prod. Order No.");
                            RecProductionOrder2.CalcFields("Order Structure Type");
                            if RecProductionOrder2."Order Structure Type" = RecProductionOrder2."Order Structure Type"::"External Work Structure" then begin
                                if RecProductionOrder2."Type of finish" = '' then begin
                                    if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                                        Error(Text001);
                                end
                                else begin
                                    if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                                        Error(Text001);
                                end;
                            end;

                            if Rec."Line No." <> 0 then begin
                                CurrPage.SaveRecord();
                                RecProductionOrder.Get(Status, "Prod. Order No.");
                                Clear(DiarioDeConsumo);
                                DiarioDeConsumo.Setup('', '', RecProductionOrder, "Line No.", 20181212D, g_codUsario);
                                DiarioDeConsumo.RunModal();
                            end
                            else
                                TestField(Rec."Line No.");
                        end;
                    end
                    else begin
                        //-->INTERNA007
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
                                        Error(Text004);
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
                                            Error(Text005);
                                    end
                                    else begin
                                        if g_codUsario = '' then
                                            Error(Text005);
                                    end;
                                end;
                            end
                            else begin
                                g_codUsario := UserId;
                            end;
                        end;
                        //<--INTERNA007

                        //COMPROBAR QUE SI ES EXTERNAL WORK TENGA TIPO DE ACABADO
                        RecProductionOrder2.Reset();
                        RecProductionOrder2.get(Status, "Prod. Order No.");
                        RecProductionOrder2.CalcFields("Order Structure Type");
                        if RecProductionOrder2."Order Structure Type" = RecProductionOrder2."Order Structure Type"::"External Work Structure" then begin
                            if RecProductionOrder2."Type of finish" = '' then begin
                                if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                                    Error(Text001);
                            end
                            else begin
                                if (Evaluate(Int1, RecProductionOrder2."Lot No.")) or (RecProductionOrder2."Lot No." = '') then
                                    Error(Text001);
                            end;
                        end;

                        if Rec."Line No." <> 0 then begin
                            CurrPage.SaveRecord();
                            RecProductionOrder.Get(Status, "Prod. Order No.");
                            Clear(DiarioDeConsumo);
                            DiarioDeConsumo.Setup('', '', RecProductionOrder, "Line No.", 20181212D, g_codUsario);
                            DiarioDeConsumo.RunModal();
                        end
                        else
                            TestField(Rec."Line No.");
                    end;

                end;

            }
            action(DiarioDeDevolucion)
            {
                Caption = 'Returns Journal';
                Image = Journal;
                ApplicationArea = All;
                trigger OnAction();
                var
                    MfgSetup: Record "Manufacturing Setup";
                    DiarioDeDevoluciones: Page "Diario de Devoluciones";
                    ToTemplateName: Code[10];
                    ToBatchName: Code[10];
                    RecProductionOrder: Record "Production Order";
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    g_codUsario: Text;
                    Text004: Label 'Canceled process';
                    Text005: Label 'You must validate yourself as a user';
                begin
                    //-->INTERNA007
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
                                    Error(Text004);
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
                                        Error(Text005);
                                end
                                else begin
                                    if g_codUsario = '' then
                                        Error(Text005);
                                end;
                            end;
                        end
                        else begin
                            g_codUsario := UserId;
                        end;
                    end;
                    //<--INTERNA007

                    if Rec."Line No." <> 0 then begin
                        CurrPage.SaveRecord();
                        MfgSetup.Get();
                        MfgSetup.TestField("Sección diario Devolución");
                        RecProductionOrder.Get(Status, "Prod. Order No.");


                        Clear(DiarioDeDevoluciones);
                        ToTemplateName := MfgSetup."Libro diario Consumos";
                        ToBatchName := MfgSetup."Sección diario Devolución";
                        DiarioDeDevoluciones.Setup(ToTemplateName, ToBatchName, RecProductionOrder, "Line No.", 20181212D, g_codUsario);
                        DiarioDeDevoluciones.RunModal();
                    end;

                end;

            }
            action(PerdidaDePeso)
            {
                Caption = 'Weightloss';
                Image = Calculator;
                ApplicationArea = All;

                trigger OnAction();
                var
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Kilograms, Percent';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    Text003: Label 'Lot does not exist';
                    Text004: Label 'Not in QUARANTINE status';
                    Caption001: Label 'Quantity';
                    Caption002: Label 'Percent';
                    PageMostrarSalidaProduccion: Page MostrarSalidaProduccion;
                    AuxPesoNeto: Decimal;
                    PerdidaPeso: Page "Perdida de Peso";
                    CantAux: Decimal;
                    LotAux: Code[20];
                    RecProductionOrder: Record "Production Order";
                    RecLotInformation: Record "Lot No. Information";
                    CabSolQA: record "Cab. solicitud aprobación QA";
                    LisSolQA: record "Lin. solicitud aprobación QA";
                    RecItem: Record Item;
                begin
                    RecProductionOrder.Get(Status, "Prod. Order No.");
                    LotAux := RecProductionOrder."Lot No.";
                    if RecLotInformation.Get(Rec."Item No.", Rec."Variant Code", LotAux) then begin

                        //NO SE NECESITA APROBACIÓN DE NADIE PARA REALIZAR LA PÉRDIDA DE PESO

                        Options := Text000;
                        Selected := Dialog.StrMenu(Options, 1, Text002);
                        if Selected = 1 then begin
                            PerdidaPeso.SetCaption(Caption001);
                            if PerdidaPeso.RunModal() = Action::OK then begin
                                CantAux := PerdidaPeso.GetCantidad();
                                TraspasarDiarioProduccion(Rec."Line No.", CantAux);
                            end;
                        end;
                        if Selected = 2 then begin
                            PerdidaPeso.SetCaption(Caption002);
                            if PerdidaPeso.RunModal() = Action::OK then begin
                                CantAux := PerdidaPeso.GetCantidad() / 100;
                                TraspasarDiarioProduccion(Rec."Line No.", CantAux);
                            end;
                        end;

                        // if RecLotInformation.Status = '1' then begin
                        //     //ESTADO CUARENTENA NO HACE FALTA ENVIAR MAIL A NADIE
                        //     Options := Text000;
                        //     Selected := Dialog.StrMenu(Options, 1, Text002);
                        //     if Selected = 1 then begin
                        //         PerdidaPeso.SetCaption(Caption001);
                        //         if PerdidaPeso.RunModal() = Action::OK then begin

                        //             CantAux := PerdidaPeso.GetCantidad();
                        //             TraspasarDiarioProduccion(Rec."Line No.", CantAux);


                        //         end;
                        //     end;

                        //     if Selected = 2 then begin
                        //         PerdidaPeso.SetCaption(Caption002);
                        //         if PerdidaPeso.RunModal() = Action::OK then begin
                        //             CantAux := PerdidaPeso.GetCantidad() / 100;
                        //             TraspasarDiarioProduccion(Rec."Line No.", CantAux);


                        //         end;
                        //     end;
                        // end
                        // else begin
                        //     //EN CASO DE SER ESTADO DIFERENTE A CUARENTENA SE ENVÍA MAIL A QA O QC
                        //     Options := Text000;
                        //     Selected := Dialog.StrMenu(Options, 1, Text002);
                        //     if Selected = 1 then begin
                        //         PerdidaPeso.SetCaption(Caption001);
                        //         if PerdidaPeso.RunModal() = Action::OK then begin
                        //             //Rec.Quantity := Rec.Quantity - PerdidaPeso.GetCantidad();
                        //             CantAux := PerdidaPeso.GetCantidad();
                        //             CrearSolicitudQA(CantAux);

                        //         end;
                        //     end;

                        //     if Selected = 2 then begin
                        //         PerdidaPeso.SetCaption(Caption002);
                        //         if PerdidaPeso.RunModal() = Action::OK then begin
                        //             CantAux := PerdidaPeso.GetCantidad() / 100;
                        //             //Rec.Quantity := Rec.Quantity - (Rec.Quantity * CantAux);
                        //             CrearSolicitudQA(CantAux);
                        //         end;
                        //     end;
                        // end;
                    end
                    else
                        Message(Text003);
                end;


            }
        }

    }

    local procedure CrearSolicitudQA(Qty: decimal)
    var
        CabSolQA: record "Cab. solicitud aprobación QA";
        LinSolQA: record "Lin. solicitud aprobación QA";
        Text001: Label 'A QA approval request has been created. Review and release the request for approval.';
        recItem: Record Item;
    begin
        CabSolQA.init;
        CabSolQA.Status := CabSolQA.Status::Lanzado;
        CabSolQA.insert(true);

        LinSolQA.init;
        LinSolQA.No := CabSolQA.No;
        LinSolQA."Nº línea" := 10000;
        LinSolQA."Type Line" := LinSolQA."Type Line"::OP;
        LinSolQA.OP := Rec."Prod. Order No.";
        LinSolQA.OPLine := rec."Line No.";
        LinSolQA.Quantity := Qty;
        recItem.SetRange("No.", rec."Item No.");
        if recItem.FindFirst() then begin
            LinSolQA."Clasificación" := recItem."Clasificación";
        end;

        LinSolQA.Insert();
        COMMIT;
        MESSAGE(Text001);
        PAGE.RUNMODAL(50050, CabSolQA);

    end;

    LOCAL procedure TraspasarDiarioProduccion(VarLineNo: Integer; VarCantidad: Decimal)
    var
        CabSolicitud: record "Cab. solicitud aprobación QA";
        LinSolicitud: record "Lin. solicitud aprobación QA";
        ProdOrderLine: record "Prod. Order Line";
        ProdOrder: record "Production Order";
        ProductionJrnlMgt: codeunit 5510;
    BEGIN

        Rec."Cantidad aprobada" := VarCantidad;
        Rec.Modify();

        ProdOrder.GET(ProdOrder.Status::Released, Rec."Prod. Order No.");

        CLEAR(ProductionJrnlMgt);
        ProductionJrnlMgt.Handling(ProdOrder, VarLineNo);
    END;

}