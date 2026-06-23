page 50317 "Resumen producción acumulada"
{
    ApplicationArea = All;
    Caption = 'Resumen producción acumulada';
    PageType = List;
    SourceTable = "Resumen Producción Acumulada";
    UsageCategory = Lists;
    CardPageId = 50318;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                    Caption = 'Producto';

                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Descripción';

                }
                field(Dec1; Dec1)
                {
                    ApplicationArea = All;
                    Caption = 'Kilos fabricados';

                }
                field(Dec2; Dec2)
                {
                    ApplicationArea = All;
                    Caption = 'Kilos vendidos';
                }
                field(Dec3; Dec3)
                {
                    ApplicationArea = All;
                    Caption = 'Prec. Coste Real';

                }
                field(Dec4; Dec4)
                {
                    ApplicationArea = All;
                    Caption = 'Prec. Coste Standard';

                }
                field(Dec5; Dec5)
                {
                    ApplicationArea = All;
                    Caption = 'Val. Total Desviac.';
                }
                field(Dec6; Dec6)
                {
                    ApplicationArea = All;
                    Caption = 'T. H. Acum. Real';

                }
                field(Dec7; Dec7)
                {
                    ApplicationArea = All;
                    Caption = 'T. H. Acum. Standard';

                }
                field(Dec8; Dec8)
                {
                    ApplicationArea = All;
                    Caption = 'Desv. T. H. Horas';

                }
                field(Dec9; Dec9)
                {
                    ApplicationArea = All;
                    Caption = 'Desv. T. H. Valor';

                }

                field(StockIniKilos; StockIniKilos)
                {
                    ApplicationArea = All;
                    Caption = 'Stock Inicial';

                }
                field(StockFinKilos; StockFinKilos)
                {
                    ApplicationArea = All;
                    Caption = 'Stock Final';

                }
                field(HorasStockIni; HorasStockIni)
                {
                    ApplicationArea = All;
                    Caption = 'Horas Stock Inicial';

                }
                field(HorasStockFinal; HorasStockFin)
                {
                    ApplicationArea = All;
                    Caption = 'Horas Stock Final';
                }

                field(DQO_ResAmount; DQO_ResAmount)
                {
                    ApplicationArea = All;
                    Caption = 'Valor DQO/Resid.';
                }
                field(IncrementoHoraStd; IncrementoHoraStd)
                {
                    ApplicationArea = All;
                    Caption = 'Incremen. Hora/Std.';
                }
                field(TasaHoraStdLastYear; TasaHoraStdLastYear)
                {
                    ApplicationArea = All;
                    Caption = 'Tasa Hora N-1';
                }
                field(IncrementoHoraStdLastYear; IncrementoHoraStdLastYear)
                {
                    ApplicationArea = All;
                    Caption = 'Incremen. Hora/N-1';
                }

                field("Prime Cost Price"; "Prime Cost Price")
                {
                    ApplicationArea = All;
                    Caption = 'Mat. Prima Coste';
                }
                field("Value Added Price"; "Value Added Price")
                {
                    ApplicationArea = All;
                    Caption = 'Val Añadi. Coste';
                }
                field(TasaHorariaPrice; TasaHorariaPrice)
                {
                    ApplicationArea = All;
                    Caption = 'T. H. Acum. Coste';
                }
                field(CostSalesPrice; CostSalesPrice)
                {
                    ApplicationArea = All;
                    Caption = 'Coste Ventas';
                }

            }
            usercontrol(pdf; PDF)
            {
                ApplicationArea = all;

                trigger DownloadPDF(pdfToNav: text)
                var
                    TempBlob: Codeunit "Temp Blob";
                    Convert64: Codeunit "Base64 Convert";
                    Ins: InStream;
                    Outs: OutStream;
                    Filename: Text;
                begin
                    if pdfToNav <> '' then begin
                        Filename := 'PRUEBA.pdf';
                        TempBlob.CreateInStream(Ins);
                        TempBlob.CreateOutStream(Outs);
                        Convert64.FromBase64(pdfToNav, Outs);
                        DownloadFromStream(Ins, 'Download', '', '', Filename);
                    end;
                end;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Calcular")
            {
                ApplicationArea = All;
                Caption = 'Calculate';
                Image = Calculate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    VarTemp: Record "Temp informes OP" temporary;
                    FromDate: date;
                    ToDate: date;
                    ProductionOrderTemp: record "Production Order" temporary;
                    recItem: record Item;
                    recItemDetalle: record Item;
                    MonthFilt: Enum "Recurrence - Month";
                    YearFilt: Integer;
                    ItemLedgEntry: Record "Item Ledger Entry";
                    UOM: record "Item Unit of Measure";
                    Filtros: Page "Fecha Retest";
                    Valoracion: Option "PMIS","PMP","Last purchase price";
                    DepreciationSetup: record "Depreciation setup";
                    DifMeses: integer;
                    DifAno: integer;
                    FromDateIni: date;
                    ProductionOrderl: record "Production Order";
                    MO: record "Maintenance Order";
                    Valueaddedcosts: record "Value added costs";
                    CapacityLedgerEntry: record "Capacity Ledger Entry";
                    ProductionStructure: record "Production Structure Header M";
                    recItemTMP: RECORD ITEM;
                    ProductionBOMLine: record "Production BOM Line";
                    decTotalValue: Decimal;
                    Period: text;
                    decPrecioMedioActual: decimal;
                    FiltroAlmacen: text;
                    recAlmacenes: record Location;
                    FiltroOM: text;
                    FromDateIniAnt: date;
                    ToDateAnt: date;



                begin

                    g_Usuario := UserId;
                    g_Empresa := CompanyName;
                    g_FechaEjecucion := WorkDate();


                    ResumenProduccionAcumulada.reset;
                    ResumenProduccionAcumulada.deleteall;

                    DetalleProduccionAcumulada.reset;
                    DetalleProduccionAcumulada.deleteall;

                    ProductionOrderTemp.reset;
                    ProductionOrderTemp.deleteall;

                    commit;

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
                    filtros.SetVisibilityValoracion();
                    if Filtros.RunModal() = Action::OK then begin
                        MonthFilt := Filtros.GetMonth();
                        YearFilt := Filtros.GetYear();
                        Valoracion := Filtros.GetValoracion();
                        g_MesFilt := MonthFilt;
                        g_AnoFilt := YearFilt;


                        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
                        FromDateIni := DMY2Date(1, 1, YearFilt);
                        ToDate := CalcDate('<CM>', FromDate);
                        if MonthFilt.AsInteger() = 0 then
                            Error('Hay que seleccionar el mes');

                        Period := FORMAT(FromDateIni, 0, '<month,2>/<year,2>') + '-' + FORMAT(ToDate, 0, '<month,2>/<year,2>');

                        FromDateIniAnt := DMY2Date(1, 1, YearFilt - 1);
                        ToDateAnt := DMY2Date(31, 12, YearFilt - 1);


                        //resumen producción acumulada
                        ItemLedgEntry.reset;
                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                        ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                        ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                ProductionOrderl.reset;
                                ProductionOrderl.SetRange("No.", ItemLedgEntry."Document No.");
                                if ProductionOrderl.FindLast() then begin
                                    IF NOT ResumenProduccionAcumulada.GET(ItemLedgEntry."Item No.") THEN BEGIN
                                        recItem.get(ItemLedgEntry."Item No.");
                                        ResumenProduccionAcumulada.Init();
                                        ResumenProduccionAcumulada.Item := ItemLedgEntry."Item No.";
                                        ResumenProduccionAcumulada.Description := recItem.Description;
                                        ResumenProduccionAcumulada.Valoracion := Filtros.GetValoracion();
                                        If recitem."Base Unit of Measure" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                        end else
                                            ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                        ResumenProduccionAcumulada.Insert();
                                    END ELSE BEGIN
                                        If recitem."Base Unit of Measure" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                        end else
                                            ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                        ResumenProduccionAcumulada.Modify();
                                    END;


                                    //RELLENAR ORDENES DE PRODUCCION DENTRO DEL INTERVALO                                
                                    if not ProductionOrderTemp.get(ProductionOrderl.Status, ProductionOrderl."No.") then begin
                                        ProductionOrderTemp.Init();
                                        ProductionOrderTemp.Status := ProductionOrderl.Status;
                                        ProductionOrderTemp."No." := ProductionOrderl."No.";
                                        ProductionOrderTemp."Source No." := ProductionOrderl."Source No.";
                                        ProductionOrderTemp."Lot No." := ProductionOrderl."Lot No.";
                                        ProductionOrderTemp."Due Date" := ProductionOrderl."Due Date";
                                        ProductionOrderTemp.Insert();
                                    end;

                                end;
                            until ItemLedgEntry.Next() = 0;

                            // //salidas año
                            // ItemLedgEntry.Reset();
                            // ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                            // ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                            // ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                            // if ItemLedgEntry.FindSet() then begin
                            //     repeat
                            //         IF NOT ResumenProduccionAcumulada.GET(ItemLedgEntry."Item No.") THEN BEGIN
                            //             recItem.get(ItemLedgEntry."Item No.");
                            //             IF recItem."Clasificación" <> recIteM."Clasificación"::MP THEN BEGIN
                            //                 ResumenProduccionAcumulada.Init();
                            //                 ResumenProduccionAcumulada.Item := ItemLedgEntry."Item No.";
                            //                 ResumenProduccionAcumulada.Description := recItem.Description;
                            //                 ResumenProduccionAcumulada.Valoracion := Filtros.GetValoracion();
                            //                 If recitem."Base Unit of Measure" = 'L' then begin
                            //                     UOM.Reset();
                            //                     UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            //                     UOM.SetRange(Code, 'KG');
                            //                     if UOM.FindFirst() then
                            //                         ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            //                     else
                            //                         ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                            //                 end else
                            //                     ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                            //                 ResumenProduccionAcumulada.Insert();
                            //             END;
                            //         END ELSE BEGIN
                            //             If recitem."Base Unit of Measure" = 'L' then begin
                            //                 UOM.Reset();
                            //                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            //                 UOM.SetRange(Code, 'KG');
                            //                 if UOM.FindFirst() then
                            //                     ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            //                 else
                            //                     ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                            //             end else
                            //                 ResumenProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                            //             ResumenProduccionAcumulada.Modify();
                            //         END;

                            //     until ItemLedgEntry.Next() = 0;
                            // end;


                        end;

                        // detalle produccion acumulada
                        ResumenProduccionAcumulada.reset;
                        if ResumenProduccionAcumulada.findset then begin
                            repeat
                                decTotalValue := 0;
                                ProductionOrderTemp.Reset();
                                ProductionOrderTemp.SetRange("Source No.", ResumenProduccionAcumulada.Item);
                                if ProductionOrderTemp.findset then begin
                                    repeat
                                        ItemLedgEntry.Reset;
                                        ItemLedgEntry.SetRange("Document No.", ProductionOrderTemp."No.");
                                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                        ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                        if ItemLedgEntry.FindSet() then begin
                                            repeat
                                                //Rellenamos el temporal con los consumos                                       
                                                if not DetalleProduccionAcumulada.get(ResumenProduccionAcumulada.Item, ItemLedgEntry."Item No.") then begin
                                                    DetalleProduccionAcumulada.init;
                                                    DetalleProduccionAcumulada.Item := ResumenProduccionAcumulada.Item;
                                                    DetalleProduccionAcumulada.OP := ItemLedgEntry."Item No.";
                                                    recItem.get(ItemLedgEntry."Item No.");
                                                    DetalleProduccionAcumulada.Description := recItem.Description;
                                                    DetalleProduccionAcumulada.INSERT;
                                                end;
                                                //comprobamos si es del producto de fabricación y del lote
                                                IF (ItemLedgEntry."Item No." = ProductionOrderTemp."Source No.") AND (ItemLedgEntry."Lot No." = ProductionOrderTemp."Lot No.") then
                                                    DetalleProduccionAcumulada.Dec1 += 0
                                                ELSE BEGIN
                                                    if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                        UOM.Reset();
                                                        UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                        UOM.SetRange(Code, 'KG');
                                                        if UOM.FindFirst() then
                                                            DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                        else
                                                            DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                                    end
                                                    else
                                                        DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;

                                                END;

                                                DetalleProduccionAcumulada.Modify();

                                            until ItemLedgEntry.Next() = 0;
                                        end;

                                        // ProdOrdComp.Reset();
                                        // ProdOrdComp.SetRange("Prod. Order No.", ProductionOrderTemp."No.");
                                        // ProdOrdComp.SetRange(Status, ProductionOrderTemp.Status);
                                        // if ProdOrdComp.FindSet() then begin
                                        //     repeat
                                        //         //Añadimos los componentes que no se han consumido
                                        //         TMPconsumos.Reset();
                                        //         TMPConsumos.SetRange("Item No.", ProdOrdComp."Item No.");
                                        //         if not TMPConsumos.FindFirst() then begin
                                        //             Cont += 1;
                                        //             TMPConsumos.Init();
                                        //             TMPConsumos."Item No." := ProdOrdComp."Item No.";
                                        //             TMPConsumos."Entry No." := Cont;
                                        //             TMPConsumos."Manufacturer Code" := ProductionOrderTemp."Source No.";
                                        //             TMPConsumos.Insert();
                                        //         end;

                                        //     until ProdOrdComp.Next() = 0;
                                        // end;

                                        //órdenes de mantenimiento asociadas
                                        MO.RESET;
                                        MO.SetRange("Document Type", MO."Document Type"::"Maint. Order Archive");
                                        MO.SETRANGE("Prod. Order No.", ProductionOrderTemp."No.");
                                        IF MO.FindSet() THEN begin
                                            REPEAT
                                                ItemLedgEntry.Reset();
                                                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                                ItemLedgEntry.SetRange("Document No.", MO."Document No.");
                                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                                if ItemLedgEntry.FindSet() then begin
                                                    repeat
                                                        if not DetalleProduccionAcumulada.get(ResumenProduccionAcumulada.Item, ItemLedgEntry."Item No.") then begin
                                                            DetalleProduccionAcumulada.init;
                                                            DetalleProduccionAcumulada.Item := ResumenProduccionAcumulada.Item;
                                                            DetalleProduccionAcumulada.OP := ItemLedgEntry."Item No.";
                                                            recItem.get(ItemLedgEntry."Item No.");
                                                            DetalleProduccionAcumulada.Description := recItem.Description;
                                                            DetalleProduccionAcumulada.INSERT;
                                                        end;
                                                        IF (ItemLedgEntry."Item No." = ProductionOrderTemp."Source No.") AND (ItemLedgEntry."Lot No." = ProductionOrderTemp."Lot No.") then
                                                            DetalleProduccionAcumulada.Dec1 += 0
                                                        ELSE BEGIN
                                                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                                UOM.Reset();
                                                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                                UOM.SetRange(Code, 'KG');
                                                                if UOM.FindFirst() then
                                                                    DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                                else
                                                                    DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                                            end
                                                            else
                                                                DetalleProduccionAcumulada.Dec1 += ItemLedgEntry.Quantity;
                                                        END;
                                                        DetalleProduccionAcumulada.Modify();
                                                    until ItemLedgEntry.Next = 0;
                                                end;
                                            UNTIL MO.NEXT = 0;
                                        end;


                                    //ProdQuantity += ProductionOrder.Quantity;

                                    until ProductionOrderTemp.Next() = 0;
                                end;

                                recItem.get(ResumenProduccionAcumulada.Item);


                                // Residuos
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.SetRange("Item No.", recItem."Associated product");
                                ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Invoice");
                                ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                ItemLedgEntry.SetAutoCalcFields("Purchase Amount (Actual)");
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        ResumenProduccionAcumulada.WasteQty += ABS(ItemLedgEntry.Quantity);
                                        ResumenProduccionAcumulada.WastePrice += ABS(ItemLedgEntry."Purchase Amount (Actual)")
                                    until ItemLedgEntry.Next = 0;
                                end;

                                ResumenProduccionAcumulada.WasteTotal := ResumenProduccionAcumulada.WasteQty * ResumenProduccionAcumulada.WastePrice;

                                //Valor añadido
                                Valueaddedcosts.Reset();
                                Valueaddedcosts.SetRange(Period, 0);
                                Valueaddedcosts.SetRange(Year, Date2DMY(FromDateIni, 3) - 1);
                                if Valueaddedcosts.FindFirst() then
                                    ResumenProduccionAcumulada.AddedValuePriceLY := Valueaddedcosts."Hour Price";
                                Valueaddedcosts.SetRange(Year, Date2DMY(FromDate, 3));
                                if Valueaddedcosts.FindFirst() then
                                    ResumenProduccionAcumulada.AddedValuePrice := Valueaddedcosts."Hour Price";

                                ProductionOrderTemp.Reset();
                                ProductionOrderTemp.SetRange("Source No.", ResumenProduccionAcumulada.Item);
                                if ProductionOrderTemp.FindSet() then begin
                                    repeat
                                        CapacityLedgerEntry.Reset();
                                        CapacityLedgerEntry.SetRange("Document No.", ProductionOrderTemp."No.");
                                        CapacityLedgerEntry.SetRange("Order Type", CapacityLedgerEntry."Order Type"::Production);
                                        if CapacityLedgerEntry.FindSet() then begin
                                            repeat
                                                ResumenProduccionAcumulada.AddedValueQty += CapacityLedgerEntry.Quantity;
                                            // if Date2DMY(CapacityLedgerEntry."Posting Date", 3) < Date2DMY(FromDate, 3) then
                                            //     ResumenProduccionAcumulada.AddedValueTotalAA += CapacityLedgerEntry.Quantity * ResumenProduccionAcumulada.AddedValuePriceLY
                                            // else
                                            //     ResumenProduccionAcumulada.AddedValueTotal += CapacityLedgerEntry.Quantity * ResumenProduccionAcumulada.AddedValuePrice;
                                            until CapacityLedgerEntry.Next = 0;
                                        end;


                                    until ProductionOrderTemp.Next = 0;
                                end;

                                ResumenProduccionAcumulada.AddedValueTotal := ResumenProduccionAcumulada.AddedValueQty * ResumenProduccionAcumulada.AddedValuePrice;

                                //valor añadido std. (tasa hora std.)
                                ResumenProduccionAcumulada.Dec7 := recItem."Standard Hourly Rate";
                                //valor añadido real (tasa horaria real)
                                if ResumenProduccionAcumulada.dec1 <> 0 then
                                    ResumenProduccionAcumulada.dec6 := ResumenProduccionAcumulada.AddedValueQty / ResumenProduccionAcumulada.dec1;
                                ResumenProduccionAcumulada.TasaHorariaPrice := ResumenProduccionAcumulada.dec6;
                                //desviación T.H.Horas
                                ResumenProduccionAcumulada.dec8 := (ResumenProduccionAcumulada.Dec7 * ResumenProduccionAcumulada.dec1) - (ResumenProduccionAcumulada.Dec6 * ResumenProduccionAcumulada.dec1);

                                //Desv. T.H. Valor
                                ResumenProduccionAcumulada.dec9 := (ResumenProduccionAcumulada.Dec7 - ResumenProduccionAcumulada.Dec6) * ResumenProduccionAcumulada.dec1 * ResumenProduccionAcumulada.AddedValuePrice;

                                //Kilos vendidos                           
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
                                ItemLedgEntry.SetRange("Item No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.Dec2 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.Dec2 += ItemLedgEntry.Quantity;
                                        end
                                        else
                                            ResumenProduccionAcumulada.Dec2 += ItemLedgEntry.Quantity;


                                        //VCC040626
                                        //calcular ya el importe venta real (columna calculda)
                                        ItemLedgEntry.CalcFields("Sales Amount (Actual)");
                                        ResumenProduccionAcumulada.SalesAmount += ItemLedgEntry."Sales Amount (Actual)";

                                    until ItemLedgEntry.Next() = 0;


                                end;

                                //-vcc 10.06.26
                                //HomeConsKilos
                                //ResumenProduccionAcumulada.HomeConsKilos := xxxxxxxxx;
                                //SERÍA EL CONSUMIDO PARA EN OTRAS HOJAS, ES DECIR EL PRODUCTIO PRODUCIDO , CONSUMIDO EN OTRAS
                                //MOV DE CONSUMO DEL PRODUCTO PARA COD. PROCEDENCIA DISTINO DE SI MISMO Y FILTRO FECHA DESDE INICIO AÑO.

                                ItemLedgEntry.Reset();
                                ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Item No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.SetFilter("Source No.", '<>%1', ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.HomeConsKilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.HomeConsKilos += ItemLedgEntry.Quantity;
                                        end
                                        else
                                            ResumenProduccionAcumulada.HomeConsAmount += ItemLedgEntry.Quantity;

                                    until ItemLedgEntry.Next() = 0;


                                end;


                                //ResumenProduccionAcumulada.AuConsAntKilos := XXXX; //consumo del producto para si mismo
                                // FromDateIniAnt:= DMY2Date(1,1,YearFilt-1);
                                // ToDateAnt:= DMY2Date(31,12,YearFilt-1);
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Item No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.Setrange("Source No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.SetRange("Posting Date", FromDateIniAnt, ToDateAnt);
                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.AuConsAntKilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.AuConsAntKilos += ItemLedgEntry.Quantity;
                                        end
                                        else
                                            ResumenProduccionAcumulada.AuConsAntKilos += ItemLedgEntry.Quantity;

                                    until ItemLedgEntry.Next() = 0;


                                end;

                                ResumenProduccionAcumulada.AuConsAntKilos := ABS(ResumenProduccionAcumulada.AuConsAntKilos);



                                //ResumenProduccionAcumulada.AuConsActKilos := XXXX;
                                // FromDateIniAnt:= DMY2Date(1,1,YearFilt-1);
                                // ToDateAnt:= DMY2Date(31,12,YearFilt-1);
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Item No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.Setrange("Source No.", ResumenProduccionAcumulada.Item);
                                ItemLedgEntry.SetRange("Posting Date", FromDateIni, ToDate);
                                ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ResumenProduccionAcumulada.AuConsActKilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ResumenProduccionAcumulada.AuConsActKilos += ItemLedgEntry.Quantity;
                                        end
                                        else
                                            ResumenProduccionAcumulada.AuConsActKilos += ItemLedgEntry.Quantity;

                                    until ItemLedgEntry.Next() = 0;


                                end;

                                ResumenProduccionAcumulada.AuConsActKilos := ABS(ResumenProduccionAcumulada.AuConsActKilos);



                                DetalleProduccionAcumulada.reset;
                                DetalleProduccionAcumulada.SetRange(Item, ResumenProduccionAcumulada.Item);
                                if DetalleProduccionAcumulada.FindSet() then begin
                                    repeat
                                        recItemDetalle.Get(DetalleProduccionAcumulada.OP);
                                        recItemTMP.GET(DetalleProduccionAcumulada.Item);
                                        //valor absoluto

                                        DetalleProduccionAcumulada.Dec1 := ABS(DetalleProduccionAcumulada.Dec1);
                                        //Precio unitario real
                                        DetalleProduccionAcumulada.Dec2 := recItemDetalle.PMIS;
                                        //Valor
                                        DetalleProduccionAcumulada.dec3 := DetalleProduccionAcumulada.Dec1 * DetalleProduccionAcumulada.dec2;
                                        //Precio unidad estandar
                                        DetalleProduccionAcumulada.dec4 := recItemDetalle."Standard cost Moehs";
                                        //Cantidades Estandar promedio x KG

                                        IF ProductionStructure.get(recItemTMP."Production Structure No.") THEN BEGIN

                                            ProductionBOMLine.Reset();
                                            // ProductionBOMLine.SetRange("Production BOM No.", ItemTMP."Production BOM No.");
                                            // ProductionBOMLine.SetRange("No.", TMPConsumos."Item No.");
                                            ProductionBOMLine.setrange("Production BOM No.", ProductionStructure."Production BOM No.");
                                            ProductionBOMLine.setrange("Version Code", ProductionStructure."Production BOM Version Code");
                                            ProductionBOMLine.SetRange("No.", recItemDetalle."No.");
                                            if ProductionBOMLine.FindFirst() then begin
                                                DetalleProduccionAcumulada.dec5 := ProductionBOMLine."Quantity per";
                                                if ProductionBOMLine."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ProductionBOMLine."No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        DetalleProduccionAcumulada.dec5 := ProductionBOMLine."Quantity per" / UOM."Qty. per Unit of Measure";


                                                end
                                                else
                                                    DetalleProduccionAcumulada.dec5 := ProductionBOMLine."Quantity per";

                                            end;
                                        END;
                                        //Cantidad real promedio x KG                                
                                        if ResumenProduccionAcumulada.Dec1 <> 0 then
                                            DetalleProduccionAcumulada.Dec6 := DetalleProduccionAcumulada.Dec1 / ResumenProduccionAcumulada.Dec1;

                                        //Valor estandar promedio x KG
                                        DetalleProduccionAcumulada.Dec7 := DetalleProduccionAcumulada.dec5 * DetalleProduccionAcumulada.dec4;
                                        //acumulado
                                        ResumenProduccionAcumulada.dec4 += DetalleProduccionAcumulada.dec7;

                                        //Valor real promedio x KG
                                        DetalleProduccionAcumulada.Dec8 := DetalleProduccionAcumulada.Dec6 * DetalleProduccionAcumulada.dec4;

                                        DetalleProduccionAcumulada.Modify();

                                        decTotalValue += DetalleProduccionAcumulada.Dec3;


                                    until DetalleProduccionAcumulada.next = 0;
                                end;

                                //DQO
                                ResumenProduccionAcumulada.TotalDQOQty := ResumenProduccionAcumulada.Dec1 * recItem."DQO Coefficient";
                                Valueaddedcosts.Reset();
                                //Valueaddedcosts.SetRange(Period, MonthFilt.AsInteger());
                                Valueaddedcosts.SetRange(Period, 0);  //valor acumulado
                                Valueaddedcosts.SetRange(Year, YearFilt);
                                if Valueaddedcosts.FindFirst() then
                                    ResumenProduccionAcumulada.TotalDQOPrice := Valueaddedcosts."DQO Price";

                                ResumenProduccionAcumulada.TotalDQOValue := ResumenProduccionAcumulada.TotalDQOQty * ResumenProduccionAcumulada.TotalDQOPrice;


                                ResumenProduccionAcumulada.Hoja_Cantidad := ResumenProduccionAcumulada.Dec1;
                                ResumenProduccionAcumulada.Hoja_Periodo := Period;
                                ResumenProduccionAcumulada."Prime Cost Amount" := decTotalValue;
                                ResumenProduccionAcumulada."Value AddedAmount" := ResumenProduccionAcumulada.AddedValueTotal;
                                ResumenProduccionAcumulada.DQO_ResAmount := ResumenProduccionAcumulada.TotalDQOValue;
                                if ResumenProduccionAcumulada.Hoja_Cantidad <> 0 then begin
                                    //vcc 10.06.26
                                    //ResumenProduccionAcumulada.Hoja_Precio := (decTotalValue + ResumenProduccionAcumulada.WasteTotal) / ResumenProduccionAcumulada.Hoja_Cantidad;
                                    ResumenProduccionAcumulada.Hoja_Precio := (ResumenProduccionAcumulada."Prime Cost Amount" + ResumenProduccionAcumulada."Value AddedAmount") / ResumenProduccionAcumulada.Hoja_Cantidad;
                                    ResumenProduccionAcumulada.dec3 := ResumenProduccionAcumulada.Hoja_Precio;
                                    ResumenProduccionAcumulada."Prime Cost Price" := ResumenProduccionAcumulada."Prime Cost Amount" / ResumenProduccionAcumulada.Dec1;
                                    ResumenProduccionAcumulada."Value Added Price" := ResumenProduccionAcumulada."Value AddedAmount" / ResumenProduccionAcumulada.Dec1;
                                    ResumenProduccionAcumulada.DQO_ResPrice := ResumenProduccionAcumulada.TotalDQOValue / ResumenProduccionAcumulada.Dec1;
                                end;
                                ResumenProduccionAcumulada.TasaHorariaPrice := ResumenProduccionAcumulada.Dec6;

                                //kilos vendidos en valor absoluto
                                ResumenProduccionAcumulada.Dec2 := ABS(ResumenProduccionAcumulada.Dec2);


                                //valor total desviacion
                                ResumenProduccionAcumulada.dec5 := (ResumenProduccionAcumulada.Dec1 * ResumenProduccionAcumulada.dec4) - (ResumenProduccionAcumulada.Dec1 * ResumenProduccionAcumulada.dec3);


                                //ANALISIS COSTE VENTAS
                                ResumenProduccionAcumulada.SalesKilos := ResumenProduccionAcumulada.Dec2;
                                //ResumenProduccionAcumulada.SalesAmount := xxxxxx;                                
                                //-vcc 10.06.26
                                //Importe vendido valor absoluto
                                ResumenProduccionAcumulada.SalesAmount := Abs(ResumenProduccionAcumulada.SalesAmount);
                                if ResumenProduccionAcumulada.SalesKilos <> 0 then
                                    ResumenProduccionAcumulada.SalesPrice := ResumenProduccionAcumulada.SalesAmount / ResumenProduccionAcumulada.SalesKilos;




                                ResumenProduccionAcumulada.ProductionKilos := ResumenProduccionAcumulada.Hoja_Cantidad;
                                ResumenProduccionAcumulada.ProductionPrice := ResumenProduccionAcumulada.Hoja_Precio;
                                ResumenProduccionAcumulada.ProductionAmount := ResumenProduccionAcumulada.ProductionKilos * ResumenProduccionAcumulada.ProductionAmount;
                                //OJOOOOOOOO RECITEMNO ESTÁ BIEN POSICIONADO 
                                //-vcc 10.06.26 corregido, recItem ya es el producto principal producido
                                ResumenProduccionAcumulada.StockIniKilos := recItem."Stock at January 1";
                                ResumenProduccionAcumulada.StockIniPrice := recitem."PMIS last year";
                                ResumenProduccionAcumulada.StockIniAmount := ResumenProduccionAcumulada.StockIniKilos * ResumenProduccionAcumulada.StockIniPrice;

                                //DECpRECIOMaedioActual sería el PMIS DE LA FICHA DEL PRODUCTO
                                // if (ResumenProduccionAcumulada.StockIniKilos + ResumenProduccionAcumulada.ProductionKilos) <> 0 then
                                //     decPrecioMedioActual := (ResumenProduccionAcumulada.StockIniAmount + ResumenProduccionAcumulada.ProductionAmount) / (ResumenProduccionAcumulada.StockIniKilos + ResumenProduccionAcumulada.ProductionKilos)
                                // else
                                //     decPrecioMedioActual := 0;
                                decPrecioMedioActual := 0;
                                if (ResumenProduccionAcumulada.Hoja_Cantidad + ResumenProduccionAcumulada.StockIniKilos) <> 0 then
                                    decPrecioMedioActual := ((ResumenProduccionAcumulada.Hoja_Cantidad * ResumenProduccionAcumulada.Hoja_Precio) + ResumenProduccionAcumulada.StockIniAmount) / (ResumenProduccionAcumulada.Hoja_Cantidad + ResumenProduccionAcumulada.StockIniKilos);


                                //ResumenProduccionAcumulada.HomeConsKilos := xxxxxxxxx;
                                //SERÍA EL CONSUMIDO PARA EN OTRAS HOJAS, ES DECIR EL PRODUCTIO PRODUCIDO , CONSUMIDO EN OTRAS
                                //MOV DE CONSUMO DEL PRODUCTO PARA COD. PROCEDENCIA DISTINO DE SI MISMO Y FILTRO FECHA DESDE INICIO AÑO.
                                ResumenProduccionAcumulada.HomeConsKilos := ABS(ResumenProduccionAcumulada.HomeConsKilos);

                                ResumenProduccionAcumulada.HomeConsPrice := decPrecioMedioActual;
                                ResumenProduccionAcumulada.HomeConsAmount := ResumenProduccionAcumulada.HomeConsKilos * ResumenProduccionAcumulada.HomeConsPrice;

                                recItem.setrange("Date Filter", 0D, ToDate);
                                RECITEM.SetFilter("Location Filter", FiltroAlmacen);
                                recItem.CalcFields(Inventory);
                                ResumenProduccionAcumulada.StockFinKilos := recItem.Inventory;
                                ResumenProduccionAcumulada.StockFinPrice := decPrecioMedioActual; //pmis ficha
                                ResumenProduccionAcumulada.StockFinAmount := ResumenProduccionAcumulada.StockFinKilos * ResumenProduccionAcumulada.StockFinPrice;


                                ResumenProduccionAcumulada.CostKilos := ResumenProduccionAcumulada.SalesKilos + ResumenProduccionAcumulada.HomeConsKilos;
                                ResumenProduccionAcumulada.CostPrice := decPrecioMedioActual;
                                ResumenProduccionAcumulada.CostAmount := ResumenProduccionAcumulada.CostKilos * ResumenProduccionAcumulada.CostPrice;

                                //ResumenProduccionAcumulada.CostSalesKilos .= xxxx;
                                ResumenProduccionAcumulada.CostSalesPrice := decPrecioMedioActual;
                                ResumenProduccionAcumulada.CostSalesAmount := ResumenProduccionAcumulada.CostSalesKilos * ResumenProduccionAcumulada.CostSalesPrice;

                                //ResumenProduccionAcumulada.AuConsAntKilos := XXXX; //consumo del producto para si mismo
                                ResumenProduccionAcumulada.AuConsAntPrice := recitem."PMIS last year";
                                ResumenProduccionAcumulada.AuConsAntAmount := ResumenProduccionAcumulada.AuConsAntKilos * ResumenProduccionAcumulada.AuConsAntPrice;

                                //ResumenProduccionAcumulada.AuConsActKilos := XXXX;
                                //ResumenProduccionAcumulada.AuConsActPrice := recitem."PMIS last year"; // cambiar a pmis actual
                                ResumenProduccionAcumulada.AuConsActPrice := decPrecioMedioActual;
                                ResumenProduccionAcumulada.AuConsActAmount := ResumenProduccionAcumulada.AuConsActKilos * ResumenProduccionAcumulada.AuConsActPrice;

                                ResumenProduccionAcumulada.HorasStockIni := ResumenProduccionAcumulada.StockIniKilos * ResumenProduccionAcumulada.TasaHorariaPrice;
                                ResumenProduccionAcumulada.HorasStockFin := ResumenProduccionAcumulada.StockFinKilos * ResumenProduccionAcumulada.TasaHorariaPrice;

                                //Incremento Hora/Std.
                                ResumenProduccionAcumulada.IncrementoHoraStd := ResumenProduccionAcumulada.AddedValueQty - (ResumenProduccionAcumulada.Dec7 * ResumenProduccionAcumulada.dec1);
                                //Tasa Hora N-1
                                ResumenProduccionAcumulada.TasaHoraStdLastYear := recItem."Std. Hourly Rate Last Year";
                                //Incremento Hora/N-1
                                ResumenProduccionAcumulada.IncrementoHoraStdLastYear := ResumenProduccionAcumulada.AddedValueQty - (ResumenProduccionAcumulada.TasaHoraStdLastYear * ResumenProduccionAcumulada.dec1);


                                ResumenProduccionAcumulada.Modify();


                            until ResumenProduccionAcumulada.next = 0;
                        end;



                    end;
                    CurrPage.update;

                end;
            }
            action("Print 1º Resumen")
            {
                ApplicationArea = All;
                Caption = 'Print 1º Resumen Producción Acumulada';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ResumenProduccionAcumuladaReport: Report "Resumen Produccion Acumulada 1";
                begin
                    ResumenProduccionAcumuladaReport.SetYearMonth(g_AnoFilt, g_MesFilt.AsInteger());
                    ResumenProduccionAcumuladaReport.Run();
                end;
            }
            action("Print 2º Resumen")
            {
                ApplicationArea = All;
                Caption = 'Print 2º Resumen Producción Acumulada';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ResumenProduccionAcumuladaReport: Report "Resumen Produccion Acumulada";
                begin
                    ResumenProduccionAcumuladaReport.SetYearMonth(g_AnoFilt, g_MesFilt.AsInteger());
                    ResumenProduccionAcumuladaReport.Run();
                end;
            }
            action("Print Stock Produccion")
            {
                ApplicationArea = All;
                Caption = 'Print Stock Produccion';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ResumenProduccionAcumuladaReport: Report StockProduccion;
                begin
                    ResumenProduccionAcumuladaReport.SetYearMonth(g_AnoFilt, g_MesFilt.AsInteger());
                    ResumenProduccionAcumuladaReport.Run();
                end;
            }

            action("Print Hoja Coste Prod Acum")
            {
                ApplicationArea = All;
                Caption = 'Print ALL';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ResumenProduccionAcumuladaReport: Report StockProduccion;
                    HojaCosteProducAcum: Report HojaCosteProdAcum;

                    PurchaseHeader: Record "Purchase Header";
                    MergePDF: Codeunit MergePDF;
                    Recref1: RecordRef;
                    RecDetalleProdAcum: Record "Detalle producción acumulada";
                    TempFileName: Text;
                    FileList: List of [Text];
                    FileManagement: Codeunit "File Management";
                    MergedFileName: Text;
                    RecHojaCoste: Record "Resumen Producción Acumulada";

                begin
                    //IMPRIME EL REPORT DE HOJA COSTE PRODUCCION ACUMULADA DE TODOS LOS PRODUCTOS - HACE FALTA HACER UN MERGE
                    // if ResumenProduccionAcumulada.FindSet() then begin
                    //     repeat
                    //         DetalleProduccionAcumulada.Reset();
                    //         DetalleProduccionAcumulada.SetRange(Item, ResumenProduccionAcumulada.Item);

                    //         if DetalleProduccionAcumulada.FindSet() then begin
                    //             HojaCosteProducAcum.SetTableView(DetalleProduccionAcumulada);

                    //             // Generamos nombre temporal
                    //             TempFileName := FileManagement.ServerTempFileName('pdf');

                    //             // Guardamos el report como PDF
                    //             REPORT.SAVEASPDF(
                    //                 REPORT::"HojaCosteProdAcum",
                    //                 TempFileName,
                    //                 DetalleProduccionAcumulada);

                    //             // Lo añadimos a la lista de PDFs a fusionar
                    //             FileList.Add(TempFileName);
                    //         end;
                    //     until ResumenProduccionAcumulada.Next() = 0;
                    // end;
                    ResumenProduccionAcumulada.reset;
                    if ResumenProduccionAcumulada.FindSet() then begin
                        repeat
                            clear(Recref1);
                            // DetalleProduccionAcumulada.Reset();
                            // DetalleProduccionAcumulada.SetRange(Item, ResumenProduccionAcumulada.Item);
                            // if DetalleProduccionAcumulada.Findset() then begin
                            //     Recref1.GetTable(DetalleProduccionAcumulada);
                            //     AddReportToMerge(Report::HojaCosteProdAcum, Recref1);
                            // end;
                            RecHojaCoste.Reset();
                            RecHojaCoste.SetRange(Item, ResumenProduccionAcumulada.Item);
                            if RecHojaCoste.Findset() then begin
                                Recref1.GetTable(RecHojaCoste);
                                AddReportToMerge(Report::HojaCosteProdAcum, Recref1);

                            end;
                        until ResumenProduccionAcumulada.Next() = 0;
                    end;
                    CurrPage.pdf.MergePDF(format(GetJArray()));



                end;
            }
        }
    }

    trigger OnOpenPage()


    BEGIN
        ResumenProduccionAcumulada.reset;
        ResumenProduccionAcumulada.deleteall;

        DetalleProduccionAcumulada.reset;
        DetalleProduccionAcumulada.deleteall;
    END;



    var

        g_Empresa: Text[100];
        g_TipoValoracion: Text[100];
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;

        ResumenProduccionAcumulada: record 50122;
        DetalleProduccionAcumulada: record 50123;

        JObjectPDFToMerge: JsonObject;
        JArrayPDFToMerge: JsonArray;


    procedure AddReportToMerge(ReportID: Integer; RecRef: RecordRef)
    var
        Tempblob: Codeunit "Temp Blob";
        Ins: InStream;
        Outs: OutStream;
        Parameters: Text;
        Convert: Codeunit "Base64 Convert";
    begin
        Tempblob.CreateInStream(Ins);
        Tempblob.CreateOutStream(Outs);
        Parameters := '';
        Report.SaveAs(ReportID, Parameters, ReportFormat::Pdf, Outs, RecRef);
        Clear(JObjectPDFToMerge);
        JObjectPDFToMerge.Add('pdf', Convert.ToBase64(Ins));
        JArrayPDFToMerge.Add(JObjectPDFToMerge);
    end;

    procedure GetJArray() JArrayPDF: JsonArray;
    begin
        JArrayPDF := JArrayPDFToMerge;
    end;

    procedure AddBase64pdf(base64pdf: text)
    begin
        Clear(JObjectPDFToMerge);
        JObjectPDFToMerge.Add('pdf', base64pdf);
        JArrayPDFToMerge.Add(JObjectPDFToMerge);
    end;



}
