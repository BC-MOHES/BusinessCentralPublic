page 50304 "Resumen Costes Mes"
{
    // 004 29/10/18 MOEHS VCC: creación informe.

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Resumen Costes Mes";
    SourceTableTemporary = true;
    UsageCategory = Lists;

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
            group("Totales")
            {
                field("Precio total:"; g_PrecioTotal)
                {
                    ApplicationArea = All;
                }
                field("Horas totales:"; g_HorasTotales)
                {
                    ApplicationArea = All;
                }
                field("DQO total:"; g_DQOTotal)
                {
                    ApplicationArea = All;
                }
                field("Residuos totales:"; g_ResiduosTotales)
                {
                    ApplicationArea = All;
                }
            }
            repeater(Group)
            {
                field("Código"; "Código")
                {
                    ApplicationArea = All;
                }
                field(Descripcion; Descripcion)
                {
                    ApplicationArea = All;
                }
                field(Precio; Precio)
                {
                    ApplicationArea = All;
                }
                field(Horas; Horas)
                {
                    ApplicationArea = All;
                }
                field(DQO; DQO)
                {
                    ApplicationArea = All;
                }
                field(Residuos; Residuos)
                {
                    ApplicationArea = All;
                }
                field(Lotes; Lotes)
                {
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

                trigger OnAction()
                var
                    VarTempEnv: Record "Temporal Envases" temporary;
                    VarLinPacking: Record "Lineas Pre-Packing List";
                    VarCabPacking: Record "Cab. Pre-Packing List";
                    VarPedido: Record "Sales Header";
                    TipoEnvase: Record "Tipos de Envase";
                    Filtros: Page "Fecha Retest";
                    Espana: Boolean;

                    MonthFilt: Enum "Recurrence - Month";
                    YearFilt: Integer;
                    FromDate: Date;
                    ToDate: Date;
                    ItemLedgEntry: Record "Item Ledger Entry";
                    LotesTotales: Text[2048];
                    VarTempResumenCoste: Record "Resumen Costes Mes" temporary;
                    ProductionOrder: Record "Production Order";
                    ProductionOrderLine: Record "Prod. Order Line";
                    Item: Record Item;
                    Valoracion: Option "PMIS","PMP","Last purchase price";
                    CapacityLedgEntry: Record "Capacity Ledger Entry";
                    RecHoras: Decimal;
                begin
                    g_PrecioTotal := 0;
                    g_HorasTotales := 0;
                    g_DQOTotal := 0;
                    g_ResiduosTotales := 0;
                    g_Usuario := UserId;
                    g_Empresa := CompanyName;
                    g_FechaEjecucion := Today;
                    Rec.DeleteAll();
                    Filtros.SetVisibilityResumenCostesMes();
                    filtros.SetVisibilityValoracion();
                    if Filtros.RunModal() = Action::OK then begin
                        MonthFilt := Filtros.GetMonth();
                        YearFilt := Filtros.GetYear();
                        Valoracion := Filtros.GetValoracion();

                        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
                        ToDate := CalcDate('<CM>', FromDate);
                        if MonthFilt.AsInteger() = 0 then
                            Error('Hay que seleccionar el mes');

                        //FILTRAR MOVIMIENTOS
                        ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
                        ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                ProductionOrder.Reset();
                                ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
                                ProductionOrder.SetRange("No.", ItemLedgEntry."Document No.");
                                ProductionOrder.SetRange("Order Structure Type", ProductionOrder."Order Structure Type"::"Manufacturing Structure");
                                if ProductionOrder.FindFirst() then begin
                                    if VarTempResumenCoste.Get(ProductionOrder."Source No.") then begin

                                        if not VarTempResumenCoste.Lotes.Contains(ProductionOrder."Lot No.") then begin
                                            //SUMATORIO DE HORAS, RESIDUOS Y LOTES
                                            RecHoras := 0;
                                            //CÁLCULO DE LAS HORAS
                                            CapacityLedgEntry.Reset();
                                            CapacityLedgEntry.SetRange("Document No.", ProductionOrder."No.");
                                            if CapacityLedgEntry.FindSet() then begin
                                                repeat
                                                    RecHoras := CapacityLedgEntry.Quantity;
                                                until CapacityLedgEntry.Next() = 0;
                                                VarTempResumenCoste.Horas := VarTempResumenCoste.Horas + RecHoras;
                                                g_HorasTotales := g_HorasTotales + RecHoras;
                                            end;

                                            //CÁLCULO DE LOTES
                                            VarTempResumenCoste.Lotes := VarTempResumenCoste.Lotes + ' ' + ProductionOrder."Lot No.";

                                            VarTempResumenCoste.Modify();
                                        end;
                                    end
                                    else begin
                                        VarTempResumenCoste.Reset();
                                        VarTempResumenCoste.Init();
                                        VarTempResumenCoste."Código" := ProductionOrder."Source No.";
                                        VarTempResumenCoste.Descripcion := ProductionOrder.Description;
                                        Item.Reset();
                                        if Item.Get(ProductionOrder."Source No.") then begin
                                            if Valoracion = Valoracion::PMP then begin
                                                VarTempResumenCoste.Precio := Item.PMP;
                                                g_PrecioTotal := g_PrecioTotal + Item.PMP;
                                            end;
                                            if Valoracion = Valoracion::PMIS then begin
                                                VarTempResumenCoste.Precio := Item.PMIS;
                                                g_PrecioTotal := g_PrecioTotal + Item.PMIS;
                                            end;
                                            if Valoracion = Valoracion::"Last purchase price" then begin
                                                VarTempResumenCoste.Precio := Item."Last Direct Cost";
                                                g_PrecioTotal := g_PrecioTotal + Item."Last Direct Cost";
                                            end;
                                            VarTempResumenCoste.DQO := Item."DQO Coefficient";
                                        end;
                                        //CÁLCULO DE LAS HORAS
                                        RecHoras := 0;
                                        CapacityLedgEntry.Reset();
                                        CapacityLedgEntry.SetRange("Document No.", ProductionOrder."No.");
                                        if CapacityLedgEntry.FindSet() then begin
                                            repeat
                                                RecHoras := CapacityLedgEntry.Quantity;
                                            until CapacityLedgEntry.Next() = 0;
                                            VarTempResumenCoste.Horas := RecHoras;
                                            g_HorasTotales := g_HorasTotales + RecHoras;
                                        end;

                                        //CÁLCULO DE LOTES
                                        VarTempResumenCoste.Lotes := ProductionOrder."Lot No.";

                                        //CÁLCULO DE RESIDUOS

                                        VarTempResumenCoste.Insert();

                                    end;
                                end;

                            until ItemLedgEntry.Next() = 0;
                        end;
                    end;

                    VarTempResumenCoste.Reset();
                    if VarTempResumenCoste.FindSet() then begin
                        repeat
                            Rec.TransferFields(VarTempResumenCoste);
                            Rec.Insert();
                        until VarTempResumenCoste.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        g_PrecioTotal: Decimal;
        g_HorasTotales: Decimal;
        g_DQOTotal: Decimal;
        g_ResiduosTotales: Decimal;
        g_Empresa: Text[100];
        g_TipoValoracion: Text[100];
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];
}