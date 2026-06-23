report 50192 "Mes en Curso OP"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/MesEnCursoOP.rdl';

    Caption = 'Mes en Curso OP';

    dataset
    {
        dataitem("Mes en Curso OP"; "Mes en Curso OP")
        {

            UseTemporary = true;

            column(Item; Item)
            {

            }
            column("Descripción"; "Descripción")
            {

            }
            column(Estado; Estado)
            {

            }
            column(Kilos; Kilos)
            {

            }
            column(Precio; Precio)
            {

            }
            column(Horas; Horas)
            {

            }
            column(Horas_importe; "Horas importe")
            {

            }
            column(DQO; DQO)
            {

            }
            column(DQO_importe; "DQO importe")
            {

            }
            column(Residuos; Residuos)
            {

            }
            column(Residuos_importe; "Residuos importe")
            {

            }
            column(Valor_Consumo; "Valor Consumo")
            {

            }
            column(Lotes; Lotes)
            {

            }
            column(g_Empresa; g_Empresa)
            {

            }
            column(g_FechaEjecucion; g_FechaEjecucion)
            {

            }
            column(g_Usuario; g_Usuario)
            {

            }
            column(Titulo; Titulo)
            {

            }
            column(Valoracion; Valoracion)
            {

            }
            column(MonthFilt; MonthFilt)
            {

            }
            column(YearFilt; YearFilt)
            {

            }
            column(ValuationFilt; ValuationFilt)
            {

            }
            column(LblAcabado; LblAcabado)
            {

            }
            column(LblEnCurso; LblEnCurso)
            {

            }
            column(g_KilosEnCursoTotal; g_KilosEnCursoTotal)
            {

            }
            column(g_KilosAcabadoTotal; g_KilosAcabadoTotal)
            {

            }
            column(g_HorasEnCursoTotal; g_HorasEnCursoTotal)
            {

            }
            column(g_HorasAcabadasTotal; g_HorasAcabadasTotal)
            {

            }
            column(g_DQOEnCursoTotal; g_DQOEnCursoTotal)
            {

            }
            column(g_DQOAcabadoTotal; g_DQOAcabadoTotal)
            {

            }
            column(g_ResiduosEnCursoTotal; g_ResiduosEnCursoTotal)
            {

            }
            column(g_ResiduosAcabadoTotal; g_ResiduosAcabadoTotal)
            {

            }
            column(g_RealEnCursoTotal; g_RealEnCursoTotal)
            {

            }
            column(g_RealAcabadoTotal; g_RealAcabadoTotal)
            {

            }
            column(g_HorasImporteEnCursoTotal; g_HorasImporteEnCursoTotal)
            {

            }
            column(g_HorasImporteAcabadasTotal; g_HorasImporteAcabadasTotal)
            {

            }
            column(g_DQOImporteEnCursoTotal; g_DQOImporteEnCursoTotal)
            {

            }
            column(g_DQOImporteAcabadoTotal; g_DQOImporteAcabadoTotal)
            {

            }
            column(g_ResiduosImporteEnCursoTotal; g_ResiduosImporteEnCursoTotal)
            {

            }
            column(g_ResiduosIporteAcabadoTotal; g_ResiduosIporteAcabadoTotal)
            {

            }
        }
    }

    // requestpage
    // {
    //     layout
    //     {
    //         area(content)
    //         {
    //             group(Opciones)
    //             {
    //                 field(MonthFilt; MonthFilt)
    //                 {
    //                     Caption = 'Month', Comment = 'Mes';
    //                     ApplicationArea = All;
    //                     Editable = false;
    //                 }
    //                 field(YearFilt; YearFilt)
    //                 {
    //                     Caption = 'Year', Comment = 'Año';
    //                     ApplicationArea = All;
    //                     Editable = false;
    //                 }
    //                 field(ValuationFilt; ValuationFilt)
    //                 {
    //                     Caption = 'Valuation', Comment = 'Valoración';
    //                     OptionCaption = 'PMIS,PMP,Last purchase price', Comment = 'PMIS,PMP,Precio última compra';
    //                     ApplicationArea = All;
    //                     Editable = false;
    //                 }
    //             }
    //         }
    //     }
    // }

    var
        FromDate: Date;
        ToDate: Date;
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        StatusFilt: Option "Released","Finished";
        ValuationFilt: Option "PMIS","PMP","Last purchase price";
        ItemFilt: Code[20];
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'RESUMEN MES EN CURSO';
        Valoracion: Label 'VALORACION: ';
        LblEnCurso: Label 'En curso:';
        LblAcabado: Label 'Acabado:';

        g_KilosEnCursoTotal: Decimal;
        g_KilosAcabadoTotal: Decimal;
        g_HorasEnCursoTotal: Decimal;
        g_HorasAcabadasTotal: Decimal;
        g_DQOEnCursoTotal: Decimal;
        g_DQOAcabadoTotal: Decimal;
        g_ResiduosEnCursoTotal: Decimal;
        g_ResiduosAcabadoTotal: Decimal;
        g_RealEnCursoTotal: Decimal;
        g_RealAcabadoTotal: Decimal;
        g_HorasImporteEnCursoTotal: Decimal;
        g_HorasImporteAcabadasTotal: Decimal;
        g_DQOImporteEnCursoTotal: Decimal;
        g_DQOImporteAcabadoTotal: Decimal;
        g_ResiduosImporteEnCursoTotal: Decimal;
        g_ResiduosIporteAcabadoTotal: Decimal;

    procedure SetFilters(RecMonthFilt: Enum "Recurrence - Month"; RecYearFilt: Integer; RecValuationFilt: Option)
    begin
        MonthFilt := RecMonthFilt;
        YearFilt := RecYearFilt;
        ValuationFilt := RecValuationFilt;
    end;

    trigger OnPreReport()
    var
        VarTemp: Record "Temp informes OP" temporary;
        FromDate: date;
        ToDate: date;
        ItemLedgEntry2: Record "Item Ledger Entry";
        recItem: record Item;
        ItemLedgEntry: Record "Item Ledger Entry";
        UOM: record "Item Unit of Measure";
        Filtros: Page "Fecha Retest";
        Valoracion: Option "PMIS","PMP","Last purchase price";
        FromDateAño: date;
        ValueLedgEntry: record "Value Entry";

    begin

        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := WorkDate();


    end;

    procedure RellenarDatos(var RecTemporal: Record "Mes en Curso OP"; RecKilosEnCursoTotal: Decimal;
        RecKilosAcabadoTotal: Decimal;
        RecHorasEnCursoTotal: Decimal;
        RecHorasAcabadasTotal: Decimal;
        RecDQOEnCursoTotal: Decimal;
        RecDQOAcabadoTotal: Decimal;
        RecResiduosEnCursoTotal: Decimal;
        RecResiduosAcabadoTotal: Decimal;
        RecRealEnCursoTotal: Decimal;
        RecRealAcabadoTotal: Decimal;
        RecHorasImporteEnCursoTotal: Decimal;
        RecHorasImporteAcabadasTotal: Decimal;
        RecDQOImporteEnCursoTotal: Decimal;
        RecDQOImporteAcabadoTotal: Decimal;
        RecResiduosImporteEnCursoTotal: Decimal;
        RecResiduosIporteAcabadoTotal: Decimal;
        RecEmpresa: Text[100];
        RecTipoValoracion: Option "PMIS","PMP","Last purchase price";
        RecFechaEjecucion: Date;
        RecUsuario: Code[50];
        RecMesFilt: Enum "Recurrence - Month";
        RecAnoFilt: Integer)
    var
    // TempTable: Record "Temp informes OP" temporary;
    begin
        "Mes en Curso OP".DeleteAll();
        RecTemporal.Reset();
        if RecTemporal.FindSet() then begin
            repeat
                "Mes en Curso OP".Init();
                "Mes en Curso OP".TransferFields(RecTemporal);
                "Mes en Curso OP".Insert();
            until RecTemporal.Next() = 0;
        end;

        //GLOBALES
        g_KilosEnCursoTotal := RecKilosEnCursoTotal;
        g_KilosAcabadoTotal := RecKilosAcabadoTotal;
        g_HorasEnCursoTotal := RecHorasEnCursoTotal;
        g_HorasAcabadasTotal := RecHorasAcabadasTotal;
        g_DQOEnCursoTotal := RecDQOEnCursoTotal;
        g_DQOAcabadoTotal := RecDQOAcabadoTotal;
        g_ResiduosEnCursoTotal := RecResiduosEnCursoTotal;
        g_ResiduosAcabadoTotal := RecResiduosAcabadoTotal;
        g_RealEnCursoTotal := RecRealEnCursoTotal;
        g_RealAcabadoTotal := RecRealAcabadoTotal;
        g_HorasImporteEnCursoTotal := RecHorasImporteEnCursoTotal;
        g_HorasImporteAcabadasTotal := RecHorasImporteAcabadasTotal;
        g_DQOImporteEnCursoTotal := RecDQOImporteEnCursoTotal;
        g_DQOImporteAcabadoTotal := RecDQOImporteAcabadoTotal;
        g_ResiduosImporteEnCursoTotal := RecResiduosImporteEnCursoTotal;
        g_ResiduosIporteAcabadoTotal := RecResiduosIporteAcabadoTotal;
        MonthFilt := RecMesFilt;
        YearFilt := RecAnoFilt;
        ValuationFilt := RecTipoValoracion;
    end;

    // trigger OnPreReport()
    // var
    //     VarTemp: Record "Mes en Curso OP" temporary;
    //     FromDate: date;
    //     ToDate: date;
    //     ItemLedgEntry2: Record "Item Ledger Entry";
    //     ProductionOrderl: Record "Production Order";
    //     ProductionOrderTemp: record "Production Order" temporary;


    //     Month: Enum "Recurrence - Month";
    //     Year: Integer;
    //     ItemLedgEntry: Record "Item Ledger Entry";
    //     LotesTotales: Text[2048];

    //     ProductionOrder: Record "Production Order";
    //     ProductionOrderLine: Record "Prod. Order Line";
    //     Item: Record Item;
    //     Valoracion: Option "PMIS","PMP","Last purchase price";
    //     CapacityLedgEntry: Record "Capacity Ledger Entry";
    //     RecHoras: Decimal;
    //     Filtros: Page "Fecha Retest";
    //     TempLotes: Record InfoLoteAlmacen temporary;
    //     TempOP: Record "Production Order" temporary;
    //     OP: Record "Production Order";
    //     OM: Record "Maintenance Order";
    //     UOM: Record "Item Unit of Measure";
    //     ItemResiduo: Record Item;
    //     Valueaddedcosts: Record "Value added costs";
    //     Text001: Label 'The report cannot be generated if there is no data';
    // begin
    //     "Mes en Curso OP".DeleteAll();



    //     Month := MonthFilt;
    //     Year := YearFilt;
    //     Valoracion := ValuationFilt;
    //     // g_MesFilt := MonthFilt;
    //     // g_AnoFilt := YearFilt;

    //     //CÁLCULO GLOBALES
    //     g_Usuario := UserId;
    //     g_Empresa := CompanyName;
    //     g_FechaEjecucion := Today;


    //     FromDate := DMY2Date(1, Month.AsInteger(), Year);
    //     ToDate := CalcDate('<CM>', FromDate);
    //     if MonthFilt.AsInteger() = 0 then
    //         Error('Hay que seleccionar el mes');

    //     //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
    //     //CONSUMOS Y SALIDAS
    //     ItemLedgEntry.RESET;
    //     ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
    //     ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

    //     if ItemLedgEntry.FindSet() then begin
    //         repeat
    //             OP.Reset();
    //             OP.SetRange("No.", ItemLedgEntry."Document No.");
    //             if OP.FindFirst() then begin
    //                 if not TempOP.Get(OP.Status, OP."No.") then begin
    //                     TempOP.Init();
    //                     TempOP.Status := OP.Status;
    //                     TempOP.Description := op.Description;
    //                     TempOP."No." := OP."No.";
    //                     TempOP."Lot No." := OP."Lot No.";
    //                     TempOP."Source No." := OP."Source No.";
    //                     TempOP.Insert();
    //                 end;
    //             end;
    //         until ItemLedgEntry.Next() = 0;
    //     end;

    //     //ORDENES DE MANTENIMIENTO
    //     OM.RESET;
    //     OM.SETRANGE("Document Type", OM."Document Type"::"Maint. Order Archive");
    //     OM.setfilter("Prod. Order No.", '<>%1', '');
    //     OM.SetRange("Posting Date", FromDate, ToDate);
    //     IF OM.FindSet() THEN begin
    //         if OM.FindSet() then begin
    //             repeat
    //                 OP.Reset();
    //                 OP.SetRange("No.", OM."Prod. Order No.");
    //                 if OP.FindFirst() then begin
    //                     if not TempOP.Get(OP.Status, OP."No.") then begin
    //                         TempOP.Init();
    //                         TempOP.Status := OP.Status;
    //                         TempOP.Description := op.Description;
    //                         TempOP."No." := OP."No.";
    //                         TempOP."Lot No." := OP."Lot No.";
    //                         TempOP."Source No." := OP."Source No.";
    //                         TempOP.Insert();
    //                     end;
    //                 end;
    //             until OM.Next() = 0;
    //         end;
    //     end;

    //     //HORAS
    //     CapacityLedgEntry.Reset();
    //     CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
    //     CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
    //     if CapacityLedgEntry.FindSet() then begin
    //         repeat
    //             OP.Reset();
    //             OP.SetRange("No.", CapacityLedgEntry."Document No.");
    //             if OP.FindFirst() then begin
    //                 if not TempOP.Get(OP.Status, OP."No.") then begin
    //                     TempOP.Init();
    //                     TempOP.Status := OP.Status;
    //                     TempOP.Description := op.Description;
    //                     TempOP."No." := OP."No.";
    //                     TempOP."Lot No." := OP."Lot No.";
    //                     TempOP."Source No." := OP."Source No.";
    //                     TempOP.Insert();
    //                 end;
    //             end;
    //         until CapacityLedgEntry.Next() = 0;
    //     end;

    //     //COGEMOS LOTES
    //     TempOP.Reset();
    //     if TempOP.FindSet() then begin
    //         repeat
    //             if not templotes.Get(TempOP."Source No.", format(TempOP.Status.AsInteger()), TempOP."Lot No.", '') then begin
    //                 TempLotes.init;
    //                 TempLotes."Item No." := TempOP."Source No.";
    //                 TempLotes."Variant Code" := format(TempOP.Status.AsInteger());
    //                 TempLotes."Lot No." := TempOP."Lot No.";
    //                 TempLotes.insert;
    //             end;
    //         until TempOP.Next() = 0;
    //     end;

    //     //RECORREMOS TODAS LAS OPS QUE CUMPLEN CON LOS FILTROS
    //     TempOP.Reset();
    //     if TempOP.FindSet() then begin
    //         repeat
    //             if VarTemp.Get(TempOP."Source No.", Format(TempOP.Status.AsInteger())) then begin
    //                 //CÁLCULO KILOS
    //                 ItemLedgEntry.Reset();
    //                 ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
    //                 ItemLedgEntry.SetRange("Document No.", TempOP."No.");
    //                 ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

    //                 if ItemLedgEntry.FindSet() then begin
    //                     repeat
    //                         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                         end
    //                         else
    //                             VarTemp.Kilos += ItemLedgEntry.Quantity;

    //                     until ItemLedgEntry.Next() = 0;
    //                 end;

    //                 //CÁLCULO HORAS
    //                 CapacityLedgEntry.Reset();
    //                 CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
    //                 CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
    //                 if CapacityLedgEntry.FindSet() then begin
    //                     repeat
    //                         VarTemp.Horas += CapacityLedgEntry.Quantity;
    //                     until CapacityLedgEntry.Next() = 0;
    //                 end;


    //                 //CÁLCULO DQO

    //                 //CÁLCULO RESIDUOS




    //                 VarTemp.Modify();
    //             end
    //             else begin
    //                 VarTemp.Init();
    //                 VarTemp.Item := TempOP."Source No.";
    //                 VarTemp."Descripción" := TempOP.Description;
    //                 VarTemp.Estado := Format(TempOP.Status.AsInteger());

    //                 //CÁLCULO KILOS
    //                 ItemLedgEntry.Reset();
    //                 ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
    //                 ItemLedgEntry.SetRange("Document No.", TempOP."No.");
    //                 ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

    //                 if ItemLedgEntry.FindSet() then begin
    //                     repeat
    //                         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                         end
    //                         else
    //                             VarTemp.Kilos += ItemLedgEntry.Quantity;
    //                     until ItemLedgEntry.Next() = 0;
    //                 end;

    //                 //CÁLCULO HORAS
    //                 CapacityLedgEntry.Reset();
    //                 CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
    //                 CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
    //                 if CapacityLedgEntry.FindSet() then begin
    //                     repeat
    //                         VarTemp.Horas += CapacityLedgEntry.Quantity;
    //                     until CapacityLedgEntry.Next() = 0;
    //                 end;

    //                 //CÁLCULO DQO
    //                 //CÁLCULO RESIDUOS


    //                 VarTemp.Insert();
    //             end;
    //         until TempOP.Next() = 0;
    //     end;

    //     VarTemp.Reset();
    //     if VarTemp.FindSet() then begin
    //         repeat
    //             "Mes en Curso OP".TransferFields(VarTemp);
    //             "Mes en Curso OP".Insert();


    //             TempLotes.reset;
    //             TempLotes.SetRange("Item No.", VarTemp.Item);
    //             TempLotes.SetRange("Variant Code", VarTemp.Estado);
    //             if TempLotes.FindFirst() then begin
    //                 repeat
    //                     "Mes en Curso OP".Lotes := "Mes en Curso OP".Lotes + ' ' + TempLotes."Lot No.";
    //                 until TempLotes.next = 0;

    //             end;

    //             //KILOS VALOR
    //             Item.Reset();
    //             if Item.Get(VarTemp.Item) then begin
    //                 if Valoracion = Valoracion::PMIS then begin
    //                     "Mes en Curso OP".Precio := "Mes en Curso OP".Kilos * Item.PMIS;
    //                 end;
    //                 if Valoracion = Valoracion::PMP then begin
    //                     "Mes en Curso OP".Precio := "Mes en Curso OP".Kilos * Item.PMP;
    //                 end;
    //                 if Valoracion = Valoracion::"Last purchase price" then begin
    //                     "Mes en Curso OP".Precio := "Mes en Curso OP".Kilos * Item."Standard cost Moehs";
    //                 end;

    //                 //DQO
    //                 "Mes en Curso OP".DQO := "Mes en Curso OP".Kilos * Item."DQO Coefficient";

    //             end;

    //             //HORAS VALOR / DQO VALOR
    //             if Valueaddedcosts.get(MonthFilt, YearFilt) then begin
    //                 "Mes en Curso OP"."Horas importe" := "Mes en Curso OP".Horas * Valueaddedcosts."Hour Price";
    //                 "Mes en Curso OP"."DQO importe" := "Mes en Curso OP".DQO * Valueaddedcosts."DQO Price";
    //             end;



    //             //RESIDUOS
    //             if VarTemp.Estado = '4' then begin
    //                 ItemResiduo.Reset();
    //                 ItemResiduo.SetRange("Associated product", VarTemp.Item);
    //                 if ItemResiduo.FindSet() then begin
    //                     repeat
    //                         ItemLedgEntry.Reset();
    //                         ItemLedgEntry.SetRange("Item No.", ItemResiduo."No.");
    //                         ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
    //                         if ItemLedgEntry.FindSet() then begin
    //                             repeat
    //                                 If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                                     UOM.Reset();
    //                                     UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                                     UOM.SetRange(Code, 'KG');
    //                                     if UOM.FindFirst() then
    //                                         "Mes en Curso OP".Residuos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                                 end
    //                                 else
    //                                     "Mes en Curso OP".Residuos += ItemLedgEntry.Quantity;
    //                                 ItemLedgEntry.CalcFields("Cost Amount (Actual)");
    //                                 "Mes en Curso OP"."Residuos importe" += ItemLedgEntry."Cost Amount (Actual)";
    //                             until ItemLedgEntry.Next() = 0;
    //                         end;
    //                     until ItemResiduo.Next() = 0;
    //                 end;
    //             end;

    //             //CÁLCULO DE LOS TOTALES DE LA CABECERA
    //             if "Mes en Curso OP".Estado = '3' then begin
    //                 g_KilosEnCursoTotal += "Mes en Curso OP".Kilos;
    //                 g_RealEnCursoTotal += "Mes en Curso OP".Precio;
    //                 g_HorasEnCursoTotal += "Mes en Curso OP".Horas;
    //                 g_HorasImporteEnCursoTotal += "Mes en Curso OP"."Horas importe";
    //                 g_DQOEnCursoTotal += "Mes en Curso OP".DQO;
    //                 g_DQOImporteEnCursoTotal += "Mes en Curso OP"."DQO importe";
    //                 g_ResiduosEnCursoTotal += "Mes en Curso OP".Residuos;
    //                 g_ResiduosImporteEnCursoTotal += "Mes en Curso OP"."Residuos importe";
    //             end
    //             else begin
    //                 g_KilosAcabadoTotal += "Mes en Curso OP".Kilos;
    //                 g_RealAcabadoTotal += "Mes en Curso OP".Precio;
    //                 g_HorasAcabadasTotal += "Mes en Curso OP".Horas;
    //                 g_HorasImporteAcabadasTotal += "Mes en Curso OP"."Horas importe";
    //                 g_DQOAcabadoTotal += "Mes en Curso OP".DQO;
    //                 g_DQOImporteAcabadoTotal += "Mes en Curso OP"."DQO importe";
    //                 g_ResiduosAcabadoTotal += "Mes en Curso OP".Residuos;
    //                 g_ResiduosIporteAcabadoTotal += "Mes en Curso OP"."Residuos importe";
    //             end;

    //             "Mes en Curso OP".Modify();

    //         until VarTemp.Next() = 0;
    //     end;
    // end;
}