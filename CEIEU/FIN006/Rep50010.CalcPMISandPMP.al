report 50010 "Calc PMIS and PMP"
{
    //Q17729 --> Q15932 FIN006 
    ApplicationArea = All;
    Caption = 'Calc PMIS and PMP', Comment = 'Cálculo PMIS y PMP';
    UsageCategory = Tasks;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Item; Item)
        {
            trigger OnAfterGetRecord()
            begin

                if TypeFilt = TypeFilt::"PMIS" then begin
                    Quantity := 0;
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Item No.", Item."No.");
                    ItemLedgEntry.SetRange("Posting Date", DMY2Date(1, 1, Date2DMY(DateTo, 3)), DateTo);
                    //ItemLedgEntry.SetFilter("Posting Date", '..%1', DateTo);
                    //ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    //ItemLedgEntry.SetFilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetFilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
                    if ItemLedgEntry.FindSet() then
                        repeat
                            Amount += ABS(ItemLedgEntry."Cost Amount (Expected)") + ABS(ItemLedgEntry."Cost Amount (Actual)");
                            Quantity += ABS(ItemLedgEntry.Quantity);
                        until ItemLedgEntry.Next() = 0;
                    Item."PMIS date" := DateTo;
                    if (Quantity <> 0) then
                        Item.PMIS := (Amount / Quantity);
                    if item."Stock at January 1" <> 0 then
                        Item.PMIS += (Item."Valuation last year" / Item."Stock at January 1");
                    if (Date2DMY(DateTo, 1) = 31) and (Date2DMY(DateTo, 2) = 12) then begin
                        Item."PMIS last year" := Item.PMIS;
                        Item.CalcFields(Inventory);
                        Item."Stock at January 1" := Item.Inventory;
                    end;
                    Item.Modify();

                end;

                if TypeFilt = TypeFilt::"PMIS MOEHS" then begin
                    Quantity := 0;
                    Amount := 0;
                    // ItemLedgEntry.Reset();
                    // ItemLedgEntry.SetRange("Item No.", Item."No.");
                    // //ItemLedgEntry.SetRange("Posting Date", DMY2Date(1, 1, Date2DMY(DateTo, 3)), DateTo);
                    // ItemLedgEntry.SetFilter("Posting Date", '..%1', DateTo);
                    // ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
                    // //ItemLedgEntry.SetFilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::Output);
                    // ItemLedgEntry.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
                    // if ItemLedgEntry.FindSet() then
                    //     repeat
                    //         Amount += ABS(ItemLedgEntry."Cost Amount (Expected)") + ABS(ItemLedgEntry."Cost Amount (Actual)");
                    //         Quantity += ABS(ItemLedgEntry.Quantity);
                    //     until ItemLedgEntry.Next() = 0;

                    //Entradas Año

                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Item No.", Item."No.");
                    ItemLedgEntry.SetRange("Posting Date", DMY2Date(1, 1, Date2DMY(DateTo, 3)), DateTo);
                    ItemLedgEntry.SetFilter("Entry Type", '%1|%2|%3|%4', ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::"Negative Adjmt.");
                    ItemLedgEntry.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
                    if ItemLedgEntry.FindSet() then begin
                        repeat
                            If "Base Unit of Measure" = 'L' then begin
                                UOM.Reset();
                                UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    Quantity += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure"
                                else
                                    Quantity += ItemLedgEntry.Quantity;
                            end else
                                Quantity += ItemLedgEntry.Quantity;

                            Amount += ItemLedgEntry."Cost Amount (Expected)" + ItemLedgEntry."Cost Amount (Actual)";

                        until ItemLedgEntry.Next() = 0;
                    end;

                    Item."PMIS date" := DateTo;
                    ValLastYear := Item."Stock at January 1" * Item."PMP last year";
                    Val := Amount + ValLastYear;
                    StockActual := Item."Stock at January 1" + Quantity;
                    if StockActual <> 0 then
                        Item.PMIS := Val / StockActual;

                    if (Date2DMY(DateTo, 1) = 31) and (Date2DMY(DateTo, 2) = 12) then begin
                        Item."PMIS last year" := Item.PMIS;
                        Item.CalcFields(Inventory);
                        Item."Stock at January 1" := Item.Inventory;
                    end;
                    Item.Modify();

                end;

                if TypeFilt = TypeFilt::"PMP" then begin
                    Amount := 0;
                    Quantity := 0;
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Item No.", Item."No.");
                    ItemLedgEntry.SetRange("Posting Date", DateFrom, DateTo);
                    ItemLedgEntry.SetFilter("Entry Type", '%1|%2|%3', ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase, ItemLedgEntry."Entry Type"::Output);
                    ItemLedgEntry.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
                    if ItemLedgEntry.FindSet() then
                        repeat
                            Amount += ABS(ItemLedgEntry."Cost Amount (Expected)") + ABS(ItemLedgEntry."Cost Amount (Actual)");
                            Quantity += ABS(ItemLedgEntry.Quantity);
                        until ItemLedgEntry.Next() = 0;
                    Item."PMP date" := DateTo;
                    if (Quantity <> 0) then
                        Item.PMP := (Amount / Quantity)
                    else
                        Item.PMP := 0;
                    if (Date2DMY(DateTo, 1) = 31) and (Date2DMY(DateTo, 2) = 12) then begin
                        Item."PMP last year" := Item.PMP;
                        Item.CalcFields(Inventory);
                        Item."Stock at January 1" := Item.Inventory;
                        Item."Valuation last year" := Item."Stock at January 1" * Item."PMP last year";
                    end;
                    Item.Modify();
                end;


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
                    field(DateFrom; DateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'Date from', Comment = 'Fecha desde';
                        Enabled = Visibility;
                    }
                    field(DateTo; DateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'Date to', Comment = 'Fecha hasta';

                    }

                    field(TypeFilt; TypeFilt)
                    {
                        Caption = 'Valuation', Comment = 'Valoración';
                        OptionCaption = 'PMP,PMIS,PMIS MOEHS', Comment = 'PMP,PMIS,PMIS MOEHS';
                        ApplicationArea = All;
                        trigger OnValidate()
                        begin
                            if (TypeFilt = TypeFilt::"PMP") then
                                Visibility := true
                            else
                                Visibility := false;
                        end;
                    }

                }
            }
        }
        trigger OnOpenPage()
        var
            recAlmacenes: Record Location;
        begin
            Visibility := true;
            //DateFrom := CalcDate('-PM', WorkDate());
            //DateTo := CalcDate('PM', WorkDate());
            DateFrom := CalcDate('<-CM>', WorkDate());
            DateTo := CalcDate('<CM>', WorkDate());

            recAlmacenes.reset;
            recAlmacenes.SetRange(Inventariable, true);
            if recAlmacenes.FindFirst() then begin
                repeat
                    if FiltroAlmacen = '' then
                        FiltroAlmacen := recAlmacenes.Code
                    else
                        FiltroAlmacen += '|' + recAlmacenes.Code;
                until recAlmacenes.Next() = 0;
            end;
        end;

    }
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Amount: Decimal;
        Quantity: Decimal;
        TypeFilt: Option "PMP","PMIS","PMIS MOEHS";
        Visibility: Boolean;
        DateFrom: date;
        DateTo: Date;
        ValLastYear: Decimal;
        Val: Decimal;
        StockActual: Decimal;
        FiltroAlmacen: Text;
        UOM: record "Item Unit of Measure";

    procedure SetValoracion(VarType: Option "PMP","PMIS","PMIS MOEHS"; VarFechaInicio: Date; VarFechaFin: Date)
    begin
        TypeFilt := VarType;
        DateFrom := VarFechaInicio;
        DateTo := VarFechaFin;
    end;
}
