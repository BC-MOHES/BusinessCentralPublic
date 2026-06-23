report 50007 "Material consumption by Lot"
{
    //Q17729 --> Q15932 FIN006 
    ApplicationArea = All;
    Caption = 'Material consumption by Lot';
    UsageCategory = ReportsAndAnalysis;
    UseRequestPage = true;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/FIN006/Rep50007.MaterialconsumptionbyLot.rdl';
    dataset
    {
        dataitem(ItemTMP; Item)
        {
            DataItemTableView = sorting("No.");
            UseTemporary = true;

            //+Captions

            column(TitleLbl; TitleLbl) { }
            column(StatusLbl; StatusLbl) { }
            column(SheetNoLbl; SheetNoLbl) { }
            column(ItemNoLbl; ItemNoLbl) { }
            column(KilosProducedLbl; KilosProducedLbl) { }
            column(SelfConsumptionCYLbl; SelfConsumptionCYLbl) { }
            column(SelfConsumptionLYLbl; SelfConsumptionLYLbl) { }
            column(SelfConsumptionOPFinishedLbl; SelfConsumptionOPFinishedLbl) { }
            column(NetKilosProducedLbl; NetKilosProducedLbl) { }
            column(HoursCurrentYearLbl; HoursCurrentYearLbl) { }
            column(HoursLastYearLbl; HoursLastYearLbl) { }
            column(TOTALHOURSLbl; TOTALHOURSLbl) { }
            column(WasteLastYear; WasteLastYearLbl) { }


            //-Captions
            column(Salida_ItemNo; "No.") { }
            Column(ItemName; ItemName) { }
            column(CompanyInformation_Name; CompanyInformation.Name) { }

            column(ProdQuantity; ProdQuantity) { }
            column(SheetNo; SheetNo) { }
            column(ValuationFilt; format(ValuationFilt)) { }
            column(Period; Period) { }
            column(STDPerformance; STDPerformance) { }
            column(Factor; "Factor New") { }
            column(ActualPerformance; ActualPerformance) { }

            dataitem(TMPConsumos; "Item Ledger Entry")
            {
                DataItemTableView = sorting("Entry No.");
                UseTemporary = true;
                //+Captions
                column(MaterialsLbl; MaterialsLbl) { }

                //-Captions
                column(Document_No_; "Document No.") { }
                column(Item_No_; "Item No.") { }
                column(Description; Item.Description) { }
                column(Lots; Lots) { }
                //Lineas
                column(Qty; Qty)
                {
                    DecimalPlaces = 2 :;
                }
                column(AutoConsumo; AutoConsumo) { }
                column(AutoconsumoAnterior; AutoconsumoAnterior) { }

                column(Lot_No_; "Lot No.") { }
                //Totales
                column(Hours; Hours)
                {
                    DecimalPlaces = 2 :;
                }
                column(HoursLastYear; HoursLastYear)
                {
                    DecimalPlaces = 2 :;
                }
                column(QtyTotal; QtyTotal)
                {
                    DecimalPlaces = 2 :;
                }
                column(AutoconsumoTotal; AutoconsumoTotal)
                {
                    DecimalPlaces = 2 :;
                }
                column(AutoconsumoAnteriorTotal; AutoconsumoAnteriorTotal)
                {
                    DecimalPlaces = 2 :;
                }
                column(WasteQty; WasteQty) { }
                column(WastePrice; WastePrice)
                {
                    DecimalPlaces = 2 :;
                }


                trigger OnPreDataItem() //TMPConsumos
                begin
                    TMPConsumos.SetCurrentKey("Lot No.", "Item No.");
                end;

                trigger OnAfterGetRecord() //TMPConsumos
                var
                    ProductionBOMLine: Record "Production BOM Line";
                    LocalItemLedgEntry: Record "Item Ledger Entry";
                    UOM: Record "Item Unit of Measure";
                    MO: RECORD "Maintenance Order";
                    ItemLedgEntryMO: Record "Item Ledger Entry";
                    fechaIni: date;
                    fechaFin: date;
                begin

                    fechaIni := DMY2Date(1, 1, Date2DMY(ToDate, 3));

                    item.Reset();
                    if item.Get(TMPConsumos."Item No.") then;
                    TMPConsumos.SetCurrentKey("Lot No.", "Item No.");
                    TMPConsumos.Setrange("Manufacturer Code", ItemTMP."No.");

                    //Autoconsumo
                    AutoConsumo := 0;
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                    ItemLedgEntry.SetRange("Entry Type", "Entry Type"::Consumption);
                    ItemLedgEntry.SetRange("Item No.", ItemTMP."No.");
                    ItemLedgEntry.SetRange("Posting Date", fechaIni, ToDate);
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            ProductionOrder.Reset();
                            ProductionOrder.SetRange("No.", ItemLedgEntry."Document No.");
                            ProductionOrder.SetRange("Lot No.", TMPConsumos."Lot No.");

                            if StatusFilt = StatusFilt::Finished then
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                            else
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                            if ProductionOrder.FindFirst() then begin
                                //AutoConsumo += ABS(ItemLedgEntry.Quantity);
                                if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        AutoConsumo += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        AutoConsumo += ItemLedgEntry.Quantity;
                                end
                                else
                                    AutoConsumo += ItemLedgEntry.Quantity;

                                // //órdenes de mantenimiento
                                // MO.RESET;
                                // MO.SETRANGE("Document Type", MO."Document Type"::"Maint. Order Archive");
                                // MO.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                                // IF MO.FindSet() THEN begin
                                //     REPEAT
                                //         ItemLedgEntryMO.Reset();
                                //         ItemLedgEntryMO.SetRange("Item No.", ItemTMP."No.");
                                //         ItemLedgEntryMO.SetRange("Document No.", MO."Document No.");
                                //         ItemLedgEntryMO.SetRange("Posting Date", FromDate, ToDate);
                                //         if ItemLedgEntryMO.FindSet() then begin
                                //             repeat

                                //                 If ItemLedgEntryMO."Unit of Measure Code" = 'L' then begin
                                //                     UOM.Reset();
                                //                     UOM.SetRange("Item No.", ItemLedgEntryMO."Item No.");
                                //                     UOM.SetRange(Code, 'KG');
                                //                     if UOM.FindFirst() then
                                //                         AutoConsumo += ItemLedgEntryMO.Quantity / UOM."Qty. per Unit of Measure";
                                //                 end
                                //                 else
                                //                     AutoConsumo += ItemLedgEntryMO.Quantity;

                                //             until ItemLedgEntryMO.Next = 0;
                                //         end;
                                //     UNTIL MO.NEXT = 0;
                                // end;

                            end;
                        until ItemLedgEntry.Next = 0;
                    end;

                    AutoConsumo := ABS(AutoConsumo);


                    //Autoconsumo anterior
                    AutoconsumoAnterior := 0;
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                    ItemLedgEntry.SetRange("Entry Type", "Entry Type"::Consumption);
                    ItemLedgEntry.SetRange("Item No.", ItemTMP."No.");
                    ItemLedgEntry.SetRange("Posting Date", calcdate('<-1Y>', fechaIni), DMY2Date(31, 12, Date2DMY(fechaIni, 3)));
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            ProductionOrder.Reset();
                            ProductionOrder.SetRange("No.", ItemLedgEntry."Document No.");
                            ProductionOrder.SetRange("Lot No.", TMPConsumos."Lot No.");

                            if StatusFilt = StatusFilt::Finished then
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                            else
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                            if ProductionOrder.FindFirst() then begin
                                //AutoconsumoAnterior += ABS(ItemLedgEntry.Quantity);
                                if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        AutoconsumoAnterior += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        AutoconsumoAnterior += ItemLedgEntry.Quantity;
                                end
                                else
                                    AutoconsumoAnterior += ItemLedgEntry.Quantity;

                                //órdenes de mantenimiento
                                // MO.RESET;
                                // MO.SETRANGE("Document Type", MO."Document Type"::"Maint. Order Archive");
                                // MO.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                                // IF MO.FindSet() THEN begin
                                //     REPEAT
                                //         ItemLedgEntryMO.Reset();
                                //         ItemLedgEntryMO.SetRange("Item No.", ItemTMP."No.");
                                //         ItemLedgEntryMO.SetRange("Document No.", MO."Document No.");
                                //         ItemLedgEntry.SetRange("Posting Date", calcdate('<-1Y>', FromDate), calcdate('<-1Y>', ToDate));
                                //         if ItemLedgEntryMO.FindSet() then begin
                                //             repeat

                                //                 If ItemLedgEntryMO."Unit of Measure Code" = 'L' then begin
                                //                     UOM.Reset();
                                //                     UOM.SetRange("Item No.", ItemLedgEntryMO."Item No.");
                                //                     UOM.SetRange(Code, 'KG');
                                //                     if UOM.FindFirst() then
                                //                         AutoconsumoAnterior += ItemLedgEntryMO.Quantity / UOM."Qty. per Unit of Measure";
                                //                 end
                                //                 else
                                //                     AutoconsumoAnterior += ItemLedgEntryMO.Quantity;

                                //             until ItemLedgEntryMO.Next = 0;
                                //         end;
                                //     UNTIL MO.NEXT = 0;
                                // end;
                            end;
                        until ItemLedgEntry.Next = 0;

                    end;
                    AutoconsumoAnterior := ABS(AutoconsumoAnterior);

                    //Cantidad
                    Qty := 0;
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                    ItemLedgEntry.SetRange("Entry Type", "Entry Type"::Consumption);
                    ItemLedgEntry.SetRange("Item No.", TMPConsumos."Item No.");
                    //ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                    if ItemLedgEntry.FindSet() then
                        repeat
                            ProductionOrder.Reset();
                            ProductionOrder.SetRange("No.", ItemLedgEntry."Document No.");
                            ProductionOrder.SetRange("Lot No.", TMPConsumos."Lot No.");
                            ProductionOrder.SetRange("Source No.", ItemTMP."No.");

                            if StatusFilt = StatusFilt::Finished then
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                            else
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                            if ProductionOrder.FindFirst() then begin
                                //Qty += ABS(ItemLedgEntry.Quantity);
                                if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                    UOM.Reset();
                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                    UOM.SetRange(Code, 'KG');
                                    if UOM.FindFirst() then
                                        Qty += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                    else
                                        Qty += ItemLedgEntry.Quantity;
                                end
                                else
                                    Qty += ItemLedgEntry.Quantity;

                                //órdenes de mantenimiento
                                MO.RESET;
                                MO.SETRANGE("Document Type", MO."Document Type"::"Maint. Order Archive");
                                MO.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                                IF MO.FindSet() THEN begin
                                    REPEAT
                                        ItemLedgEntryMO.Reset();
                                        ItemLedgEntryMO.SetRange("Item No.", TMPConsumos."Item No.");
                                        ItemLedgEntryMO.SetRange("Document No.", MO."Document No.");
                                        if ItemLedgEntryMO.FindSet() then begin
                                            repeat

                                                If ItemLedgEntryMO."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntryMO."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        Qty += ItemLedgEntryMO.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        Qty += ItemLedgEntryMO.Quantity;
                                                end
                                                else
                                                    Qty += ItemLedgEntryMO.Quantity;

                                            until ItemLedgEntryMO.Next = 0;
                                        end;
                                    UNTIL MO.NEXT = 0;
                                end;

                                if LastLot <> TMPConsumos."Lot No." then begin //Cambio de lote
                                    QtyTotal := 0;
                                    LocalItemLedgEntry.Reset();
                                    LocalItemLedgEntry.SetRange("Lot No.", TMPConsumos."Lot No.");
                                    LocalItemLedgEntry.SetRange("Entry Type", "Entry Type"::Output);
                                    LocalItemLedgEntry.SetRange("Document No.", ProductionOrder."No.");
                                    if LocalItemLedgEntry.FindFirst() then BEGIN
                                        repeat
                                            //QtyTotal += LocalItemLedgEntry.Quantity;
                                            if LocalItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", LocalItemLedgEntry."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    QtyTotal += LocalItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                else
                                                    QtyTotal += LocalItemLedgEntry.Quantity;
                                            end
                                            else
                                                QtyTotal += LocalItemLedgEntry.Quantity;
                                        UNTIL LocalItemLedgEntry.Next() = 0;
                                    END;



                                    LastLot := TMPConsumos."Lot No.";
                                    AutoconsumoTotal := 0;
                                    AutoconsumoAnteriorTotal := 0;
                                end;
                            end;
                        until ItemLedgEntry.Next = 0;

                    Qty := ABS(Qty);
                    // if Qty = 0 then begin
                    //     TMPConsumos.DELETE;
                    //     CurrReport.Skip();
                    // end;




                    if "Item No." <> LastItem then begin //Cambio de Materia
                        Lastitem := "Item No.";
                        //QtyTotal += Qty;
                        AutoconsumoTotal += AutoConsumo;
                        AutoconsumoAnteriorTotal += AutoconsumoAnterior;
                    end;


                    //Horas
                    Hours := 0;

                    CapacityLedgerEntry.Reset();
                    CapacityLedgerEntry.SetRange("Posting Date", fechaIni, ToDate);
                    CapacityLedgerEntry.SetRange("Order Type", "Order Type"::Production);
                    if CapacityLedgerEntry.FindSet() then begin

                        repeat
                            ProductionOrder.Reset();
                            ProductionOrder.SetRange("No.", CapacityLedgerEntry."Document No.");
                            ProductionOrder.SetRange("Lot No.", TMPConsumos."Lot No.");
                            if StatusFilt = StatusFilt::Finished then
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                            else
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                            if ProductionOrder.FindFirst() then begin
                                Hours += CapacityLedgerEntry.Quantity;
                            End;
                        until CapacityLedgerEntry.Next = 0;
                    end;

                    //Horas año anterior
                    HoursLastYear := 0;

                    CapacityLedgerEntry.Reset();
                    CapacityLedgerEntry.SetRange("Posting Date", calcdate('<-1Y>', fechaIni), DMY2Date(31, 12, Date2DMY(fechaIni, 3)));
                    CapacityLedgerEntry.SetRange("Order Type", "Order Type"::Production);
                    if CapacityLedgerEntry.FindSet() then begin

                        repeat
                            ProductionOrder.Reset();
                            ProductionOrder.SetRange("No.", CapacityLedgerEntry."Document No.");
                            ProductionOrder.SetRange("Lot No.", TMPConsumos."Lot No.");
                            if StatusFilt = StatusFilt::Finished then
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                            else
                                "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                            if ProductionOrder.FindFirst() then begin
                                HoursLastYear += CapacityLedgerEntry.Quantity;
                            End;
                        until CapacityLedgerEntry.Next = 0;
                    end;

                end;

            }

            trigger OnPreDataItem() //ItemTMP
            var
                ProductionOrderl: Record "Production Order";
                CapacityLEntry: record "Capacity Ledger Entry";
            begin
                WasteQty := 0;
                WastePrice := 0;
                if StatusFilt = StatusFilt::Finished then
                    StatusLbl := FinishedLbl
                else
                    StatusLbl := ReleasedLbl;

                if ItemTMP.IsTemporary then
                    ItemTMP.DeleteAll();

                // ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry2."Entry Type"::Output);
                // ItemLedgEntry2.SetRange("Posting Date", FromDate, ToDate);
                // if ItemFilt <> '' then
                //     ItemLedgEntry2.SetRange("Item No.", Itemfilt);
                // if ItemLedgEntry2.FindSet() then
                //     repeat
                //         ItemTMP.Init();
                //         ItemTMP."No." := ItemLedgEntry2."Item No.";
                //         if Item.Get(ItemLedgEntry2."Item No.") then begin
                //             ItemTMP."Reference material" := item."Reference material";
                //             if Item.Get(Item."Reference material") then begin
                //                 ItemTMP."Factor New" := Item."Factor New";
                //                 ItemTMP."Standard Performance" := Item."Standard Performance";
                //             end;
                //         end;
                //         if ItemTMP.Insert() then;
                //     until ItemLedgEntry2.Next() = 0;





                if (StatusFilt = StatusFilt::Finished) then begin
                    ItemLedgEntry2.reset;
                    ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry2."Entry Type"::Output);
                    ItemLedgEntry2.SetRange("Posting Date", FromDate, ToDate);
                    if ItemFilt <> '' then
                        ItemLedgEntry2.SetRange("Item No.", Itemfilt);
                    if ItemLedgEntry2.FindSet() then begin
                        repeat
                            ProductionOrderl.reset;
                            ProductionOrderl.SetRange("No.", ItemLedgEntry2."Document No.");
                            ProductionOrderl.SetRange(Status, ProductionOrderl.Status::Finished);
                            ProductionOrderl.setrange("Order Structure Type", ProductionOrderl."Order Structure Type"::"Manufacturing Structure");
                            if ProductionOrderl.FindLast() then begin


                                ItemTMP.Init();
                                ItemTMP."No." := ItemLedgEntry2."Item No.";
                                if Item.Get(ItemLedgEntry2."Item No.") then begin
                                    ItemTMP."Reference material" := item."Reference material";
                                    if Item.Get(Item."Reference material") then begin
                                        ItemTMP."Factor New" := Item."Factor New";
                                        ItemTMP."Standard Performance" := Item."Standard Performance";
                                    end;
                                end;
                                if ItemTMP.Insert() then;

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
                        until ItemLedgEntry2.Next() = 0;
                    end;

                end;


                if (StatusFilt = StatusFilt::Released) then begin
                    ProductionOrderl.reset;
                    ProductionOrderl.SetRange(Status, ProductionOrderl.Status::Released);
                    ProductionOrderl.setrange("Order Structure Type", ProductionOrderl."Order Structure Type"::"Manufacturing Structure");
                    if ItemFilt <> '' then
                        ProductionOrderl.SetRange("Source No.", Itemfilt);
                    if ProductionOrderl.Findset() then begin
                        repeat

                            ItemLedgEntry2.reset;
                            ItemLedgEntry2.SetFilter("Entry Type", '%1|%2', ItemLedgEntry2."Entry Type"::Output, ItemLedgEntry2."Entry Type"::Consumption);
                            ItemLedgEntry2.setrange("Document No.", ProductionOrderl."No.");
                            if ItemLedgEntry2.FindFirst() then begin
                                repeat


                                    ItemTMP.Init();
                                    ItemTMP."No." := ItemLedgEntry2."Item No.";
                                    if Item.Get(ItemLedgEntry2."Item No.") then begin
                                        ItemTMP."Reference material" := item."Reference material";
                                        if Item.Get(Item."Reference material") then begin
                                            ItemTMP."Factor New" := Item."Factor New";
                                            ItemTMP."Standard Performance" := Item."Standard Performance";
                                        end;
                                    end;
                                    if ItemTMP.Insert() then;

                                until ItemLedgEntry2.next = 0;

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

                            CapacityLEntry.Reset();
                            CapacityLEntry.SetRange("Document No.", ProductionOrderl."No.");
                            CapacityLEntry.SetRange("Order Type", CapacityLEntry."Order Type"::Production);
                            if CapacityLEntry.Findfirst() then begin


                                ItemTMP.Init();
                                ItemTMP."No." := ProductionOrderl."Source No.";
                                if Item.Get(ProductionOrderl."Source No.") then begin
                                    ItemTMP."Reference material" := item."Reference material";
                                    if Item.Get(Item."Reference material") then begin
                                        ItemTMP."Factor New" := Item."Factor New";
                                        ItemTMP."Standard Performance" := Item."Standard Performance";
                                    end;
                                end;
                                if ItemTMP.Insert() then;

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

                        until ProductionOrderl.Next() = 0;

                    end;
                end;


                ItemTMP.Reset();
            end;

            trigger OnAfterGetRecord() //ItemTMP
            var
                PO: Record "Production Order";
                MO: Record "Maintenance Order";
                varItem: record item;
            begin

                Itemname := '';
                if Item.Get("No.") then
                    ItemName := Item.Description;

                "Factor New" := ItemTMP."Factor New";
                STDPerformance := ItemTMP."Standard Performance";

                Lots := '';
                //ProdQuantity := 0;                //Cantidad cabecera
                SheetNo := ItemTMP."No." + '/' + format(MonthFilt.AsInteger()) + '/' + CopyStr(format(yearfilt), 3, 2);
                Period := FORMAT(FromDate, 0, '<day>/<month,2>/<year>') + '-' + FORMAT(ToDate, 0, '<day>/<month,2>/<year>');

                TMPConsumos.Reset();
                if TMPConsumos.IsTemporary then
                    TMPConsumos.DeleteAll();


                // "ProductionOrder".Reset();
                // "ProductionOrder".SetRange("Source No.", ItemTMP."No.");
                // if StatusFilt = StatusFilt::Finished then
                //     "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Finished)
                // else
                //     "ProductionOrder".SetRange(Status, "ProductionOrder".Status::Released);
                // if "ProductionOrder".findset then
                //     repeat
                //         if TMPConsumos.IsTemporary then begin
                //             ItemLedgEntry2.Reset();
                //             ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry2."Entry Type"::Output);
                //             ItemLedgEntry2.SetRange("Posting Date", FromDate, ToDate);
                //             ItemLedgEntry2.SetRange("Document No.", "ProductionOrder"."No.");
                //             if ItemLedgEntry2.Findfirst() then begin
                //                 ItemLedgEntry.Reset;
                //                 ItemLedgEntry.SetRange("Document No.", "ProductionOrder"."No.");
                //                 ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                //                 if ItemLedgEntry.FindSet() then
                //                     repeat
                //                         //COMPROBAR SI LOTES TIENEN SALIDA EN LA FECHA CORRECTA

                //                         //Rellenamos el temporal con los consumos
                //                         Cont += 1;
                //                         TMPConsumos.Init();
                //                         TMPConsumos := ItemLedgEntry;
                //                         TMPConsumos."Manufacturer Code" := ProductionOrder."Source No.";
                //                         TMPConsumos."Lot No." := ProductionOrder."Lot No.";
                //                         TMPConsumos."Entry No." := Cont;
                //                         TMPConsumos.Insert();



                //                     until ItemLedgEntry.Next() = 0;


                //                 ProdOrdComp.Reset();
                //                 ProdOrdComp.SetRange("Prod. Order No.", "ProductionOrder"."No.");
                //                 ProdOrdComp.SetRange(Status, "ProductionOrder".Status);
                //                 if ProdOrdComp.FindSet() then begin
                //                     repeat
                //                         //Añadimos los componentes que no se han consumido
                //                         TMPconsumos.Reset();
                //                         TMPConsumos.SetRange("Item No.", ProdOrdComp."Item No.");
                //                         if not TMPConsumos.FindFirst() then begin
                //                             Cont += 1;
                //                             TMPConsumos.Init();
                //                             TMPConsumos."Item No." := ProdOrdComp."Item No.";
                //                             TMPConsumos."Entry No." := Cont;
                //                             TMPConsumos."Manufacturer Code" := ProductionOrder."Source No.";
                //                             TMPConsumos."Lot No." := ProductionOrder."Lot No.";
                //                             TMPConsumos.Insert();
                //                         end;

                //                     until ProdOrdComp.Next() = 0;
                //                 end;

                //                 //OF vinculadas a la OP                               
                //                 MO.RESET;
                //                 MO.SetRange("Document Type", MO."Document Type"::"Maint. Order Archive");
                //                 MO.SETRANGE("Prod. Order No.", "ProductionOrder"."No.");
                //                 IF MO.FindSet() THEN begin
                //                     REPEAT
                //                         ItemLedgEntry.Reset();
                //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                //                         ItemLedgEntry.SetRange("Document No.", MO."Document No.");
                //                         if ItemLedgEntry.FindSet() then
                //                             repeat
                //                                 TMPconsumos.Reset();
                //                                 TMPConsumos.SetRange("Item No.", ItemLedgEntry."Item No.");
                //                                 if not TMPConsumos.FindFirst() then begin
                //                                     Cont += 1;
                //                                     TMPConsumos.Init();
                //                                     TMPConsumos := ItemLedgEntry;
                //                                     TMPConsumos."Manufacturer Code" := ProductionOrder."Source No.";
                //                                     TMPConsumos."Lot No." := ProductionOrder."Lot No.";
                //                                     TMPConsumos."Entry No." := Cont;
                //                                     TMPConsumos.Insert();
                //                                 end;
                //                             until ItemLedgEntry.Next = 0;
                //                     UNTIL MO.NEXT = 0;
                //                 end;



                //             end;


                //         end;

                //         ProdQuantity += ProductionOrder.Quantity;

                //         if StrPos(Lots, ProductionOrder."Lot No.") = 0 then
                //             if Lots = '' then //Nº operación
                //                 Lots := ProductionOrder."Lot No."
                //             else
                //                 Lots += ', ' + ProductionOrder."Lot No.";
                //     until "ProductionOrder".Next() = 0;




                ProductionOrderTemp.Reset();
                ProductionOrderTemp.SetRange("Source No.", ItemTMP."No.");
                if StatusFilt = StatusFilt::Finished then
                    ProductionOrderTemp.SetRange(Status, ProductionOrderTemp.Status::Finished)
                else
                    ProductionOrderTemp.SetRange(Status, ProductionOrderTemp.Status::Released);
                if ProductionOrderTemp.findset then
                    repeat
                        if TMPConsumos.IsTemporary then begin

                            ItemLedgEntry.Reset;
                            ItemLedgEntry.SetRange("Document No.", ProductionOrderTemp."No.");
                            ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                            if ItemLedgEntry.FindSet() then
                                repeat

                                    VarItem.Reset();
                                    if VarItem.get(ItemLedgEntry."Item No.") then begin
                                        if ((VarItem."Clasificación" = VarItem."Clasificación"::MP) or (VarItem."Clasificación" = VarItem."Clasificación"::PA) or (VarItem."Clasificación" = VarItem."Clasificación"::PI)) and (not VarItem."No costes") then begin


                                            //Rellenamos el temporal con los consumos
                                            Cont += 1;
                                            TMPConsumos.Init();
                                            TMPConsumos := ItemLedgEntry;
                                            TMPConsumos."Manufacturer Code" := ProductionOrderTemp."Source No.";
                                            TMPConsumos."Lot No." := ProductionOrderTemp."Lot No.";
                                            TMPConsumos."Entry No." := Cont;
                                            TMPConsumos.Insert();
                                        end;
                                    end;



                                until ItemLedgEntry.Next() = 0;


                            ProdOrdComp.Reset();
                            ProdOrdComp.SetRange("Prod. Order No.", ProductionOrderTemp."No.");
                            ProdOrdComp.SetRange(Status, ProductionOrderTemp.Status);
                            if ProdOrdComp.FindSet() then begin
                                repeat
                                    VarItem.Reset();
                                    if VarItem.get(ProdOrdComp."Item No.") then begin
                                        if ((VarItem."Clasificación" = VarItem."Clasificación"::MP) or (VarItem."Clasificación" = VarItem."Clasificación"::PA) or (VarItem."Clasificación" = VarItem."Clasificación"::PI)) and (not VarItem."No costes") then begin
                                            //Añadimos los componentes que no se han consumido
                                            TMPconsumos.Reset();
                                            TMPConsumos.SetRange("Item No.", ProdOrdComp."Item No.");
                                            if not TMPConsumos.FindFirst() then begin
                                                Cont += 1;
                                                TMPConsumos.Init();
                                                TMPConsumos."Item No." := ProdOrdComp."Item No.";
                                                TMPConsumos."Entry No." := Cont;
                                                TMPConsumos."Manufacturer Code" := ProductionOrderTemp."Source No.";
                                                TMPConsumos."Lot No." := ProductionOrderTemp."Lot No.";
                                                TMPConsumos.Insert();
                                            end;
                                        end;
                                    end;

                                until ProdOrdComp.Next() = 0;
                            end;

                            //OF vinculadas a la OP                               
                            MO.RESET;
                            MO.SetRange("Document Type", MO."Document Type"::"Maint. Order Archive");
                            MO.SETRANGE("Prod. Order No.", ProductionOrderTemp."No.");
                            IF MO.FindSet() THEN begin
                                REPEAT
                                    ItemLedgEntry.Reset();
                                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                    ItemLedgEntry.SetRange("Document No.", MO."Document No.");
                                    if ItemLedgEntry.FindSet() then
                                        repeat

                                            VarItem.Reset();
                                            if VarItem.get(ItemLedgEntry."Item No.") then begin
                                                if ((VarItem."Clasificación" = VarItem."Clasificación"::MP) or (VarItem."Clasificación" = VarItem."Clasificación"::PA) or (VarItem."Clasificación" = VarItem."Clasificación"::PI)) and (not VarItem."No costes") then begin
                                                    TMPconsumos.Reset();
                                                    TMPConsumos.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    if not TMPConsumos.FindFirst() then begin
                                                        Cont += 1;
                                                        TMPConsumos.Init();
                                                        TMPConsumos := ItemLedgEntry;
                                                        TMPConsumos."Manufacturer Code" := ProductionOrder."Source No.";
                                                        TMPConsumos."Lot No." := ProductionOrder."Lot No.";
                                                        TMPConsumos."Entry No." := Cont;
                                                        TMPConsumos.Insert();
                                                    end;
                                                end;
                                            end;
                                        until ItemLedgEntry.Next = 0;
                                UNTIL MO.NEXT = 0;
                            end;






                        end;

                        ProdQuantity += ProductionOrderTemp.Quantity;

                        if StrPos(Lots, ProductionOrderTemp."Lot No.") = 0 then
                            if Lots = '' then //Nº operación
                                Lots := ProductionOrderTemp."Lot No."
                            else
                                Lots += ', ' + ProductionOrderTemp."Lot No.";
                    until ProductionOrderTemp.Next() = 0;

                // Residuos
                ItemLedgEntry.Reset();
                ItemLedgEntry.SetRange("Item No.", ItemTMP."Associated product");
                ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Invoice");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                ItemLedgEntry.SetAutoCalcFields("Purchase Amount (Actual)");
                if ItemLedgEntry.FindSet() then
                    repeat
                        WasteQty += ABS(ItemLedgEntry.Quantity);
                        WastePrice += ABS(ItemLedgEntry."Purchase Amount (Actual)")
                    until ItemLedgEntry.Next = 0;


            end;
        }








    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Opciones)
                {
                    field(ItemFilt; ItemFilt)
                    {
                        Caption = 'Item', Comment = 'Producto';
                        ApplicationArea = All;
                        TableRelation = Item;
                    }
                    field(YearFilt; YearFilt)
                    {
                        Caption = 'Year', Comment = 'Año';
                        ApplicationArea = All;
                    }
                    field(MonthFilt; MonthFilt)
                    {
                        Caption = 'Month', Comment = 'Mes';
                        ApplicationArea = All;
                    }
                    field(StatusFilt; StatusFilt)
                    {
                        Caption = 'Status', Comment = 'Estado';
                        OptionCaption = 'Released,Finished', Comment = 'Lanzada,Terminada';
                        ApplicationArea = All;
                    }
                    field(ValuationFilt; ValuationFilt)
                    {
                        Caption = 'Valuation', Comment = 'Valoración';
                        OptionCaption = 'PMIS,PMP,Last purchase price', Comment = 'PMIS,PMP,Precio última compra';
                        ApplicationArea = All;
                    }
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
        trigger OnOpenPage()
        begin
            YearFilt := Date2DMY(WorkDate(), 3);
            MonthFilt := 1;
        end;
    }

    trigger OnPreReport()
    begin
        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
        //ToDate := CalcDate('PM', FromDate);
        ToDate := CalcDate('<CM>', FromDate);
        if MonthFilt.AsInteger() = 0 then
            Error('Hay que seleccionar el mes');
        CompanyInformation.Get();
    end;

    var
        //Filtros request
        FromDate: Date;
        ToDate: Date;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        StatusFilt: Option "Released","Finished";
        ValuationFilt: Option "PMIS","PMP","Last purchase price";
        ItemFilt: Code[20];


    var
        Item: Record Item;
        Item2: Record Item;
        ItemLedgEntry: Record "Item Ledger Entry";
        ProdOrdComp: Record "Prod. Order Component";
        ProductionOrder: Record "Production Order";
        ItemLedgEntry2: Record "Item Ledger Entry";
        ItemLedgEntry3: Record "Item Ledger Entry";
        CompanyInformation: Record "Company Information";
        Cont: Integer;
        CapacityLedgerEntry: Record "Capacity Ledger Entry";
        //Cabecera
        Lots: Text;
        ProdQuantity: Decimal;
        SheetNo: Text;
        Period: Text;
        Factor: Decimal;
        STDPerformance: Decimal;
        ActualPerformance: Decimal;
        StatusLbl: Text;
        ItemName: Text;
        //Lineas
        Qty: Decimal;
        LastLot: Code[20];
        LastItem: Code[20];

        //Total
        Hours: Decimal;
        HoursLastYear: Decimal;
        QtyTotal: Decimal;
        AutoConsumo: Decimal;
        AutoconsumoTotal: Decimal;
        AutoconsumoAnterior: Decimal;
        AutoconsumoAnteriorTotal: Decimal;
        WasteQty: Decimal;
        WastePrice: Decimal;


    var //Captions
        //Cabecera
        TitleLbl: Label 'Material consumption by Lot', Comment = 'Consumos materiales por lotes';
        SheetNoLbl: Label 'Sheet No.:', Comment = 'Nº hoja:';
        ItemNoLbl: Label 'Item No.:', Comment = 'Cód. Prod.:';
        MonthLbl: Label 'MONTH', Comment = 'MES';
        FinishedLbl: Label 'FINISHED', Comment = 'ACABADA';
        ReleasedLbl: Label 'RELEASED', Comment = 'en CURSO';

        //Lineas
        MaterialsLbl: Label 'Materials code', Comment = 'Código Materias';

        //Pie
        KilosProducedLbl: Label 'Kilos Produced', Comment = 'Kilos Producidos';
        SelfConsumptionCYLbl: Label 'Self consumption Current year', Comment = 'Autoconsumo Año Actual';
        SelfConsumptionLYLbl: Label 'Self consumption Last year', Comment = 'Autoconsumo Año Anterior';
        SelfConsumptionOPFinishedLbl: Label 'Self consumption O.P.Finished', Comment = 'Autoconsumo O.P.Acabada';
        NetKilosProducedLbl: Label 'Net Kilos Produced', Comment = 'Kilos Netos Fabricados';
        HoursCurrentYearLbl: Label 'Hours Current Year', Comment = 'Horas Año Actual';
        HoursLastYearLbl: Label 'Hours Last Year', Comment = 'Horas Año Anterior';
        TOTALHOURSLbl: Label 'TOTAL HOURS', Comment = 'TOTAL HORAS';
        WasteLastYearLbl: Label 'Waste Last Year', Comment = 'Residuos Año Anterior';
        ProductionOrderTemp: Record "Production Order" temporary;

    procedure SetValores(VarAno: Integer; VarMes: Enum "Recurrence - Month"; VarStatusFilt: Option "Released","Finished"; VarValuationFilt: Option "PMIS","PMP","Last purchase price")
    begin
        YearFilt := VarAno;
        MonthFilt := VarMes;
        StatusFilt := VarStatusFilt;
        ValuationFilt := VarValuationFilt;
    end;



}