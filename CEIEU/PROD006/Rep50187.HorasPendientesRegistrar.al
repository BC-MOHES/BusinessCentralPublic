report 50187 "Horas Pendientes Registrar"
{

    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/PROD006/HorasPendientesRegistrar.rdl';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    Caption = 'Horas Pendientes Registrar';
    UsageCategory = Documents;

    dataset
    {
        dataitem("Entrada Horas"; "Entrada Horas")
        {
            DataItemTableView = WHERE(Register = const(false));
            RequestFilterFields = Item, Date, Turno, "Work Center";

            column(No_; "No.")
            {

            }
            column(Item; Item)
            {

            }
            column(Item_Description; "Item Description")
            {

            }
            column(Resource_Name; "Resource Name")
            {

            }
            column(Date; FORMAT(Date))
            {

            }
            column(Work_Center; "Work Center")
            {

            }
            column(Turno; Turno)
            {

            }
            column(Horas; Horas)
            {

            }
            column(Minutos; Minutos)
            {

            }
            column(Batch_No; "Batch No")
            {

            }
            column(Production_Order; "Production Order")
            {

            }
            column(Stop_Code; "Stop Code")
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
            column(LoteOrden; LoteOrden)
            {

            }

            trigger OnAfterGetRecord()
            begin
                if "Entrada Horas"."Batch No" <> '' then begin
                    LoteOrden := "Entrada Horas"."Production Order" + ' - ' + "Entrada Horas"."Batch No";
                end
                else begin
                    LoteOrden := "Entrada Horas"."Stop Code";
                end;
            end;
        }
    }


    var
        ItemLbl: Label 'Item No.';
        ResourceLbl: Label 'Resource Name';
        DateLbl: Label 'Date';
        WorkCenterLbl: Label 'Work Center';
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'HORAS PENDIENTES DE REGISTRAR';
        ValoracionLbl: Label 'VALORADOS A: ';
        Year: Integer;
        Month: Integer;
        Fecha: Text;
        LoteOrden: Code[100];

    trigger OnPreReport()
    begin
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;
    end;

}