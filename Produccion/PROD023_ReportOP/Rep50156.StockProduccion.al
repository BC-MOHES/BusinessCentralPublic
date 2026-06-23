report 50156 "StockProduccion"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/StockProduccion.rdl';

    Caption = 'Stock Produccion';

    dataset
    {
        dataitem("Resumen Producción Acumulada"; "Resumen Producción Acumulada")
        {
            column(Item; Item)
            {

            }
            column(Description; Description)
            {

            }
            column(Dec1; Dec1)
            {

            }
            column(StockIniKilos; StockIniKilos)
            {

            }
            column(StockFinKilos; StockFinKilos)
            {

            }
            column(TasaHorariaPrice; TasaHorariaPrice)
            {

            }
            column(HorasStockIni; HorasStockIni)
            {

            }
            column(HorasStockFin; HorasStockFin)
            {

            }
            column(g_Usuario; g_Usuario)
            {

            }
            column(g_Empresa; g_Empresa)
            {

            }
            column(g_FechaEjecucion; g_FechaEjecucion)
            {

            }
            column(Titulo; Titulo)
            {

            }
            column(Fecha; Fecha)
            {

            }
        }
    }



    var
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'STOCK PRODUCCION: ';
        ValoracionLbl: Label 'VALORADOS A: ';
        Year: Integer;
        Month: Integer;
        Fecha: Text;

    trigger OnPreReport()
    begin
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
    end;

    procedure SetYearMonth(RecYear: Integer; RecMonth: Integer)
    begin
        Fecha := Format(RecMonth) + '/' + Format(RecYear);
    end;
}