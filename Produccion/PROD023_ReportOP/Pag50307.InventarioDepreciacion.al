page 50307 "Inventario depreciacion"
{
    Caption = 'Inventario depreciacion';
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
            group(Totales)
            {
                part("Resumen"; SubpageTotalesDepreciation)
                {
                    // Filter on the sales orders that relate to the customer in the card page.                    
                    ApplicationArea = all;
                    Editable = false;
                }
            }
            repeater(General)
            {
                field(Item; Item)
                {
                    Caption = 'Producto';
                    ApplicationArea = All;
                }
                field("Descripción"; Description)
                {
                    Caption = 'Descripción';
                    ApplicationArea = All;
                }
                field("Nº lote"; OP)
                {
                    Caption = 'Nº Lote';
                    ApplicationArea = All;
                }
                field(Entrada; "Ending Date")
                {
                    Caption = 'Entrada';
                    ApplicationArea = All;
                }
                field(Precio; Dec1)
                {
                    Caption = 'Precio';
                    ApplicationArea = All;
                }
                field("% Deval."; Dec2)
                {
                    ApplicationArea = All;
                    Caption = '% Deval.';
                }
                field(Stock; Dec3)
                {
                    ApplicationArea = All;
                    Caption = 'Stock';
                }
                field(Valor; Dec4)
                {
                    ApplicationArea = All;
                    Caption = 'Valor';
                }
                field(Depreciacion; Dec5)
                {
                    Caption = 'Depreciacion';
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
                    ProductionOrderl: Record "Production Order";
                    ProductionOrderTemp: record "Production Order" temporary;
                    recItem: record Item;
                    MonthFilt: Enum "Recurrence - Month";
                    YearFilt: Integer;
                    ItemLedgEntry: Record "Item Ledger Entry";
                    UOM: record "Item Unit of Measure";
                    Filtros: Page "Fecha Retest";
                    Valoracion: Option "PMIS","PMP","Last purchase price";
                    ItemType: Option " ","MP","PA/PI";
                    DepreciationSetup: record "Depreciation setup";
                    DifMeses: integer;
                    DifAno: integer;
                    TempDepreciation: record 50117;
                    SignosDepreciacion: Text;

                begin

                    g_Usuario := UserId;
                    g_Empresa := CompanyName;
                    g_FechaEjecucion := WorkDate();
                    Rec.DeleteAll();

                    Filtros.SetVisibilityResumenCostesMes();
                    filtros.SetVisibilityClasif();
                    filtros.SetVisibilityValoracion();
                    if Filtros.RunModal() = Action::OK then begin
                        MonthFilt := Filtros.GetMonth();
                        YearFilt := Filtros.GetYear();
                        Valoracion := Filtros.GetValoracion();
                        ItemType := Filtros.GetItemType();
                        g_MesFilt := MonthFilt;
                        g_AnoFilt := YearFilt;
                        g_TipoValoracion := Valoracion;
                        g_ItemType := ItemType;


                        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
                        ToDate := CalcDate('<CM>', FromDate);
                        FromDate := DMY2Date(1, 1, YearFilt);
                        if MonthFilt.AsInteger() = 0 then
                            Error('Hay que seleccionar el mes');

                        //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
                        //CONSUMOS Y SALIDAS
                        ItemLedgEntry.RESET;
                        ItemLedgEntry.setrange(Open, true);
                        ItemLedgEntry.setfilter("Posting Date", '<>%1', 0D);
                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                recitem.get(ItemLedgEntry."Item No.");
                                if ItemType = ItemType::" " then begin
                                    if (recitem."Clasificación" = recItem."Clasificación"::MP) or (recitem."Clasificación" = recItem."Clasificación"::PA)
                                    or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                                        if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                            VarTemp.Init();
                                            VarTemp.Item := ItemLedgEntry."Item No.";
                                            VarTemp.Description := recItem.Description;
                                            VarTemp.OP := ItemLedgEntry."Lot No.";
                                            VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                            end else
                                                VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                            VarTemp.Insert();
                                        end else begin
                                            If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                UOM.Reset();
                                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                UOM.SetRange(Code, 'KG');
                                                if UOM.FindFirst() then
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                            end else
                                                VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                            if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                            VarTemp.Modify();
                                        end;
                                    end;
                                end
                                else begin
                                    if ItemType = ItemType::MP then begin
                                        if (recitem."Clasificación" = recItem."Clasificación"::MP) then begin
                                            if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                                VarTemp.Init();
                                                VarTemp.Item := ItemLedgEntry."Item No.";
                                                VarTemp.Description := recItem.Description;
                                                VarTemp.OP := ItemLedgEntry."Lot No.";
                                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                end else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                                VarTemp.Insert();
                                            end else begin
                                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                end else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                                VarTemp.Modify();
                                            end;
                                        end;
                                    end
                                    else begin
                                        if (recitem."Clasificación" = recItem."Clasificación"::PA) or (recitem."Clasificación" = recItem."Clasificación"::PI) then begin
                                            if not VarTemp.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Lot No.") then begin
                                                VarTemp.Init();
                                                VarTemp.Item := ItemLedgEntry."Item No.";
                                                VarTemp.Description := recItem.Description;
                                                VarTemp.OP := ItemLedgEntry."Lot No.";
                                                VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                end else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;



                                                VarTemp.Insert();
                                            end else begin
                                                If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                                                    UOM.Reset();
                                                    UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                                    UOM.SetRange(Code, 'KG');
                                                    if UOM.FindFirst() then
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                                    else
                                                        VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                end else
                                                    VarTemp.Dec3 += ItemLedgEntry.Quantity;
                                                if ItemLedgEntry."Posting Date" > VarTemp."Ending Date" then
                                                    VarTemp."Ending Date" := ItemLedgEntry."Posting Date";
                                                VarTemp.Modify();
                                            end;
                                        end;
                                    end;
                                end;
                            until ItemLedgEntry.Next() = 0;
                        end;

                    end;

                    //totales depreciación
                    TempDepreciation.reset;
                    TempDepreciation.deleteall;

                    DepreciationSetup.reset;
                    //FILTROS PARA SELECCIONAR TODO, MP O PA/PI
                    if ItemType = ItemType::MP then
                        DepreciationSetup.SetRange(Type, DepreciationSetup.Type::MP);
                    if ItemType = ItemType::"PA/PI" then
                        DepreciationSetup.SetRange(Type, DepreciationSetup.Type::PA);
                    if DepreciationSetup.FindFirst() then begin
                        repeat
                            TempDepreciation.init;
                            TempDepreciation.Type := DepreciationSetup.Type;
                            TempDepreciation.Months := DepreciationSetup.Months;
                            TempDepreciation.Depreciation := DepreciationSetup.Depreciation;
                            if DepreciationSetup.Depreciation = 100 then
                                SignosDepreciacion := '> '
                            else
                                SignosDepreciacion := '<= ';
                            TempDepreciation.TextoDepreciation := '(' + format(DepreciationSetup.Type) + ') - ' + format(DepreciationSetup.Depreciation) + ' % ' + SignosDepreciacion + format(DepreciationSetup.Months) + ' meses ...:';
                            TempDepreciation.insert;
                        until DepreciationSetup.next = 0;
                    end;


                    VarTemp.Reset();
                    if VarTemp.FindSet() then begin
                        repeat
                            Rec.TransferFields(VarTemp);
                            Rec.Insert();

                            //KILOS VALOR                            
                            if recItem.Get(VarTemp.Item) then begin
                                if Valoracion = Valoracion::PMIS then begin
                                    rec.Dec1 := recItem.PMIS;
                                    rec.Dec4 := Rec.dec3 * recItem.PMIS;
                                end;
                                if Valoracion = Valoracion::PMP then begin
                                    rec.Dec1 := recItem.PMP;
                                    rec.Dec4 := Rec.dec3 * recItem.PMP;
                                end;

                                if Valoracion = Valoracion::"Last purchase price" then begin
                                    rec.Dec1 := recItem."Standard cost Moehs";
                                    rec.dec4 := Rec.dec3 * recItem."Standard cost Moehs";
                                end;

                            end;

                            DifMeses := Date2DMY(WorkDate(), 2) - Date2DMY(rec."Ending Date", 2);
                            DifAno := Date2DMY(WorkDate(), 3) - Date2DMY(rec."Ending Date", 3);
                            DifMeses += DifAno * 12;

                            DepreciationSetup.reset;
                            recItem.Get(VarTemp.Item);
                            if recItem."Clasificación" = recItem."Clasificación"::MP THEN
                                DepreciationSetup.setrange(Type, DepreciationSetup.Type::MP)
                            else
                                DepreciationSetup.setrange(Type, DepreciationSetup.Type::PA);
                            DepreciationSetup.setfilter(Months, '<%1', DifMeses);
                            if DepreciationSetup.FindLast() then begin
                                rec.Dec2 := DepreciationSetup.Depreciation;
                            end;
                            if rec.dec2 <> 0 then begin
                                rec.Dec5 := (rec.dec4 * rec.Dec2) / 100;
                            end;
                            Rec.Modify();

                            TempDepreciation.get(DepreciationSetup.Type, DepreciationSetup.Months);
                            TempDepreciation.Dec1 += rec.dec4;
                            TempDepreciation.dec3 += rec.dec5;
                            TempDepreciation.dec2 := TempDepreciation.dec1 - TempDepreciation.dec3;
                            TempDepreciation.Modify();
                        until VarTemp.Next() = 0;
                    end;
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
                    recTempInvetarioDepr: Record "Temp informes OP" temporary;
                begin

                    cduCostesMoehs.InventarioDepreciacion(recTempInvetarioDepr, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
                    REC.DeleteAll();
                    recTempInvetarioDepr.RESET;
                    IF recTempInvetarioDepr.FindFirst() THEN begin
                        repeat
                            REC.TransferFields(recTempInvetarioDepr);
                            REC.INSERT;
                        UNTIL recTempInvetarioDepr.NEXT = 0;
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
                    ReportMesEnCursoOP: Report "Inventario Depreciacion";
                begin
                    if g_Usuario <> '' then begin
                        ReportMesEnCursoOP.SetFilters(g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
                        ReportMesEnCursoOP.Run();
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
                    ReporEjecutar: Report "Inventario Depreciacion";

                begin
                    if not rec.IsEmpty then begin
                        //LLAMAR A PROCEDIMIENTO DEL REPORT PARA RELLENAR REC TEMPORAL ALLÍ Y LUEGO EJECUTAR REPORT
                        ReporEjecutar.RellenarDatos(Rec, g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);

                        ReporEjecutar.RunModal();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        TempDepreciation: record 50117;
    begin
        TempDepreciation.reset;
        TempDepreciation.deleteall;
    end;

    var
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

        g_Empresa: Text[100];
        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        g_ItemType: Option " ","MP","PA/PI";
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;





}