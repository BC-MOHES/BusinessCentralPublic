report 50186 "Inventario Productos"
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
                    field(MonthFilt; MonthFilt)
                    {
                        Caption = 'Month', Comment = 'Mes';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(YearFilt; YearFilt)
                    {
                        Caption = 'Year', Comment = 'Año';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(ValuationFilt; ValuationFilt)
                    {
                        Caption = 'Valuation', Comment = 'Valoración';
                        OptionCaption = 'PMIS,PMP,Last purchase price', Comment = 'PMIS,PMP,Precio última compra';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(ItemType; ItemType)
                    {
                        Caption = 'Item Classification';
                        OptionCaption = ',MP,PA/PI';
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
            }
        }


    }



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

        Valoracion := ValuationFilt;
        g_MesFilt := MonthFilt;
        g_AnoFilt := YearFilt;
        g_TipoValoracion := Valoracion;
        g_ItemType := ItemType;

        "Temp informes OP".DeleteAll();





        if g_ItemType = g_ItemType::" " then
            error('Debe seleccionar tipo producto MP o PA/PI');

        FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
        ToDate := CalcDate('<CM>', FromDate);
        FromDateAño := DMY2Date(1, 1, YearFilt);
        if MonthFilt.AsInteger() = 0 then
            Error('Hay que seleccionar el mes');

        recItem.reset;
        if g_ItemType = g_ItemType::MP then
            recItem.setrange("Clasificación", recItem."Clasificación"::MP);
        if g_ItemType = g_ItemType::"PA/PI" then
            recItem.setfilter("Clasificación", '%1|%2', recItem."Clasificación"::PA, recItem."Clasificación"::PI);
        if recItem.FindFirst() then begin
            repeat
                VarTemp.Init();
                VarTemp.Item := recItem."No.";
                VarTemp.Description := recItem.Description;
                VarTemp.insert;

                // ItemLedgEntry.RESET;
                // ItemLedgEntry.SetRange("Item No.", recItem."No.");
                // ItemLedgEntry.setrange(Open, true);
                // if ItemLedgEntry.FindSet() then begin
                //     repeat
                //         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                //             UOM.Reset();
                //             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                //             UOM.SetRange(Code, 'KG');
                //             if UOM.FindFirst() then
                //                 VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity" / UOM."Qty. per Unit of Measure";
                //         end else
                //             VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity";
                //     until ItemLedgEntry.Next = 0;
                // end;

                //stock a fecha

                recitem.Setfilter("Date Filter", '..%1', CALCDATE('-1D', ToDate));
                recItem.CalcFields("Net Change");
                VarTemp.Dec1 := recItem."Net Change";
                If recitem."Base Unit of Measure" = 'L' then begin
                    UOM.Reset();
                    UOM.SetRange("Item No.", recItem."No.");
                    UOM.SetRange(Code, 'KG');
                    if UOM.FindFirst() then
                        VarTemp.dec1 := VarTemp.Dec1 / UOM."Qty. per Unit of Measure";
                end;


                //KILOS VALOR                            

                if Valoracion = Valoracion::PMIS then begin
                    VarTemp.Dec2 := recItem.PMIS;
                    VarTemp.Dec3 := VarTemp.dec1 * recItem.PMIS;
                end;
                if Valoracion = Valoracion::PMP then begin
                    VarTemp.Dec2 := recItem.PMP;
                    VarTemp.Dec3 := VarTemp.dec1 * recItem.PMP;
                end;

                if Valoracion = Valoracion::"Last purchase price" then begin
                    VarTemp.Dec2 := recItem."Standard cost Moehs";
                    VarTemp.Dec3 := VarTemp.dec1 * recItem."Standard cost Moehs";
                end;

                //stock inicial
                recitem.Setfilter("Date Filter", '..%1', CALCDATE('-1D', "FromDateAño"));
                recItem.CalcFields("Net Change");
                VarTemp.Dec4 := recItem."Net Change";
                If recitem."Base Unit of Measure" = 'L' then begin
                    UOM.Reset();
                    UOM.SetRange("Item No.", recItem."No.");
                    UOM.SetRange(Code, 'KG');
                    if UOM.FindFirst() then
                        VarTemp.dec4 := VarTemp.Dec4 / UOM."Qty. per Unit of Measure";
                end;

                //entradas mes
                ItemLedgEntry.Reset();
                if g_ItemType = g_ItemType::MP then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                if g_ItemType = g_ItemType::"PA/PI" then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec5 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec5 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //entradas año
                ItemLedgEntry.Reset();
                if g_ItemType = g_ItemType::MP then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                if g_ItemType = g_ItemType::"PA/PI" then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::"Positive Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec6 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec6 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //salidas mes
                ItemLedgEntry.Reset();
                if g_ItemType = g_ItemType::MP then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::"Negative Adjmt.", ItemLedgEntry."Entry Type"::Sale);
                if g_ItemType = g_ItemType::"PA/PI" then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Sale, ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec7 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec7 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                //salidas año
                ItemLedgEntry.Reset();
                if g_ItemType = g_ItemType::MP then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::"Negative Adjmt.", ItemLedgEntry."Entry Type"::Sale);
                if g_ItemType = g_ItemType::"PA/PI" then
                    ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Sale, ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                ItemLedgEntry.SetRange("Item No.", recItem."No.");
                ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
                if ItemLedgEntry.FindSet() then begin
                    repeat
                        If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
                            UOM.Reset();
                            UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                            UOM.SetRange(Code, 'KG');
                            if UOM.FindFirst() then
                                VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                            else
                                VarTemp.dec8 += ItemLedgEntry.Quantity;
                        end
                        else
                            VarTemp.dec8 += ItemLedgEntry.Quantity;

                    until ItemLedgEntry.Next() = 0;
                end;

                VarTemp.modify;

            until recItem.next = 0;
        end;

        VarTemp.Reset();
        if VarTemp.FindSet() then begin
            repeat
                "Temp informes OP".TransferFields(VarTemp);
                "Temp informes OP".Insert();
                "Temp informes OP".dec7 := abs("Temp informes OP".dec7);
                "Temp informes OP".dec8 := abs("Temp informes OP".dec8);
                "Temp informes OP".Modify();
            until VarTemp.Next() = 0;
        end;
    end;
}