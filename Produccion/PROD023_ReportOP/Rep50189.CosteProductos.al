report 50189 "Coste Productos"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/CosteProductos.rdl';

    Caption = 'Coste Productos';

    dataset
    {
        dataitem("Cab. productos costes"; "Cab. productos costes")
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
            column(Dec2; Dec2)
            {

            }
            column(Dec3; Dec3)
            {

            }
            column(Dec4; Dec4)
            {

            }
            column(Dec5; Dec5)
            {

            }
            column(Dec6; Dec6)
            {

            }
            column(Dec7; Dec7)
            {

            }
            column(Dec8; Dec8)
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
            dataitem("Detalle productos costes"; "Detalle productos costes")
            {
                DataItemLink = Item = FIELD(Item);

                column(OP; OP)
                {

                }
                column(Ending_Date; "Ending Date")
                {

                }
                column(Lot; Lot)
                {

                }
                column(KgFabricados; Dec1)
                {

                }
                column(KgOPAcabada; Dec2)
                {

                }
                column(AutoConsActual; Dec3)
                {

                }
                column(AutoConsAnterior; Dec4)
                {

                }
                column(HoraActual; Dec5)
                {

                }
                column(HoraAnterior; Dec6)
                {

                }
            }
        }
    }

    var
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'RELACION ORDENES PRODUCCION del Periodo .: ';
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