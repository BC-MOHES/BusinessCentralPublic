page 50309 "Lista productos coste"
{
    ApplicationArea = All;
    Caption = 'Lista productos coste';
    PageType = List;
    SourceTable = "Cab. productos costes";
    UsageCategory = Lists;
    CardPageId = 50310;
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
                    DepreciationSetup: record "Depreciation setup";
                    DifMeses: integer;
                    DifAno: integer;
                    TempProductosCostes: record 50118;
                    POTerminadas: Record "Production Order";
                    POLanzadas: Record "Production Order";
                    detalleOP: record 50119;
                    CapacityLedgEntry: record "Capacity Ledger Entry";
                    FromDateIni: date;

                begin

                    g_Usuario := UserId;
                    g_Empresa := CompanyName;
                    g_FechaEjecucion := WorkDate();
                    Rec.DeleteAll();
                    TempProductosCostes.reset;
                    TempProductosCostes.deleteall;
                    detalleOP.reset;
                    detalleOP.deleteall;

                    commit;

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

                        //OP terminadas
                        POTerminadas.reset;
                        POTerminadas.SetRange(POTerminadas.Status, POTerminadas.status::Finished);
                        POTerminadas.setrange("Finished Date", FromDate, ToDate);
                        IF POTerminadas.FINDSET THEN BEGIN
                            repeat
                                detalleOP.init;
                                detalleOP.Item := POTerminadas."Source No.";
                                detalleOP.OP := POTerminadas."No.";
                                detalleOP."Ending Date" := POTerminadas."Finished Date";
                                detalleOP.Lot := POTerminadas."Lot No.";
                                detalleOP.insert;
                            UNTIL POTerminadas.NEXT = 0;
                        END;

                        //lanzadas con consumos / mantenimientos  / horas
                        POLanzadas.RESET;
                        POLanzadas.SetRange(POLanzadas.Status, POLanzadas.Status::Released);
                        IF POLanzadas.FindSet() THEN BEGIN
                            repeat
                                ItemLedgEntry.RESET;
                                ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Document No.", POLanzadas."No.");
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        IF NOT detalleOP.GET(POLanzadas."Source No.", POLanzadas."No.") THEN BEGIN
                                            detalleOP.init;
                                            detalleOP.Item := POLanzadas."Source No.";
                                            detalleOP.OP := POLanzadas."No.";
                                            detalleOP.Lot := POLanzadas."Lot No.";
                                            detalleOP.insert;
                                        END;
                                    until ItemLedgEntry.Next() = 0;
                                end;

                                //HORAS
                                CapacityLedgEntry.Reset();
                                CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
                                CapacityLedgEntry.SetRange("Document No.", POLanzadas."No.");
                                if CapacityLedgEntry.FindSet() then begin
                                    repeat
                                        IF NOT detalleOP.GET(POLanzadas."Source No.", POLanzadas."No.") THEN BEGIN
                                            detalleOP.init;
                                            detalleOP.Item := POLanzadas."Source No.";
                                            detalleOP.OP := POLanzadas."No.";
                                            detalleOP.Lot := POLanzadas."Lot No.";
                                            detalleOP.insert;
                                        END;
                                    until CapacityLedgEntry.Next() = 0;
                                end;
                            until POLanzadas.next = 0;
                        END;

                        detalleOP.reset;
                        if detalleOP.FindSet() then begin
                            repeat
                                if not TempProductosCostes.GET(detalleOP.Item) THEN begin
                                    TempProductosCostes.INIT;
                                    TempProductosCostes.Item := detalleOP.ITEM;
                                    recItem.GET(TempProductosCostes.ITEM);
                                    TempProductosCostes.Description := recItem."Description";
                                    TempProductosCostes.Insert();
                                end;

                                if detalleOP."Ending Date" <> 0D THEN BEGIN
                                    //kg Fabricados (salidas hasta fecha de cierre)
                                    ItemLedgEntry.Reset();
                                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                                    ItemLedgEntry.SetRange("Item No.", detalleOP.Item);
                                    ItemLedgEntry.SetRange("Document No.", detalleOP.OP);
                                    ItemLedgEntry.setfilter("Posting Date", '..%1', detalleOP."Ending Date");
                                    if ItemLedgEntry.FindSet() then begin
                                        repeat
                                            if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    detalleOP.dec1 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                else
                                                    detalleOP.dec1 += ItemLedgEntry.Quantity;
                                            end else
                                                detalleOP.dec1 += ItemLedgEntry.Quantity;

                                        until ItemLedgEntry.Next = 0;
                                    end;
                                    //kg OP acabada
                                    ItemLedgEntry.Reset();
                                    ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                                    ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                                    ItemLedgEntry.SetRange("Item No.", detalleOP.Item);
                                    ItemLedgEntry.SetRange("Document No.", detalleOP.OP);
                                    ItemLedgEntry.setfilter("Posting Date", '%1..', calcdate('+1d', detalleOP."Ending Date"));
                                    if ItemLedgEntry.FindSet() then begin
                                        repeat
                                            if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    detalleOP.dec2 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                else
                                                    detalleOP.dec2 += ItemLedgEntry.Quantity;
                                            end else
                                                detalleOP.dec2 += ItemLedgEntry.Quantity;

                                        until ItemLedgEntry.Next = 0;
                                    end;
                                END;

                                //autoconsumo acual
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Item No.", detalleOP.Item);
                                ItemLedgEntry.SetRange("Lot No.", detalleOP.Lot);
                                ItemLedgEntry.setfilter("Posting Date", '%1..%2', FromDateIni, ToDate);
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                detalleOP.dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
                                        end else
                                            detalleOP.dec3 += ItemLedgEntry.Quantity;

                                    until ItemLedgEntry.Next = 0;
                                end;


                                //autoconsumo anterior (años anteriores)
                                ItemLedgEntry.Reset();
                                ItemLedgEntry.SetRange("Order Type", ItemLedgEntry."Order Type"::Production);
                                ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
                                ItemLedgEntry.SetRange("Item No.", detalleOP.Item);
                                ItemLedgEntry.SetRange("Lot No.", detalleOP.Lot);
                                ItemLedgEntry.setfilter("Posting Date", '..%2', calcdate('-1d', FromDateIni));
                                if ItemLedgEntry.FindSet() then begin
                                    repeat
                                        if ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                            UOM.Reset();
                                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                            UOM.SetRange(Code, 'KG');
                                            if UOM.FindFirst() then
                                                detalleOP.dec4 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
                                        end else
                                            detalleOP.dec4 += ItemLedgEntry.Quantity;

                                    until ItemLedgEntry.Next = 0;
                                end;
                                //horas actual
                                CapacityLedgEntry.Reset();
                                CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
                                CapacityLedgEntry.SetRange("Document No.", detalleOP.OP);
                                CapacityLedgEntry.SeTFILTER("Posting Date", '%1..%2', FromDateIni, ToDate);

                                if CapacityLedgEntry.FindSet() then begin
                                    repeat
                                        detalleOP.dec5 += CapacityLedgEntry.Quantity;
                                    until CapacityLedgEntry.Next() = 0;
                                end;


                                //horas anterior
                                CapacityLedgEntry.Reset();
                                CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
                                CapacityLedgEntry.SetRange("Document No.", detalleOP.OP);
                                CapacityLedgEntry.setfilter("Posting Date", '..%2', calcdate('-1d', FromDateIni));

                                if CapacityLedgEntry.FindSet() then begin
                                    repeat
                                        detalleOP.dec6 += CapacityLedgEntry.Quantity;
                                    until CapacityLedgEntry.Next() = 0;
                                end;


                                detalleOP.Dec3 := ABS(detalleOP.Dec3);
                                detalleOP.Dec4 := ABS(detalleOP.Dec4);

                                detalleOP.Modify();


                                TempProductosCostes.dec1 += detalleOP.Dec1;
                                TempProductosCostes.dec2 += detalleOP.Dec2;
                                TempProductosCostes.dec3 += detalleOP.Dec3;
                                TempProductosCostes.dec4 += detalleOP.Dec4;
                                TempProductosCostes.dec5 += detalleOP.Dec5;
                                TempProductosCostes.dec6 += detalleOP.Dec6;
                                TempProductosCostes.Modify();


                            until detalleOP.Next() = 0;
                        end;


                    end;

                    CurrPage.update;

                end;
            }
            action("Print")
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CostesProductosReport: Report "Coste Productos";
                begin
                    CostesProductosReport.SetYearMonth(g_AnoFilt, g_MesFilt.AsInteger());
                    CostesProductosReport.Run();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        CabProductosCostes: record 50118;
    BEGIN
        CabProductosCostes.reset;
        CabProductosCostes.deleteall;
    END;



    var
        g_KilosEnCursoTotal: Decimal;
        g_KilosAcabadoTotal: Decimal;
        g_HorasEnCursoTotal: Decimal;
        g_HorasAcabadasTotal: Decimal;
        g_AutoconsumoEnCursoTotal: Decimal;
        g_AutoconsumoAcabadoTotal: Decimal;


        g_Empresa: Text[100];
        g_TipoValoracion: Text[100];
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;
}
