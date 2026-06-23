/// <summary>
/// Codeunit WS_MOEHS (ID 50008).
/// </summary>
codeunit 50008 "WS_MOEHS"
{
    // 232 17.12.20 VCC: Creación codeunit.
    // 290 13.05.21 VCC: Añadir función para recuperar último producto y lote de unsa sala.


    trigger OnRun()
    var
        txtSalas: Text;
        "xmlport": XMLport 50008;

    begin
        //ObtenerSalas('Moehs BCN, S.L.');
    end;

    procedure InsertarLimpiezas(var RegistroLimpieza: XMLport 50004)
    begin
        RegistroLimpieza.IMPORT;
    end;


    procedure ObtenerSalas(txtEmpresa: Text[30]; var ListaSalas: XMLport 50008)
    begin
        ListaSalas.SetEmpresa(txtEmpresa);
        ListaSalas.EXPORT;
    end;

    procedure EstadoSala(codSala: Code[20]; txtEmpresa: Text[30]): Text
    var
        Registrolimpieza: Record 50074;
        Company: Record 2000000006;
        txtEmpresaReal: Text[30];
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        txtEmpresaReal := Company.Name;

        Registrolimpieza.RESET;
        //Registrolimpieza.CHANGECOMPANY(txtEmpresaReal);
        Registrolimpieza.SETRANGE(Sala, codSala);
        Registrolimpieza.SETRANGE(Empresa, txtEmpresaReal);
        IF Registrolimpieza.FINDLAST THEN
            EXIT(FORMAT(Registrolimpieza.Estado));
    end;

    procedure UltimoProductoSala(codSala: Code[20]; txtEmpresa: Text[30]): Code[20]
    var
        Registrolimpieza: Record 50074;
        txtEmpresaReal: Text[30];
        Company: Record 2000000006;
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        txtEmpresaReal := Company.Name;

        Registrolimpieza.RESET;
        //Registrolimpieza.CHANGECOMPANY(txtEmpresaReal);
        Registrolimpieza.SETRANGE(Sala, codSala);
        Registrolimpieza.SETRANGE(Empresa, txtEmpresaReal);
        IF Registrolimpieza.FINDLAST THEN
            EXIT(Registrolimpieza.Producto);
    end;



    procedure UltimoComentarioSala(codSala: Code[20]; txtEmpresa: Text[30]): Text[250]
    var
        Registrolimpieza: Record 50074;
        txtEmpresaReal: Text[30];
        Company: Record 2000000006;
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        txtEmpresaReal := Company.Name;

        Registrolimpieza.RESET;
        //Registrolimpieza.CHANGECOMPANY(txtEmpresaReal);
        Registrolimpieza.SETRANGE(Sala, codSala);
        Registrolimpieza.SETRANGE(Empresa, txtEmpresaReal);
        IF Registrolimpieza.FINDLAST THEN
            EXIT(Registrolimpieza.Observaciones);
    end;

    procedure ObtenerUltimoRegistroLimpieza(codSala: Code[20]; txtEmpresa: Text[30]; var ObtenerRegistroLimpieza: XMLport 50009)
    var
        Registrolimpieza: Record 50074;
        TempRegistrolimpieza: Record 50074 temporary;
        Company: Record 2000000006;
        txtNombreEmpresa: Text[30];
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        txtNombreEmpresa := Company.Name;

        Registrolimpieza.RESET;
        Registrolimpieza.SetCurrentKey(Sala, Empresa, "Fecha", "Hora");
        //Registrolimpieza.CHANGECOMPANY(txtNombreEmpresa);
        Registrolimpieza.SETRANGE(Sala, codSala);
        Registrolimpieza.SETRANGE(Empresa, txtNombreEmpresa);
        IF Registrolimpieza.FINDLAST THEN BEGIN
            TempRegistrolimpieza.INIT;
            TempRegistrolimpieza := Registrolimpieza;
            TempRegistrolimpieza.INSERT;
            TempRegistrolimpieza.RESET;
            ObtenerRegistroLimpieza.InsertTemporaryRecords(TempRegistrolimpieza);
            ObtenerRegistroLimpieza.EXPORT;
        END;
    end;

    procedure ObtenerRegsitroYellowInicial(codSala: Code[20]; txtEmpresa: Text[30]; var ObtenerRegistroLimpieza: XMLport 50009)
    var
        Registrolimpieza: Record 50074;
        recTempRegistrolimpieza: Record 50074 temporary;
        Company: Record 2000000006;
        txtNombreEmpresa: Text[30];
        blnEncontrado: Boolean;
    begin
        Company.RESET;
        Company.SETFILTER(Name, '%1', '*' + txtEmpresa + '*');
        Company.FINDFIRST;

        txtNombreEmpresa := Company.Name;
        blnEncontrado := FALSE;

        Registrolimpieza.RESET;
        //Registrolimpieza.CHANGECOMPANY(txtNombreEmpresa);
        Registrolimpieza.SETCURRENTKEY(Registrolimpieza.NMov);
        Registrolimpieza.ASCENDING(FALSE);
        Registrolimpieza.SETRANGE(Sala, codSala);
        Registrolimpieza.SETRANGE(Empresa, txtNombreEmpresa);
        //- VCC 090421
        //Registrolimpieza.SETRANGE(Estado,Registrolimpieza.Estado:YELLOW);
        Registrolimpieza.SETRANGE(Estado, Registrolimpieza.Estado::"Not Available");
        //+ VCC 090421
        IF Registrolimpieza.FINDLAST THEN BEGIN
            REPEAT
                Registrolimpieza.CALCFIELDS(FirmaLimpiador);
                Registrolimpieza.CALCFIELDS(FirmaValidador);
                IF (Registrolimpieza.FirmaLimpiador.HASVALUE = FALSE) AND (Registrolimpieza.FirmaValidador.HASVALUE = FALSE) THEN
                    blnEncontrado := TRUE;
            UNTIL (Registrolimpieza.NEXT = 0) OR (blnEncontrado)
        END;
        IF blnEncontrado THEN BEGIN
            recTempRegistrolimpieza.INIT;
            recTempRegistrolimpieza := Registrolimpieza;
            recTempRegistrolimpieza.INSERT;
            recTempRegistrolimpieza.RESET;
            ObtenerRegistroLimpieza.InsertTemporaryRecords(recTempRegistrolimpieza);
            ObtenerRegistroLimpieza.EXPORT;
        END;
    end;

    procedure ObtenerConsumosDisponiblesOP(codOP: Code[20]; var ObtenerConsumosDisponiblesOP: XMLport 50012)
    var
        recProductionOrder: record "Production Order";
        txtError1: Label 'La OP Nº %1 no existe.';
        txtError2: Label 'No ha informado Nº OP.';
    begin
        //control OP
        IF codOP = '' then
            error(txtError2);
        recProductionOrder.RESET;
        recProductionOrder.SETRANGE(Status, recProductionOrder.Status::Released);
        recProductionOrder.SETRANGE("No.", codOP);
        IF NOT recProductionOrder.FINDSET THEN
            error(txtError1, codOP);

        ObtenerConsumosDisponiblesOP.SetOP(codOP);
        ObtenerConsumosDisponiblesOP.EXPORT;
    end;

    procedure DeshacerLecturaConsumo(OP: Code[20]; OPLineNo: Integer; LineNo: integer; LotNo: Code[20]; NEntrada: Integer)
    var
        ConsumosDisponibles: Record "Consumos disponibles O.P";
        ConsumosTablets: record "Registro consumos O.P tablets";

    begin
        ConsumosTablets.GET(ConsumosTablets.Status::Released, OP, OPLineNo, LineNo, LotNo, NEntrada);

        ConsumosDisponibles.RESET;
        ConsumosDisponibles.SETRANGE(Status, ConsumosTablets.Status);
        ConsumosDisponibles.SETRANGE("Prod. Order No.", ConsumosTablets."Prod. Order No.");
        ConsumosDisponibles.SETRANGE("Prod. Order Line No.", ConsumosTablets."Prod. Order Line No.");
        ConsumosDisponibles.SETRANGE("Item No.", ConsumosTablets."Item No.");
        ConsumosDisponibles.SETRANGE(Position, ConsumosTablets.Position);
        ConsumosDisponibles.SETRANGE("Lot No.", ConsumosTablets."Lot No.");
        ConsumosDisponibles.FINDFIRST;
        ConsumosDisponibles.Leído := FALSE;
        ConsumosDisponibles.MODIFY;

        ConsumosTablets.DELETE;

    end;

    procedure ValidarConsumoOP(OP: Code[20]; ItemNo: Code[20]; Position: Code[10]; LotNo: Code[20]; LineNo: integer; var blnPreConsumo: Boolean; var decCantidad: Decimal)
    var
        ConsumosDisponibles: Record "Consumos disponibles O.P";
        ConsumosDisponiblesAnterior: Record "Consumos disponibles O.P";
        RegistroconsumosOPtablets: Record "Registro consumos O.P tablets";
        CdadAnteriorPos1: Decimal;
        Historicoregistroconsumos: Record "Historico registro consumos";
        ProdOrderComponent: Record "Prod. Order Component";
        Text50000: TextConst ESP = 'Debe consumir antes la posición %1 completamente.';

    begin
        //-263
        ConsumosDisponibles.RESET;
        ConsumosDisponibles.SETRANGE(Status, ConsumosDisponibles.Status::Released);
        ConsumosDisponibles.SETRANGE("Prod. Order No.", OP);
        ConsumosDisponibles.SETRANGE("Prod. Order Line No.", 10000);
        ConsumosDisponibles.SetRange("Line No.", LineNo);
        ConsumosDisponibles.SETRANGE("Item No.", ItemNo);
        ConsumosDisponibles.SETRANGE(Position, Position);
        ConsumosDisponibles.SETRANGE("Lot No.", LotNo);
        ConsumosDisponibles.FINDFIRST;

        ConsumosDisponibles.TESTFIELD("Cantidad pendiente");


        //Si aun existe anterior (porque tiene cantidad pendiente) comprobar que tiene la línea insertada por lo pendiente.
        //-265
        //CdadAnterior := 0;
        blnPreConsumo := FALSE;
        IF ConsumosDisponibles.Position2 <> '' THEN BEGIN
            ConsumosDisponiblesAnterior.RESET;
            ConsumosDisponiblesAnterior.SETRANGE(Status, ConsumosDisponibles.Status);
            ConsumosDisponiblesAnterior.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
            ConsumosDisponiblesAnterior.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
            ConsumosDisponiblesAnterior.SETFILTER(NumPos, '<%1', ConsumosDisponibles.NumPos);
            ConsumosDisponiblesAnterior.SETRANGE(Leído, FALSE);
            IF ConsumosDisponiblesAnterior.FINDLAST THEN
                blnPreConsumo := TRUE;
        END;

        IF NOT blnPreConsumo THEN BEGIN
            CdadAnteriorPos1 := 0;
            //+265
            ConsumosDisponiblesAnterior.RESET;
            ConsumosDisponiblesAnterior.SETRANGE(Status, ConsumosDisponibles.Status);
            ConsumosDisponiblesAnterior.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
            ConsumosDisponiblesAnterior.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
            //-256
            //ConsumosDisponiblesAnterior.SETFILTER(Position,'<%1',ConsumosDisponibles.Position);
            ConsumosDisponiblesAnterior.SETFILTER(NumPos, '<%1', ConsumosDisponibles.NumPos);
            //+256
            //ConsumosDisponibles.SETRANGE(Leído,FALSE);
            IF ConsumosDisponiblesAnterior.FINDLAST THEN BEGIN
                Historicoregistroconsumos.RESET;
                Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponiblesAnterior.Status);
                Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponiblesAnterior."Prod. Order No.");
                Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponiblesAnterior."Prod. Order Line No.");
                Historicoregistroconsumos.SETRANGE("Line No.", ConsumosDisponiblesAnterior."Line No.");
                Historicoregistroconsumos.SETRANGE("Item No.", ConsumosDisponiblesAnterior."Item No.");
                Historicoregistroconsumos.SETRANGE(Position, ConsumosDisponiblesAnterior.Position);
                IF Historicoregistroconsumos.FINDFIRST THEN BEGIN
                    REPEAT
                        CdadAnteriorPos1 += Historicoregistroconsumos.Quantity;
                    UNTIL Historicoregistroconsumos.NEXT = 0;
                END;
                //-xx
                //IF CdadAnterior <> ConsumosDisponiblesAnterior."Cantidad pendiente" THEN
                //  ERROR(Text50000,ConsumosDisponiblesAnterior.Position);
                //-308
                //IF CdadAnteriorPos1 < ConsumosDisponiblesAnterior."Cantidad OP" THEN
                IF (CdadAnteriorPos1 + ConsumosDisponiblesAnterior."Cantidad devuleta") < ConsumosDisponiblesAnterior."Cantidad OP" THEN
                    //+308
                    ERROR(Text50000, ConsumosDisponiblesAnterior.Position);
                //+xx
                //-265
                Historicoregistroconsumos.RESET;
                Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponiblesAnterior.Status);
                Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponiblesAnterior."Prod. Order No.");
                Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponiblesAnterior."Prod. Order Line No.");
                Historicoregistroconsumos.SETRANGE("Line No.", ConsumosDisponiblesAnterior."Line No.");
                //Historicoregistroconsumos.SETRANGE("Item No.",ConsumosDisponiblesAnterior."Item No.");
                Historicoregistroconsumos.SETRANGE("Position2", ConsumosDisponiblesAnterior.Position);
                Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                Historicoregistroconsumos.SETRANGE(Verificado, FALSE);
                IF Historicoregistroconsumos.FINDFIRST THEN
                    ERROR(STRSUBSTNO('Existen preconsumos de la posición %1 sin verificar', FORMAT(Historicoregistroconsumos.Position)));
                //+265
            END ELSE BEGIN
                //buscar si algo de posición 2 anterior sin verificar
                //-265
                Historicoregistroconsumos.RESET;
                Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
                Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                Historicoregistroconsumos.SETFILTER(NumPos2, '<%1', ConsumosDisponibles.NumPos);
                Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                Historicoregistroconsumos.SETRANGE(Verificado, FALSE);
                IF Historicoregistroconsumos.FINDFIRST THEN
                    ERROR(STRSUBSTNO('Existen preconsumos de la posición %1 sin verificar', FORMAT(Historicoregistroconsumos.Position)));

                //bucar si hay un preconsumo anterior verificado y sin terminar
                Historicoregistroconsumos.RESET;
                Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
                Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                Historicoregistroconsumos.SETFILTER(NumPos2, '<%1', ConsumosDisponibles.NumPos);
                Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                Historicoregistroconsumos.SETRANGE(Verificado, TRUE);
                IF Historicoregistroconsumos.FINDLAST THEN BEGIN
                    IF ConsumosDisponiblesAnterior.GET(Historicoregistroconsumos.Status, Historicoregistroconsumos."Prod. Order No.", Historicoregistroconsumos."Prod. Order Line No.", Historicoregistroconsumos."Line No.",
                       Historicoregistroconsumos."Item No.", Historicoregistroconsumos."Lot No.", Historicoregistroconsumos.NumPos) THEN BEGIN
                        IF ConsumosDisponiblesAnterior."Cantidad pendiente" <> 0 THEN
                            ERROR(STRSUBSTNO('Existen preconsumos de la posición %1 sin terminar de consumir', FORMAT(Historicoregistroconsumos.Position)));
                    END;
                END;
                //+265

            END;
            //-265
        END ELSE BEGIN
            CdadAnteriorPos1 := 0;
            Historicoregistroconsumos.RESET;
            Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
            Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
            Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
            Historicoregistroconsumos.SETRANGE(Position, ConsumosDisponibles.Position2);
            Historicoregistroconsumos.SETFILTER("Line No.", '<>%1', ConsumosDisponibles."Line No.");
            IF Historicoregistroconsumos.FINDFIRST THEN BEGIN
                REPEAT
                    CdadAnteriorPos1 += Historicoregistroconsumos.Quantity;
                UNTIL Historicoregistroconsumos.NEXT = 0;
                ProdOrderComponent.GET(Historicoregistroconsumos.Status, Historicoregistroconsumos."Prod. Order No.", Historicoregistroconsumos."Prod. Order Line No.", Historicoregistroconsumos."Line No.");
                IF CdadAnteriorPos1 < ProdOrderComponent."Expected Qty. (Base)" THEN
                    ERROR(Text50000, Historicoregistroconsumos.Position);
            END ELSE
                ERROR(Text50000, Historicoregistroconsumos.Position);
        END;
        //+265

        decCantidad := ConsumosDisponibles."Cantidad pendiente";

    end;

    procedure InsertarConsumoOPTablet(OP: Code[20]; ItemNo: Code[20]; Position: Code[10]; LotNo: Code[20]; blnPreConsumo: Boolean; decCantidad: Decimal)
    var
        ConsumosDisponibles: Record "Consumos disponibles O.P";
        RegistroconsumosOPtablets: Record "Registro consumos O.P tablets";
        intNEntrada: integer;

    begin
        //-263
        ConsumosDisponibles.RESET;
        ConsumosDisponibles.SETRANGE(Status, ConsumosDisponibles.Status::Released);
        ConsumosDisponibles.SETRANGE("Prod. Order No.", OP);
        ConsumosDisponibles.SETRANGE("Prod. Order Line No.", 10000);
        ConsumosDisponibles.SETRANGE("Item No.", ItemNo);
        ConsumosDisponibles.SETRANGE(Position, Position);
        ConsumosDisponibles.SETRANGE("Lot No.", LotNo);
        ConsumosDisponibles.FINDFIRST;



        //Actualizar leído
        ConsumosDisponibles.Leído := TRUE;
        ConsumosDisponibles.MODIFY;
        //+263

        //asignar Nº entrada
        RegistroconsumosOPtablets.RESET;
        RegistroconsumosOPtablets.SETRANGE(Status, RegistroconsumosOPtablets.Status::Released);
        RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
        RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
        RegistroconsumosOPtablets.SETRANGE("Line No.", ConsumosDisponibles."Line No.");
        RegistroconsumosOPtablets.SETRANGE("Lot No.", ConsumosDisponibles."Lot No.");
        IF RegistroconsumosOPtablets.FINDLAST THEN
            intNEntrada := RegistroconsumosOPtablets."Nº entrada" + 1
        ELSE
            intNEntrada := 1;

        RegistroconsumosOPtablets.init;
        RegistroconsumosOPtablets.Status := RegistroconsumosOPtablets.Status::Released;
        RegistroconsumosOPtablets."Prod. Order No." := ConsumosDisponibles."Prod. Order No.";
        RegistroconsumosOPtablets."Prod. Order Line No." := ConsumosDisponibles."Prod. Order Line No.";
        RegistroconsumosOPtablets."Line No." := ConsumosDisponibles."Line No.";
        RegistroconsumosOPtablets."Item No." := ConsumosDisponibles."Item No.";
        RegistroconsumosOPtablets.Position := ConsumosDisponibles.Position;
        RegistroconsumosOPtablets."Lot No." := ConsumosDisponibles."Lot No.";
        RegistroconsumosOPtablets.Preconsumo := blnPreConsumo;
        RegistroconsumosOPtablets.Position2 := ConsumosDisponibles.Position2;
        RegistroconsumosOPtablets.NumPos := ConsumosDisponibles.NumPos;
        RegistroconsumosOPtablets.NumPos2 := ConsumosDisponibles.NumPos2;
        RegistroconsumosOPtablets.Quantity := decCantidad;
        RegistroconsumosOPtablets."Nº entrada" := intNEntrada;
        RegistroconsumosOPtablets.insert;

    end;

    procedure ObtenerConsumosDisponiblesOPTablets(codOP: Code[20]; var ConsumosDisponiblesTablets: XMLport 50013)

    begin
        ConsumosDisponiblesTablets.SetOP(codOP);
        ConsumosDisponiblesTablets.EXPORT;
    end;

    procedure RegistrarConsumosTablets(codOP: Code[20])
    var
        ProductionOrder: record "Production Order";
        ProdOrderLine: record "Prod. Order Line";
        ConfFabri: record "Manufacturing Setup";
        PostConsumption: report 50083;
        ItemJnlLine: record "Item Journal Line";
        TMovReser: record "Reservation Entry";
        TMovProd: record "Item Ledger Entry";
        RegistroconsumosOPtablets: record "Registro consumos O.P tablets";
        ConsumosdisponiblesOP: record "Consumos disponibles O.P";
        Históricoregistroconsumos: record "Historico registro consumos";
        recitem: record Item;
        txtError: TextConst ESP = 'Debe especificar Lote en la línea del producto terminado de la OP.';
    begin
        ProductionOrder.GET(ProductionOrder.Status::Released, codOP);
        ProdOrderLine.GET(ProductionOrder.Status::Released, codOP, 10000);
        ConfFabri.GET;
        //-285
        //borrar las posibles líneas
        DeleteJnlLines(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProductionOrder."No.", ProdOrderLine."Line No.");
        COMMIT;
        //+285
        //calcular los consumos
        CLEAR(PostConsumption);
        PostConsumption.InitializeRequestTABLETS(WORKDATE, 1, ConfFabri."Components at Location", ProductionOrder."No.", '');
        PostConsumption.SetTemplateAndBatchNameComsuption(ConfFabri."Libro diario Consumos", ConfFabri."Sección diario Consumos", ProdOrderLine."Line No.", ProductionOrder."No.");
        PostConsumption.USEREQUESTPAGE(FALSE);
        PostConsumption.RUNMODAL;
        COMMIT;

        ConfFabri.GET;
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
        ItemJnlLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos");
        ItemJnlLine.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        ItemJnlLine.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
        IF ItemJnlLine.FINDSET THEN BEGIN
            TMovReser.RESET;
            TMovReser.SETRANGE("Source ID", ProductionOrder."No.");
            TMovReser.SETRANGE("Source Prod. Order Line", ProdOrderLine."Line No.");
            TMovReser.SETRANGE("Source Type", 5406);
            TMovReser.SETRANGE("Source Subtype", 3);
            TMovReser.SETFILTER("Lot No.", '<>%1', '');
            IF NOT TMovReser.FINDFIRST THEN BEGIN
                TMovProd.RESET;
                TMovProd.SETCURRENTKEY("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.");
                TMovProd.SETRANGE("Order Type", TMovProd."Order Type"::Production);
                TMovProd.SETRANGE("Order No.", ProductionOrder."No.");
                TMovProd.SETRANGE("Order Line No.", ProdOrderLine."Line No.");
                TMovProd.SETFILTER("Lot No.", '<>%1', '');
                IF NOT TMovProd.FINDFIRST THEN
                    ERROR(txtError);
            END;

            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
            COMMIT;

            //ACTUALIZAR CONSUMOS DISPONIBLES
            RegistroconsumosOPtablets.RESET;
            RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
            RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
            RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
            IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
                REPEAT
                    ConsumosdisponiblesOP.RESET;
                    ConsumosdisponiblesOP.SETRANGE(Status, RegistroconsumosOPtablets.Status);
                    ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", RegistroconsumosOPtablets."Prod. Order No.");
                    ConsumosdisponiblesOP.SETRANGE("Prod. Order Line No.", RegistroconsumosOPtablets."Prod. Order Line No.");
                    ConsumosdisponiblesOP.SETRANGE("Line No.", RegistroconsumosOPtablets."Line No.");
                    ConsumosdisponiblesOP.SETRANGE("Lot No.", RegistroconsumosOPtablets."Lot No.");
                    IF ConsumosdisponiblesOP.FINDFIRST THEN BEGIN
                        ConsumosdisponiblesOP."Cantidad pendiente" -= RegistroconsumosOPtablets.Quantity;
                        IF ConsumosdisponiblesOP."Cantidad pendiente" = 0 THEN
                            ConsumosdisponiblesOP.DELETE
                        ELSE
                            ConsumosdisponiblesOP.MODIFY;
                    END;
                UNTIL RegistroconsumosOPtablets.NEXT = 0;
            END;
            //traspasar registros a histórico
            RegistroconsumosOPtablets.RESET;
            RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
            RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
            RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
            IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
                REPEAT
                    Históricoregistroconsumos.INIT;
                    Históricoregistroconsumos.TRANSFERFIELDS(RegistroconsumosOPtablets);
                    recitem.GET(RegistroconsumosOPtablets."Item No.");
                    Históricoregistroconsumos.Description := recitem.Description;
                    Históricoregistroconsumos."Fecha/hora" := CURRENTDATETIME;
                    Históricoregistroconsumos."Fecha" := DT2Date(Históricoregistroconsumos."Fecha/hora");
                    Históricoregistroconsumos."Hora" := DT2Time(Históricoregistroconsumos."Fecha/hora");
                    Históricoregistroconsumos.Usuario := USERID;
                    IF RegistroconsumosOPtablets.Preconsumo THEN
                        Históricoregistroconsumos.Verificado := FALSE
                    ELSE
                        Históricoregistroconsumos.Verificado := TRUE;
                    Históricoregistroconsumos.INSERT;
                UNTIL RegistroconsumosOPtablets.NEXT = 0;
            END;

            //eliminar registros escaneados
            RegistroconsumosOPtablets.RESET;
            RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
            RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
            RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
            RegistroconsumosOPtablets.DELETEALL;

        end;
    END;

    procedure DevolverCantidad(OP: Code[20]; ItemNo: Code[20]; Position: Code[10]; LotNo: Code[20]; CantDev: decimal)
    var
        ConsumosDisponibles: Record "Consumos disponibles O.P";
        ManufacturingSetup: record "Manufacturing Setup";
        ItemJnlLineReclasif: record "Item Journal Line";
        MovReserva: record "Reservation Entry";
        TMovProd: record "Item Ledger Entry";
        RegistroconsumosOPtablets: record "Registro consumos O.P tablets";
        ConsumosdisponiblesOP: record "Consumos disponibles O.P";
        Históricoregistroconsumos: record "Historico registro consumos";
        recItem: record Item;
        LotNoInformation: record "Lot No. Information";
        NumMov: integer;
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        rowID: text;
        Impresionetiquetas: record "Impresion etiquetas";
        intMov: Integer;
        txtError: TextConst ESP = 'Debe especificar Lote en la línea del producto terminado de la OP.';

    begin
        ConsumosDisponibles.RESET;
        ConsumosDisponibles.SETRANGE("Prod. Order No.", OP);
        ConsumosDisponibles.SETRANGE("Item No.", ItemNo);
        ConsumosDisponibles.SETRANGE(Position, Position);
        ConsumosDisponibles.SETRANGE("Lot No.", LotNo);
        ConsumosDisponibles.FINDFIRST;

        IF ConsumosDisponibles."Cantidad pendiente" = 0 THEN
            ERROR('No hay cantidad pendiente a transferir.');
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
        ItemJnlLineReclasif."Document No." := ConsumosDisponibles."Prod. Order No.";
        ItemJnlLineReclasif."Line No." := 10000;

        ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
        ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
        ItemJnlLineReclasif.VALIDATE("Item No.", ConsumosDisponibles."Item No.");
        recItem.GET(ConsumosDisponibles."Item No.");
        ItemJnlLineReclasif.VALIDATE("Unit of Measure Code", ConsumosDisponibles."Unit of Measure Code");
        ItemJnlLineReclasif.Description := ConsumosDisponibles.Description;
        ItemJnlLineReclasif.VALIDATE(Quantity, CantDev);
        ItemJnlLineReclasif."Variant Code" := ConsumosDisponibles."Variant Code";
        ItemJnlLineReclasif.VALIDATE("Location Code", ConsumosDisponibles."Location Code");

        ItemJnlLineReclasif.VALIDATE("New Location Code", ManufacturingSetup."Components at Location");
        ItemJnlLineReclasif.INSERT;

        IF recItem."Item Tracking Code" <> '' THEN BEGIN
            LotNoInformation.GET(ConsumosDisponibles."Item No.", ConsumosDisponibles."Variant Code", ConsumosDisponibles."Lot No.");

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
            MovReserva.VALIDATE("Item No.", ConsumosDisponibles."Item No.");
            MovReserva.VALIDATE("Variant Code", ConsumosDisponibles."Variant Code");
            MovReserva.VALIDATE("Location Code", ConsumosDisponibles."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(CantDev * ItemJnlLineReclasif."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", ConsumosDisponibles."Lot No.");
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
            ItemTrackingMgt.CopyItemTracking(rowID, ItemJnlLineReclasif.RowID1, FALSE);

        END;

        //insertar registro Bartender
        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            intMov := Impresionetiquetas."No. impresion" + 1
        ELSE
            intMov := 1;

        Impresionetiquetas.INIT;
        Impresionetiquetas."No. impresion" := intMov;
        intMov += 1;
        Impresionetiquetas."No. producto" := ConsumosDisponibles."Item No.";
        Impresionetiquetas.Fecha := WORKDATE;
        Impresionetiquetas.Lote := ConsumosDisponibles."Lot No.";
        Impresionetiquetas.Formato := 'SOBRANTE';
        Impresionetiquetas.Descripcion := ConsumosDisponibles.Description;
        Impresionetiquetas."User ID" := USERID;
        Impresionetiquetas.Variante := ConsumosDisponibles."Variant Code";
        Impresionetiquetas.OP := ConsumosDisponibles."Prod. Order No.";
        Impresionetiquetas."Posición OP" := ConsumosDisponibles.Position;
        Impresionetiquetas."Código barras" := ConsumosDisponibles."Item No." + '$' + ConsumosDisponibles."Variant Code" + '$' + ConsumosDisponibles."Lot No.";
        Impresionetiquetas.INSERT;

        //Registrar diario de reclasificación
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", 'TRANSFEREN');
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", 'GENERICO');

        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLineReclasif);

        MovReserva.DELETE(TRUE);
        ConsumosDisponibles."Cantidad devuleta" := CantDev;
        ConsumosDisponibles."Cantidad pendiente" := ConsumosDisponibles."Cantidad pendiente" - CantDev;
        ConsumosDisponibles.MODIFY;

    end;

    local procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer)
    var
        ItemJnlLine2: record "Item Journal Line";
        ReservEntry: record "Reservation Entry";
    begin
        //-285
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", ProdOrderNo);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //+285
    end;

    local procedure ReservEntryExist(ItemJnlLine2: Record "Item Journal Line"; VAR ReservEntry: Record "Reservation Entry"): Boolean
    begin
        //-285
        WITH ItemJnlLine2 DO BEGIN
            ReservEntry.RESET;
            ReservEntry.SETCURRENTKEY(
                "Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line");
            ReservEntry.SETRANGE("Source ID", "Journal Template Name");
            ReservEntry.SETRANGE("Source Ref. No.", "Line No.");
            ReservEntry.SETRANGE("Source Type", DATABASE::"Item Journal Line");
            ReservEntry.SETRANGE("Source Subtype", "Entry Type");
            ReservEntry.SETRANGE("Source Batch Name", "Journal Batch Name");
            ReservEntry.SETRANGE("Source Prod. Order Line", 0);
            IF NOT ReservEntry.ISEMPTY THEN
                EXIT(TRUE);

            EXIT(FALSE);
        END;
        //+285
    end;

    procedure ObtenerHistoricoConsumos(codOP: Code[20]; var HistoricoConsumos: XMLport 50011)

    begin
        HistoricoConsumos.SetOP(codOP);
        HistoricoConsumos.EXPORT;
    end;

    procedure VerificarHistoricoConsumo(OP: Code[20]; ItemNo: Code[20]; Position: Code[10]; LotNo: Code[20]; NEntrada: integer)
    var
        HistoricoConsumos: Record "Historico registro consumos";

    begin
        //-263
        HistoricoConsumos.RESET;
        HistoricoConsumos.SETRANGE(Status, HistoricoConsumos.Status::Released);
        HistoricoConsumos.SETRANGE("Prod. Order No.", OP);
        HistoricoConsumos.SETRANGE("Prod. Order Line No.", 10000);
        HistoricoConsumos.SETRANGE("Item No.", ItemNo);
        HistoricoConsumos.SETRANGE(Position, Position);
        HistoricoConsumos.SETRANGE("Lot No.", LotNo);
        HistoricoConsumos.SETRANGE("Nº entrada", NEntrada);
        HistoricoConsumos.FINDLAST;



        //Actualizar leído
        HistoricoConsumos.Verificado := TRUE;
        HistoricoConsumos.MODIFY;
        //+263


    end;

    procedure GetQtyPerUnitOfMeasure(Item: Code[20]; UnitOfMeasureCode: Code[10]) QtyPerUnitOfMeasure: Decimal
    var
        recItem: record Item;
        UOMMgt: codeunit "Unit of Measure Management";

    begin
        recItem.GET(Item);
        QtyPerUnitOfMeasure := UOMMgt.GetQtyPerUnitOfMeasure(recItem, UnitOfMeasureCode);


    end;

    procedure RegistrarConsumosTabletsTEST(codOP: Code[20])
    var
        ProductionOrder: record "Production Order";
        ProdOrderLine: record "Prod. Order Line";
        ConfFabri: record "Manufacturing Setup";
        //PostConsumption: report 50083;
        ItemJnlLine: record "Item Journal Line";
        TMovReser: record "Reservation Entry";
        TMovProd: record "Item Ledger Entry";
        RegistroconsumosOPtablets: record "Registro consumos O.P tablets";
        ConsumosdisponiblesOP: record "Consumos disponibles O.P";
        Históricoregistroconsumos: record "Historico registro consumos";
        recitem: record Item;
        txtError: TextConst ESP = 'Debe especificar Lote en la línea del producto terminado de la OP.';
    begin
        ProductionOrder.GET(ProductionOrder.Status::Released, codOP);
        ProdOrderLine.GET(ProductionOrder.Status::Released, codOP, 10000);
        ConfFabri.GET;
        //ACTUALIZAR CONSUMOS DISPONIBLES
        RegistroconsumosOPtablets.RESET;
        RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
        RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
        IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
            REPEAT
                ConsumosdisponiblesOP.RESET;
                ConsumosdisponiblesOP.SETRANGE(Status, RegistroconsumosOPtablets.Status);
                ConsumosdisponiblesOP.SETRANGE("Prod. Order No.", RegistroconsumosOPtablets."Prod. Order No.");
                ConsumosdisponiblesOP.SETRANGE("Prod. Order Line No.", RegistroconsumosOPtablets."Prod. Order Line No.");
                ConsumosdisponiblesOP.SETRANGE("Line No.", RegistroconsumosOPtablets."Line No.");
                ConsumosdisponiblesOP.SETRANGE("Lot No.", RegistroconsumosOPtablets."Lot No.");
                IF ConsumosdisponiblesOP.FINDFIRST THEN BEGIN
                    ConsumosdisponiblesOP."Cantidad pendiente" -= RegistroconsumosOPtablets.Quantity;
                    IF ConsumosdisponiblesOP."Cantidad pendiente" = 0 THEN
                        ConsumosdisponiblesOP.DELETE
                    ELSE
                        ConsumosdisponiblesOP.MODIFY;
                END;
            UNTIL RegistroconsumosOPtablets.NEXT = 0;
        END;
        //traspasar registros a histórico
        RegistroconsumosOPtablets.RESET;
        RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
        RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
        IF RegistroconsumosOPtablets.FINDFIRST THEN BEGIN
            REPEAT
                Históricoregistroconsumos.INIT;
                Históricoregistroconsumos.TRANSFERFIELDS(RegistroconsumosOPtablets);
                recitem.GET(RegistroconsumosOPtablets."Item No.");
                Históricoregistroconsumos.Description := recitem.Description;
                Históricoregistroconsumos."Fecha/hora" := CURRENTDATETIME;
                Históricoregistroconsumos."Fecha" := DT2Date(Históricoregistroconsumos."Fecha/hora");
                Históricoregistroconsumos."Hora" := DT2Time(Históricoregistroconsumos."Fecha/hora");
                Históricoregistroconsumos.Usuario := USERID;
                IF RegistroconsumosOPtablets.Preconsumo THEN
                    Históricoregistroconsumos.Verificado := FALSE
                ELSE
                    Históricoregistroconsumos.Verificado := TRUE;
                Históricoregistroconsumos.INSERT;
            UNTIL RegistroconsumosOPtablets.NEXT = 0;
        END;

        //eliminar registros escaneados
        RegistroconsumosOPtablets.RESET;
        RegistroconsumosOPtablets.SETRANGE(Status, ProductionOrder.Status);
        RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", ProductionOrder."No.");
        RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", ProdOrderLine."Line No.");
        RegistroconsumosOPtablets.DELETEALL;

    end;

    procedure ObtenerCubasOP(codOP: Code[20]; var ObtenerCubasOP: XMLport 50014)
    var
        recProductionOrder: record "Production Order";
        txtError1: Label 'La OP Nº %1 no existe.';
        txtError2: Label 'No ha informado Nº OP.';
        ProdOrderLine: record "Prod. Order Line";
        ManufacturingSetup: record "Manufacturing Setup";
        CalcConsumption: report "Calcular consumos tablets";
    begin
        //control OP
        IF codOP = '' then
            error(txtError2);
        recProductionOrder.RESET;
        recProductionOrder.SETRANGE(Status, recProductionOrder.Status::Released);
        recProductionOrder.SETRANGE("No.", codOP);
        IF NOT recProductionOrder.FINDSET THEN
            error(txtError1, codOP);

        //calcular cubas
        recProductionOrder.GET(recProductionOrder.Status::Released, codOP);
        ProdOrderLine.GET(recProductionOrder.Status::Released, codOP, 10000);


        //calcular los consumos
        ManufacturingSetup.GET;
        CLEAR(CalcConsumption);
        CalcConsumption.InitializeRequestTABLETS(WORKDATE, 1, ManufacturingSetup."Components at Location", recProductionOrder."No.", TRUE, '');
        CalcConsumption.SetTemplateAndBatchNameComsuption(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", ProdOrderLine."Line No.", recProductionOrder."No.");
        CalcConsumption.USEREQUESTPAGE(FALSE);
        CalcConsumption.RUNMODAL;
        COMMIT;

        ObtenerCubasOP.SetOP(codOP);
        ObtenerCubasOP.EXPORT;
    end;

    procedure MarcarConsumirCubas(LineNo: integer)
    var
        ManufacturingSetup: record "Manufacturing Setup";
        ItemJournalLine: record "Item Journal Line";

    begin
        ManufacturingSetup.GET;
        ItemJournalLine.GET(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", LineNo);

        //Actualizar leído
        ItemJournalLine.Consumir := TRUE;
        ItemJournalLine.MODIFY;
        //+263


    end;

    procedure DesmarcarConsumirCubas(LineNo: integer)
    var
        ManufacturingSetup: record "Manufacturing Setup";
        ItemJournalLine: record "Item Journal Line";

    begin
        ManufacturingSetup.GET;
        ItemJournalLine.GET(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", LineNo);

        //Actualizar leído
        ItemJournalLine.Consumir := FALSE;
        ItemJournalLine.MODIFY;
        //+263


    end;

    Procedure RegistrarCubasOP(codOP: Code[20])
    var
        ConfFabri: record "Manufacturing Setup";
        ItemJournalLine: record "Item Journal Line";

    begin
        ConfFabri.GET;
        ItemJournalLine.RESET;
        ItemJournalLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Prod. Order No.", codOP);
        ItemJournalLine.SETRANGE(Consumir, TRUE);
        IF ItemJournalLine.FINDSET THEN BEGIN
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
            COMMIT;
            EliminarTodasCubasOP(codOP);

        END ELSE
            ERROR('No hay ninguna línea marcada para consumir.');

    end;

    Procedure EliminarTodasCubasOP(codOP: Code[20])
    var
        ConfFabri: record "Manufacturing Setup";
        ItemJournalLine: record "Item Journal Line";
    begin

        ConfFabri.GET;
        ItemJournalLine.RESET;
        ItemJournalLine.SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos Cubas");
        ItemJournalLine.SETRANGE("Prod. Order No.", codOP);
        IF ItemJournalLine.FINDSET THEN
            DeleteJnlLines(ConfFabri."Libro diario Consumos Cubas", ConfFabri."Sección diario Consumos Cubas", codOP);

    end;

    Procedure EliminarLineCubaOP(LineNo: integer)
    var

        ManufacturingSetup: record "Manufacturing Setup";
        ItemJournalLine: record "Item Journal Line";
        ReservEntry: record "reservation entry";
    begin
        ManufacturingSetup.GET;
        ItemJournalLine.GET(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", LineNo);
        IF ReservEntryExist(ItemJournalLine, ReservEntry) THEN
            ReservEntry.DELETEALL(TRUE);
        ItemJournalLine.DELETE(TRUE);
    end;

    local procedure DeleteJnlLines(Diario: code[10]; Seccion: code[10]; codOP: code[20])
    var
        ItemJnlLine2: record "Item Journal Line";
        ReservEntry: record "reservation entry";
    begin
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", Diario);
        ItemJnlLine2.SETRANGE("Journal Batch Name", Seccion);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Order No.", codOP);
        IF ItemJnlLine2.FINDFIRST THEN BEGIN
            REPEAT
                IF ReservEntryExist(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;

    end;

}

