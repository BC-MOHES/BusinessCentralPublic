report 50006 "Production cost per month"
{
    //Q17729 --> Q15932 FIN006 
    ApplicationArea = All;
    Caption = 'Production cost per month Sheet', Comment = 'Hoja coste producción por mes';
    UsageCategory = ReportsAndAnalysis;
    UseRequestPage = true;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/FIN006/Rep50006.Productioncostpermonth.rdl';
    dataset
    {
        dataitem(ItemTMP; Item)
        {
            UseTemporary = true;

            //+Captions

            column(TitleLbl; TitleLbl) { }
            column(StatusLbl; StatusLbl) { }
            column(ActualPerformanceLbl; ActualPerformanceLbl) { }
            column(STDPerformanceLbl; STDPerformanceLbl) { }
            column(FactorLbl; FactorLbl) { }
            column(ValuationTypeLbl; ValuationTypeLbl) { }
            column(OperationNoLbl; OperationNoLbl) { }
            column(SheetNoLbl; SheetNoLbl) { }
            column(ItemNoLbl; ItemNoLbl) { }
            column(QuantityLbl; QuantityLbl) { }
            column(PriceLbl; PriceLbl) { }
            column(PeriodLbl; PeriodLbl) { }
            column(SubTotalLbl; SubTotalLbl) { }
            column(DQOLbl; DQOLbl) { }
            column(WastesLbl; WastesLbl) { }
            column(TotalsLbl; TotalsLbl) { }
            column(AddedValueLbl; AddedValueLbl) { }
            column(Standard_Hourly_Rate; "Standard Hourly Rate") { }

            //-Captions
            column(Salida_ItemNo; "No.") { }
            Column(ItemName; ItemName) { }
            column(CompanyInformation_Name; CompanyInformation.Name) { }
            //column(ProdQuantity; ItemTMP."Reorder Quantity") { }
            column(ProdQuantity; ProdQuantity) { }
            column(SheetNo; SheetNo) { }
            column(ValuationFilt; format(ValuationFilt)) { }
            column(Period; Period) { }
            column(WasteQty; WasteQty) { }
            column(WastePrice; WastePrice) { }
            column(AddedValueQty; AddedValueQty) { }
            column(AddedValuePrice; AddedValuePrice) { }
            column(AddedValueTotal; AddedValueTotal) { }
            column(STDPerformance; STDPerformance) { }
            column(Factor; "Factor New") { }
            column(ActualPerformance; ActualPerformance) { }

            dataitem(TMPConsumos; "Item Ledger Entry")
            {
                UseTemporary = true;
                //+Captions
                column(MaterialsLbl; MaterialsLbl) { }
                //column(QuantityLbl; QuantityLbl) { }
                column(ActualLbl; ActualLbl) { }
                column(UnitPriceLbl; UnitPriceLbl) { }
                column(ValueLbl; ValueLbl) { }
                column(AverageKGLbl; AverageKGLbl) { }
                column(QuantitysLbl; QuantitysLbl) { }
                column(STDLbl; STDLbl) { }

                column(ValuesLbl; ValuesLbl) { }
                //-Captions
                column(Document_No_; "Document No.") { }
                column(Item_No_; "Item No.") { }
                column(Description; Item.Description) { }
                column(Lots; Lots) { }
                //Lineas
                column(ActualQty; ActualQty) { }
                column(ActualUnitPrice; ActualUnitPrice) { }
                column(Value; Value) { }
                column(STDUnitPrice; STDUnitPrice) { }
                column(STDQtyKG; STDQtyKG) { }
                Column(ActualQtyKG; ActualQtyKG) { }
                column(STDValueKG; STDValueKG) { }
                column(ActualValueKG; ActualValueKG) { }
                //Totales
                column(TotalValue; TotalValue) { }
                column(TotalValue2; TotalValue2) { }
                column(TotalValue3; TotalValue3) { }
                column(WasteTotal; WasteTotal) { }
                column(DQOQty; DQOQty) { }
                column(DQOPrice; DQOPrice) { }


                trigger OnPreDataItem() //TMPConsumos
                begin
                    // TMPConsumos.Setrange("Manufacturer Code", ItemTMP."No.");
                    TMPConsumos.SetCurrentKey("Item No.");
                end;

                trigger OnAfterGetRecord() //TMPConsumos
                var
                    ProductionBOMLine: Record "Production BOM Line";
                    Valueaddedcosts: Record "Value added costs";
                    ProductionOrderLocal: Record "Production Order";
                    UOM: Record "Item Unit of Measure";
                    MO: RECORD "Maintenance Order";
                    ProductionStructure: record "Production Structure Header M";
                    decstockinicial: Decimal;
                    decvalorinicial: decimal;
                    decstockactual: decimal;
                    decvaloractual: decimal;
                begin
                    item.Reset();
                    if item.Get(TMPConsumos."Item No.") then;

                    ActualQty := 0;
                    ProductionOrderTemp.Reset();
                    ProductionOrderTemp.SetRange("Source No.", ItemTMP."No.");
                    if ProductionOrderTemp.FindSet() then begin
                        repeat
                            //Cantidad Real
                            //ActualQty := 0;
                            ItemLedgEntry.Reset();
                            ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                            ItemLedgEntry.SetRange("Entry Type", "Entry Type"::Consumption);
                            ItemLedgEntry.SetRange("Item No.", TMPConsumos."Item No.");
                            ItemLedgEntry.SetRange("Document No.", ProductionOrderTemp."No.");
                            if ItemLedgEntry.FindSet() then
                                repeat
                                    //comprobamos si es del producto de fabricación y del lote
                                    IF (ItemLedgEntry."Item No." = ProductionOrderTemp."Source No.") AND (ItemLedgEntry."Lot No." = ProductionOrderTemp."Lot No.") then
                                        ActualQty += 0
                                    ELSE BEGIN
                                        if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                ActualQty += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                            else
                                                ActualQty += ItemLedgEntry.Quantity;
                                        end
                                        else
                                            ActualQty += ItemLedgEntry.Quantity;
                                    END;
                                until ItemLedgEntry.Next = 0;

                            //órdenes de mantenimiento
                            MO.RESET;
                            MO.SETRANGE("Document Type", MO."Document Type"::"Maint. Order Archive");
                            MO.SETRANGE("Prod. Order No.", ProductionOrderTemp."No.");
                            IF MO.FindSet() THEN begin
                                REPEAT
                                    ItemLedgEntry.Reset();
                                    ItemLedgEntry.SetRange("Item No.", TMPConsumos."Item No.");
                                    ItemLedgEntry.SetRange("Document No.", MO."Document No.");
                                    if ItemLedgEntry.FindSet() then
                                        repeat
                                            IF (ItemLedgEntry."Item No." = ProductionOrderTemp."Source No.") AND (ItemLedgEntry."Lot No." = ProductionOrderTemp."Lot No.") then
                                                ActualQty += 0
                                            ELSE BEGIN
                                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        ActualQty += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        ActualQty += ItemLedgEntry.Quantity;
                                                end
                                                else
                                                    ActualQty += ItemLedgEntry.Quantity;
                                            END;
                                        until ItemLedgEntry.Next = 0;
                                UNTIL MO.NEXT = 0;
                            end;

                        until ProductionOrderTemp.Next() = 0;
                    end;

                    //valor absoluto
                    ActualQty := ABS(ActualQty);
                    // if ActualQty = 0 then begin
                    //     TMPConsumos.DELETE;
                    //     CurrReport.Skip();
                    // end;

                    //Precio unitario real
                    ActualUnitPrice := 0;
                    case ValuationFilt of
                        ValuationFilt::PMIS:
                            ActualUnitPrice := Item.PMIS;
                        ValuationFilt::PMP:
                            ActualUnitPrice := Item.PMP;
                        ValuationFilt::"Last purchase price":
                            ActualUnitPrice := Item."Last Direct Cost";
                    end;

                    decstockinicial := ITEM."Stock at January 1";
                    decvalorinicial := item."PMP last year";
                    decstockactual := ActualQty - ITEM."Stock at January 1";


                    //09.04.26 de momento lo dejamos como lo indicaba el analisis inicial, ya que el otro cálculo sale mal.
                    //Valor
                    Value := ActualUnitPrice * ActualQty;
                    // IF decstockinicial <> 0 THEN begin
                    //     Value := (Item."Stock at January 1" * item."PMP last year") + decstockactual * ActualUnitPrice;
                    // end else begin
                    //     Value := ActualUnitPrice * ActualQty;
                    // END;



                    //Precio unidad estandar
                    STDUnitPrice := Item."Standard cost Moehs";

                    //Cantidades Estandar promedio x KG
                    STDQtyKG := 0;
                    if ProductionStructure.get(ItemTMP."Production Structure No.") then begin

                        ProductionBOMLine.Reset();
                        // ProductionBOMLine.SetRange("Production BOM No.", ItemTMP."Production BOM No.");
                        // ProductionBOMLine.SetRange("No.", TMPConsumos."Item No.");
                        ProductionBOMLine.setrange("Production BOM No.", ProductionStructure."Production BOM No.");
                        ProductionBOMLine.setrange("Version Code", ProductionStructure."Production BOM Version Code");
                        ProductionBOMLine.SetRange("No.", TMPConsumos."Item No.");
                        if ProductionBOMLine.FindFirst() then begin
                            STDQtyKG := ProductionBOMLine."Quantity per";
                            if ProductionBOMLine."Unit of Measure Code" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ProductionBOMLine."No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    STDQtyKG := ProductionBOMLine."Quantity per" / UOM."Qty. per Unit of Measure";
                            end
                            else
                                STDQtyKG := ProductionBOMLine."Quantity per";

                        end;
                    end;
                    //Cantidad real promedio x KG
                    //ActualQtyKG := ProdQuantity * ActualQty;
                    if ProdQuantity <> 0 then
                        ActualQtyKG := ActualQty / ProdQuantity;

                    //Valor estandar promedio x KG
                    STDValueKG := STDQtyKG * STDUnitPrice;

                    //Valor real promedio x KG
                    ActualValueKG := ActualQtyKG * ActualUnitPrice;


                    //Rendimiento real
                    if TMPConsumos."Item No." = ItemTMP."Reference material" then begin
                        ActualPerformance := ActualQty * ItemTMP."Factor New";
                        if ProdQuantity <> 0 then
                            ActualPerformance := (ActualPerformance * 100) / ProdQuantity
                        else
                            ActualPerformance := 0;
                    end;

                    //DQO
                    DQOQty := ProdQuantity * Item."DQO Coefficient";
                    Valueaddedcosts.Reset();
                    Valueaddedcosts.SetRange(Period, MonthFilt.AsInteger());
                    Valueaddedcosts.SetRange(Year, YearFilt);
                    if Valueaddedcosts.FindFirst() then
                        DQOPrice := Valueaddedcosts."DQO Price";

                end;

            }

            trigger OnPreDataItem() //ItemTMP
            var
                ProductionOrderl: Record "Production Order";
                CapacityLEntry: record "Capacity Ledger Entry";
            begin
                //DQOQty := 0;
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
                //         ProductionOrderl.reset;
                //         ProductionOrderl.SetRange("No.", ItemLedgEntry2."Document No.");
                //         ProductionOrderl.setrange("Order Structure Type", ProductionOrderl."Order Structure Type"::"Manufacturing Structure");
                //         if ProductionOrderl.FindLast() then begin
                //             if ((StatusFilt = StatusFilt::Finished) and (ProductionOrderl.Status = ProductionOrderl.Status::Finished)) OR
                //                ((StatusFilt = StatusFilt::Released) and (ProductionOrderl.Status = ProductionOrderl.Status::Released))
                //             THEN BEGIN

                //                 IF NOT ItemTMP.GET(ItemLedgEntry2."Item No.") THEN BEGIN
                //                     ItemTMP.Init();
                //                     ItemTMP."No." := ItemLedgEntry2."Item No.";
                //                     ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                //                     if Item.Get(ItemLedgEntry2."Item No.") then begin
                //                         ItemTMP."Standard Hourly Rate" := item."Standard Hourly Rate";
                //                         ItemTMP."Production BOM No." := Item."Production BOM No.";
                //                         ItemTMP."Reference material" := item."Reference material";
                //                         itemtmp."Production Structure No." := item."Production Structure No.";
                //                         if Item.Get(Item."Reference material") then begin
                //                             ItemTMP."Factor New" := Item."Factor New";
                //                             ItemTMP."Standard Performance" := Item."Standard Performance";
                //                             ItemTMP."Associated product" := Item."Associated product";

                //                         end;
                //                     end;

                //                     ItemTMP.Insert();
                //                 END ELSE BEGIN
                //                     ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                //                     ItemTMP.Modify();

                //                 END;


                //                 //RELLENAR ORDENES DE PRODUCCION DENTRO DEL INTERVALO                                
                //                 if not ProductionOrderTemp.get(ProductionOrderl.Status, ProductionOrderl."No.") then begin
                //                     ProductionOrderTemp.Init();
                //                     ProductionOrderTemp.Status := ProductionOrderl.Status;
                //                     ProductionOrderTemp."No." := ProductionOrderl."No.";
                //                     ProductionOrderTemp."Source No." := ProductionOrderl."Source No.";
                //                     ProductionOrderTemp."Lot No." := ProductionOrderl."Lot No.";
                //                     ProductionOrderTemp."Due Date" := ProductionOrderl."Due Date";
                //                     ProductionOrderTemp.Insert();
                //                 end;
                //             END;
                //         end;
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


                                IF NOT ItemTMP.GET(ItemLedgEntry2."Item No.") THEN BEGIN
                                    ItemTMP.Init();
                                    ItemTMP."No." := ItemLedgEntry2."Item No.";
                                    ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                                    if Item.Get(ItemLedgEntry2."Item No.") then begin
                                        ItemTMP."Standard Hourly Rate" := item."Standard Hourly Rate";
                                        ItemTMP."Production BOM No." := Item."Production BOM No.";
                                        ItemTMP."Reference material" := item."Reference material";
                                        itemtmp."Production Structure No." := item."Production Structure No.";
                                        if Item.Get(Item."Reference material") then begin
                                            ItemTMP."Factor New" := Item."Factor New";
                                            ItemTMP."Standard Performance" := Item."Standard Performance";
                                            ItemTMP."Associated product" := Item."Associated product";

                                        end;
                                    end;

                                    ItemTMP.Insert();
                                END ELSE BEGIN
                                    ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                                    ItemTMP.Modify();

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
                            //ItemLedgEntry2.SetRange("Posting Date", FromDate, ToDate);
                            ItemLedgEntry2.setrange("Document No.", ProductionOrderl."No.");
                            if ItemLedgEntry2.FindFirst() then begin
                                repeat


                                    IF NOT ItemTMP.GET(ProductionOrderl."Source No.") THEN BEGIN
                                        ItemTMP.Init();
                                        ItemTMP."No." := ProductionOrderl."Source No.";
                                        if ItemLedgEntry2."Entry Type" = ItemLedgEntry2."Entry Type"::Output then
                                            ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                                        if Item.Get(ItemLedgEntry2."Item No.") then begin
                                            ItemTMP."Standard Hourly Rate" := item."Standard Hourly Rate";
                                            ItemTMP."Production BOM No." := Item."Production BOM No.";
                                            ItemTMP."Reference material" := item."Reference material";
                                            itemtmp."Production Structure No." := item."Production Structure No.";
                                            if Item.Get(Item."Reference material") then begin
                                                ItemTMP."Factor New" := Item."Factor New";
                                                ItemTMP."Standard Performance" := Item."Standard Performance";
                                                ItemTMP."Associated product" := Item."Associated product";
                                            end;
                                        end;
                                        ItemTMP.Insert();
                                    END ELSE BEGIN
                                        if ItemLedgEntry2."Entry Type" = ItemLedgEntry2."Entry Type"::Output then begin
                                            ItemTMP."Reorder Quantity" += ItemLedgEntry2.Quantity;
                                            ItemTMP.Modify();
                                        end;
                                    END;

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
                                IF NOT ItemTMP.GET(ProductionOrderl."Source No.") THEN BEGIN
                                    ItemTMP.Init();
                                    ItemTMP."No." := ProductionOrderl."Source No.";

                                    if Item.Get(ProductionOrderl."Source No.") then begin
                                        ItemTMP."Standard Hourly Rate" := item."Standard Hourly Rate";
                                        ItemTMP."Production BOM No." := Item."Production BOM No.";
                                        ItemTMP."Reference material" := item."Reference material";
                                        itemtmp."Production Structure No." := item."Production Structure No.";
                                        if Item.Get(Item."Reference material") then begin
                                            ItemTMP."Factor New" := Item."Factor New";
                                            ItemTMP."Standard Performance" := Item."Standard Performance";
                                            ItemTMP."Associated product" := Item."Associated product";
                                        end;
                                    end;
                                    ItemTMP.Insert();

                                END;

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






                    ItemTMP.Reset();
                end;
            end;

            trigger OnAfterGetRecord() //ItemTMP
            var
                PO: Record "Production Order";
                Valueaddedcosts: Record "Value added costs";
                CapacityLedgerEntry: Record "Capacity Ledger Entry";
                FechaMinima: Date;
                FechaMaxima: Date;
                MO: Record "Maintenance Order";
                VarItem: Record Item;
            begin
                WasteQty := 0;
                WastePrice := 0;
                WasteTotal := 0;
                AddedValuePrice := 0;
                AddedValueQty := 0;
                AddedValueTotal := 0;

                Itemname := '';
                if Item.Get("No.") then
                    ItemName := Item.Description;

                "Factor New" := ItemTMP."Factor New";
                STDPerformance := ItemTMP."Standard Performance";

                Lots := '';
                FiltroOP := '';

                //ProdQuantity := 0;                //Cantidad cabecera
                SheetNo := ItemTMP."No." + '/' + format(MonthFilt.AsInteger()) + '/' + CopyStr(format(yearfilt), 3, 2);
                //Period := FORMAT(FromDate, 0, '<day>/<month,2>/<year>') + '-' + FORMAT(ToDate, 0, '<day>/<month,2>/<year>');
                // ProductionOrderTemp.Reset();
                // if ProductionOrderTemp.FindSet() then begin
                //     repeat
                //         if FechaMinima = 0D then begin
                //             FechaMinima := DT2DATE(ProductionOrderTemp."Starting Date-Time");
                //             FechaMaxima := DT2DATE(ProductionOrderTemp."Starting Date-Time");
                //         end
                //         else begin
                //             if DT2DATE(ProductionOrderTemp."Starting Date-Time") < FechaMinima then
                //                 FechaMinima := DT2DATE(ProductionOrderTemp."Starting Date-Time");
                //             if DT2DATE(ProductionOrderTemp."Starting Date-Time") > FechaMaxima then
                //                 FechaMaxima := DT2DATE(ProductionOrderTemp."Starting Date-Time");
                //         end;
                //     until ProductionOrderTemp.Next() = 0;
                // end;
                ProductionOrderTemp.Reset();
                ProductionOrderTemp.SetRange("Source No.", ItemTMP."No.");
                if ProductionOrderTemp.FindSet() then begin
                    repeat
                        if FechaMinima = 0D then begin
                            FechaMinima := ProductionOrderTemp."Due Date";
                            FechaMaxima := ProductionOrderTemp."Due Date";
                        end else begin
                            if ProductionOrderTemp."Due Date" < FechaMinima then
                                FechaMinima := ProductionOrderTemp."Due Date";
                            if ProductionOrderTemp."Due Date" > FechaMaxima then
                                FechaMaxima := ProductionOrderTemp."Due Date";
                        end;
                    until ProductionOrderTemp.Next() = 0;
                end;

                Period := FORMAT(FechaMinima, 0, '<month,2>/<year,2>') + '-' + FORMAT(FechaMaxima, 0, '<month,2>/<year,2>');

                TMPConsumos.Reset();
                if TMPConsumos.IsTemporary then
                    TMPConsumos.DeleteAll();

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
                                            TMPconsumos.Reset();
                                            TMPConsumos.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            if not TMPConsumos.FindFirst() then begin
                                                //Cont += 1;
                                                TMPConsumos.Init();
                                                TMPConsumos := ItemLedgEntry;
                                                TMPConsumos."Manufacturer Code" := ProductionOrderTemp."Source No.";
                                                //TMPConsumos."Entry No." := Cont;
                                                TMPConsumos.Insert();
                                            end;
                                        end;
                                    end;

                                until ItemLedgEntry.Next() = 0;

                            ProdOrdComp.Reset();
                            ProdOrdComp.SetRange("Prod. Order No.", ProductionOrderTemp."No.");
                            ProdOrdComp.SetRange(Status, ProductionOrderTemp.Status);
                            if ProdOrdComp.FindSet() then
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
                                                TMPConsumos.Insert();
                                            end;
                                        end;
                                    end;

                                until ProdOrdComp.Next() = 0;

                            //órdenes de mantenimiento asociadas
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
                                                        //Cont += 1;
                                                        TMPConsumos.Init();
                                                        TMPConsumos := ItemLedgEntry;
                                                        TMPConsumos."Manufacturer Code" := ProductionOrderTemp."Source No.";
                                                        //TMPConsumos."Entry No." := Cont;
                                                        TMPConsumos.Insert();
                                                    end;
                                                end;
                                            end;
                                        until ItemLedgEntry.Next = 0;
                                UNTIL MO.NEXT = 0;
                            end;
                        end;

                        //ProdQuantity += ProductionOrder.Quantity;

                        ProdQuantity := ItemTMP."Reorder Quantity";

                        if ProductionOrderTemp."Lot No." <> '' then
                            if StrPos(Lots, ProductionOrderTemp."Lot No.") = 0 then
                                if Lots = '' then begin //Nº operación
                                    Lots := ProductionOrderTemp."Lot No.";
                                    FiltroOP := ProductionOrderTemp."Lot No.";
                                end
                                else begin
                                    Lots += ', ' + ProductionOrderTemp."Lot No.";
                                    FiltroOP += '|' + ProductionOrderTemp."Lot No.";
                                end;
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
                WasteTotal := WasteQty * WastePrice;


                //Valor añadido
                Valueaddedcosts.Reset();
                Valueaddedcosts.SetRange(Period, 0);
                Valueaddedcosts.SetRange(Year, Date2DMY(FromDate, 3) - 1);
                if Valueaddedcosts.FindFirst() then
                    AddedValuePriceLY := Valueaddedcosts."Hour Price";
                Valueaddedcosts.SetRange(Year, Date2DMY(FromDate, 3));
                if Valueaddedcosts.FindFirst() then
                    AddedValuePrice := Valueaddedcosts."Hour Price";

                ProductionOrderTemp.Reset();
                ProductionOrderTemp.SetFilter("Lot No.", FiltroOP);
                if StatusFilt = StatusFilt::Finished then
                    ProductionOrderTemp.SetRange(Status, ProductionOrderTemp.Status::Finished)
                else
                    ProductionOrderTemp.SetRange(Status, ProductionOrderTemp.Status::Released);
                if ProductionOrderTemp.FindSet() then
                    repeat
                        CapacityLedgerEntry.Reset();
                        CapacityLedgerEntry.SetRange("Document No.", ProductionOrderTemp."No.");
                        CapacityLedgerEntry.SetRange("Order Type", CapacityLedgerEntry."Order Type"::Production);
                        if CapacityLedgerEntry.FindSet() then
                            repeat
                                AddedValueQty += CapacityLedgerEntry.Quantity;
                                if Date2DMY(CapacityLedgerEntry."Posting Date", 3) < Date2DMY(FromDate, 3) then
                                    AddedValueTotal += CapacityLedgerEntry.Quantity * AddedValuePriceLY
                                else
                                    AddedValueTotal += CapacityLedgerEntry.Quantity * AddedValuePrice;
                            until CapacityLedgerEntry.Next = 0;
                    until ProductionOrderTemp.Next = 0;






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
            MonthFilt := MonthFilt::January;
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

        FiltroOP: Text;

    var
        Item: Record Item;
        Item2: Record Item;
        CompanyInformation: Record "Company Information";
        ItemLedgEntry: Record "Item Ledger Entry";
        ProdOrdComp: Record "Prod. Order Component";
        //ProductionOrder: Record "Production Order";
        ItemLedgEntry2: Record "Item Ledger Entry";
        Cont: Integer;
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
        ActualQty: decimal;
        ActualUnitPrice: Decimal;
        Value: Decimal;
        STDUnitPrice: Decimal;
        STDQtyKG: Decimal;
        ActualQtyKG: Decimal;
        STDValueKG: Decimal;
        ActualValueKG: Decimal;
        //Totales
        TotalValue: Decimal;
        TotalValue2: Decimal;
        TotalValue3: Decimal;
        WasteQty: Decimal;
        WastePrice: Decimal;
        WasteTotal: Decimal;
        AddedValueQty: Decimal;
        AddedValuePrice: Decimal;
        AddedValuePriceLY: Decimal;
        AddedValueTotal: Decimal;
        DQOPrice: Decimal;
        DQOQty: Decimal;
        DQOTotal: Decimal;
        ProductionOrderTemp: Record "Production Order" temporary;

    var //Captions
        //Cabecera
        TitleLbl: Label 'PRODUCTION COST SHEET', Comment = 'HOJA COSTE PRODUCCIÓN';
        ActualPerformanceLbl: Label 'Actual Perfor.:', Comment = 'Rend. real:';
        STDPerformanceLbl: Label 'STD Perfor.:', Comment = 'Rend. STD:';
        FactorLbl: Label 'Factor:';
        ValuationTypeLbl: Label 'Valuation type:', Comment = 'Tipo valoración:';
        OperationNoLbl: Label 'Operation No.:', Comment = 'Nº Operación:';
        SheetNoLbl: Label 'Sheet No.:', Comment = 'Nº hoja:';
        ItemNoLbl: Label 'Item No.:', Comment = 'Cód. Prod.:';
        MonthLbl: Label 'MONTH', Comment = 'MES';
        QuantityLbl: Label 'Quantity', Comment = 'Cantidad';
        PriceLbl: Label 'Price', Comment = 'Precio';
        PeriodLbl: Label 'Period', Comment = 'Periodo';
        FinishedLbl: Label 'FINISHED', Comment = 'ACABADA';
        ReleasedLbl: Label 'RELEASED', Comment = 'en CURSO';

        //Lineas
        MaterialsLbl: Label 'Materials code', Comment = 'Código Materias';
        ActualLbl: Label 'Actual', Comment = 'Real';
        UnitPriceLbl: Label 'Unit Price', Comment = 'Prec. Unit.';
        ValueLbl: Label 'Value', Comment = 'Valor';
        AverageKGLbl: Label 'Average per KG', Comment = 'Promedio por KG';
        QuantitysLbl: Label 'Quantitys', Comment = 'Cantidades';
        STDLbl: Label 'Stand.', Comment = 'Stand.';
        ValuesLbl: Label 'Values', Comment = 'Valores';

        //Pie
        SubTotalLbl: Label 'Sub-Total';
        TotalsLbl: Label 'TOTALS', Comment = 'TOTALES';
        DQOLbl: Label 'DQO', Comment = 'DQO';
        WastesLbl: Label 'Wastes', Comment = 'Residuos';
        AddedValueLbl: Label 'Added Value', Comment = 'Valor Añadido';


    procedure SetValores(VarAno: Integer; VarMes: Enum "Recurrence - Month"; VarStatusFilt: Option "Released","Finished"; VarValuationFilt: Option "PMIS","PMP","Last purchase price")
    begin
        YearFilt := VarAno;
        MonthFilt := VarMes;
        StatusFilt := VarStatusFilt;
        ValuationFilt := VarValuationFilt;
    end;
}
