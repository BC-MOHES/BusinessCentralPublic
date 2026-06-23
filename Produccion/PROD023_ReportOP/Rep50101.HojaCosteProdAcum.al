report 50101 "HojaCosteProdAcum"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/HojaCosteProdAcum.rdl';

    Caption = 'Hoja Coste Produccion Acumulada';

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
            //PRIMERA CABECERA
            column(Hoja_Cantidad; Hoja_Cantidad)
            {
            }

            column(Hoja_Precio; Hoja_Precio)
            {
            }

            column(Hoja_Periodo; Hoja_Periodo)
            {

            }

            column(Valoracion; Valoracion)
            {

            }

            //ANALISIS COSTE VENTAS     
            //PRICE
            column("Prime_Cost_Price"; "Prime Cost Price")
            {

            }
            column("Value_Added_Price"; "Value Added Price")
            {
            }
            column(DQO_ResPrice; DQO_ResPrice)
            {
            }
            column(TasaHorariaPrice; TasaHorariaPrice)
            {
            }

            //AMOUNT
            column("Prime_Cost_Amount"; "Prime Cost Amount")
            {

            }
            column("Value_AddedAmount"; "Value AddedAmount")
            {
            }
            column(DQO_ResAmount; DQO_ResAmount)
            {
            }
            column(TasaHorariaAmount; TasaHorariaAmount)
            {
            }

            //ANALISIS COSTE VENTAS
            //KILOS
            column(SalesKilos; SalesKilos)
            {

            }
            column(HomeConsKilos; HomeConsKilos)
            {
            }
            column(ProductionKilos; ProductionKilos)
            {
            }
            column(StockIniKilos; StockIniKilos)
            {
            }
            column(StockFinKilos; StockFinKilos)
            {
            }
            column(CostKilos; CostKilos)
            {
            }
            column(CostSalesKilos; CostSalesKilos)
            {
            }
            column(AuConsAntKilos; AuConsAntKilos)
            {
            }

            column(AuConsActKilos; AuConsActKilos)
            {
            }

            column(MBIKilos; MBIKilos)
            {
            }

            //PRICE
            column(SalesPrice; SalesPrice)
            {

            }
            column(HomeConsPrice; HomeConsPrice)
            {
            }

            column(ProductionPrice; ProductionPrice)
            {
            }
            column(StockIniPrice; StockIniPrice)
            {
            }
            column(StockFinPrice; StockFinPrice)
            {
            }
            column(CostPrice; CostPrice)
            {
            }
            column(CostSalesPrice; CostSalesPrice)
            {
            }
            column(AuConsAntPrice; AuConsAntPrice)
            {
            }

            column(AuConsActPrice; AuConsActPrice)
            {
            }

            column(MBIPrice; MBIPrice)
            {
            }

            //AMOUNT
            column(SalesAmount; SalesAmount)
            {

            }
            column(HomeConsAmount; HomeConsAmount)
            {
            }
            column(ProductionAmount; ProductionAmount)
            {
            }
            column(StockIniAmount; StockIniAmount)
            {
            }
            column(StockFinAmount; StockFinAmount)
            {
            }
            column(CostAmount; CostAmount)
            {
            }
            column(CostSalesAmount; CostSalesAmount)
            {
            }
            column(AuConsAntAmount; AuConsAntAmount)
            {
            }

            column(AuConsActAmount; AuConsActAmount)
            {
            }

            column(MBIAmount; MBIAmount)
            {
            }

            //VALOR AÑADIDO
            column(AddedValueQty; AddedValueQty)
            {

            }
            column(AddedValuePrice; AddedValuePrice)
            {

            }
            column(AddedValueTotal; AddedValueTotal)
            {

            }

            //GLOBALES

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
            column(ValoracionLbl; ValoracionLbl)
            {

            }

            dataitem("Detalle producción acumulada"; "Detalle producción acumulada")
            {
                DataItemLink = Item = FIELD(Item);

                column(Item_detalle; OP)
                {

                }
                column(Description_detalle; Description)
                {

                }
                column(Cantidad_Real_Detalle; Dec1)
                {
                }
                column(Prc_Unit_real_Detalle; Dec2)
                {
                }
                column(Valor_Detalle; Dec3)
                {
                }
                column(Prc_Unit_stand_Detalle; Dec4)
                {
                }
                column(CantidadesKStand_Detalle; Dec5)
                {
                }
                column(CantidadesKReal_Detalle; Dec6)
                {
                }
                column(ValoresKGStand_Detalle; Dec7)
                {
                }
                column(ValoresKGSReal_Detalle; Dec8)
                {
                }
            }
        }
    }

    var
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'HOJA COSTE PRODUCCION ACUMULADA';
        ValoracionLbl: Label 'TIPO VALORACION: ';
        Year: Integer;
        Month: Integer;
        Fecha: Text;

    trigger OnPreReport()
    begin
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
    end;

}

