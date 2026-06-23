report 50191 "Analisis Margen Industrial"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/AnalisisMargenIndustrial.rdl';

    Caption = 'Analisis margen industrial';


    dataset
    {
        dataitem("Temp informes OP"; "Temp informes OP")
        {
            UseTemporary = true;
            column(Item; Item)
            {
            }
            column(Description; Description)
            {
            }
            column("KgVenta"; Dec1)
            {
            }
            column("PrcVenta"; Dec2)
            {
            }
            column("ValorVentas"; Dec3)
            {
            }
            column("PrcCoste"; Dec4)
            {
            }
            column("ValorCoste"; Dec5)
            {
            }
            column("Porcentaje1"; Dec6)
            {
            }
            column("MargenUnit"; Dec7)
            {
            }
            column("MargenTotal"; Dec8)
            {
            }
            column("Porcentaje2"; Dec9)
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
            column(TotalKGVentas; g_decTotalKGVentas)
            {

            }
            column(TotalValorVentas; g_decTotalValorVentas)
            {
            }
            column(TotalValorCoste; g_decTotalValorCoste)
            {
            }
            column(g_decPor1; g_decPor1)
            {
            }
            column(g_decMargenTotal; g_decMargenTotal)
            {
            }
            column(g_decPor2; g_decPor2)
            {
            }
            column(TxtInterco; TxtInterco)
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
        FiltroInterco: Option "Todas","Interco","No Interco";
        ItemFilt: Code[20];
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'ANALISIS MARGEN INDUSTRIAL';
        Valoracion: Label 'VALORADOS A: ';
        LblEnCurso: Label 'En curso:';
        LblAcabado: Label 'Acabado:';


        g_decTotalValorVentas: decimal;
        g_decTotalKGVentas: decimal;
        g_decTotalValorCoste: decimal;
        g_decPor1: decimal;

        g_decMargenTotal: decimal;
        g_decPor2: decimal;

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;
        TxtInterco: Text;


    procedure SetFilters(RecMonthFilt: Enum "Recurrence - Month"; RecYearFilt: Integer; RecValuationFilt: Option; RecInterco: Option)
    begin
        MonthFilt := RecMonthFilt;
        YearFilt := RecYearFilt;
        ValuationFilt := RecValuationFilt;
        FiltroInterco := RecInterco;
    end;

    procedure RellenarDatos(var RecTemporal: Record "Temp informes OP"; var g_Empresa: Text[100]; var g_FechaEjecucion: Date; var g_Usuario: Code[50]; var VarMesFilt: Enum "Recurrence - Month"; var VarAnoFilt: Integer; VarTipoValoracion: Option "PMIS","PMP","Last purchase price"; var VarFiltroInterco: Option "Todas","Interco","No Interco"; var VardecTotalKGVentas: Decimal; var VardecTotalValorVentas: Decimal; var VardecTotalValorCoste: Decimal; var VardecMargenTotal: Decimal; var VardecPor1: Decimal; var VardecPor2: Decimal)
    var
    // TempTable: Record "Temp informes OP" temporary;
    begin
        "Temp informes OP".DeleteAll();
        RecTemporal.Reset();
        if RecTemporal.FindSet() then begin
            repeat
                "Temp informes OP".Init();
                "Temp informes OP".TransferFields(RecTemporal);
                "Temp informes OP".Insert();
            until RecTemporal.Next() = 0;
        end;

        MonthFilt := VarMesFilt;
        YearFilt := VarAnoFilt;
        g_decTotalValorCoste := VardecTotalValorCoste;
        g_decTotalValorVentas := VardecTotalValorVentas;
        g_decTotalKGVentas := VardecTotalKGVentas;
        g_decMargenTotal := VardecMargenTotal;
        g_decPor1 := VardecPor1;
        g_decPor2 := VardecPor2;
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

    // trigger OnPreReport()
    // var
    //     VarTemp: Record "Temp informes OP" temporary;
    //     FromDate: date;
    //     ToDate: date;
    //     ItemLedgEntry2: Record "Item Ledger Entry";


    //     Month: Enum "Recurrence - Month";
    //     Year: Integer;
    //     ValueLedgEntry: Record "Value Entry";
    //     LotesTotales: Text[2048];


    //     Item: Record Item;
    //     Valoracion: Option "PMIS","PMP","Last purchase price";
    //     Filtros: Page "Fecha Retest";
    //     UOM: Record "Item Unit of Measure";
    //     customer: record customer;
    // begin
    //     g_decTotalValorVentas := 0;
    //     g_decTotalValorCoste := 0;
    //     g_decMargenTotal := 0;
    //     g_decPor1 := 0;
    //     g_decPor2 := 0;

    //     g_Usuario := UserId;
    //     g_Empresa := CompanyName;
    //     g_FechaEjecucion := Today;
    //     "Temp informes OP".DeleteAll();


    //     // Pablo

    //     Month := MonthFilt;
    //     Year := YearFilt;
    //     Valoracion := ValuationFilt;


    //     FromDate := DMY2Date(1, Month.AsInteger(), Year);
    //     FromDate := DMY2Date(1, 1, Year);
    //     ToDate := CalcDate('<CM>', FromDate);
    //     if MonthFilt.AsInteger() = 0 then
    //         Error('Hay que seleccionar el mes');


    //     customer.Reset();
    //     if FiltroInterco = FiltroInterco::Interco then begin
    //         customer.setrange(Intercompany, true);
    //         TxtInterco := ' - INTERCO';
    //     end;
    //     if FiltroInterco = FiltroInterco::"No Interco" then
    //         customer.setrange(Intercompany, false);


    //     if customer.findset then begin
    //         repeat
    //             //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
    //             //CONSUMOS Y SALIDAS
    //             ValueLedgEntry.RESET;
    //             ValueLedgEntry.setrange("Item Ledger Entry Type", ValueLedgEntry."Item Ledger Entry Type"::Sale);
    //             ValueLedgEntry.setrange("Document Type", ValueLedgEntry."Document Type"::"Sales Invoice");
    //             ValueLedgEntry.SetRange("Posting Date", FromDate, ToDate);
    //             ValueLedgEntry.setrange("Source No.", customer."No.");
    //             if ValueLedgEntry.FindSet() then begin
    //                 repeat
    //                     ItemLedgEntry2.get(ValueLedgEntry."Item Ledger Entry No.");
    //                     if not VarTemp.GET(ValueLedgEntry."Item No.", '') THEN begin
    //                         VarTemp.init;
    //                         VarTemp.Item := ValueLedgEntry."Item No.";
    //                         VarTemp.Description := ValueLedgEntry.Description;
    //                         If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Dec1 := -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure");
    //                         end else
    //                             VarTemp.Dec1 := -ValueLedgEntry."Invoiced Quantity";

    //                         VarTemp.dec3 := ValueLedgEntry."Sales Amount (Actual)";
    //                         VarTemp.insert;

    //                     end else begin
    //                         If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Dec1 += -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure");
    //                         end else
    //                             VarTemp.Dec1 += -ValueLedgEntry."Invoiced Quantity";
    //                         VarTemp.dec3 += ValueLedgEntry."Sales Amount (Actual)";
    //                         VarTemp.Modify();
    //                     end;
    //                 until ValueLedgEntry.Next() = 0;
    //             end;
    //         until customer.next = 0;
    //     end;


    //     VarTemp.Reset();
    //     if VarTemp.FindSet() then begin
    //         repeat
    //             "Temp informes OP".TransferFields(VarTemp);
    //             "Temp informes OP".Insert();

    //             //KILOS VALOR
    //             Item.Reset();
    //             if Item.Get(VarTemp.Item) then begin
    //                 if Valoracion = Valoracion::PMIS then begin
    //                     "Temp informes OP".dec4 := Item.PMIS;
    //                     "Temp informes OP".dec5 := "Temp informes OP".dec1 * Item.PMIS;
    //                 end;
    //                 if Valoracion = Valoracion::PMP then begin
    //                     "Temp informes OP".dec4 := Item.PMP;
    //                     "Temp informes OP".dec5 := "Temp informes OP".dec1 * Item.PMP;
    //                 end;
    //                 if Valoracion = Valoracion::"Last purchase price" then begin
    //                     "Temp informes OP".dec4 := Item."Standard cost Moehs";
    //                     "Temp informes OP".dec5 := "Temp informes OP".dec1 * Item."Standard cost Moehs";
    //                 end;

    //                 //DQO
    //                 if "Temp informes OP".Dec1 <> 0 then
    //                     "Temp informes OP".dec2 := "Temp informes OP".dec3 / "Temp informes OP".dec1
    //                 else
    //                     "Temp informes OP".dec2 := 0;

    //             end;
    //             "Temp informes OP".Description := item.Description;
    //             if "Temp informes OP".dec2 <> 0 then
    //                 "Temp informes OP".Dec6 := round(("Temp informes OP".Dec4 / "Temp informes OP".Dec2) * 100)
    //             else
    //                 "Temp informes OP".Dec6 := 0;

    //             "Temp informes OP".Dec7 := "Temp informes OP".dec2 - "Temp informes OP".dec4;
    //             "Temp informes OP".Dec8 := "Temp informes OP".Dec3 - "Temp informes OP".dec5;
    //             "Temp informes OP".dec9 := 100 - "Temp informes OP".dec6;
    //             "Temp informes OP".Modify();

    //             g_decTotalValorVentas += "Temp informes OP".Dec3;
    //             g_decTotalValorCoste += "Temp informes OP".dec5;


    //         until VarTemp.Next() = 0;
    //     end;

    //     IF g_decTotalValorVentas <> 0 THEN
    //         g_decPor1 := Round((g_decTotalValorCoste / g_decTotalValorVentas) * 100)
    //     else
    //         g_decPor1 := 0;

    //     g_decMargenTotal := g_decTotalValorVentas - g_decTotalValorCoste;
    //     g_decPor2 := 100 - g_decPor1;
    // end;
}