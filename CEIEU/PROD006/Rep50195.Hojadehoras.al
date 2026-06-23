report 50195 "Hoja de horas"
{

    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/CEIEU/PROD006/Hojadehoras.rdl';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    Caption = 'Hoja de horas';
    UsageCategory = Documents;

    dataset
    {

        // dataitem(CapacityLedgerEntry; "Capacity Ledger Entry")
        // {
        //     DataItemTableView = WHERE("Stop Code" = const(''), Quantity = filter(> 0));
        //     RequestFilterFields = "Posting Date";

        //     trigger OnAfterGetRecord()
        //     var
        //         ProdOrder: Record "Production Order";
        //         RecItem: Record Item;
        //     begin
        //         ProdOrder.Reset();
        //         ProdOrder.SetRange("No.", CapacityLedgerEntry."Document No.");
        //         if ProdOrder.FindFirst() then begin
        //             if TempLotInfo.GET(CapacityLedgerEntry."Item No.", ProdOrder."Lot No.", CapacityLedgerEntry."No.") then begin
        //                 TempLotInfo.Quantity += CapacityLedgerEntry.Quantity;
        //                 TempLotInfo.Modify();
        //             end
        //             else begin
        //                 TempLotInfo.Init();
        //                 //EN CAMPO VARIANTE PONDREMOS EL LOTE, EN CAMPO LOTE PONDREMOS LA SECCION
        //                 TempLotInfo."Item No." := CapacityLedgerEntry."Item No.";
        //                 TempLotInfo."Variant Code" := ProdOrder."Lot No.";
        //                 TempLotInfo."Lot No." := CapacityLedgerEntry."No.";
        //                 TempLotInfo.Quantity := CapacityLedgerEntry.Quantity;
        //                 //ITEM DESCRIPTION
        //                 RecItem.Reset();
        //                 if RecItem.Get(CapacityLedgerEntry."Item No.") then
        //                     TempLotInfo.Description := RecItem.Description;
        //                 TempLotInfo.Insert();
        //             end;
        //         end;
        //     end;
        // }


        dataitem(Lotes; Integer)
        {

            DataItemTableView = SORTING(Number);
            column(ItemNo; TempLotInfo."Item No.")
            {
            }
            column(LotNo; TempLotInfo."Variant Code")
            {
            }
            column(Description; TempLotInfo.Description)
            {
            }
            column(TurnoTrabajo; TempLotInfo."Lot No.")
            {
            }
            column(Horas; TempLotInfo.Quantity)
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
            column(TextDate; TextDate)
            {

            }
            column(TextPendientes; TextPendientes)
            {

            }

            trigger OnPreDataItem()
            begin
                TempLotInfo.reset;
                Lotes.SETRANGE(Number, 1, TempLotInfo.Count);
            end;

            trigger OnAfterGetRecord()
            var
                MovCapacidad: record "Capacity Ledger Entry";
                ProdOrder: Record "Production Order";
                CapacityEntries: Record "Capacity Ledger Entry";
                RecInt: Integer;
                WorkCenter: Record "Work Center";
                id: Code[50];
            begin
                IF Number = 1 then
                    TempLotInfo.FindFirst()
                else
                    TempLotInfo.Next();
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
                    field(FiltroMes; FiltroMes)
                    {
                        Caption = 'Month', Comment = 'Mes';
                        ApplicationArea = All;

                    }
                    field(YearFilt; YearFilt)
                    {
                        Caption = 'Year', Comment = 'Año';
                        ApplicationArea = All;

                    }
                    field(BoolPendientes; BoolPendientes)
                    {
                        Caption = 'Pending';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            MonthFilt := Date2DMY(Today, 2);
            YearFilt := Date2DMY(Today, 3);
        end;
    }

    var
        TempLotInfo: record "Lot No. Information" temporary;
        TempCapacityLedgEntry: Record "Capacity Ledger Entry";
        decB: decimal;
        decC: decimal;
        decPP: decimal;
        decPURIF: decimal;
        decSECD: decimal;
        decSECE: Decimal;
        decSM: Decimal;
        decTotal: Decimal;
        recItem: Record Item;
        RecCapacityData: Record "Capacity Ledger Entry";
        TempWorkCenter: Record "Work Center" temporary;
        TemporalColumnas: Record "Temp informes OP" temporary;
        g_Usuario: Code[50];
        g_Empresa: Text[100];
        g_FechaEjecucion: Date;
        Titulo: Label 'HOJA DE HORAS';
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        FromDate: Date;
        ToDate: Date;
        TextDate: Text;
        TextPendientes: Text;
        FiltroMes: Option "January","February","March","April","May","June","July","August","September","October","November","December";
        BoolPendientes: Boolean;
        RecEntradaHoras: Record "Entrada Horas";


    trigger OnPreReport()
    var
        ProdOrder: Record "Production Order";
        RecItem: Record Item;
        MesInteger: Integer;
        HorasDecimal: Decimal;
    begin
        g_Usuario := UserId;
        g_Empresa := CompanyName;
        g_FechaEjecucion := Today;

        TextDate := UpperCase(format(FiltroMes)) + ' ' + format(YearFilt);

        if not BoolPendientes then begin
            TextPendientes := 'REGISTRADAS';
            //NUEVA FUNCIONALIDAD
            RecCapacityData.Reset();
            RecCapacityData.SetRange("Stop Code", '');
            //CÁLCULO MES ENTERO
            MesInteger := CalculoMes();
            FromDate := DMY2Date(1, MesInteger, YearFilt);
            //FromDate := DMY2Date(1, 1, YearFilt);
            ToDate := CalcDate('<CM>', FromDate);
            RecCapacityData.SetRange("Posting Date", FromDate, ToDate);
            //RecCapacityData.SetFilter(Quantity, '>%1', 0);
            RecCapacityData.SetFilter("Output Quantity", '=%1', 0);

            if RecCapacityData.FindSet() then begin
                repeat
                    ProdOrder.Reset();
                    ProdOrder.SetRange("No.", RecCapacityData."Document No.");
                    if ProdOrder.FindFirst() then begin
                        if TempLotInfo.GET(RecCapacityData."Item No.", ProdOrder."Lot No.", RecCapacityData."No.") then begin
                            TempLotInfo.Quantity += RecCapacityData.Quantity;
                            TempLotInfo.Modify();
                        end
                        else begin
                            TempLotInfo.Init();
                            //EN CAMPO VARIANTE PONDREMOS EL LOTE, EN CAMPO LOTE PONDREMOS LA SECCION
                            TempLotInfo."Item No." := RecCapacityData."Item No.";
                            TempLotInfo."Variant Code" := ProdOrder."Lot No.";
                            TempLotInfo."Lot No." := RecCapacityData."No.";
                            TempLotInfo.Quantity := RecCapacityData.Quantity;
                            //ITEM DESCRIPTION
                            RecItem.Reset();
                            if RecItem.Get(RecCapacityData."Item No.") then
                                TempLotInfo.Description := RecItem.Description;
                            TempLotInfo.Insert();
                        end;
                    end;
                until RecCapacityData.Next() = 0;
            end;
        end
        else begin
            TextPendientes := 'PENDIENTES';
            //CÁLCULO MES ENTERO
            MesInteger := CalculoMes();
            FromDate := DMY2Date(1, MesInteger, YearFilt);
            //FromDate := DMY2Date(1, 1, YearFilt);
            ToDate := CalcDate('<CM>', FromDate);

            RecEntradaHoras.Reset();
            RecEntradaHoras.SetRange(Register, false);
            RecEntradaHoras.SetRange(Date, FromDate, ToDate);

            if RecEntradaHoras.FindSet() then begin
                repeat
                    HorasDecimal := 0;
                    ProdOrder.Reset();
                    ProdOrder.SetRange("No.", RecEntradaHoras."Production Order");
                    if ProdOrder.FindFirst() then begin
                        if TempLotInfo.GET(RecEntradaHoras."Item", ProdOrder."Lot No.", RecEntradaHoras."Work Center") then begin
                            HorasDecimal := RecEntradaHoras.Horas + ((RecEntradaHoras.Minutos / 0.6) / 100);
                            TempLotInfo.Quantity += HorasDecimal;
                            TempLotInfo.Modify();
                        end
                        else begin
                            TempLotInfo.Init();
                            //EN CAMPO VARIANTE PONDREMOS EL LOTE, EN CAMPO LOTE PONDREMOS LA SECCION
                            TempLotInfo."Item No." := RecEntradaHoras."Item";
                            TempLotInfo."Variant Code" := RecEntradaHoras."Batch No";
                            TempLotInfo."Lot No." := RecEntradaHoras."Work Center";
                            HorasDecimal := RecEntradaHoras.Horas + ((RecEntradaHoras.Minutos / 0.6) / 100);
                            TempLotInfo.Quantity := HorasDecimal;
                            //ITEM DESCRIPTION
                            RecItem.Reset();
                            if RecItem.Get(RecEntradaHoras."Item") then
                                TempLotInfo.Description := RecItem.Description;
                            TempLotInfo.Insert();
                        end;
                    end;
                until RecEntradaHoras.Next() = 0;
            end;
        end;
    end;


    local procedure CalculoMes(): Integer
    begin
        if FiltroMes = FiltroMes::January then
            exit(1);
        if FiltroMes = FiltroMes::February then
            exit(2);
        if FiltroMes = FiltroMes::March then
            exit(3);
        if FiltroMes = FiltroMes::April then
            exit(4);
        if FiltroMes = FiltroMes::May then
            exit(5);
        if FiltroMes = FiltroMes::June then
            exit(6);
        if FiltroMes = FiltroMes::July then
            exit(7);
        if FiltroMes = FiltroMes::August then
            exit(8);
        if FiltroMes = FiltroMes::September then
            exit(9);
        if FiltroMes = FiltroMes::October then
            exit(10);
        if FiltroMes = FiltroMes::November then
            exit(11);
        if FiltroMes = FiltroMes::December then
            exit(12);
    end;
}
