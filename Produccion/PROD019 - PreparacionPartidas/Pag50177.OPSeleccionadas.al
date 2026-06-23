page 50177 "OP Seleccionadas"
{
    // 167 12.05.20 VCC: Creción página.
    // 251 10.02.21 VCC: Acción deshacer OP seleccionada.
    // 254 17.02.21 VCC: Modificación debido a cambio de clave por desarrollo de escoger variante en partidas.
    // 269 08.03.21 VCC: Mostrar Nº lote.

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = 50064;
    Caption = 'Production Order Selected';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Description 2"; "Description 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot No."; ProductionOrder."Lot No.")
                {
                    Caption = 'Lot No.';
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Deshacer OP seleccionada")
            {
                Caption = 'Undo selected Production Order';
                Image = UndoShipment;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    ProductionOrder: Record 5405;
                    CabeceraPartida: Record 50063;
                    PartidasOP: Record 50064;
                    PartidaComponentes: Record 50065;
                    ProdOrderComponent: Record 5407;
                    ManufacturingSetup: Record 99000765;
                    blnInsertar: Boolean;
                    Item: Record 27;
                    ProdOrderLine: Record 5406;
                    CalcBasedOn: Option "Actual Output","Expected Output";
                    NeededQty: Decimal;
                    PartidaComponentesxOP: Record 50077;
                    ConsumosdisponiblesOP: Record 50055;
                    CabPartida: Record 50063;
                    Text001: Label 'Do you confirm that you want to undo the picking of the selected Production Orders?';
                    Text002: Label 'No picking has been performed in Production Order %1';
                    Texto003: Label 'Ended process';
                begin
                    //-251
                    CurrPage.SETSELECTIONFILTER(PartidasOP);
                    ManufacturingSetup.GET;
                    IF CONFIRM(Text001, TRUE) THEN BEGIN
                        // transferencia de almacén de PRODUC a MOEHS
                        IF PartidasOP.FINDSET THEN BEGIN
                            REPEAT
                                //controlar que no se ha consumido nada, sino no se puede deshacer
                                ConsumosdisponiblesOP.RESET;
                                //-xx
                                ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", PartidasOP."Prod. Order No.");
                                //+xx
                                ConsumosdisponiblesOP.SETRANGE("Partida origen", PartidasOP."Nº Partida");
                                IF ConsumosdisponiblesOP.FINDSET THEN BEGIN
                                    REPEAT
                                        ConsumosdisponiblesOP.TESTFIELD(Quantity, ConsumosdisponiblesOP."Cantidad pendiente");
                                        TraspasarItemJnlLines(ConsumosdisponiblesOP);
                                    UNTIL ConsumosdisponiblesOP.NEXT = 0;
                                END ELSE BEGIN
                                    ERROR(STRSUBSTNO(Text002, PartidasOP."Prod. Order No."));
                                END;
                            UNTIL PartidasOP.NEXT = 0;
                        END;
                        //Si se ha podido hacer las transferencias, deshacer marcas
                        IF PartidasOP.FINDSET THEN BEGIN
                            REPEAT
                                ConsumosdisponiblesOP.RESET;
                                //-xx
                                ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", PartidasOP."Prod. Order No.");
                                //+xx
                                ConsumosdisponiblesOP.SETRANGE("Partida origen", PartidasOP."Nº Partida");
                                IF ConsumosdisponiblesOP.FINDSET THEN BEGIN
                                    REPEAT
                                        //actualizar línea componente de O.P
                                        IF ProdOrderComponent.GET(ConsumosdisponiblesOP.Status, ConsumosdisponiblesOP."Prod. Order No.", ConsumosdisponiblesOP."Prod. Order Line No.", ConsumosdisponiblesOP."Line No.") THEN BEGIN
                                            ProdOrderComponent.VALIDATE("Location Code", ManufacturingSetup."Components at Location");
                                            ProdOrderComponent.MODIFY;
                                        END;
                                        //desmarcar componente partida como realizado
                                        //-254
                                        IF PartidaComponentes.GET(ConsumosdisponiblesOP."Partida origen", ConsumosdisponiblesOP."Item No.") THEN BEGIN
                                            //+254
                                            PartidaComponentes."Cantidad total preparada" := PartidaComponentes."Cantidad total preparada" - ConsumosdisponiblesOP."Cantidad pendiente";
                                            PartidaComponentes.Completado := FALSE;
                                            PartidaComponentes.MODIFY;
                                        END;
                                        // en Componentes volver a dejar el almacén MOEHS.
                                        //-254
                                        IF PartidaComponentesxOP.GET(ConsumosdisponiblesOP."Partida origen", ConsumosdisponiblesOP."Item No.", ConsumosdisponiblesOP."Prod. Order No.", ConsumosdisponiblesOP."Prod. Order Line No.", ConsumosdisponiblesOP."Line No.") THEN BEGIN
                                            //+254
                                            PartidaComponentesxOP."Cantidad preparada" := 0;
                                            PartidaComponentesxOP.Completado := FALSE;
                                            PartidaComponentesxOP.MODIFY;
                                        END;

                                        //eliminar la línea
                                        ConsumosdisponiblesOP.DELETE;
                                    UNTIL ConsumosdisponiblesOP.NEXT = 0;
                                END;
                                ProductionOrder.GET(ProductionOrder.Status::Released, PartidasOP."Prod. Order No.");
                                ProductionOrder."Traspaso consumos" := FALSE;
                                ProductionOrder.MODIFY;
                            UNTIL PartidasOP.NEXT = 0;
                            //-253
                            CabPartida.GET(PartidasOP."Nº Partida");
                            CabPartida.Completada := FALSE;
                            CabPartida.MODIFY;
                            //+253
                        END;
                        MESSAGE(Texto003);
                    END;
                    //+251
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CabPropuestaCompra: Record 50053;
    begin
        //-269
        ProductionOrder.RESET;
        ProductionOrder.SETRANGE("No.", "Prod. Order No.");
        IF NOT ProductionOrder.FINDFIRST THEN
            ProductionOrder.INIT;
        //+269
    end;

    var
        ProductionOrder: Record 5405;

    procedure TraspasarItemJnlLines(var ConsumosdisponiblesOP: Record 50055)
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
        ReservEntry1: Record 337;
        TempReservEntry: Record 337 temporary;
        ItemJnlLineReclasif: Record 83;
        LineNo: Integer;
        Item: Record 27;
        ItemTrackingMgt: Codeunit 6500;
        ConsumosDisponibles: Record 50055;
        Impresionetiquetas: Record 50009;
        intMov: Integer;
        ProductionOrder: Record 5405;
        ManufacturingSetup: Record 99000765;
        PartidaComponentes: Record 50065;
        PartidaOP: Record 50064;
        ProdOrderLine: Record 5406;
        ProdOrderComponent: Record 5407;
        MovReserva: Record 337;
        NumMov: Integer;
        MovsProductos: Record 32;
        LotNoInformation: Record 6505;
        rowID: Text[250];
        ReservMgt: Codeunit 99000845;
        TransLine: Record 5741;
    begin
        //Limpiar diario
        ManufacturingSetup.GET;
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", ManufacturingSetup."Libro diario Transferencias");
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", ManufacturingSetup."Sección diario Transferencias");
        ItemJnlLineReclasif.DELETEALL;

        //Reclasificar
        ItemJnlLineReclasif.INIT;
        ItemJnlLineReclasif."Journal Template Name" := ManufacturingSetup."Libro diario Transferencias";
        ItemJnlLineReclasif."Journal Batch Name" := ManufacturingSetup."Sección diario Transferencias";
        ItemJnlLineReclasif."Document No." := ConsumosdisponiblesOP."Prod. Order No.";
        ItemJnlLineReclasif."Line No." := 10000;

        ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
        ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
        ItemJnlLineReclasif.VALIDATE("Item No.", ConsumosdisponiblesOP."Item No.");
        Item.GET(ConsumosdisponiblesOP."Item No.");
        ItemJnlLineReclasif.VALIDATE("Unit of Measure Code", ConsumosdisponiblesOP."Unit of Measure Code");
        ItemJnlLineReclasif.Description := ConsumosdisponiblesOP.Description;
        ItemJnlLineReclasif.VALIDATE(Quantity, ConsumosdisponiblesOP."Cantidad pendiente");
        ItemJnlLineReclasif."Variant Code" := ConsumosdisponiblesOP."Variant Code";
        ItemJnlLineReclasif.VALIDATE("Location Code", ConsumosdisponiblesOP."Location Code");

        ItemJnlLineReclasif.VALIDATE("New Location Code", ManufacturingSetup."Components at Location");
        ItemJnlLineReclasif.INSERT;

        IF LotNoInformation.GET(ConsumosdisponiblesOP."Item No.", ConsumosdisponiblesOP."Variant Code", ConsumosdisponiblesOP."Lot No.") THEN BEGIN

            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;

            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := FALSE;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.VALIDATE("Source Type", 83);
            MovReserva.VALIDATE("Source Subtype", 5);
            MovReserva.VALIDATE("Source ID", ManufacturingSetup."Libro diario Transferencias");
            MovReserva.VALIDATE("Source Batch Name", ManufacturingSetup."Sección diario Transferencias");
            MovReserva.VALIDATE("Source Ref. No.", 10000);
            MovReserva.VALIDATE("Item No.", ConsumosdisponiblesOP."Item No.");
            MovReserva.VALIDATE("Variant Code", ConsumosdisponiblesOP."Variant Code");
            MovReserva.VALIDATE("Location Code", ConsumosdisponiblesOP."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(ConsumosdisponiblesOP."Cantidad pendiente" * ItemJnlLineReclasif."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ConsumosdisponiblesOP."Lot No.");
            //MovReserva."Lot No. Trading Unit" := LotNoInformation."Lot No. Trading Unit";
            //MovReserva."Trading Unit No." := LotNoInformation."Trading Unit No.";
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."Quarantine Date" := LotNoInformation."Quarantine Date";
            MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
            MovReserva."Retest Date" := LotNoInformation."Retest Date";
            MovReserva."Entry Date" := LotNoInformation."Entry Date";
            MovReserva."No. of Units" := 1;
            MovReserva.Status := LotNoInformation.Status;
            MovReserva.INSERT;


            rowID := ItemTrackingMgt.ComposeRowID(MovReserva."Source Type", MovReserva."Source Subtype", MovReserva."Source ID", MovReserva."Source Batch Name", MovReserva."Source Prod. Order Line", MovReserva."Source Ref. No.");
            //ItemTrackingMgt.CopyItemTrackingTABLETS(rowID, ItemJnlLineReclasif.RowID1, FALSE);
            //------>NUEVO<------
            //FUNCIÓN COPYITEMTRACKINGTABLETS DE FORMA "LOCAL"
            ReservEntry.SetPointer(rowID);
            //SETPOINTERFILER --> RESERVMGT
            ReservEntry.SETCURRENTKEY("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
            ReservEntry.SetRange("Source ID", ReservEntry."Source ID");
            ReservEntry.SetRange("Source Ref. No.", ReservEntry."Source Ref. No.");
            ReservEntry.SetRange("Source Type", ReservEntry."Source Type");
            ReservEntry.SetRange("Source Subtype", ReservEntry."Source Subtype");
            ReservEntry.SetRange("Source Batch Name", ReservEntry."Source Batch Name");
            ReservEntry.SetRange("Source Prod. Order Line", ReservEntry."Source Prod. Order Line");
            //COPYITEMTRACKINGTABLETS2
            if ReservEntry.FindSet() then begin
                repeat
                    if ReservEntry.TrackingExists() then begin
                        TempReservEntry := ReservEntry;
                        TempReservEntry."Reservation Status" := TempReservEntry."Reservation Status"::Prospect;
                        TempReservEntry.SetPointer(ItemJnlLineReclasif.RowID1);
                        TempReservEntry.Insert()
                    end;
                until ReservEntry.Next = 0;

                //MODIFYTEMP337SETIFTRANSFER
                if TempReservEntry."Source Type" = Database::"Transfer Line" then begin
                    TransLine.get(TempReservEntry."Source ID", TempReservEntry."Source Ref. No.");
                    TempReservEntry.ModifyAll("Reservation Status", TempReservEntry."Reservation Status"::Surplus);
                    if TempReservEntry."Source Subtype" = 0 then begin
                        TempReservEntry.ModifyAll("Location Code", TransLine."Transfer-from Code");
                        TempReservEntry.ModifyAll("Expected Receipt Date", 0D);
                        TempReservEntry.ModifyAll("Shipment Date", TransLine."Shipment Date");
                    end
                    else begin
                        TempReservEntry.ModifyAll("Location Code", TransLine."Transfer-to Code");
                        TempReservEntry.ModifyAll("Expected Receipt Date", TransLine."Receipt Date");
                        TempReservEntry.ModifyAll("Shipment Date", 0D);
                    end;
                end;

                if TempReservEntry.FindSet() then begin
                    ReservEntry1.Reset();
                    repeat
                        ReservEntry1 := TempReservEntry;
                        ReservEntry1."Entry No." := 0;
                        ReservEntry1."New Lot No." := ReservEntry1."Lot No.";

                        if LotNoInformation.Get(ReservEntry1."Item No.", ReservEntry1."Variant Code", ReservEntry1."Lot No.") then
                            ReservEntry1."New Expiration Date" := LotNoInformation."Expiration Date";

                        ReservEntry1.Insert();
                    until TempReservEntry.Next() = 0;
                end;

            end;

        END;


        //Registrar diario de reclasificación
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", 'TRANSFEREN');
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", 'GENERICO');

        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLineReclasif);

        IF LotNoInformation.GET(ConsumosdisponiblesOP."Item No.", ConsumosdisponiblesOP."Variant Code", ConsumosdisponiblesOP."Lot No.") THEN
            MovReserva.DELETE(TRUE);
    end;
}

