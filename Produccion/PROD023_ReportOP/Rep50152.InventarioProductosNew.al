report 50152 "Inventario Productos New"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/InventarioProductos.rdl';

    Caption = 'Inventario Productos';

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
            column(Stock; Dec1)
            {
            }
            column(Precio; Dec2)
            {
            }
            column(Valor; Dec3)
            {
            }
            column(STOCKI; Dec4)
            {
            }
            column(EntradasM; Dec5)
            {
            }
            column(EntradasA; Dec6)
            {
            }
            column(SALIDASM; Dec7)
            {
            }
            column(SALIDASA; Dec8)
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
            column(g_ItemType; g_ItemType)
            {

            }
            column(g_MesFilt; g_MesFilt)
            {

            }
            column(g_AnoFilt; g_AnoFilt)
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
        Titulo: Label 'INVENTARIO ALMACEN DE ';
        ValoracionLbl: Label 'VALORADOS A: ';
        TempDepreciation: record 50117;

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

        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        g_ItemType: Option " ","MP","PA/PI";

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;
        TempTable: Record "Temp informes OP" temporary;

    procedure SetFilters(RecMonthFilt: Enum "Recurrence - Month"; RecYearFilt: Integer; RecValuationFilt: Option; RecItemType: Option)
    begin
        MonthFilt := RecMonthFilt;
        YearFilt := RecYearFilt;
        ValuationFilt := RecValuationFilt;
        ItemType := RecItemType;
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
        ValuationFilt := VarTipoValoracion;
        g_ItemType := VarItemType;
    end;
}