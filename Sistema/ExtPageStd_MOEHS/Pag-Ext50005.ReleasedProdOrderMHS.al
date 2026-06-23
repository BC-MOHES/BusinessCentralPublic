pageextension 50005 "Released Prod.Order MHS" extends "Released Production Order"
{
    layout
    {
        addlast(General)
        {
            field("Production Structure No."; "Production Structure No.")
            {
                ApplicationArea = all;
            }
            field("Lot No."; "Lot No.")
            {

                ApplicationArea = all;
                Editable = false;

            }
            field("Type of finish"; "Type of finish")
            {
                ApplicationArea = All;
                Editable = FinishEditable;
            }
            field("Deletion Reason"; "Deletion Reason")
            {
                ApplicationArea = All;
            }
            field("Homologación"; "Homologación")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Fin Horas"; "Fin Horas")
            {
                ApplicationArea = All;
            }
            field("Fin Orden"; "Fin Orden")
            {
                ApplicationArea = All;
            }
            field("Fin Mov"; "Fin Mov")
            {
                ApplicationArea = All;
            }
            //+Q17729 --> Q15932 FIN006 
            field("Reference material"; Rec."Reference material")
            {
                ApplicationArea = All;
            }
            field(Factor; Rec.Factor)
            {
                ApplicationArea = All;
            }
            field("Standard Performance"; Rec."Standard Performance")
            {
                ApplicationArea = All;
            }
            //-Q17729 --> Q15932 FIN006 
            field("Order Structure Type"; "Order Structure Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Order Structure Version"; "Order Structure Version")
            {
                ApplicationArea = All;

            }
            field("Lot No. Recap"; "Lot No. Recap")
            {
                Visible = false;
            }

        }
        addafter(ProdOrderLines)
        {
            part(Componets; "Prod. Order Components")
            {
                Caption = '';
                SubPageLink = "Prod. Order No." = FIELD("No.");
                Editable = false;
                ApplicationArea = All;
            }

        }

        addafter(Componets)
        {
            part(Routing; "Prod. Order Routing")
            {
                Caption = '';
                SubPageLink = "Prod. Order No." = FIELD("No.");
                Editable = false;
                ApplicationArea = All;
            }

        }

        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                ProdOrderOrig: Record "Production Order";
                FinalQuantity: Decimal;
                Text001: Label 'The original packaging order is being modified (You cannot, you must modify another packaging order)';
                Text002: Label 'Insufficient quantity to create a packing order';
                Text003: Label 'Cannot set more quantity than related bootling order: %1';
            begin
                //CUANDO SE VALIDE DEBE MODIFICAR LA CANTIDAD DE LA ORDEN DE ENVASADO ORIGINAL --> MIRAR SI SE SUMA O SE RESTA
                FinalQuantity := xRec.Quantity - Rec.Quantity;
                if Rec."Order Structure Type" = Rec."Order Structure Type"::"Bottling Structure" then begin
                    ProdOrderOrig.Reset();
                    ProdOrderOrig.SetRange("Origin Production Order", Rec."Origin Production Order");
                    if ProdOrderOrig.FindFirst() then begin
                        if ProdOrderOrig."No." = Rec."No." then
                            Error(Text001)
                        else begin
                            if ProdOrderOrig.Quantity + FinalQuantity < 0 then
                                Error(Text002)
                            else begin
                                ProdOrderOrig.Quantity := ProdOrderOrig.Quantity + FinalQuantity;
                                ProdOrderOrig.Modify();
                            end;
                        end;
                    end;
                end;
                if Rec."Order Structure Type" = Rec."Order Structure Type"::"Re-Bottling Structure" then begin
                    ProdOrderOrig.Reset();
                    ProdOrderOrig.SetRange("Origin Production Order", Rec."Origin Production Order");
                    if ProdOrderOrig.FindFirst() then begin
                        if Rec.Quantity > ProdOrderOrig.Quantity then
                            Error(Text003, ProdOrderOrig."No.");
                    end;
                end;
            end;
        }
    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast(processing)
        {

            action(AsignarLote)
            {
                Caption = 'Assign Lot';
                Image = Lot;
                ApplicationArea = All;

            }

            action(OrdenEnvasado)
            {
                Caption = 'Create bottling order';
                Image = AddAction;
                ApplicationArea = All;
            }

            action(VerOrdenesEnvasado)
            {
                Caption = 'View bottling order';
                Image = ViewDetails;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    ProductionStructureMgt.MostrarListaEnvasados(Rec);
                end;
            }

            action(OrdenReEnvasado)
            {
                Caption = 'Create re-bottling order';
                Image = AddAction;
                ApplicationArea = All;
            }

            action(VerOrdenesReEnvasado)
            {
                Caption = 'View re-bottling order';
                Image = ViewDetails;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    ProductionStructureMgt.MostrarListaReEnvasados(Rec);
                end;
            }

            action(RegistrarSalidaMuestras)
            {
                Caption = 'Register Output Samples';
                Image = AddAction;
                ApplicationArea = All;
                Visible = FinishEditable;
                trigger OnAction();
                var
                    Text001: Label 'You cannot issue samples if it is not a boottling order';
                begin
                    //COMPROBAR QUE ES DE ENVASADO
                    if Rec."Order Structure Type" <> Rec."Order Structure Type"::"Bottling Structure" then
                        Error(Text001);
                    //MUESTRAS --> TRUE
                    //RECHACES --> FALSE
                    ProductionStructureMgt.AddPOLine(Rec, true, false, 0);
                    //EventsCodeunit.AsignarLoteLineaOP(Rec, true);
                    EventsCodeunit.AsignarLoteYRegistrar(Rec, true);
                end;
            }
            action(RegistrarSalidaRechaces)
            {
                Caption = 'Register Output Rejections';
                Image = AddAction;
                ApplicationArea = All;
                Visible = FinishEditable;
                trigger OnAction();
                var
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Retrieve from weighing OP';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    PageMostrarSalidaProduccion: Page MostrarSalidaProduccion;
                    AuxPesoNeto: Decimal;
                    SalidaMuestra: Page "Añadir Cantidad Salida";
                    VarBool: Boolean;
                    Text003: Label 'You cannot issue samples if it is not a boottling order';
                    ProdOrder: Record "Production Order";
                    Text004: Label 'No puede hacer una salida de rechaces de una orden de fabricación que tiene alguna orden de envasado relacionada';
                    Text005: Label 'No se puede registrar cantidad igual a 0';
                begin
                    // if Rec."Order Structure Type" <> Rec."Order Structure Type"::"Bottling Structure" then
                    //     Error(Text003);
                    ProdOrder.Reset();
                    ProdOrder.SetRange("Origin Production Order", Rec."No.");
                    if ProdOrder.FindFirst() then begin
                        Error(Text004);
                    end;

                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    VarBool := false;
                    if Selected = 1 then begin
                        VarBool := ProductionStructureMgt.AddPOLine(Rec, false, false, 0);
                        //EventsCodeunit.AsignarLoteLineaOP(Rec, false);
                        if not VarBool then
                            EventsCodeunit.AsignarLoteYRegistrar(Rec, false);

                    end;
                    if Selected = 2 then begin
                        PageMostrarSalidaProduccion.SetFilters(Rec."No.", true);
                        Commit;
                        if PageMostrarSalidaProduccion.RunModal() = Action::OK then begin
                            AuxPesoNeto := PageMostrarSalidaProduccion.GetTotalNetWeight();
                            if AuxPesoNeto <> 0 then begin
                                ProductionStructureMgt.AddPOLine(Rec, false, false, AuxPesoNeto);
                                //EventsCodeunit.AsignarLoteLineaOP(Rec, false);
                                EventsCodeunit.AsignarLoteYRegistrar(Rec, false);
                            end
                            else
                                Error(Text005);
                        end;
                    end;
                end;
            }

            action(RegistrarDisolventeRecuperado)
            {
                Caption = 'Register Recovered Disolvent';
                Image = AddAction;
                ApplicationArea = All;
                Visible = true;
                trigger OnAction();
                var
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Retrieve from weighing OP';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    PageMostrarSalidaProduccion: Page MostrarSalidaProduccion;
                    AuxPesoNeto: Decimal;
                    SalidaMuestra: Page "Añadir Cantidad Salida";
                    VarBool: Boolean;
                    Text003: Label 'You cannot issue samples if it is not a boottling order';
                    ProdOrder: Record "Production Order";
                    Text004: Label 'You cannot create a recovered disolvent output for a production order that has a related bottling order.';
                    Text005: Label 'You cannot enter a quantity equal to 0.';

                    RecLote: Code[20];

                    VarDate: Date;
                begin
                    // if Rec."Order Structure Type" <> Rec."Order Structure Type"::"Bottling Structure" then
                    //     Error(Text003);
                    ProdOrder.Reset();
                    ProdOrder.SetRange("Origin Production Order", Rec."No.");
                    if ProdOrder.FindFirst() then begin
                        Error(Text004);
                    end;


                    RecLote := ProductionStructureMgt.AddDisolventPOLine(Rec, VarDate);
                    EventsCodeunit.AsignarLoteYRegistrarDisolvent(Rec, RecLote, VarDate);



                end;
            }

            action(CambiarEstadoHomologacion)
            {
                Caption = 'Change Homologation Status';
                Image = Change;
                ApplicationArea = All;
                trigger OnAction();
                begin
                    if Rec."Homologación" = true then
                        Rec."Homologación" := false
                    else
                        Rec."Homologación" := true;
                end;
            }

            action("Registro pesadas OP")
            {
                Caption = 'OP Weighing record';
                Image = MachineCenterLoad;
                ApplicationArea = All;
                RunObject = Page "Registro Pesadas Producción";
                RunPageLink = "Nº OP" = field("No.");
                RunPageMode = View;
            }
            action("Solicitar Eliminar OP")
            {
                Caption = 'Request Delete OP';
                Image = Delete;
                ApplicationArea = All;

                trigger OnAction()
                var
                    Cod50001: Codeunit 50001;
                    Text001: Label 'OP Delete Request Sent';
                begin
                    Rec.TestField("Deletion Reason");
                    Cod50001.SolicitarEliminarOP(Rec);
                    Message(Text001);
                end;
            }
            action("Ver componentes preparados")
            {
                ApplicationArea = All;
                Image = Components;
                Caption = 'View prepared components';

                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                    ConsumosDisponibles: Page 50199;
                begin
                    ConsumosDisponibles.setOP(Rec."No.");
                    ConsumosDisponibles.Run;
                end;
            }
            action("Reimprimir etiquetas Muestra")
            {
                ApplicationArea = All;
                Image = Print;
                Caption = 'Reprint sample labels';

                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                    ConsumosDisponibles: Page 50199;
                    ImprEtiqueta: Record "Impresion etiquetas";
                    PagImprEtiqueta: Page "Impresión Etiquetas";

                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Recover from OP weighings';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose the state to change to:';
                    TextOptions: Text;
                    LotSerialStatus: Record "Lot-/ Serial No. Status";
                    AuxPesoNeto: Decimal;
                    aux: Integer;
                    cod50000: Codeunit 50000;
                    UserSetup: Record "User Setup";
                    UserGroup: Record "User Group MOEHS";
                    Item: Record Item;
                    LotInfo: Record "Lot No. Information";
                    MyInteger: Integer;
                    Aux1: Integer;
                    Text003: Label 'You cannot change the batch status because the product classification is %1 and you belong to the department of %2';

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

                    MovProd: Record "Item Ledger Entry";
                    SumaSalida: Decimal;
                    Text006: Label 'You cannot access the reprinting of sample labels because the PA has not been output.';
                begin
                    //COMPROBAR SI TIENE SALIDA GENERADA ANTES DE PODER ACCEDER A ESTE BOTÓN --> INTERNAMENTE YA SE COMPROBARÁ SI ES JT
                    //SE SUMA TODAS LAS CANTIDADES POR SI HUBIERA HABIDO UNA MENOS PRODUCCIÓN
                    MovProd.Reset();
                    MovProd.SetRange("Item No.", Rec."Source No.");
                    MovProd.SetRange("Lot No.", Rec."Lot No.");
                    MovProd.SetRange("Variant Code", Rec."Variant Code");
                    MovProd.SetRange("Document No.", Rec."No.");
                    MovProd.SetRange("Entry Type", MovProd."Entry Type"::Output);
                    if MovProd.FindSet() then begin
                        repeat
                            SumaSalida += MovProd.Quantity;
                        until MovProd.Next() = 0;
                    end;

                    if SumaSalida > 0 then begin
                        ImprEtiqueta.Reset();
                        ImprEtiqueta.SetRange("No. producto", Rec."Source No.");
                        ImprEtiqueta.SetRange(Lote, Rec."Lot No.");
                        ImprEtiqueta.SetFilter(Formato, '%1', 'MUESTRA_*');
                        PagImprEtiqueta.SetTableView(ImprEtiqueta);
                        PagImprEtiqueta.SetViewMode();
                        PagImprEtiqueta.RunModal();
                    end
                    else
                        Error(Text006);
                end;
            }
        }

        addlast(reporting)
        {
            action("Imprimir Production Order MOEHS")
            {
                Caption = 'Print Production Order MOEHS';
                Image = Print;
                ApplicationArea = All;
                trigger OnAction();
                var
                    Rep: Report "Production Order MOEHS";
                begin
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Production Order MOEHS", true, true, Rec);
                    Rec.Reset();
                end;
            }
            action("Ficha Producción")
            {
                Caption = 'Production sheet';
                Image = Print;
                ApplicationArea = All;
                trigger OnAction();
                var
                    Rep: Report "Prod.Order-Mat.RequisitionMOE";
                begin
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Prod.Order-Mat.RequisitionMOE", true, true, Rec);
                    Rec.Reset();
                end;
            }
            action("Listado Consumos OP")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Print;
                Caption = 'OP Consumption List';

                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                    RpOP: Report 50020;
                begin
                    ProdOrder := Rec;
                    CLEAR(RpOP);
                    ProdOrder.RESET;
                    ProdOrder.SETRANGE("No.", "No.");
                    RpOP.SETTABLEVIEW(ProdOrder);
                    RpOP.RUNMODAL;
                end;
            }
        }


    }

    trigger OnAfterGetRecord()
    begin
        if (Rec."Order Structure Type" = Rec."Order Structure Type"::"Bottling Structure") or (Rec."Order Structure Type" = Rec."Order Structure Type"::"Re-Bottling Structure") or (Rec."Order Structure Type" = Rec."Order Structure Type"::"External Work Structure") then
            FinishEditable := true;
    end;

    var
        ProductionStructureMgt: codeunit "Production Structure Mgt.";
        EventsCodeunit: Codeunit Events;
        FinishEditable: Boolean;



}
