codeunit 50053 FuncionesCostesMOEHS
{
    procedure MesEnCurso(var TempMesEncurso: record "Mes en Curso OP" temporary; var g_KilosEnCursoTotal: Decimal;
        var g_KilosAcabadoTotal: Decimal;
        var g_HorasEnCursoTotal: Decimal;
        var g_HorasAcabadasTotal: Decimal;
        var g_DQOEnCursoTotal: Decimal;
        var g_DQOAcabadoTotal: Decimal;
        var g_ResiduosEnCursoTotal: Decimal;
        var g_ResiduosAcabadoTotal: Decimal;
        var g_RealEnCursoTotal: Decimal;
        var g_RealAcabadoTotal: Decimal;
        var g_HorasImporteEnCursoTotal: Decimal;
        var g_HorasImporteAcabadasTotal: Decimal;
        var g_DQOImporteEnCursoTotal: Decimal;
        var g_DQOImporteAcabadoTotal: Decimal;
        var g_ResiduosImporteEnCursoTotal: Decimal;
        var g_ResiduosIporteAcabadoTotal: Decimal;
        var g_Empresa: Text[100];
        var g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        var g_FechaEjecucion: Date;
        var g_Usuario: Code[50];
        var g_MesFilt: Enum "Recurrence - Month";
        var g_AnoFilt: Integer)
    var
        VarTemp: Record "Mes en Curso OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        ProductionOrderl: Record "Production Order";
        ProductionOrderTemp: record "Production Order" temporary;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        LotesTotales: Text[2048];
        ProductionOrder: Record "Production Order";
        ProductionOrderLine: Record "Prod. Order Line";
        Item: Record Item;
        Valoracion: Option "PMIS","PMP","Last purchase price";
        CapacityLedgEntry: Record "Capacity Ledger Entry";
        RecHoras: Decimal;
        Filtros: Page "Fecha Retest";
        TempLotes: Record InfoLoteAlmacen temporary;
        TempOP: Record "Production Order" temporary;
        OP: Record "Production Order";
        OM: Record "Maintenance Order";
        UOM: Record "Item Unit of Measure";
        ItemResiduo: Record Item;
        Valueaddedcosts: Record "Value added costs";
        Text001: Label 'The report cannot be generated if there is no data';
        ActualQty: DECIMAL;
        MO: RECORD "Maintenance Order";
        ItemConsumo: record item;
        ActualUnitPrice: Decimal;

    begin

        g_KilosEnCursoTotal := 0;
        g_KilosAcabadoTotal := 0;
        g_RealAcabadoTotal := 0;
        g_RealEnCursoTotal := 0;
        g_HorasEnCursoTotal := 0;
        g_HorasAcabadasTotal := 0;
        g_HorasImporteEnCursoTotal := 0;
        g_HorasImporteAcabadasTotal := 0;
        g_DQOEnCursoTotal := 0;
        g_DQOAcabadoTotal := 0;
        g_DQOImporteEnCursoTotal := 0;
        g_DQOImporteAcabadoTotal := 0;
        g_ResiduosEnCursoTotal := 0;
        g_ResiduosAcabadoTotal := 0;
        g_ResiduosImporteEnCursoTotal := 0;
        g_ResiduosIporteAcabadoTotal := 0;
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
        TempMesEncurso.DeleteAll();

        // Pablo
        Filtros.SetVisibilityResumenCostesMes();
        if Filtros.RunModal() = Action::OK then begin
            MonthFilt := Filtros.GetMonth();
            YearFilt := Filtros.GetYear();
            Valoracion := Filtros.GetValoracion();
            g_MesFilt := MonthFilt;
            g_AnoFilt := YearFilt;
            g_TipoValoracion := Valoracion;

            FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            if MonthFilt.AsInteger() = 0 then
                Error('Hay que seleccionar el mes');

            //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
            //CONSUMOS Y SALIDAS
            ItemLedgEntry.RESET;
            //ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
            ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
            ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

            if ItemLedgEntry.FindSet() then begin
                repeat
                    OP.Reset();
                    OP.SetRange("No.", ItemLedgEntry."Document No.");
                    OP.setrange("Order Structure Type", OP."Order Structure Type"::"Manufacturing Structure");
                    if OP.FindFirst() then begin
                        //IF (OP.Status = OP.Status::Released) OR ((OP.Status = OP.Status::Finished) AND (OP."Finished Date" > ToDate)) THEN BEGIN
                        IF (OP.Status = OP.Status::Released) THEN BEGIN
                            if not TempOP.Get(OP.Status, OP."No.") then begin
                                TempOP.Init();
                                TempOP.Status := OP.Status;
                                TempOP.Description := op.Description;
                                TempOP."No." := OP."No.";
                                TempOP."Lot No." := OP."Lot No.";
                                TempOP."Source No." := OP."Source No.";
                                TempOP.Insert();
                            end;
                        END;
                    end;
                until ItemLedgEntry.Next() = 0;
            end;



            //COGEMOS LOTES
            TempOP.Reset();
            if TempOP.FindSet() then begin
                repeat
                    if not templotes.Get(TempOP."Source No.", format(TempOP.Status.AsInteger()), TempOP."Lot No.", '') then begin
                        TempLotes.init;
                        TempLotes."Item No." := TempOP."Source No.";
                        TempLotes."Variant Code" := format(TempOP.Status.AsInteger());
                        TempLotes."Lot No." := TempOP."Lot No.";
                        TempLotes.insert;
                    end;


                until TempOP.Next() = 0;
            end;

            //RECORREMOS TODAS LAS OPS QUE CUMPLEN CON LOS FILTROS
            TempOP.Reset();
            if TempOP.FindSet() then begin
                repeat

                    if VarTemp.Get(TempOP."Source No.", Format(TempOP.Status.AsInteger())) then begin
                        //CÁLCULO KILOS
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                        ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Kilos += ItemLedgEntry.Quantity;
                                end
                                else
                                    VarTemp.Kilos += ItemLedgEntry.Quantity;

                            until ItemLedgEntry.Next() = 0;
                        end;

                        // //CÁLCULO HORAS
                        CapacityLedgEntry.Reset();
                        CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                        CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        if CapacityLedgEntry.FindSet() then begin
                            repeat
                                VarTemp.Horas += CapacityLedgEntry.Quantity;
                            until CapacityLedgEntry.Next() = 0;
                        end;


                        // //CÁLCULO DQO
                        // item.Get(TempOP."Source No.");
                        // VarTemp.DQO := VarTemp.KiloS * Item."DQO Coefficient";

                        // Valueaddedcosts.Reset();                
                        // Valueaddedcosts.SetRange(Period, MonthFilt.AsInteger());
                        // Valueaddedcosts.SetRange(Year, YearFilt);
                        // if Valueaddedcosts.FindFirst() then
                        //    VarTemp."DQO importe" := VarTemp.DQO * Valueaddedcosts."DQO Price";



                        // //CÁLCULO RESIDUOS
                        // // Residuos
                        // ItemLedgEntry.Reset();
                        // ItemLedgEntry.SetRange("Item No.", TempOP."Source No.");
                        // ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Invoice");
                        // ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        // ItemLedgEntry.SetAutoCalcFields("Purchase Amount (Actual)");
                        // if ItemLedgEntry.FindSet() then
                        //     repeat
                        //         VarTemp.Residuos += ABS(ItemLedgEntry.Quantity);
                        //         VarTemp."Residuos importe" += ABS(ItemLedgEntry."Purchase Amount (Actual)")
                        //     until ItemLedgEntry.Next = 0;
                        // VarTemp.Modify();
                    end
                    else begin
                        VarTemp.Init();
                        VarTemp.Item := TempOP."Source No.";
                        VarTemp."Descripción" := TempOP.Description;
                        VarTemp.Estado := Format(TempOP.Status.AsInteger());

                        //CÁLCULO KILOS
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                        ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Kilos += ItemLedgEntry.Quantity;
                                end
                                else
                                    VarTemp.Kilos += ItemLedgEntry.Quantity;
                            until ItemLedgEntry.Next() = 0;
                        end;

                        //CÁLCULO HORAS
                        CapacityLedgEntry.Reset();
                        CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                        CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        if CapacityLedgEntry.FindSet() then begin
                            repeat
                                VarTemp.Horas += CapacityLedgEntry.Quantity;
                            until CapacityLedgEntry.Next() = 0;
                        end;

                        //CÁLCULO DQO
                        //CÁLCULO RESIDUOS


                        VarTemp.Insert();
                    end;

                    //consumos
                    ItemLedgEntry.Reset;
                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                    ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                    if ItemLedgEntry.FindSet() then
                        repeat
                            ItemConsumo.get(ItemLedgEntry."Item No.");

                            //Precio unitario real
                            ActualUnitPrice := 0;
                            case Valoracion of
                                Valoracion::PMIS:
                                    ActualUnitPrice := ItemConsumo.PMIS;
                                Valoracion::PMP:
                                    ActualUnitPrice := ItemConsumo.PMP;
                                Valoracion::"Last purchase price":
                                    ActualUnitPrice := ItemConsumo."Last Direct Cost";
                            end;
                            //comprobamos si es del producto de fabricación y del lote
                            IF (ItemLedgEntry."Item No." = TempOP."Source No.") AND (ItemLedgEntry."Lot No." = TempOP."Lot No.") then
                                VarTemp."Valor Consumo" += 0
                            ELSE BEGIN
                                if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure") * ActualUnitPrice
                                    else
                                        VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                                end else
                                    VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                            END;
                        until ItemLedgEntry.Next() = 0;

                    // //órdenes de mantenimiento
                    // MO.RESET;
                    // MO.SETRANGE("Document Type", MO."Document Type"::"Maint. Order Archive");
                    // MO.SETRANGE("Prod. Order No.", TempOP."No.");
                    // IF MO.FindSet() THEN begin
                    //     REPEAT
                    //         ItemLedgEntry.Reset();
                    //         ItemLedgEntry.SetRange("Document No.", MO."Document No.");
                    //         if ItemLedgEntry.FindSet() then
                    //             repeat
                    //                 ItemConsumo.get(ItemLedgEntry."Item No.");

                    //                 //Precio unitario real
                    //                 ActualUnitPrice := 0;
                    //                 case Valoracion of
                    //                     Valoracion::PMIS:
                    //                         ActualUnitPrice := ItemConsumo.PMIS;
                    //                     Valoracion::PMP:
                    //                         ActualUnitPrice := ItemConsumo.PMP;
                    //                     Valoracion::"Last purchase price":
                    //                         ActualUnitPrice := ItemConsumo."Last Direct Cost";
                    //                 end;
                    //                 IF (ItemLedgEntry."Item No." = TempOP."Source No.") AND (ItemLedgEntry."Lot No." = TempOP."Lot No.") then
                    //                     VarTemp."Valor Consumo" += 0
                    //                 ELSE BEGIN
                    //                     If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                    //                         UOM.Reset();
                    //                         UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                    //                         UOM.SetRange(Code, 'KG');
                    //                         if UOM.FindFirst() then
                    //                             VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure") * ActualUnitPrice
                    //                         else
                    //                             VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                    //                     end
                    //                     else
                    //                         VarTemp."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                    //                 END;
                    //             until ItemLedgEntry.Next = 0;
                    //     UNTIL MO.NEXT = 0;
                    // end;
                    VarTemp.modify;


                until TempOP.Next() = 0;
            end;


        end;



        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                TempMesEncurso.TransferFields(VarTemp);
                TempMesEncurso.Insert();


                TempLotes.reset;
                TempLotes.SetRange("Item No.", VarTemp.Item);
                TempLotes.SetRange("Variant Code", VarTemp.Estado);
                if TempLotes.FindFirst() then begin
                    repeat
                        TempMesEncurso.Lotes := TempMesEncurso.Lotes + ' ' + TempLotes."Lot No.";
                    until TempLotes.next = 0;

                end;

                // consumos VALOR
                // Item.Reset();
                // if Item.Get(VarTemp.Item) then begin
                //     if Valoracion = Valoracion::PMIS then begin
                //         TempMesEncurso.Precio := TempMesEncurso.Kilos * Item.PMIS;
                //     end;
                //     if Valoracion = Valoracion::PMP then begin
                //         TempMesEncurso.Precio := TempMesEncurso.Kilos * Item.PMP;
                //     end;
                //     if Valoracion = Valoracion::"Last purchase price" then begin
                //         TempMesEncurso.Precio := TempMesEncurso.Kilos * Item."Standard cost Moehs";
                //     end;

                //DQO
                Item.Get(VarTemp.Item);
                TempMesEncurso.DQO := TempMesEncurso.Kilos * Item."DQO Coefficient";

                // end;

                //nuevo calculo kilos que ahora es VALOR CONSUM MP




                //HORAS VALOR / DQO VALOR
                if Valueaddedcosts.get(MonthFilt, YearFilt) then begin
                    TempMesEncurso."Horas importe" := TempMesEncurso.Horas * Valueaddedcosts."Hour Price";
                    TempMesEncurso."DQO importe" := TempMesEncurso.DQO * Valueaddedcosts."DQO Price";
                end;

                //Real 
                TempMesEncurso.Precio := TempMesEncurso."Valor Consumo" + TempMesEncurso."Horas importe";



                //RESIDUOS
                //if VarTemp.Estado = '4' then begin
                ItemResiduo.Reset();
                ItemResiduo.SetRange("Associated product", VarTemp.Item);
                if ItemResiduo.FindSet() then begin
                    repeat
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetRange("Item No.", ItemResiduo."No.");
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        TempMesEncurso.Residuos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        TempMesEncurso.Residuos += ItemLedgEntry.Quantity;
                                end
                                else
                                    TempMesEncurso.Residuos += ItemLedgEntry.Quantity;
                                ItemLedgEntry.CalcFields("Cost Amount (Actual)");
                                TempMesEncurso."Residuos importe" += ItemLedgEntry."Cost Amount (Actual)";
                            until ItemLedgEntry.Next() = 0;
                        end;
                    until ItemResiduo.Next() = 0;
                end;
                //end;




                //CÁLCULO DE LOS TOTALES DE LA CABECERA
                if TempMesEncurso.Estado = '3' then begin
                    g_KilosEnCursoTotal += TempMesEncurso."Valor Consumo";
                    g_RealEnCursoTotal += TempMesEncurso.Precio;
                    g_HorasEnCursoTotal += TempMesEncurso.Horas;
                    g_HorasImporteEnCursoTotal += TempMesEncurso."Horas importe";
                    g_DQOEnCursoTotal += TempMesEncurso.DQO;
                    g_DQOImporteEnCursoTotal += TempMesEncurso."DQO importe";
                    g_ResiduosEnCursoTotal += TempMesEncurso.Residuos;
                    g_ResiduosImporteEnCursoTotal += TempMesEncurso."Residuos importe";
                end
                else begin
                    g_KilosAcabadoTotal += TempMesEncurso."Valor Consumo";
                    g_RealAcabadoTotal += TempMesEncurso.Precio;
                    g_HorasAcabadasTotal += TempMesEncurso.Horas;
                    g_HorasImporteAcabadasTotal += TempMesEncurso."Horas importe";
                    g_DQOAcabadoTotal += TempMesEncurso.DQO;
                    g_DQOImporteAcabadoTotal += TempMesEncurso."DQO importe";
                    g_ResiduosAcabadoTotal += TempMesEncurso.Residuos;
                    g_ResiduosIporteAcabadoTotal += TempMesEncurso."Residuos importe";
                end;

                // //CAMBIO DE VALORES NUMÉRICOS DE ESTADO POR VALOR ESCRITO
                // if Rec.Estado = '3' then begin
                //     Rec.Estado := 'EN CURSO';
                // end
                // else begin
                //     Rec.Estado := 'ACABADA';
                // end;

                TempMesEncurso.Modify();

            until VarTemp.Next() = 0;
        end;
    end;

    procedure MesEnCursoOLD(var TempMesEncurso: record "Mes en Curso OP" temporary; var g_KilosEnCursoTotal: Decimal;
        var g_KilosAcabadoTotal: Decimal;
        var g_HorasEnCursoTotal: Decimal;
        var g_HorasAcabadasTotal: Decimal;
        var g_DQOEnCursoTotal: Decimal;
        var g_DQOAcabadoTotal: Decimal;
        var g_ResiduosEnCursoTotal: Decimal;
        var g_ResiduosAcabadoTotal: Decimal;
        var g_RealEnCursoTotal: Decimal;
        var g_RealAcabadoTotal: Decimal;
        var g_HorasImporteEnCursoTotal: Decimal;
        var g_HorasImporteAcabadasTotal: Decimal;
        var g_DQOImporteEnCursoTotal: Decimal;
        var g_DQOImporteAcabadoTotal: Decimal;
        var g_ResiduosImporteEnCursoTotal: Decimal;
        var g_ResiduosIporteAcabadoTotal: Decimal;
        var g_Empresa: Text[100];
        var g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        var g_FechaEjecucion: Date;
        var g_Usuario: Code[50];
        var g_MesFilt: Enum "Recurrence - Month";
        var g_AnoFilt: Integer)
    var
        VarTemp: Record "Mes en Curso OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        ProductionOrderl: Record "Production Order";
        ProductionOrderTemp: record "Production Order" temporary;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        LotesTotales: Text[2048];
        ProductionOrder: Record "Production Order";
        ProductionOrderLine: Record "Prod. Order Line";
        Item: Record Item;
        Valoracion: Option "PMIS","PMP","Last purchase price";
        CapacityLedgEntry: Record "Capacity Ledger Entry";
        RecHoras: Decimal;
        Filtros: Page "Fecha Retest";
        TempLotes: Record InfoLoteAlmacen temporary;
        TempOP: Record "Production Order" temporary;
        OP: Record "Production Order";
        OM: Record "Maintenance Order";
        UOM: Record "Item Unit of Measure";
        ItemResiduo: Record Item;
        Valueaddedcosts: Record "Value added costs";
        Text001: Label 'The report cannot be generated if there is no data';
        decImporteResiduos: decimal;

    begin

        g_KilosEnCursoTotal := 0;
        g_KilosAcabadoTotal := 0;
        g_RealAcabadoTotal := 0;
        g_RealEnCursoTotal := 0;
        g_HorasEnCursoTotal := 0;
        g_HorasAcabadasTotal := 0;
        g_HorasImporteEnCursoTotal := 0;
        g_HorasImporteAcabadasTotal := 0;
        g_DQOEnCursoTotal := 0;
        g_DQOAcabadoTotal := 0;
        g_DQOImporteEnCursoTotal := 0;
        g_DQOImporteAcabadoTotal := 0;
        g_ResiduosEnCursoTotal := 0;
        g_ResiduosAcabadoTotal := 0;
        g_ResiduosImporteEnCursoTotal := 0;
        g_ResiduosIporteAcabadoTotal := 0;
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
        TempMesEncurso.DeleteAll();

        // Pablo
        Filtros.SetVisibilityResumenCostesMes();
        if Filtros.RunModal() = Action::OK then begin
            MonthFilt := Filtros.GetMonth();
            YearFilt := Filtros.GetYear();
            Valoracion := Filtros.GetValoracion();
            g_MesFilt := MonthFilt;
            g_AnoFilt := YearFilt;
            g_TipoValoracion := Valoracion;

            FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            if MonthFilt.AsInteger() = 0 then
                Error('Hay que seleccionar el mes');

            //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
            //CONSUMOS Y SALIDAS
            ItemLedgEntry.RESET;
            ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);

            ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

            if ItemLedgEntry.FindSet() then begin
                repeat
                    OP.Reset();
                    OP.SetRange("No.", ItemLedgEntry."Document No.");

                    if OP.FindFirst() then begin
                        IF (OP.Status = OP.Status::Released) OR ((OP.Status = OP.Status::Finished) AND (OP."Finished Date" > ToDate)) THEN BEGIN

                            if not TempOP.Get(OP.Status, OP."No.") then begin
                                TempOP.Init();
                                TempOP.Status := OP.Status;
                                TempOP.Description := op.Description;
                                TempOP."No." := OP."No.";
                                TempOP."Lot No." := OP."Lot No.";
                                TempOP."Source No." := OP."Source No.";
                                TempOP.Insert();
                            end;
                        END;
                    end;
                until ItemLedgEntry.Next() = 0;
            end;

            //ORDENES DE MANTENIMIENTO
            OM.RESET;
            OM.SETRANGE("Document Type", OM."Document Type"::"Maint. Order Archive");
            OM.setfilter("Prod. Order No.", '<>%1', '');
            OM.SetRange("Posting Date", FromDate, ToDate);
            IF OM.FindSet() THEN begin
                if OM.FindSet() then begin
                    repeat
                        OP.Reset();
                        OP.SetRange("No.", OM."Prod. Order No.");
                        if OP.FindFirst() then begin
                            IF (OP.Status = OP.Status::Released) OR ((OP.Status = OP.Status::Finished) AND (OP."Finished Date" > ToDate)) THEN BEGIN
                                if not TempOP.Get(OP.Status, OP."No.") then begin
                                    TempOP.Init();
                                    TempOP.Status := OP.Status;
                                    TempOP.Description := op.Description;
                                    TempOP."No." := OP."No.";
                                    TempOP."Lot No." := OP."Lot No.";
                                    TempOP."Source No." := OP."Source No.";
                                    TempOP.Insert();
                                end;
                            END;
                        end;
                    until OM.Next() = 0;
                end;
            end;

            //HORAS
            CapacityLedgEntry.Reset();
            CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
            CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            if CapacityLedgEntry.FindSet() then begin
                repeat
                    OP.Reset();
                    OP.SetRange("No.", CapacityLedgEntry."Document No.");
                    if OP.FindFirst() then begin
                        IF (OP.Status = OP.Status::Released) OR ((OP.Status = OP.Status::Finished) AND (OP."Finished Date" > ToDate)) THEN BEGIN
                            if not TempOP.Get(OP.Status, OP."No.") then begin
                                TempOP.Init();
                                TempOP.Status := OP.Status;
                                TempOP.Description := op.Description;
                                TempOP."No." := OP."No.";
                                TempOP."Lot No." := OP."Lot No.";
                                TempOP."Source No." := OP."Source No.";
                                TempOP.Insert();
                            end;
                        END;
                    end;
                until CapacityLedgEntry.Next() = 0;
            end;

            //COGEMOS LOTES
            TempOP.Reset();
            if TempOP.FindSet() then begin
                repeat
                    if not templotes.Get(TempOP."Source No.", format(TempOP.Status.AsInteger()), TempOP."Lot No.", '') then begin
                        TempLotes.init;
                        TempLotes."Item No." := TempOP."Source No.";
                        TempLotes."Variant Code" := format(TempOP.Status.AsInteger());
                        TempLotes."Lot No." := TempOP."Lot No.";
                        TempLotes.insert;
                    end;
                until TempOP.Next() = 0;
            end;

            //RECORREMOS TODAS LAS OPS QUE CUMPLEN CON LOS FILTROS
            TempOP.Reset();
            if TempOP.FindSet() then begin
                repeat

                    if VarTemp.Get(TempOP."Source No.", Format(TempOP.Status.AsInteger())) then begin
                        //CÁLCULO KILOS
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                        ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Kilos += ItemLedgEntry.Quantity;
                                end
                                else
                                    VarTemp.Kilos += ItemLedgEntry.Quantity;

                            until ItemLedgEntry.Next() = 0;
                        end;

                        //CÁLCULO HORAS
                        CapacityLedgEntry.Reset();
                        CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                        CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        if CapacityLedgEntry.FindSet() then begin
                            repeat
                                VarTemp.Horas += CapacityLedgEntry.Quantity;
                            until CapacityLedgEntry.Next() = 0;
                        end;


                        //CÁLCULO DQO

                        //CÁLCULO RESIDUOS

                    end
                    else begin
                        VarTemp.Init();
                        VarTemp.Item := TempOP."Source No.";
                        VarTemp."Descripción" := TempOP.Description;
                        VarTemp.Estado := Format(TempOP.Status.AsInteger());

                        //CÁLCULO KILOS
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                        ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Kilos += ItemLedgEntry.Quantity;
                                end
                                else
                                    VarTemp.Kilos += ItemLedgEntry.Quantity;
                            until ItemLedgEntry.Next() = 0;
                        end;

                        //CÁLCULO HORAS
                        CapacityLedgEntry.Reset();
                        CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                        CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                        if CapacityLedgEntry.FindSet() then begin
                            repeat
                                VarTemp.Horas += CapacityLedgEntry.Quantity;
                            until CapacityLedgEntry.Next() = 0;
                        end;

                        //CÁLCULO DQO
                        //CÁLCULO RESIDUOS


                        VarTemp.Insert();
                    end;
                until TempOP.Next() = 0;
            end;


        end;

        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                TempMesEncurso.TransferFields(VarTemp);
                TempMesEncurso.Insert();


                TempLotes.reset;
                TempLotes.SetRange("Item No.", VarTemp.Item);
                TempLotes.SetRange("Variant Code", VarTemp.Estado);
                if TempLotes.FindFirst() then begin
                    repeat
                        TempMesEncurso.Lotes := TempMesEncurso.Lotes + ' ' + TempLotes."Lot No.";
                    until TempLotes.next = 0;

                end;

                // //KILOS VALOR
                Item.Reset();
                if Item.Get(VarTemp.Item) then begin
                    if Valoracion = Valoracion::PMIS then begin
                        TempMesEncurso.Precio := TempMesEncurso.Kilos * Item.PMIS;
                    end;
                    if Valoracion = Valoracion::PMP then begin
                        TempMesEncurso.Precio := TempMesEncurso.Kilos * Item.PMP;
                    end;
                    if Valoracion = Valoracion::"Last purchase price" then begin
                        TempMesEncurso.Precio := TempMesEncurso.Kilos * Item."Standard cost Moehs";
                    end;

                    //DQO
                    TempMesEncurso.DQO := TempMesEncurso.Kilos * Item."DQO Coefficient";

                end;



                //HORAS VALOR / DQO VALOR
                if Valueaddedcosts.get(MonthFilt, YearFilt) then begin
                    TempMesEncurso."Horas importe" := TempMesEncurso.Horas * Valueaddedcosts."Hour Price";
                    TempMesEncurso."DQO importe" := TempMesEncurso.DQO * Valueaddedcosts."DQO Price";
                end;



                //RESIDUOS
                if VarTemp.Estado = '4' then begin
                    ItemResiduo.Reset();
                    ItemResiduo.SetRange("Associated product", VarTemp.Item);
                    if ItemResiduo.FindSet() then begin
                        repeat
                            ItemLedgEntry.Reset();
                            ItemLedgEntry.SetRange("Item No.", ItemResiduo."No.");
                            ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                            if ItemLedgEntry.FindSet() then begin
                                repeat
                                    If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                        UOM.Reset();
                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                        UOM.SetRange(Code, 'KG');
                                        if UOM.FindFirst() then
                                            TempMesEncurso.Residuos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                        else
                                            TempMesEncurso.Residuos += ItemLedgEntry.Quantity;
                                    end
                                    else
                                        TempMesEncurso.Residuos += ItemLedgEntry.Quantity;
                                    ItemLedgEntry.CalcFields("Cost Amount (Actual)");
                                    TempMesEncurso."Residuos importe" += ItemLedgEntry."Cost Amount (Actual)";
                                until ItemLedgEntry.Next() = 0;
                            end;
                        until ItemResiduo.Next() = 0;
                    end;
                end;




                //CÁLCULO DE LOS TOTALES DE LA CABECERA
                if TempMesEncurso.Estado = '3' then begin
                    g_KilosEnCursoTotal += TempMesEncurso.Kilos;
                    g_RealEnCursoTotal += TempMesEncurso.Precio;
                    g_HorasEnCursoTotal += TempMesEncurso.Horas;
                    g_HorasImporteEnCursoTotal += TempMesEncurso."Horas importe";
                    g_DQOEnCursoTotal += TempMesEncurso.DQO;
                    g_DQOImporteEnCursoTotal += TempMesEncurso."DQO importe";
                    g_ResiduosEnCursoTotal += TempMesEncurso.Residuos;
                    g_ResiduosImporteEnCursoTotal += TempMesEncurso."Residuos importe";
                end
                else begin
                    g_KilosAcabadoTotal += TempMesEncurso.Kilos;
                    g_RealAcabadoTotal += TempMesEncurso.Precio;
                    g_HorasAcabadasTotal += TempMesEncurso.Horas;
                    g_HorasImporteAcabadasTotal += TempMesEncurso."Horas importe";
                    g_DQOAcabadoTotal += TempMesEncurso.DQO;
                    g_DQOImporteAcabadoTotal += TempMesEncurso."DQO importe";
                    g_ResiduosAcabadoTotal += TempMesEncurso.Residuos;
                    g_ResiduosIporteAcabadoTotal += TempMesEncurso."Residuos importe";
                end;

                // //CAMBIO DE VALORES NUMÉRICOS DE ESTADO POR VALOR ESCRITO
                // if Rec.Estado = '3' then begin
                //     Rec.Estado := 'EN CURSO';
                // end
                // else begin
                //     Rec.Estado := 'ACABADA';
                // end;

                TempMesEncurso.Modify();

            until VarTemp.Next() = 0;
        end;
    end;


    procedure MesEnCursoReport(var TempMesEncurso: record "Mes en Curso OP" temporary; var g_KilosEnCursoTotal: Decimal;
        var g_KilosAcabadoTotal: Decimal;
        var g_HorasEnCursoTotal: Decimal;
        var g_HorasAcabadasTotal: Decimal;
        var g_DQOEnCursoTotal: Decimal;
        var g_DQOAcabadoTotal: Decimal;
        var g_ResiduosEnCursoTotal: Decimal;
        var g_ResiduosAcabadoTotal: Decimal;
        var g_RealEnCursoTotal: Decimal;
        var g_RealAcabadoTotal: Decimal;
        var g_HorasImporteEnCursoTotal: Decimal;
        var g_HorasImporteAcabadasTotal: Decimal;
        var g_DQOImporteEnCursoTotal: Decimal;
        var g_DQOImporteAcabadoTotal: Decimal;
        var g_ResiduosImporteEnCursoTotal: Decimal;
        var g_ResiduosIporteAcabadoTotal: Decimal;
        var g_Empresa: Text[100];
        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        var g_FechaEjecucion: Date;
        var g_Usuario: Code[50];
        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer)
    var
        VarTemp: Record "Mes en Curso OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        ProductionOrderl: Record "Production Order";
        ProductionOrderTemp: record "Production Order" temporary;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        LotesTotales: Text[2048];
        ProductionOrder: Record "Production Order";
        ProductionOrderLine: Record "Prod. Order Line";
        Item: Record Item;
        Valoracion: Option "PMIS","PMP","Last purchase price";
        CapacityLedgEntry: Record "Capacity Ledger Entry";
        RecHoras: Decimal;
        Filtros: Page "Fecha Retest";
        TempLotes: Record InfoLoteAlmacen temporary;
        TempOP: Record "Production Order" temporary;
        OP: Record "Production Order";
        OM: Record "Maintenance Order";
        UOM: Record "Item Unit of Measure";
        ItemResiduo: Record Item;
        Valueaddedcosts: Record "Value added costs";
        Text001: Label 'The report cannot be generated if there is no data';

        ActualQty: DECIMAL;
        MO: RECORD "Maintenance Order";
        ItemConsumo: record item;
        ActualUnitPrice: Decimal;

    begin

        g_KilosEnCursoTotal := 0;
        g_KilosAcabadoTotal := 0;
        g_RealAcabadoTotal := 0;
        g_RealEnCursoTotal := 0;
        g_HorasEnCursoTotal := 0;
        g_HorasAcabadasTotal := 0;
        g_HorasImporteEnCursoTotal := 0;
        g_HorasImporteAcabadasTotal := 0;
        g_DQOEnCursoTotal := 0;
        g_DQOAcabadoTotal := 0;
        g_DQOImporteEnCursoTotal := 0;
        g_DQOImporteAcabadoTotal := 0;
        g_ResiduosEnCursoTotal := 0;
        g_ResiduosAcabadoTotal := 0;
        g_ResiduosImporteEnCursoTotal := 0;
        g_ResiduosIporteAcabadoTotal := 0;
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
        TempMesEncurso.DeleteAll();


        // Pablo
        //Filtros.SetVisibilityResumenCostesMes();

        MonthFilt := g_MesFilt;
        YearFilt := g_AnoFilt;
        Valoracion := g_TipoValoracion;


        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
        ToDate := CalcDate('<CM>', FromDate);
        if MonthFilt.AsInteger() = 0 then
            Error('Hay que seleccionar el mes');

        //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
        //CONSUMOS Y SALIDAS
        ItemLedgEntry.RESET;
        //ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

        if ItemLedgEntry.FindSet() then begin
            repeat
                OP.Reset();
                OP.SetRange("No.", ItemLedgEntry."Document No.");
                OP.setrange("Order Structure Type", OP."Order Structure Type"::"Manufacturing Structure");
                if OP.FindFirst() then begin
                    //IF (OP.Status = OP.Status::Released) OR ((OP.Status = OP.Status::Finished) AND (OP."Finished Date" > ToDate)) THEN BEGIN
                    IF (OP.Status = OP.Status::Released) THEN BEGIN
                        if not TempOP.Get(OP.Status, OP."No.") then begin
                            TempOP.Init();
                            TempOP.Status := OP.Status;
                            TempOP.Description := op.Description;
                            TempOP."No." := OP."No.";
                            TempOP."Lot No." := OP."Lot No.";
                            TempOP."Source No." := OP."Source No.";
                            TempOP.Insert();
                        end;
                    END;
                end;
            until ItemLedgEntry.Next() = 0;
        end;



        //COGEMOS LOTES
        TempOP.Reset();
        if TempOP.FindSet() then begin
            repeat
                if not templotes.Get(TempOP."Source No.", format(TempOP.Status.AsInteger()), TempOP."Lot No.", '') then begin
                    TempLotes.init;
                    TempLotes."Item No." := TempOP."Source No.";
                    TempLotes."Variant Code" := format(TempOP.Status.AsInteger());
                    TempLotes."Lot No." := TempOP."Lot No.";
                    TempLotes.insert;
                end;


            until TempOP.Next() = 0;
        end;

        //RECORREMOS TODAS LAS OPS QUE CUMPLEN CON LOS FILTROS
        TempOP.Reset();
        if TempOP.FindSet() then begin
            repeat

                if TempMesEncurso.Get(TempOP."Source No.", Format(TempOP.Status.AsInteger())) then begin
                    //CÁLCULO KILOS
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    TempMesEncurso.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    TempMesEncurso.Kilos += ItemLedgEntry.Quantity;
                            end
                            else
                                TempMesEncurso.Kilos += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    // //CÁLCULO HORAS
                    CapacityLedgEntry.Reset();
                    CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                    CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    if CapacityLedgEntry.FindSet() then begin
                        repeat
                            TempMesEncurso.Horas += CapacityLedgEntry.Quantity;
                        until CapacityLedgEntry.Next() = 0;
                    end;


                    // //CÁLCULO DQO
                    // item.Get(TempOP."Source No.");
                    // VarTemp.DQO := VarTemp.KiloS * Item."DQO Coefficient";

                    // Valueaddedcosts.Reset();                
                    // Valueaddedcosts.SetRange(Period, MonthFilt.AsInteger());
                    // Valueaddedcosts.SetRange(Year, YearFilt);
                    // if Valueaddedcosts.FindFirst() then
                    //    VarTemp."DQO importe" := VarTemp.DQO * Valueaddedcosts."DQO Price";



                    // //CÁLCULO RESIDUOS
                    // // Residuos
                    // ItemLedgEntry.Reset();
                    // ItemLedgEntry.SetRange("Item No.", TempOP."Source No.");
                    // ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Invoice");
                    // ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    // ItemLedgEntry.SetAutoCalcFields("Purchase Amount (Actual)");
                    // if ItemLedgEntry.FindSet() then
                    //     repeat
                    //         VarTemp.Residuos += ABS(ItemLedgEntry.Quantity);
                    //         VarTemp."Residuos importe" += ABS(ItemLedgEntry."Purchase Amount (Actual)")
                    //     until ItemLedgEntry.Next = 0;
                    // VarTemp.Modify();
                end
                else begin
                    TempMesEncurso.Init();
                    TempMesEncurso.Item := TempOP."Source No.";
                    TempMesEncurso."Descripción" := TempOP.Description;
                    TempMesEncurso.Estado := Format(TempOP.Status.AsInteger());

                    //CÁLCULO KILOS
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    TempMesEncurso.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    TempMesEncurso.Kilos += ItemLedgEntry.Quantity;
                            end
                            else
                                TempMesEncurso.Kilos += ItemLedgEntry.Quantity;
                        until ItemLedgEntry.Next() = 0;
                    end;

                    //CÁLCULO HORAS
                    CapacityLedgEntry.Reset();
                    CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
                    CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    if CapacityLedgEntry.FindSet() then begin
                        repeat
                            TempMesEncurso.Horas += CapacityLedgEntry.Quantity;
                        until CapacityLedgEntry.Next() = 0;
                    end;

                    //CÁLCULO DQO
                    //CÁLCULO RESIDUOS


                    TempMesEncurso.Insert();
                end;

                //consumos
                ItemLedgEntry.Reset;
                ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                ItemLedgEntry.SetRange("Document No.", TempOP."No.");
                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                if ItemLedgEntry.FindSet() then
                    repeat
                        ItemConsumo.get(ItemLedgEntry."Item No.");

                        //Precio unitario real
                        ActualUnitPrice := 0;
                        case Valoracion of
                            Valoracion::PMIS:
                                ActualUnitPrice := ItemConsumo.PMIS;
                            Valoracion::PMP:
                                ActualUnitPrice := ItemConsumo.PMP;
                            Valoracion::"Last purchase price":
                                ActualUnitPrice := ItemConsumo."Last Direct Cost";
                        end;
                        //comprobamos si es del producto de fabricación y del lote
                        IF (ItemLedgEntry."Item No." = TempOP."Source No.") AND (ItemLedgEntry."Lot No." = TempOP."Lot No.") then
                            TempMesEncurso."Valor Consumo" += 0
                        ELSE BEGIN
                            if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    TempMesEncurso."Valor Consumo" += ABS(ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure") * ActualUnitPrice
                                else
                                    TempMesEncurso."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                            end else
                                TempMesEncurso."Valor Consumo" += ABS(ItemLedgEntry.Quantity) * ActualUnitPrice;
                        END;
                    until ItemLedgEntry.Next() = 0;


                TempMesEncurso.modify;


            until TempOP.Next() = 0;
        end;
    end;

    procedure InventarioPA(var TempInvetarioPA: record "Temp informes OP" temporary; var g_Empresa: Text[100]; var g_FechaEjecucion: Date; var g_Usuario: Code[50]; var g_MesFilt: Enum "Recurrence - Month"; var g_AnoFilt: Integer; g_TipoValoracion: Option "PMIS","PMP","Last purchase price"; var g_ItemType: Option " ","MP","PA/PI")
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        recItem: record Item;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        UOM: record "Item Unit of Measure";
        Filtros: Page "Fecha Retest";
        Valoracion: Option "PMIS","PMP","Last purchase price";
        ItemType: Option " ","MP","PA/PI";
        FromDateAño: date;
        ValueLedgEntry: record "Value Entry";
        FiltroAlmacen: text;
        recAlmacenes: record Location;
        FiltroOM: text;
        FiltroProducto: text;


    begin

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := WorkDate();
        TempInvetarioPA.DeleteAll();

        recAlmacenes.reset;
        recAlmacenes.SetRange(Inventariable, true);
        if recAlmacenes.FindFirst() then begin
            repeat
                if FiltroAlmacen = '' then
                    FiltroAlmacen := recAlmacenes.Code
                else
                    FiltroAlmacen += '|' + recAlmacenes.Code;
            until recAlmacenes.Next() = 0;
        end;

        FiltroOM := 'OMCAT*|OMAN*|OMCB*|OMAN*|OMCOP*|OMAN*|OMBCN*|OMMAL*|OLIMP*|OAJCON*|ONOP*|ODES*|OEC*';
        Filtros.SetVisibilityResumenCostesMes();
        filtros.SetVisibilityClasif();
        filtros.SetVisibilityValoracion();
        filtros.SetVisibilityOnlyProducto();
        if Filtros.RunModal() = Action::OK then begin
            MonthFilt := Filtros.GetMonth();
            YearFilt := Filtros.GetYear();
            Valoracion := Filtros.GetValoracion();
            ItemType := Filtros.GetItemType();
            FiltroProducto := filtros.GetItem();
            g_MesFilt := MonthFilt;
            g_AnoFilt := YearFilt;
            g_TipoValoracion := Valoracion;
            g_ItemType := ItemType;

            if ItemType = ItemType::" " then
                error('Debe seleccionar tipo producto MP o PA/PI');

            FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            FromDateAño := DMY2Date(1, 1, YearFilt);
            if MonthFilt.AsInteger() = 0 then
                Error('Hay que seleccionar el mes');

            recItem.reset;
            if ItemType = ItemType::MP then
                recItem.setrange("Clasificación", recItem."Clasificación"::MP);
            if ItemType = ItemType::"PA/PI" then
                recItem.setfilter("Clasificación", '%1|%2', recItem."Clasificación"::PA, recItem."Clasificación"::PI);
            recItem.setrange("No costes", false);
            if FiltroProducto <> '' then
                recItem.SetFilter("No.", FiltroProducto);
            if recItem.FindFirst() then begin
                repeat
                    VarTemp.Init();
                    VarTemp.Item := recItem."No.";
                    VarTemp.Description := recItem.Description;
                    VarTemp.insert;

                    // ItemLedgEntry.RESET;
                    // ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    // ItemLedgEntry.setrange(Open, true);
                    // if ItemLedgEntry.FindSet() then begin
                    //     repeat
                    //         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                    //             UOM.Reset();
                    //             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                    //             UOM.SetRange(Code, 'KG');
                    //             if UOM.FindFirst() then
                    //                 VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity" / UOM."Qty. per Unit of Measure";
                    //         end else
                    //             VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity";
                    //     until ItemLedgEntry.Next = 0;
                    // end;

                    //stock a fecha
                    recitem.Setfilter("Date Filter", '..%1', ToDate);
                    //filtro almacen calculado
                    recItem.SetFilter("Location Filter", FiltroAlmacen);
                    recItem.CalcFields("Net Change");
                    VarTemp.Dec1 := recItem."Net Change";
                    If recitem."Base Unit of Measure" = 'L' then begin
                        UOM.Reset();
                        UOM.SetRange("Item No.", recItem."No.");
                        UOM.SetRange(Code, 'KG');
                        if UOM.FindFirst() then
                            VarTemp.dec1 := VarTemp.Dec1 / UOM."Qty. per Unit of Measure";

                    end;


                    //KILOS VALOR                            

                    if Valoracion = Valoracion::PMIS then begin
                        VarTemp.Dec2 := recItem.PMIS;
                        VarTemp.Dec3 := VarTemp.dec1 * recItem.PMIS;
                    end;
                    if Valoracion = Valoracion::PMP then begin
                        VarTemp.Dec2 := recItem.PMP;
                        VarTemp.Dec3 := VarTemp.dec1 * recItem.PMP;
                    end;

                    if Valoracion = Valoracion::"Last purchase price" then begin
                        VarTemp.Dec2 := recItem."Standard cost Moehs";
                        VarTemp.Dec3 := VarTemp.dec1 * recItem."Standard cost Moehs";
                    end;

                    //stock inicial
                    recitem.Setfilter("Date Filter", '..%1', CALCDATE('-1D', "FromDateAño"));
                    //filtro almacen calculado
                    recItem.SetFilter("Location Filter", FiltroAlmacen);
                    recItem.CalcFields("Net Change");
                    VarTemp.Dec4 := recItem."Net Change";
                    If recitem."Base Unit of Measure" = 'L' then begin
                        UOM.Reset();
                        UOM.SetRange("Item No.", recItem."No.");
                        UOM.SetRange(Code, 'KG');
                        if UOM.FindFirst() then
                            VarTemp.dec4 := VarTemp.Dec4 / UOM."Qty. per Unit of Measure";
                    end;

                    //entradas mes
                    ItemLedgEntry.Reset();
                    if ItemType = ItemType::MP then
                        ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                    if ItemType = ItemType::"PA/PI" then
                        //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
                        ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    if ItemLedgEntry.FindSet() then begin
                        repeat

                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec5 += ItemLedgEntry.Quantity;
                            end
                            else
                                VarTemp.dec5 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;


                    ItemLedgEntry.Reset();
                    if ItemType = ItemType::MP then
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                    if ItemType = ItemType::"PA/PI" then
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    //filtro documento
                    ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                    if ItemLedgEntry.FindSet() then begin
                        repeat

                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec5 += ItemLedgEntry.Quantity;

                            end
                            else
                                VarTemp.dec5 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    //entradas año
                    ItemLedgEntry.Reset();
                    if ItemType = ItemType::MP then
                        ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                    if ItemType = ItemType::"PA/PI" then
                        //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
                        ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec6 += ItemLedgEntry.Quantity;

                            end
                            else
                                VarTemp.dec6 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;


                    ItemLedgEntry.Reset();
                    if ItemType = ItemType::MP then
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                    if ItemType = ItemType::"PA/PI" then
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    //filtro documento
                    ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                    if ItemLedgEntry.FindSet() then begin
                        repeat

                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec6 += ItemLedgEntry.Quantity;

                            end
                            else
                                VarTemp.dec6 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    //salidas mes
                    ItemLedgEntry.Reset();
                    // if g_ItemType = g_ItemType::MP then
                    //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                    // if g_ItemType = g_ItemType::"PA/PI" then
                    //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec7 += ItemLedgEntry.Quantity;
                            end
                            else
                                VarTemp.dec7 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    //filtro documento
                    ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec7 += ItemLedgEntry.Quantity;
                            end
                            else
                                VarTemp.dec7 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    //salidas año
                    ItemLedgEntry.Reset();
                    // if g_ItemType = g_ItemType::MP then
                    //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                    // if g_ItemType = g_ItemType::"PA/PI" then
                    //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec8 += ItemLedgEntry.Quantity;
                            end
                            else
                                VarTemp.dec8 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                    ItemLedgEntry.SetRange("Item No.", recItem."No.");
                    ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                    //filtro almacen
                    ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    //filtro documento
                    ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If recitem."Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.dec8 += ItemLedgEntry.Quantity;
                            end
                            else
                                VarTemp.dec8 += ItemLedgEntry.Quantity;

                        until ItemLedgEntry.Next() = 0;
                    end;

                    VarTemp.modify;

                until recItem.next = 0;
            end;

            VarTemp.Reset();
            VarTemp.Setfilter(VarTemp.Dec1, '<>%1', 0);
            if VarTemp.FindSet() then begin
                repeat
                    TempInvetarioPA.TransferFields(VarTemp);
                    TempInvetarioPA.Insert();
                    TempInvetarioPA.dec7 := abs(TempInvetarioPA.dec7);
                    TempInvetarioPA.dec8 := abs(TempInvetarioPA.dec8);
                    TempInvetarioPA.Modify();
                until VarTemp.Next() = 0;
            end;
        end;
    end;




    procedure InventarioPAReport(var TempInvetarioPA: record "Temp informes OP" temporary; g_Empresa: Text[100]; g_FechaEjecucion: Date; var g_Usuario: Code[50]; g_MesFilt: Enum "Recurrence - Month"; g_AnoFilt: Integer; g_TipoValoracion: Option "PMIS","PMP","Last purchase price"; g_ItemType: Option " ","MP","PA/PI")
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        recItem: record Item;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        UOM: record "Item Unit of Measure";
        Filtros: Page "Fecha Retest";
        Valoracion: Option "PMIS","PMP","Last purchase price";
        ItemType: Option " ","MP","PA/PI";
        FromDateAño: date;
        ValueLedgEntry: record "Value Entry";
        FiltroAlmacen: text;
        recAlmacenes: record Location;
        FiltroOM: text;


    begin

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := WorkDate();
        TempInvetarioPA.DeleteAll();

        recAlmacenes.reset;
        recAlmacenes.SetRange(Inventariable, true);
        if recAlmacenes.FindFirst() then begin
            repeat
                if FiltroAlmacen = '' then
                    FiltroAlmacen := recAlmacenes.Code
                else
                    FiltroAlmacen += '|' + recAlmacenes.Code;
            until recAlmacenes.Next() = 0;
        end;

        FiltroOM := 'OMCAT*|OMAN*|OMCB*|OMAN*|OMCOP*|OMAN*|OMBCN*|OMMAL*|OLIMP*|OAJCON*|ONOP*|ODES*|OEC*';

        MonthFilt := g_MesFilt;
        YearFilt := g_AnoFilt;
        Valoracion := g_TipoValoracion;
        ItemType := g_ItemType;

        if ItemType = ItemType::" " then
            error('Debe seleccionar tipo producto MP o PA/PI');

        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
        ToDate := CalcDate('<CM>', FromDate);
        FromDateAño := DMY2Date(1, 1, YearFilt);
        if MonthFilt.AsInteger() = 0 then
            Error('Hay que seleccionar el mes');

        recItem.reset;
        if ItemType = ItemType::MP then
            recItem.setrange("Clasificación", recItem."Clasificación"::MP);
        if ItemType = ItemType::"PA/PI" then
            recItem.setfilter("Clasificación", '%1|%2', recItem."Clasificación"::PA, recItem."Clasificación"::PI);
        recItem.setrange("No costes", false);
        if recItem.FindFirst() then begin
            repeat
                VarTemp.Init();
                VarTemp.Item := recItem."No.";
                VarTemp.Description := recItem.Description;
                VarTemp.insert;

                // ItemLedgEntry.RESET;
                // ItemLedgEntry.SetRange("Item No.", recItem."No.");
                // ItemLedgEntry.setrange(Open, true);
                // if ItemLedgEntry.FindSet() then begin
                //     repeat
                //         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                //             UOM.Reset();
                //             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                //             UOM.SetRange(Code, 'KG');
                //             if UOM.FindFirst() then
                //                 VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity" / UOM."Qty. per Unit of Measure";
                //         end else
                //             VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity";
                //     until ItemLedgEntry.Next = 0;
                // end;

                //stock a fecha
                recitem.Setfilter("Date Filter", '..%1', ToDate);
                //filtro almacen calculado
                recItem.SetFilter("Location Filter", FiltroAlmacen);
                recItem.CalcFields("Net Change");
                VarTemp.Dec1 := recItem."Net Change";
                If recitem."Base Unit of Measure" = 'L' then begin
                    UOM.Reset();
                    UOM.SetRange("Item No.", recItem."No.");
                    UOM.SetRange(Code, 'KG');
                    if UOM.FindFirst() then
                        VarTemp.dec1 := VarTemp.Dec1 / UOM."Qty. per Unit of Measure";
                end;


                //KILOS VALOR                            

                if Valoracion = Valoracion::PMIS then begin
                    VarTemp.Dec2 := recItem.PMIS;
                    VarTemp.Dec3 := VarTemp.dec1 * recItem.PMIS;
                end;
                if Valoracion = Valoracion::PMP then begin
                    VarTemp.Dec2 := recItem.PMP;
                    VarTemp.Dec3 := VarTemp.dec1 * recItem.PMP;
                end;

                if Valoracion = Valoracion::"Last purchase price" then begin
                    VarTemp.Dec2 := recItem."Standard cost Moehs";
                    VarTemp.Dec3 := VarTemp.dec1 * recItem."Standard cost Moehs";
                end;

                //stock inicial
                recitem.Setfilter("Date Filter", '..%1', CALCDATE('-1D', "FromDateAño"));
                //filtro almacen calculado
                recItem.SetFilter("Location Filter", FiltroAlmacen);
                recItem.CalcFields("Net Change");
                VarTemp.Dec4 := recItem."Net Change";
                If recitem."Base Unit of Measure" = 'L' then begin
                    UOM.Reset();
                    UOM.SetRange("Item No.", recItem."No.");
                    UOM.SetRange(Code, 'KG');
                    if UOM.FindFirst() then
                        VarTemp.dec4 := VarTemp.Dec4 / UOM."Qty. per Unit of Measure";
                end;

                //entradas mes
                ItemLedgEntry.Reset();
                if ItemType = ItemType::MP then
                    ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                if ItemType = ItemType::"PA/PI" then
                    //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
                    ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                if ItemLedgEntry.FindSet() then begin
                    repeat

                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec5 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec5 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;


                ItemLedgEntry.Reset();
                if ItemType = ItemType::MP then
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                if ItemType = ItemType::"PA/PI" then
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                //filtro documento
                ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                if ItemLedgEntry.FindSet() then begin
                    repeat

                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec5 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec5 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //entradas año
                ItemLedgEntry.Reset();
                if ItemType = ItemType::MP then
                    ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                if ItemType = ItemType::"PA/PI" then
                    //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
                    ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec6 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec6 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;


                ItemLedgEntry.Reset();
                if ItemType = ItemType::MP then
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                if ItemType = ItemType::"PA/PI" then
                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                //filtro documento
                ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                if ItemLedgEntry.FindSet() then begin
                    repeat

                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec6 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec6 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //salidas mes
                ItemLedgEntry.Reset();
                // if g_ItemType = g_ItemType::MP then
                //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                // if g_ItemType = g_ItemType::"PA/PI" then
                //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
                ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec7 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec7 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                ItemLedgEntry.Reset();
                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                //filtro documento
                ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec7 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec7 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //salidas año
                ItemLedgEntry.Reset();
                // if g_ItemType = g_ItemType::MP then
                //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                // if g_ItemType = g_ItemType::"PA/PI" then
                //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
                ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec8 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec8 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                ItemLedgEntry.Reset();
                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                //filtro almacen
                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                //filtro documento
                ItemLedgEntry.SetFilter("Document No.", FiltroOM);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If recitem."Base Unit of Measure" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec8 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec8 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                VarTemp.modify;

            until recItem.next = 0;
        end;

        VarTemp.Reset();
        VarTemp.Setfilter(VarTemp.Dec1, '<>%1', 0);
        if VarTemp.FindSet() then begin
            repeat
                TempInvetarioPA.TransferFields(VarTemp);
                TempInvetarioPA.Insert();
                TempInvetarioPA.dec7 := abs(TempInvetarioPA.dec7);
                TempInvetarioPA.dec8 := abs(TempInvetarioPA.dec8);
                TempInvetarioPA.Modify();
            until VarTemp.Next() = 0;
        end;

    end;

    procedure InventarioDepreciacion(var TempInvetarioDepreciacion: record "Temp informes OP" temporary; var g_Empresa: Text[100]; var g_FechaEjecucion: Date; var g_Usuario: Code[50]; var g_MesFilt: Enum "Recurrence - Month"; var g_AnoFilt: Integer; g_TipoValoracion: Option "PMIS","PMP","Last purchase price"; var g_ItemType: Option " ","MP","PA/PI")
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        ProductionOrderl: Record "Production Order";
        ProductionOrderTemp: record "Production Order" temporary;
        recItem: record Item;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        UOM: record "Item Unit of Measure";
        Filtros: Page "Fecha Retest";
        Valoracion: Option "PMIS","PMP","Last purchase price";
        ItemType: Option " ","MP","PA/PI";
        DepreciationSetup: record "Depreciation setup";
        DifMeses: integer;
        DifAno: integer;
        TempDepreciation: record 50117;
        SignosDepreciacion: Text;
        FiltroProducto: text;

    begin

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := WorkDate();
        TempInvetarioDepreciacion.DeleteAll();

        Filtros.SetVisibilityResumenCostesMes();
        filtros.SetVisibilityClasif();
        filtros.SetVisibilityValoracion();
        filtros.SetVisibilityOnlyProducto();
        if Filtros.RunModal() = Action::OK then begin
            MonthFilt := Filtros.GetMonth();
            YearFilt := Filtros.GetYear();
            Valoracion := Filtros.GetValoracion();
            ItemType := Filtros.GetItemType();
            FiltroProducto := Filtros.GetItem();
            g_MesFilt := MonthFilt;
            g_AnoFilt := YearFilt;
            g_TipoValoracion := Valoracion;
            g_ItemType := ItemType;


            FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            FromDate := DMY2Date(1, 1, YearFilt);
            if MonthFilt.AsInteger() = 0 then
                Error('Hay que seleccionar el mes');

            //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
            //CONSUMOS Y SALIDAS
            ItemLedgEntry.RESET;
            ItemLedgEntry.setrange(Open, true);
            ItemLedgEntry.setfilter("Posting Date", '<>%1', 0D);
            ItemLedgEntry.setrange("No costes", false);
            if FiltroProducto <> '' then
                ItemLedgEntry.SetFilter("Item No.", FiltroProducto);
            if ItemLedgEntry.FindSet() then begin
                repeat
                    recitem.get(ItemLedgEntry."Item No.");
                    if ItemType = ItemType::" " then begin
                        if (recitem."Clasificación" = recItem."Clasificación"::MP) or (recitem."Clasificación" = recItem."Clasificación"::PA)
                        or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                            if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                VarTemp.Init();
                                VarTemp.Item := ItemLedgEntry."Item No.";
                                VarTemp.Description := recItem.Description;
                                VarTemp.OP := ItemLedgEntry."Lot No.";
                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                VarTemp.Insert();
                            end else begin
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                VarTemp.Modify();
                            end;
                        end;
                    end
                    else begin
                        if ItemType = ItemType::MP then begin
                            if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
                                if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                    VarTemp.Init();
                                    VarTemp.Item := ItemLedgEntry."Item No.";
                                    VarTemp.Description := recItem.Description;
                                    VarTemp.OP := ItemLedgEntry."Lot No.";
                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                    If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                        UOM.Reset();
                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                        UOM.SetRange(Code, 'KG');
                                        if UOM.FindFirst() then
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                        else
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    end else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                    VarTemp.Insert();
                                end else begin
                                    If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                        UOM.Reset();
                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                        UOM.SetRange(Code, 'KG');
                                        if UOM.FindFirst() then
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                        else
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    end else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                    VarTemp.Modify();
                                end;
                            end;
                        end
                        else begin
                            if (recitem."Clasificación" = recItem."Clasificación"::PA) or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                                if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                    VarTemp.Init();
                                    VarTemp.Item := ItemLedgEntry."Item No.";
                                    VarTemp.Description := recItem.Description;
                                    VarTemp.OP := ItemLedgEntry."Lot No.";
                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                    If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                        UOM.Reset();
                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                        UOM.SetRange(Code, 'KG');
                                        if UOM.FindFirst() then
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                        else
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    end else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                    VarTemp.Insert();
                                end else begin
                                    If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                        UOM.Reset();
                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                        UOM.SetRange(Code, 'KG');
                                        if UOM.FindFirst() then
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                        else
                                            VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    end else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                    if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                    VarTemp.Modify();
                                end;
                            end;
                        end;
                    end;
                until ItemLedgEntry.Next() = 0;
            end;

        end;

        VarTemp.reset;
        if VarTemp.FindFirst() then begin
            repeat
                recitem.get(VarTemp.Item);
                VarTemp."Ending Date" := 0D;
                if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
                    ItemLedgEntry.reset;
                    ItemLedgEntry.setrange("Item No.", VarTemp.Item);
                    ItemLedgEntry.setrange("Lot No.", VarTemp.OP);
                    ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                    iF ItemLedgEntry.FindLast() then
                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date"
                    else begin
                        //no hay compra, ñpudo entrar por ajuste positivo de carga inicial
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                        if ItemLedgEntry.Findfirst then
                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                    end;

                end else begin
                    ItemLedgEntry.reset;
                    ItemLedgEntry.setrange("Item No.", VarTemp.Item);
                    ItemLedgEntry.setrange("Lot No.", VarTemp.OP);
                    ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    iF ItemLedgEntry.FindLast() then
                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date"
                    else begin
                        //no hay compra, ñpudo entrar por ajuste positivo de carga inicial
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                        IF ItemLedgEntry.Findfirst THEN
                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                    end;

                end;
                VarTemp.Modify();
            until VarTemp.next = 0
        end;

        //totales depreciación
        TempDepreciation.reset;
        TempDepreciation.deleteall;

        DepreciationSetup.reset;
        //FILTROS PARA SELECCIONAR TODO, MP O PA/PI
        if ItemType = ItemType::MP then
            DepreciationSetup.SetRange(Type, DepreciationSetup.Type::MP);
        if ItemType = ItemType::"PA/PI" then
            DepreciationSetup.SetRange(Type, DepreciationSetup.Type::PA);
        if DepreciationSetup.FindFirst() then begin
            repeat
                TempDepreciation.init;
                TempDepreciation.Type := DepreciationSetup.Type;
                TempDepreciation.Months := DepreciationSetup.Months;
                TempDepreciation.Depreciation := DepreciationSetup.Depreciation;
                if DepreciationSetup.Depreciation = 100 then
                    SignosDepreciacion := '> '
                else
                    SignosDepreciacion := '<= ';
                TempDepreciation.TextoDepreciation := '(' + format(DepreciationSetup.Type) + ') - ' + format(DepreciationSetup.Depreciation) + ' % ' + SignosDepreciacion + format(DepreciationSetup.Months) + ' meses ...:';
                TempDepreciation.insert;
            until DepreciationSetup.next = 0;
        end;


        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                TempInvetarioDepreciacion.TransferFields(VarTemp);
                TempInvetarioDepreciacion.Insert();

                //KILOS VALOR                            
                if recItem.Get(VarTemp.Item) then begin
                    if Valoracion = Valoracion::PMIS then begin
                        TempInvetarioDepreciacion.Dec1 := recItem.PMIS;
                        TempInvetarioDepreciacion.Dec4 := TempInvetarioDepreciacion.dec3 * recItem.PMIS;
                    end;
                    if Valoracion = Valoracion::PMP then begin
                        TempInvetarioDepreciacion.Dec1 := recItem.PMP;
                        TempInvetarioDepreciacion.Dec4 := TempInvetarioDepreciacion.dec3 * recItem.PMP;
                    end;

                    if Valoracion = Valoracion::"Last purchase price" then begin
                        TempInvetarioDepreciacion.Dec1 := recItem."Standard cost Moehs";
                        TempInvetarioDepreciacion.dec4 := TempInvetarioDepreciacion.dec3 * recItem."Standard cost Moehs";
                    end;

                end;

                DifMeses := Date2DMY(WorkDate(), 2) - Date2DMY(TempInvetarioDepreciacion."Ending Date", 2);
                DifAno := Date2DMY(WorkDate(), 3) - Date2DMY(TempInvetarioDepreciacion."Ending Date", 3);
                DifMeses += DifAno * 12;

                DepreciationSetup.reset;
                recItem.Get(VarTemp.Item);
                if recItem."Clasificación" = recItem."Clasificación"::MP THEN
                    DepreciationSetup.setrange(Type, DepreciationSetup.Type::MP)
                else
                    DepreciationSetup.setrange(Type, DepreciationSetup.Type::PA);
                DepreciationSetup.setfilter(Months, '<%1', DifMeses);
                if DepreciationSetup.FindLast() then begin
                    TempInvetarioDepreciacion.Dec2 := DepreciationSetup.Depreciation;
                end;
                if TempInvetarioDepreciacion.dec2 <> 0 then begin
                    TempInvetarioDepreciacion.Dec5 := (TempInvetarioDepreciacion.dec4 * TempInvetarioDepreciacion.Dec2) / 100;
                end;
                TempInvetarioDepreciacion.Modify();

                TempDepreciation.get(DepreciationSetup.Type, DepreciationSetup.Months);
                TempDepreciation.Dec1 += TempInvetarioDepreciacion.dec4;
                TempDepreciation.dec3 += TempInvetarioDepreciacion.dec5;
                TempDepreciation.dec2 := TempDepreciation.dec1 - TempDepreciation.dec3;
                TempDepreciation.Modify();
            until VarTemp.Next() = 0;
        end;
    end;


    procedure InventarioDepreciacionReport(var TempInvetarioDepreciacion: record "Temp informes OP" temporary; var g_Empresa: Text[100]; var g_FechaEjecucion: Date; var g_Usuario: Code[50]; g_MesFilt: Enum "Recurrence - Month"; g_AnoFilt: Integer; g_TipoValoracion: Option "PMIS","PMP","Last purchase price"; g_ItemType: Option " ","MP","PA/PI")
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        ProductionOrderl: Record "Production Order";
        ProductionOrderTemp: record "Production Order" temporary;
        recItem: record Item;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        UOM: record "Item Unit of Measure";
        Filtros: Page "Fecha Retest";
        Valoracion: Option "PMIS","PMP","Last purchase price";
        ItemType: Option " ","MP","PA/PI";
        DepreciationSetup: record "Depreciation setup";
        DifMeses: integer;
        DifAno: integer;
        TempDepreciation: record 50117;
        SignosDepreciacion: Text;
        FiltroProducto: text;

    begin

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := WorkDate();
        TempInvetarioDepreciacion.DeleteAll();


        MonthFilt := g_MesFilt;
        YearFilt := g_AnoFilt;
        Valoracion := g_TipoValoracion;
        ItemType := g_ItemType;
        g_MesFilt := MonthFilt;
        g_AnoFilt := YearFilt;
        g_TipoValoracion := Valoracion;
        g_ItemType := ItemType;


        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
        ToDate := CalcDate('<CM>', FromDate);
        FromDate := DMY2Date(1, 1, YearFilt);
        if MonthFilt.AsInteger() = 0 then
            Error('Hay que seleccionar el mes');

        //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
        //CONSUMOS Y SALIDAS
        ItemLedgEntry.RESET;
        ItemLedgEntry.setrange(Open, true);
        ItemLedgEntry.setfilter("Posting Date", '<>%1', 0D);
        ItemLedgEntry.setrange("No costes", false);
        if FiltroProducto <> '' then
            ItemLedgEntry.SetFilter("Item No.", FiltroProducto);
        if ItemLedgEntry.FindSet() then begin
            repeat
                recitem.get(ItemLedgEntry."Item No.");
                if ItemType = ItemType::" " then begin
                    if (recitem."Clasificación" = recItem."Clasificación"::MP) or (recitem."Clasificación" = recItem."Clasificación"::PA)
                    or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                        if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                            VarTemp.Init();
                            VarTemp.Item := ItemLedgEntry."Item No.";
                            VarTemp.Description := recItem.Description;
                            VarTemp.OP := ItemLedgEntry."Lot No.";
                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                            end else
                                VarTemp.Dec3 += ItemLedgEntry.Quantity;



                            VarTemp.Insert();
                        end else begin
                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                            end else
                                VarTemp.Dec3 += ItemLedgEntry.Quantity;
                            if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                            VarTemp.Modify();
                        end;
                    end;
                end
                else begin
                    if ItemType = ItemType::MP then begin
                        if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
                            if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                VarTemp.Init();
                                VarTemp.Item := ItemLedgEntry."Item No.";
                                VarTemp.Description := recItem.Description;
                                VarTemp.OP := ItemLedgEntry."Lot No.";
                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                VarTemp.Insert();
                            end else begin
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                VarTemp.Modify();
                            end;
                        end;
                    end
                    else begin
                        if (recitem."Clasificación" = recItem."Clasificación"::PA) or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                            if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                VarTemp.Init();
                                VarTemp.Item := ItemLedgEntry."Item No.";
                                VarTemp.Description := recItem.Description;
                                VarTemp.OP := ItemLedgEntry."Lot No.";
                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                VarTemp.Insert();
                            end else begin
                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                end else
                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                VarTemp.Modify();
                            end;
                        end;
                    end;
                end;
            until ItemLedgEntry.Next() = 0;
        end;



        VarTemp.reset;
        if VarTemp.FindFirst() then begin
            repeat
                recitem.get(VarTemp.Item);
                VarTemp."Ending Date" := 0D;
                if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
                    ItemLedgEntry.reset;
                    ItemLedgEntry.setrange("Item No.", VarTemp.Item);
                    ItemLedgEntry.setrange("Lot No.", VarTemp.OP);
                    ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
                    iF ItemLedgEntry.FindLast() then
                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date"
                    else begin
                        //no hay compra, ñpudo entrar por ajuste positivo de carga inicial
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                        if ItemLedgEntry.Findfirst then
                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                    end;

                end else begin
                    ItemLedgEntry.reset;
                    ItemLedgEntry.setrange("Item No.", VarTemp.Item);
                    ItemLedgEntry.setrange("Lot No.", VarTemp.OP);
                    ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                    iF ItemLedgEntry.FindLast() then
                        VarTemp."Ending Date" := ItemLedgEntry."Posting Date"
                    else begin
                        //no hay compra, ñpudo entrar por ajuste positivo de carga inicial
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                        IF ItemLedgEntry.Findfirst THEN
                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                    end;

                end;
                VarTemp.Modify();
            until VarTemp.next = 0
        end;

        //totales depreciación
        TempDepreciation.reset;
        TempDepreciation.deleteall;

        DepreciationSetup.reset;
        //FILTROS PARA SELECCIONAR TODO, MP O PA/PI
        if ItemType = ItemType::MP then
            DepreciationSetup.SetRange(Type, DepreciationSetup.Type::MP);
        if ItemType = ItemType::"PA/PI" then
            DepreciationSetup.SetRange(Type, DepreciationSetup.Type::PA);
        if DepreciationSetup.FindFirst() then begin
            repeat
                TempDepreciation.init;
                TempDepreciation.Type := DepreciationSetup.Type;
                TempDepreciation.Months := DepreciationSetup.Months;
                TempDepreciation.Depreciation := DepreciationSetup.Depreciation;
                if DepreciationSetup.Depreciation = 100 then
                    SignosDepreciacion := '> '
                else
                    SignosDepreciacion := '<= ';
                TempDepreciation.TextoDepreciation := '(' + format(DepreciationSetup.Type) + ') - ' + format(DepreciationSetup.Depreciation) + ' % ' + SignosDepreciacion + format(DepreciationSetup.Months) + ' meses ...:';
                TempDepreciation.insert;
            until DepreciationSetup.next = 0;
        end;


        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                TempInvetarioDepreciacion.TransferFields(VarTemp);
                TempInvetarioDepreciacion.Insert();

                //KILOS VALOR                            
                if recItem.Get(VarTemp.Item) then begin
                    if Valoracion = Valoracion::PMIS then begin
                        TempInvetarioDepreciacion.Dec1 := recItem.PMIS;
                        TempInvetarioDepreciacion.Dec4 := TempInvetarioDepreciacion.dec3 * recItem.PMIS;
                    end;
                    if Valoracion = Valoracion::PMP then begin
                        TempInvetarioDepreciacion.Dec1 := recItem.PMP;
                        TempInvetarioDepreciacion.Dec4 := TempInvetarioDepreciacion.dec3 * recItem.PMP;
                    end;

                    if Valoracion = Valoracion::"Last purchase price" then begin
                        TempInvetarioDepreciacion.Dec1 := recItem."Standard cost Moehs";
                        TempInvetarioDepreciacion.dec4 := TempInvetarioDepreciacion.dec3 * recItem."Standard cost Moehs";
                    end;

                end;

                DifMeses := Date2DMY(WorkDate(), 2) - Date2DMY(TempInvetarioDepreciacion."Ending Date", 2);
                DifAno := Date2DMY(WorkDate(), 3) - Date2DMY(TempInvetarioDepreciacion."Ending Date", 3);
                DifMeses += DifAno * 12;

                DepreciationSetup.reset;
                recItem.Get(VarTemp.Item);
                if recItem."Clasificación" = recItem."Clasificación"::MP THEN
                    DepreciationSetup.setrange(Type, DepreciationSetup.Type::MP)
                else
                    DepreciationSetup.setrange(Type, DepreciationSetup.Type::PA);
                DepreciationSetup.setfilter(Months, '<%1', DifMeses);
                if DepreciationSetup.FindLast() then begin
                    TempInvetarioDepreciacion.Dec2 := DepreciationSetup.Depreciation;
                end;
                if TempInvetarioDepreciacion.dec2 <> 0 then begin
                    TempInvetarioDepreciacion.Dec5 := (TempInvetarioDepreciacion.dec4 * TempInvetarioDepreciacion.Dec2) / 100;
                end;
                TempInvetarioDepreciacion.Modify();

                TempDepreciation.get(DepreciationSetup.Type, DepreciationSetup.Months);
                TempDepreciation.Dec1 += TempInvetarioDepreciacion.dec4;
                TempDepreciation.dec3 += TempInvetarioDepreciacion.dec5;
                TempDepreciation.dec2 := TempDepreciation.dec1 - TempDepreciation.dec3;
                TempDepreciation.Modify();
            until VarTemp.Next() = 0;
        end;
    end;


    procedure AnalisisMargenIndustrial(var TempAnalisisMargenIndustrial: record "Temp informes OP" temporary; var g_Empresa: Text[100]; var g_FechaEjecucion: Date; var g_Usuario: Code[50]; var g_MesFilt: Enum "Recurrence - Month"; var g_AnoFilt: Integer; g_TipoValoracion: Option "PMIS","PMP","Last purchase price"; var FiltroInterco: Option "Todas","Interco","No Interco"; var g_decTotalKGVentas: Decimal; var g_decTotalValorVentas: Decimal; var g_decTotalValorCoste: Decimal; var g_decMargenTotal: Decimal; var g_decPor1: Decimal; var g_decPor2: Decimal)
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";


        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        ValueLedgEntry: Record "Value Entry";
        LotesTotales: Text[2048];
        Item: Record Item;
        Valoracion: Option "PMIS","PMP","Last purchase price";
        Filtros: Page "Fecha Retest";
        UOM: Record "Item Unit of Measure";
        customer: record customer;

    begin

        g_decTotalValorVentas := 0;
        g_decTotalValorCoste := 0;
        g_decTotalKGVentas := 0;
        g_decMargenTotal := 0;
        g_decPor1 := 0;
        g_decPor2 := 0;

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
        TempAnalisisMargenIndustrial.DeleteAll();


        // Pablo
        Filtros.SetVisibilityResumenCostesMes();
        filtros.SetVisibilityInterco();
        filtros.SetVisibilityValoracion();
        if Filtros.RunModal() = Action::OK then begin
            MonthFilt := Filtros.GetMonth();
            YearFilt := Filtros.GetYear();
            Valoracion := Filtros.GetValoracion();
            g_MesFilt := MonthFilt;
            g_AnoFilt := YearFilt;
            FiltroInterco := Filtros.GetInterco();


            FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            FromDate := DMY2Date(1, 1, YearFilt);
            if MonthFilt.AsInteger() = 0 then
                Error('Hay que seleccionar el mes');



            customer.reset;
            if FiltroInterco = FiltroInterco::Interco then
                customer.setrange(Intercompany, true);
            if FiltroInterco = FiltroInterco::"No Interco" then
                customer.setrange(Intercompany, false);
            if customer.findset then begin
                repeat
                    //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
                    //CONSUMOS Y SALIDAS
                    ValueLedgEntry.RESET;
                    ValueLedgEntry.setrange("Item Ledger Entry Type", ValueLedgEntry."Item Ledger Entry Type"::Sale);
                    ValueLedgEntry.setfilter("Document Type", '%1|%2', ValueLedgEntry."Document Type"::"Sales Invoice", ValueLedgEntry."Document Type"::"Sales Credit Memo");
                    ValueLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    ValueLedgEntry.setrange("Source No.", customer."No.");
                    if ValueLedgEntry.FindSet() then begin
                        repeat
                            ItemLedgEntry2.get(ValueLedgEntry."Item Ledger Entry No.");
                            if not VarTemp.GET(ValueLedgEntry."Item No.", '') THEN begin
                                VarTemp.init;
                                VarTemp.Item := ValueLedgEntry."Item No.";
                                VarTemp.Description := ValueLedgEntry.Description;
                                If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec1 := -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure")
                                    else
                                        VarTemp.Dec1 := -(ValueLedgEntry."Invoiced Quantity");
                                end else
                                    VarTemp.Dec1 := -ValueLedgEntry."Invoiced Quantity";

                                VarTemp.dec3 := ValueLedgEntry."Sales Amount (Actual)";
                                VarTemp.insert;

                            end else begin
                                If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        VarTemp.Dec1 += -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure")
                                    else
                                        VarTemp.Dec1 += -(ValueLedgEntry."Invoiced Quantity");
                                end else
                                    VarTemp.Dec1 += -ValueLedgEntry."Invoiced Quantity";
                                VarTemp.dec3 += ValueLedgEntry."Sales Amount (Actual)";
                                VarTemp.Modify();
                            end;
                        until ValueLedgEntry.Next() = 0;

                    end;
                until customer.next = 0;
            end;

        end;

        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                TempAnalisisMargenIndustrial.TransferFields(VarTemp);
                TempAnalisisMargenIndustrial.Insert();

                //KILOS VALOR
                Item.Reset();
                if Item.Get(VarTemp.Item) then begin
                    if Valoracion = Valoracion::PMIS then begin
                        TempAnalisisMargenIndustrial.dec4 := Item.PMIS;
                        TempAnalisisMargenIndustrial.dec5 := TempAnalisisMargenIndustrial.dec1 * Item.PMIS;
                    end;
                    if Valoracion = Valoracion::PMP then begin
                        TempAnalisisMargenIndustrial.dec4 := Item.PMP;
                        TempAnalisisMargenIndustrial.dec5 := TempAnalisisMargenIndustrial.dec1 * Item.PMP;
                    end;
                    if Valoracion = Valoracion::"Last purchase price" then begin
                        TempAnalisisMargenIndustrial.dec4 := Item."Standard cost Moehs";
                        TempAnalisisMargenIndustrial.dec5 := TempAnalisisMargenIndustrial.dec1 * Item."Standard cost Moehs";
                    end;

                    //DQO
                    if TempAnalisisMargenIndustrial.Dec1 <> 0 then
                        TempAnalisisMargenIndustrial.dec2 := TempAnalisisMargenIndustrial.dec3 / TempAnalisisMargenIndustrial.dec1
                    else
                        TempAnalisisMargenIndustrial.dec2 := 0;

                end;
                TempAnalisisMargenIndustrial.Description := item.Description;
                if TempAnalisisMargenIndustrial.Dec2 <> 0 then
                    TempAnalisisMargenIndustrial.Dec6 := round((TempAnalisisMargenIndustrial.Dec4 / TempAnalisisMargenIndustrial.Dec2) * 100)
                else
                    TempAnalisisMargenIndustrial.dec6 := 0;
                TempAnalisisMargenIndustrial.Dec7 := TempAnalisisMargenIndustrial.dec2 - TempAnalisisMargenIndustrial.dec4;
                TempAnalisisMargenIndustrial.Dec8 := TempAnalisisMargenIndustrial.Dec3 - TempAnalisisMargenIndustrial.dec5;
                TempAnalisisMargenIndustrial.dec9 := 100 - TempAnalisisMargenIndustrial.dec6;
                TempAnalisisMargenIndustrial.Modify();

                g_decTotalValorVentas += TempAnalisisMargenIndustrial.Dec3;
                g_decTotalValorCoste += TempAnalisisMargenIndustrial.dec5;
                g_decTotalKGVentas += TempAnalisisMargenIndustrial.Dec1;


            until VarTemp.Next() = 0;
        end;

        IF g_decTotalValorVentas <> 0 THEN
            g_decPor1 := Round((g_decTotalValorCoste / g_decTotalValorVentas) * 100)
        ELSE
            g_decPor1 := 0;
        g_decMargenTotal := g_decTotalValorVentas - g_decTotalValorCoste;
        g_decPor2 := 100 - g_decPor1;
    end;

    procedure CreateJournalHoras(fecha: Date; seccion: Code[20]; producto: code[20]; lote: code[20]; OP: code[20]; turno: code[20]; horas: Decimal)
    var
        LineNo: Integer;
        LineNo2: Integer;
        ProductionOrder: Record "Production Order";
        HorasDecimal: Decimal;
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        ConfFab: Record "Manufacturing Setup";
        ItemJnlLine: record "Item Journal Line";
        ProdOrderChangeStatusBulk: Codeunit ProdOrderChangeStatusBulk;
        ProdOrderStatusManagement: Codeunit "Prod. Order Status Management";
        blnOpen: Boolean;
        NewProductionOrderStatusLocal: Enum "Production Order Status";
        NewPostingDateLocal: Date;
        NewUpdateUnitCostLocal: Boolean;
        NewFinishOrderWithoutOutput: Boolean;
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", OP);
        ProductionOrder.FindLast();
        if ProductionOrder.Status = ProductionOrder.status::Finished then begin
            ProductionOrder.Reopened := false;
            ProductionOrder.Modify();
            ProdOrderStatusManagement.ReopenFinishedProdOrder(ProductionOrder);
            blnOpen := true;
        end;

        IF OP <> '' THEN begin
            ConfFab.Get();
            LineNo += 10000;
            ItemJnlLine.Init;
            ItemJnlLine."Journal Template Name" := 'SALIDA';
            ItemJnlLine."Journal Batch Name" := 'GENERICO';
            ItemJnlLine."Line No." := LineNo;
            ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Output;
            ItemJnlLine.VALIDATE("Posting Date", fecha);
            itemjnlline.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine."Prod. Order No." := OP;
            ItemJnlLine.VALIDATE("Order No.", OP);

            ProductionOrder.Reset();
            ProductionOrder.SetRange("No.", OP);
            ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
            if ProductionOrder.FindFirst() then begin
                ItemJnlLine.Validate("Item No.", ProductionOrder."Source No.");
                ProdOrderLine.SetFilterByReleasedOrderNo(OP);
                ProdOrderLine.SetRange("Item No.", ProductionOrder."Source No.");
                if ProdOrderLine.FindFirst then begin
                    ItemJnlLine.Validate("Routing No.", ProdOrderLine."Routing No.");
                    ItemJnlLine.Validate("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                    ProdOrderRoutingLine.Reset();
                    ProdOrderRoutingLine.SetRange(Status, ProdOrderRoutingLine.Status::Released);
                    ProdOrderRoutingLine.SetRange("Prod. Order No.", OP);
                    ProdOrderRoutingLine.SetRange("Routing No.", ProdOrderLine."Routing No.");
                    ProdOrderRoutingLine.SetRange("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                    if ProdOrderRoutingLine.FindFirst() then
                        ItemJnlLine.VALIDATE("Operation No.", ProdOrderRoutingLine."Operation No.");
                end;
            end;
            ItemJnlLine.VALIDATE(Type, ItemJnlLine.type::"Work Center");
            Itemjnlline.VALIDATE("No.", seccion);
            ItemJnlLine.VALIDATE("Run Time (Base)", horas);
            ItemJnlLine.Validate(Turno, turno);
            ItemJnlLine.VALIDATE("Order Line No.", 10000);
            ItemJnlline.Insert();


            ItemJnlLine.Reset();
            ItemJnlLine.SetRange("Journal Template Name", 'SALIDA');
            ItemJnlLine.SetRange("Journal Batch Name", 'GENERICO');
            IF ItemJnlLine.FINDSET THEN BEGIN
                CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", ItemJnlLine)
            end;




        end;

        if blnOpen then begin
            ProductionOrder.Reset();
            ProductionOrder.SetRange("No.", OP);
            ProductionOrder.FindLast();
            NewPostingDateLocal := WorkDate();
            NewUpdateUnitCostLocal := false;
            NewFinishOrderWithoutOutput := false;
            //ProdOrderStatusManagement.ChangeStatusWithSelectionFilter(ProductionOrder);
            ProdOrderStatusManagement.ChangeProdOrderStatus(ProductionOrder, NewProductionOrderStatusLocal::Finished, NewPostingDateLocal, NewUpdateUnitCostLocal);
            // ProdOrderChangeStatusBulk.SetParameters(NewProductionOrderStatusLocal::Finished, NewPostingDateLocal, NewUpdateUnitCostLocal, NewFinishOrderWithoutOutput);
            // ProdOrderChangeStatusBulk.Run(ProductionOrder);
        end;

    end;

}



