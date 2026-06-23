report 50190 "Inventario Depreciacion"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/InventarioDepreciacion.rdl';

    Caption = 'Inventario Depreciacion';

    dataset
    {
        dataitem("Temp informes OP"; "Temp informes OP")
        {
            UseTemporary = true;
            column(Item; Item)
            {
            }
            column("Descripción"; Description)
            {
            }
            column("NLote"; OP)
            {
            }
            column(Entrada; "Ending Date")
            {
            }
            column(Precio; Dec1)
            {
            }
            column("Deval"; Dec2)
            {
            }
            column(Stock; Dec3)
            {
            }
            column(Valor; Dec4)
            {
            }
            column(Depreciacion; Dec5)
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
            column(MonthFilt; MonthFilt)
            {

            }
            column(YearFilt; YearFilt)
            {

            }
            column(ValuationFilt; ValuationFilt)
            {

            }
            column(ValoracionLbl; ValoracionLbl)
            {

            }
        }
        dataitem(TotalesDepreciacion; "Depreciation totales")
        {
            column(Months; Months)
            {
            }
            column(Depreciation; Depreciation)
            {
            }

            column(Type; Type)
            {
            }
            column(Dec1; Dec1)
            {

            }
            column(Dec2; Dec2)
            {

            }
            column(Dec3; Dec3)
            {

            }
            column(TextoDepreciation; TextoDepreciation)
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
    //                 field(ItemType; ItemType)
    //                 {
    //                     Caption = 'Item Classification';
    //                     OptionCaption = ',MP,PA/PI';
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
        ItemType: Option " ","MP","PA/PI";
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'Inventario Depreciacion';
        ValoracionLbl: Label 'VALORADOS A: ';
        TempDepreciation: record 50117;

    procedure SetFilters(RecMonthFilt: Enum "Recurrence - Month"; RecYearFilt: Integer; RecValuationFilt: Option; RecItemType: Option)
    begin
        MonthFilt := RecMonthFilt;
        YearFilt := RecYearFilt;
        ValuationFilt := RecValuationFilt;
        ItemType := RecItemType;
    end;

    procedure RellenarDatos(var RecTemporal: Record "Temp informes OP"; var VarMesFilt: Enum "Recurrence - Month"; var VarAnoFilt: Integer; VarTipoValoracion: Option "PMIS","PMP","Last purchase price"; VarItemType: Option " ","MP","PA/PI")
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
    //     ItemLedgEntry: Record "Item Ledger Entry";
    //     recItem: record Item;
    //     DepreciationSetup: record "Depreciation setup";
    //     DifMeses: integer;
    //     DifAno: integer;
    //     SignosDepreciacion: Text;

    // begin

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


    //     //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
    //     //CONSUMOS Y SALIDAS
    //     ItemLedgEntry.RESET;
    //     ItemLedgEntry.setrange(Open, true);
    //     ItemLedgEntry.setfilter("Posting Date", '<>%1', 0D);
    //     if ItemLedgEntry.FindSet() then begin
    //         repeat
    //             recitem.get(ItemLedgEntry."Item No.");
    //             if ItemType = ItemType::" " then begin
    //                 if (recitem."Clasificación" = recItem."Clasificación"::MP) or (recitem."Clasificación" = recItem."Clasificación"::PA)
    //                 or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
    //                     if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
    //                         VarTemp.Init();
    //                         VarTemp.Item := ItemLedgEntry."Item No.";
    //                         VarTemp.Description := recItem.Description;
    //                         VarTemp.OP := ItemLedgEntry."Lot No.";
    //                         VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                         end else
    //                             VarTemp.Dec3 += ItemLedgEntry.Quantity;



    //                         VarTemp.Insert();
    //                     end else begin
    //                         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                             UOM.Reset();
    //                             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                             UOM.SetRange(Code, 'KG');
    //                             if UOM.FindFirst() then
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                         end else
    //                             VarTemp.Dec3 += ItemLedgEntry.Quantity;
    //                         if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
    //                             VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                         VarTemp.Modify();
    //                     end;
    //                 end;
    //             end
    //             else begin
    //                 if ItemType = ItemType::MP then begin
    //                     if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
    //                         if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
    //                             VarTemp.Init();
    //                             VarTemp.Item := ItemLedgEntry."Item No.";
    //                             VarTemp.Description := recItem.Description;
    //                             VarTemp.OP := ItemLedgEntry."Lot No.";
    //                             VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                             If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                                 UOM.Reset();
    //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                                 UOM.SetRange(Code, 'KG');
    //                                 if UOM.FindFirst() then
    //                                     VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                             end else
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity;



    //                             VarTemp.Insert();
    //                         end else begin
    //                             If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                                 UOM.Reset();
    //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                                 UOM.SetRange(Code, 'KG');
    //                                 if UOM.FindFirst() then
    //                                     VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                             end else
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity;
    //                             if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
    //                                 VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                             VarTemp.Modify();
    //                         end;
    //                     end;
    //                 end
    //                 else begin
    //                     if (recitem."Clasificación" = recItem."Clasificación"::PA) or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
    //                         if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
    //                             VarTemp.Init();
    //                             VarTemp.Item := ItemLedgEntry."Item No.";
    //                             VarTemp.Description := recItem.Description;
    //                             VarTemp.OP := ItemLedgEntry."Lot No.";
    //                             VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                             If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                                 UOM.Reset();
    //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                                 UOM.SetRange(Code, 'KG');
    //                                 if UOM.FindFirst() then
    //                                     VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                             end else
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity;



    //                             VarTemp.Insert();
    //                         end else begin
    //                             If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
    //                                 UOM.Reset();
    //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
    //                                 UOM.SetRange(Code, 'KG');
    //                                 if UOM.FindFirst() then
    //                                     VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
    //                             end else
    //                                 VarTemp.Dec3 += ItemLedgEntry.Quantity;
    //                             if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
    //                                 VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
    //                             VarTemp.Modify();
    //                         end;
    //                     end;
    //                 end;
    //             end;
    //         until ItemLedgEntry.Next() = 0;
    //     end;

    //     //totales depreciación
    //     TotalesDepreciacion.reset;
    //     TotalesDepreciacion.deleteall;

    //     DepreciationSetup.reset;
    //     //FILTROS PARA SELECCIONAR TODO, MP O PA/PI
    //     if ItemType = ItemType::MP then
    //         DepreciationSetup.SetRange(Type, DepreciationSetup.Type::MP);
    //     if ItemType = ItemType::"PA/PI" then
    //         DepreciationSetup.SetRange(Type, DepreciationSetup.Type::PA);
    //     if DepreciationSetup.FindFirst() then begin
    //         repeat
    //             TempDepreciation.init;
    //             TempDepreciation.Type := DepreciationSetup.Type;
    //             TempDepreciation.Months := DepreciationSetup.Months;
    //             TempDepreciation.Depreciation := DepreciationSetup.Depreciation;
    //             if DepreciationSetup.Depreciation = 100 then
    //                 SignosDepreciacion := '> '
    //             else
    //                 SignosDepreciacion := '<= ';
    //             TempDepreciation.TextoDepreciation := '(' + format(DepreciationSetup.Type) + ') - ' + format(DepreciationSetup.Depreciation) + ' % ' + SignosDepreciacion + format(DepreciationSetup.Months) + ' meses ...:';
    //             TempDepreciation.insert;
    //         until DepreciationSetup.next = 0;
    //     end;


    //     VarTemp.Reset();
    //     if VarTemp.FindSet() then begin
    //         repeat
    //             "Temp informes OP".TransferFields(VarTemp);
    //             "Temp informes OP".Insert();

    //             //KILOS VALOR                            
    //             if recItem.Get(VarTemp.Item) then begin
    //                 if Valoracion = Valoracion::PMIS then begin
    //                     "Temp informes OP".Dec1 := recItem.PMIS;
    //                     "Temp informes OP".Dec4 := "Temp informes OP".dec3 * recItem.PMIS;
    //                 end;
    //                 if Valoracion = Valoracion::PMP then begin
    //                     "Temp informes OP".Dec1 := recItem.PMP;
    //                     "Temp informes OP".Dec4 := "Temp informes OP".dec3 * recItem.PMP;
    //                 end;

    //                 if Valoracion = Valoracion::"Last purchase price" then begin
    //                     "Temp informes OP".Dec1 := recItem."Standard cost Moehs";
    //                     "Temp informes OP".dec4 := "Temp informes OP".dec3 * recItem."Standard cost Moehs";
    //                 end;

    //             end;

    //             DifMeses := Date2DMY(WorkDate(), 2) - Date2DMY("Temp informes OP"."Ending Date", 2);
    //             DifAno := Date2DMY(WorkDate(), 3) - Date2DMY("Temp informes OP"."Ending Date", 3);
    //             DifMeses += DifAno * 12;

    //             DepreciationSetup.reset;
    //             recItem.Get(VarTemp.Item);
    //             if recItem."Clasificación" = recItem."Clasificación"::MP THEN
    //                 DepreciationSetup.setrange(Type, DepreciationSetup.Type::MP)
    //             else
    //                 DepreciationSetup.setrange(Type, DepreciationSetup.Type::PA);
    //             DepreciationSetup.setfilter(Months, '<%1', DifMeses);
    //             if DepreciationSetup.FindLast() then begin
    //                 "Temp informes OP".Dec2 := DepreciationSetup.Depreciation;
    //             end;
    //             if "Temp informes OP".dec2 <> 0 then begin
    //                 "Temp informes OP".Dec5 := ("Temp informes OP".dec4 * "Temp informes OP".Dec2) / 100;
    //             end;
    //             "Temp informes OP".Modify();

    //             TotalesDepreciacion.get(DepreciationSetup.Type, DepreciationSetup.Months);
    //             TotalesDepreciacion.Dec1 += "Temp informes OP".dec4;
    //             TotalesDepreciacion.dec3 += "Temp informes OP".dec5;
    //             TotalesDepreciacion.dec2 := TotalesDepreciacion.dec1 - TotalesDepreciacion.dec3;
    //             TotalesDepreciacion.Modify();
    //         until VarTemp.Next() = 0;
    //     end;



    // end;
}