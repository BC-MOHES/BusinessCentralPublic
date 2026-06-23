page 50313 "Analisis margen industrial"
{
    Caption = 'Analisis margen industrial';
    SourceTable = "Temp informes OP";
    SourceTableTemporary = true;
    UsageCategory = Lists;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;



    layout
    {
        area(content)
        {
            field("Empresa:"; g_Empresa)
            {
                ApplicationArea = All;
            }
            field("Usuario:"; g_Usuario)
            {
                ApplicationArea = All;
            }
            field("Fecha ejecucion:"; g_FechaEjecucion)
            {
                ApplicationArea = All;
            }

            field("Filtro fecha:"; StrSubstNo('%1 %2', g_MesFilt, format(g_AnoFilt)))
            {
                ApplicationArea = All;
            }
            field("Filtro Interco:"; StrSubstNo('%1', FiltroInterco))
            {
                ApplicationArea = All;
            }
            group("Totales")
            {
                field("Valor Ventas:"; g_decTotalValorVentas)
                {
                    ApplicationArea = All;
                    Caption = 'Valor ventas';
                }
                field("Valor Coste:"; g_decTotalValorCoste)
                {
                    ApplicationArea = All;
                    Caption = 'Valor coste';
                }
                field(g_decPor1; g_decPor1)
                {
                    ApplicationArea = All;
                    Caption = '%';
                }
                field(g_decMargenTotal; g_decMargenTotal)
                {
                    ApplicationArea = All;
                    Caption = 'Margen total';
                }
                field(g_decPor2; g_decPor2)
                {
                    ApplicationArea = All;
                    Caption = '%';
                }



            }
            repeater(General)
            {
                field(Item; Item)
                {
                    Caption = 'Código';
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Caption = 'Producto';
                    ApplicationArea = All;
                }
                field(Dec1; Dec1)
                {
                    Caption = 'Kg. Venta';
                    ApplicationArea = All;
                }
                field(Dec2; Dec2)
                {
                    Caption = 'Prc. Venta';
                    ApplicationArea = All;
                }
                field(Dec3; Dec3)
                {
                    Caption = 'Valor Ventas';
                    ApplicationArea = All;
                }
                field(Dec4; Dec4)
                {
                    Caption = 'Prc. Coste';
                    ApplicationArea = All;
                }
                field(Dec5; Dec5)
                {
                    Caption = 'Valor Coste';
                    ApplicationArea = All;
                }
                field(Dec6; Dec6)
                {
                    Caption = '%';
                    ApplicationArea = All;
                }
                field(Dec7; Dec7)
                {
                    Caption = 'Margen Unit.';
                    ApplicationArea = All;
                }
                field(Dec8; Dec8)
                {
                    Caption = 'Margen Total';
                    ApplicationArea = All;
                }
                field(Dec9; Dec9)
                {
                    Caption = '%';
                    ApplicationArea = All;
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
                Visible = false;


                trigger OnAction()
                var
                    VarTemp: Record "Temp informes OP" temporary;
                    FromDate: date;
                    ToDate: date;
                    ItemLedgEntry2: Record "Item Ledger Entry";


                    MonthFilt: Enum "Recurrence - Month";
                    YearFilt: Integer;
                    ValueLedgEntry: Record "Value Entry";
                    LotesTotales: Text[2048];
                    Item: Record Item;
                    Valoracion: Option "PMIS","PMP","Last purchase price";
                    Filtros: Page "Fecha Retest";
                    UOM: Record "Item Unit of Measure";
                    customer: record customer;

                begin

                    g_decTotalValorVentas := 0;
                    g_decTotalKGVentas := 0;
                    g_decTotalValorCoste := 0;
                    g_decMargenTotal := 0;
                    g_decPor1 := 0;
                    g_decPor2 := 0;

                    g_Usuario := UserId;
                    g_Empresa := CompanyName;
                    g_FechaEjecucion := Today;
                    Rec.DeleteAll();


                    // Pablo
                    Filtros.SetVisibilityResumenCostesMes();
                    filtros.SetVisibilityInterco();
                    filtros.SetVisibilityValoracion();
                    if Filtros.RunModal() = Action::OK then begin
                        MonthFilt := Filtros.GetMonth();
                        YearFilt := Filtros.GetYear();
                        Valoracion := Filtros.GetValoracion();
                        g_MesFilt := MonthFilt;
                        g_AnoFilt := YearFilt;
                        FiltroInterco := Filtros.GetInterco();


                        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
                        ToDate := CalcDate('<CM>', FromDate);
                        FromDate := DMY2Date(1, 1, YearFilt);
                        if MonthFilt.AsInteger() = 0 then
                            Error('Hay que seleccionar el mes');



                        customer.reset;
                        if FiltroInterco = FiltroInterco::Interco then
                            customer.setrange(Intercompany, true);
                        if FiltroInterco = FiltroInterco::"No Interco" then
                            customer.setrange(Intercompany, false);
                        if customer.findset then begin
                            repeat
                                //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
                                //CONSUMOS Y SALIDAS
                                ValueLedgEntry.RESET;
                                ValueLedgEntry.setrange("Item Ledger Entry Type", ValueLedgEntry."Item Ledger Entry Type"::Sale);
                                ValueLedgEntry.setfilter("Document Type", '%1|%2', ValueLedgEntry."Document Type"::"Sales Invoice", ValueLedgEntry."Document Type"::"Sales Credit Memo");
                                ValueLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                                ValueLedgEntry.setrange("Source No.", customer."No.");
                                if ValueLedgEntry.FindSet() then begin
                                    repeat
                                        ItemLedgEntry2.get(ValueLedgEntry."Item Ledger Entry No.");
                                        if not VarTemp.GET(ValueLedgEntry."Item No.", '') THEN begin
                                            VarTemp.init;
                                            VarTemp.Item := ValueLedgEntry."Item No.";
                                            VarTemp.Description := ValueLedgEntry.Description;
                                            If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    VarTemp.Dec1 := -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure")
                                                else
                                                    VarTemp.Dec1 := -(ValueLedgEntry."Invoiced Quantity");
                                            end else
                                                VarTemp.Dec1 := -ValueLedgEntry."Invoiced Quantity";

                                            VarTemp.dec3 := ValueLedgEntry."Sales Amount (Actual)";
                                            VarTemp.insert;

                                        end else begin
                                            If ItemLedgEntry2."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry2."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    VarTemp.Dec1 += -(ValueLedgEntry."Invoiced Quantity" / UOM."Qty. per Unit of Measure")
                                                else
                                                    VarTemp.Dec1 += -(ValueLedgEntry."Invoiced Quantity");
                                            end else
                                                VarTemp.Dec1 += -ValueLedgEntry."Invoiced Quantity";
                                            VarTemp.dec3 += ValueLedgEntry."Sales Amount (Actual)";
                                            VarTemp.Modify();
                                        end;
                                    until ValueLedgEntry.Next() = 0;

                                end;
                            until customer.next = 0;
                        end;

                    end;

                    VarTemp.Reset();
                    if VarTemp.FindSet() then begin
                        repeat
                            Rec.TransferFields(VarTemp);
                            Rec.Insert();

                            //KILOS VALOR
                            Item.Reset();
                            if Item.Get(VarTemp.Item) then begin
                                if Valoracion = Valoracion::PMIS then begin
                                    rec.dec4 := Item.PMIS;
                                    rec.dec5 := Rec.dec1 * Item.PMIS;
                                end;
                                if Valoracion = Valoracion::PMP then begin
                                    rec.dec4 := Item.PMP;
                                    rec.dec5 := Rec.dec1 * Item.PMP;
                                end;
                                if Valoracion = Valoracion::"Last purchase price" then begin
                                    rec.dec4 := Item."Standard cost Moehs";
                                    rec.dec5 := Rec.dec1 * Item."Standard cost Moehs";
                                end;

                                //DQO
                                if rec.Dec1 <> 0 then
                                    REC.dec2 := REC.dec3 / rec.dec1
                                else
                                    rec.dec2 := 0;

                            end;
                            Rec.Description := item.Description;
                            if rec.Dec2 <> 0 then
                                Rec.Dec6 := round((rec.Dec4 / rec.Dec2) * 100)
                            else
                                Rec.dec6 := 0;
                            rec.Dec7 := rec.dec2 - rec.dec4;
                            rec.Dec8 := rec.Dec3 - rec.dec5;
                            rec.dec9 := 100 - rec.dec6;
                            Rec.Modify();

                            g_decTotalValorVentas += rec.Dec3;
                            g_decTotalKGVentas += rec.Dec1;
                            g_decTotalValorCoste += rec.dec5;


                        until VarTemp.Next() = 0;
                    end;

                    IF g_decTotalValorVentas <> 0 THEN
                        g_decPor1 := Round((g_decTotalValorCoste / g_decTotalValorVentas) * 100)
                    ELSE
                        g_decPor1 := 0;
                    g_decMargenTotal := g_decTotalValorVentas - g_decTotalValorCoste;
                    g_decPor2 := 100 - g_decPor1;
                end;
            }
            action("CalcularDatos")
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
                    cduCostesMoehs: Codeunit FuncionesCostesMOEHS;
                    recTempAnalisisMargen: Record "Temp informes OP" temporary;
                begin

                    cduCostesMoehs.AnalisisMargenIndustrial(recTempAnalisisMargen, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion, FiltroInterco, g_decTotalKGVentas, g_decTotalValorVentas, g_decTotalValorCoste, g_decMargenTotal, g_decPor1, g_decPor2);
                    REC.DeleteAll();
                    recTempAnalisisMargen.RESET;
                    IF recTempAnalisisMargen.FindFirst() THEN begin
                        repeat
                            REC.TransferFields(recTempAnalisisMargen);
                            REC.INSERT;
                        UNTIL recTempAnalisisMargen.NEXT = 0;
                    END;
                END;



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
                Visible = false;

                trigger OnAction()
                var
                    Text001: Label 'The report cannot be generated if there is no data';
                    ReportAnalisisMargenIndustrial: Report "Analisis Margen Industrial";
                begin
                    if g_Usuario <> '' then begin
                        ReportAnalisisMargenIndustrial.SetFilters(g_MesFilt, g_AnoFilt, g_TipoValoracion, FiltroInterco);
                        ReportAnalisisMargenIndustrial.Run();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }
            action("PrintNew")
            {
                ApplicationArea = All;
                Caption = 'Print New';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    Text001: Label 'The report cannot be generated if there is no data';
                    ReporEjecutar: Report "Analisis Margen Industrial";

                begin
                    if not rec.IsEmpty then begin
                        //LLAMAR A PROCEDIMIENTO DEL REPORT PARA RELLENAR REC TEMPORAL ALLÍ Y LUEGO EJECUTAR REPORT
                        ReporEjecutar.RellenarDatos(Rec, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion, FiltroInterco, g_decTotalKGVentas, g_decTotalValorVentas, g_decTotalValorCoste, g_decMargenTotal, g_decPor1, g_decPor2);
                        ReporEjecutar.RunModal();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }
        }
    }

    var
        g_decTotalValorVentas: decimal;
        g_decTotalKGVentas: decimal;
        g_decTotalValorCoste: decimal;
        g_decPor1: decimal;

        g_decMargenTotal: decimal;
        g_decPor2: decimal;
        g_Empresa: Text[100];
        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;
        FiltroInterco: Option "Todas","Interco","No Interco";





}