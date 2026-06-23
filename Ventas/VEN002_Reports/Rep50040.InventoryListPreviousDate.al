report 50040 "Inventory List previous date"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ventas/VEN002_Reports/InventoryListPreviousDate.rdl';
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Inventory List previous date';

    dataset
    {
        dataitem(Item; 27)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Inventory Posting Group", "Statistics Group";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(AsOfValuationDate; STRSUBSTNO(Text000, FORMAT(ValuationDate)))
            {
            }
            column(No_Item; "No.")
            {
            }
            column(Description_Item; Description)
            {
            }
            column(TotalCost; ResultForTotalCost)
            {
                AutoFormatType = 1;
            }
            column(UM; Item."Base Unit of Measure")
            {
            }
            dataitem(DataItem2; 2000000026)
            {
                DataItemTableView = SORTING(Number)
                                    WHERE(Number = FILTER(= 0));
                column(AvgCost; ResultForAvgCost)
                {
                    AutoFormatType = 2;
                }
                column(RemainingQty; ResultForRemainingQty)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(UnitCost1; ResultForUnitCost[1])
                {
                    AutoFormatType = 2;
                }
                column(UnitCost2; ResultForUnitCost[2])
                {
                    AutoFormatType = 2;
                }
                column(UnitCost3; ResultForUnitCost[3])
                {
                    AutoFormatType = 2;
                }
                column(UnitCost4; ResultForUnitCost[4])
                {
                    AutoFormatType = 2;
                }
                column(UnitCost5; ResultForUnitCost[5])
                {
                    AutoFormatType = 2;
                }
                column(TotalCostTotal1; ResultForTotalCostTotal[1])
                {
                    AutoFormatType = 1;
                }
                column(TotalCostTotal2; ResultForTotalCostTotal[2])
                {
                    AutoFormatType = 1;
                }
                column(TotalCostTotal3; ResultForTotalCostTotal[3])
                {
                    AutoFormatType = 1;
                }
                column(TotalCostTotal4; ResultForTotalCostTotal[4])
                {
                    AutoFormatType = 1;
                }
                column(TotalCostTotal5; ResultForTotalCostTotal[5])
                {
                    AutoFormatType = 1;
                }
                column(NoOfEntries1; NoOfEntries[1])
                {
                }
                column(NoOfEntries2; NoOfEntries[2])
                {
                }
                column(NoOfEntries3; NoOfEntries[3])
                {
                }
                column(NoOfEntries4; NoOfEntries[4])
                {
                }
                column(NoOfEntries5; NoOfEntries[5])
                {
                }
                column(EntryTypeDescription1; EntryTypeDescription[1])
                {
                }
                column(EntryTypeDescription2; EntryTypeDescription[2])
                {
                }
                column(EntryTypeDescription3; EntryTypeDescription[3])
                {
                }
                column(EntryTypeDescription4; EntryTypeDescription[4])
                {
                }
                column(EntryTypeDescription5; EntryTypeDescription[5])
                {
                }

                trigger OnAfterGetRecord()
                var
                    ItemLedgerEntry: Record 32;
                begin
                    ClearTotals;

                    ItemLedgerEntry.SETFILTER("Item No.", Item."No.");
                    ItemLedgerEntry.SETFILTER("Variant Code", Item."Variant Filter");
                    ItemLedgerEntry.SETFILTER("Location Code", Item."Location Filter");
                    ItemLedgerEntry.SETFILTER("Global Dimension 1 Code", Item."Global Dimension 1 Filter");
                    ItemLedgerEntry.SETFILTER("Global Dimension 2 Code", Item."Global Dimension 2 Filter");
                    ItemLedgerEntry.SETRANGE("Posting Date", 0D, ValuationDate);
                    ItemLedgerEntry.SETRANGE("Drop Shipment", FALSE);
                    IF NOT ItemLedgerEntry.FINDSET THEN
                        CurrReport.BREAK;

                    REPEAT
                        ClearBufferVariables;

                        IsPositive := GetSign(ItemLedgerEntry);
                        CalcRemainingQty(ItemLedgerEntry);
                        CalcUnitCost(ItemLedgerEntry);
                        FOR i := 1 TO ARRAYLEN(TotalCostTotal) DO BEGIN
                            TotalCostTotal[i] := TotalCostTotal[i] * ABS(RemainingQty);
                            TotalCost := TotalCost + TotalCostTotal[i];
                            TotalCostAvg[i] += TotalCostTotal[i];
                        END;
                        TotalRemAvg += RemainingQty;

                        IncrTotals;
                    UNTIL ItemLedgerEntry.NEXT = 0;

                    CalcAvgCost;
                end;
            }
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(ValuationDate; ValuationDate)
                    {
                        Caption = 'Stock Date';

                        trigger OnValidate()
                        begin
                            IF ValuationDate = 0D THEN
                                ERROR(Text001);
                        end;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            IF ValuationDate = 0D THEN
                ValuationDate := WORKDATE;
        end;
    }

    labels
    {
        InventoryValuationCostSpecificationCaption = 'Inventory Valuation - Cost Specification';
        PageCaption = 'Page';
        OfCaption = 'of';
        RemainingQtyCaption = 'Quantity';
        CostPerUnitCaption = 'Cost per Unit';
        AmountCaption = 'Amount';
        EntryTypeCaption = 'Entry Type';
        TotalCaption = 'Total';
        ItemCaption = 'Item';
        DescriptionCaption = 'Description';
    }

    trigger OnPreReport()
    begin
        FOR i := 1 TO ARRAYLEN(EntryTypeDescription) DO BEGIN
            ValueEntry."Entry Type" := i - 1;
            EntryTypeDescription[i] := FORMAT(ValueEntry."Entry Type");
        END;

        WITH ValueEntry DO BEGIN
            SETCURRENTKEY("Item Ledger Entry No.");
            SETRANGE("Posting Date", 0D, ValuationDate);
            SETFILTER("Variant Code", Item.GETFILTER("Variant Filter"));
            SETFILTER("Location Code", Item.GETFILTER("Location Filter"));
            SETFILTER("Global Dimension 1 Code", Item.GETFILTER("Global Dimension 1 Filter"));
            SETFILTER("Global Dimension 2 Code", Item.GETFILTER("Global Dimension 2 Filter"));
        END;
    end;

    var
        Text000: Label 'Date Stock %1';
        Text001: Label 'Enter the stock date';
        ValueEntry: Record 5802;
        EntryTypeDescription: array[5] of Text[30];
        i: Integer;
        NoOfEntries: array[5] of Decimal;
        PosQty: Decimal;
        RemainingQty: Decimal;
        TotalCostTotal: array[5] of Decimal;
        TotalRemAvg: Decimal;
        TotalCostAvg: array[5] of Decimal;
        TotalCost: Decimal;
        ValuationDate: Date;
        IsPositive: Boolean;
        ResultForTotalCostTotal: array[5] of Decimal;
        ResultForUnitCost: array[5] of Decimal;
        ResultForTotalCostAvg: array[5] of Decimal;
        ResultForTotalRemAvg: Decimal;
        ResultForTotalCost: Decimal;
        ResultForRemainingQty: Decimal;
        ResultForAvgCost: Decimal;

    local procedure CalcRemainingQty(ItemLedgerEntry: Record 32)
    var
        ItemApplnEntry: Record 339;
    begin
        RemainingQty := ItemLedgerEntry.Quantity;
        IF IsPositive THEN
            PosQty := ItemLedgerEntry.Quantity;

        WITH ItemApplnEntry DO
            IF ItemLedgerEntry.Positive THEN BEGIN
                RESET;
                SETCURRENTKEY("Inbound Item Entry No.", "Outbound Item Entry No.", "Cost Application");
                SETRANGE("Inbound Item Entry No.", ItemLedgerEntry."Entry No.");
                SETFILTER("Outbound Item Entry No.", '<>%1', 0);
                SETRANGE("Posting Date", 0D, ValuationDate);
                IF FIND('-') THEN
                    REPEAT
                        SumQty(RemainingQty, PosQty, "Outbound Item Entry No.", Quantity);
                    UNTIL NEXT = 0;
            END ELSE BEGIN
                RESET;
                SETCURRENTKEY("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application");
                SETRANGE("Outbound Item Entry No.", ItemLedgerEntry."Entry No.");
                SETRANGE("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                SETRANGE("Posting Date", 0D, ValuationDate);
                IF FIND('-') THEN
                    REPEAT
                        SumQty(RemainingQty, PosQty, "Inbound Item Entry No.", -Quantity);
                    UNTIL NEXT = 0;
            END;

        IF IsPositive THEN
            PosQty := RemainingQty;
    end;

    local procedure SumQty(var RemainingQty: Decimal; var PosQty: Decimal; EntryNo: Integer; AppliedQty: Decimal): Decimal
    var
        ItemLedgEntry: Record 32;
    begin
        ItemLedgEntry.GET(EntryNo);
        IF (ItemLedgEntry.Quantity * AppliedQty < 0) OR
           (ItemLedgEntry."Posting Date" > ValuationDate)
        THEN
            EXIT;

        RemainingQty := RemainingQty + AppliedQty;
        IF IsPositive THEN
            PosQty := PosQty + AppliedQty;
    end;

    local procedure CalcUnitCost(ItemLedgerEntry: Record 32)
    begin
        WITH ValueEntry DO BEGIN
            SETRANGE("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
            IF FIND('-') THEN
                REPEAT
                    IF "Partial Revaluation" THEN
                        SumUnitCost(TotalCostTotal["Entry Type" + 1],
                          "Cost Amount (Actual)" + "Cost Amount (Expected)", "Valued Quantity")
                    ELSE
                        SumUnitCost(TotalCostTotal["Entry Type" + 1],
                          "Cost Amount (Actual)" + "Cost Amount (Expected)", ItemLedgerEntry.Quantity);
                    NoOfEntries["Entry Type" + 1] := 1;
                UNTIL NEXT = 0;
        END;
    end;

    local procedure CalcAvgCost()
    begin
        FOR i := 1 TO ARRAYLEN(NoOfEntries) DO BEGIN
            IF ResultForTotalRemAvg <> 0 THEN
                ResultForUnitCost[i] := ResultForTotalCostAvg[i] / ABS(ResultForTotalRemAvg)
            ELSE
                ResultForUnitCost[i] := 0;
            ResultForAvgCost += ResultForUnitCost[i];
        END;
    end;

    local procedure GetSign(ItemLedgerEntry: Record 32): Boolean
    var
        ItemLedgEntry: Record 32;
    begin
        WITH ItemLedgerEntry DO
            CASE "Entry Type" OF
                "Entry Type"::Purchase,
              "Entry Type"::"Positive Adjmt.",
              "Entry Type"::Output,
              "Entry Type"::"Assembly Output":
                    EXIT(TRUE);
                "Entry Type"::Transfer:
                    BEGIN
                        IF NOT Positive THEN
                            EXIT(FALSE);
                        ItemLedgEntry.COPYFILTERS(ItemLedgerEntry);
                        ItemLedgEntry."Entry No." := "Entry No." - 1;
                        EXIT(NOT ItemLedgEntry.FIND);
                    END;
                ELSE
                    EXIT(FALSE)
            END;
    end;

    local procedure SumUnitCost(var UnitCost: Decimal; CostAmount: Decimal; Quantity: Decimal)
    begin
        UnitCost := UnitCost + CostAmount / ABS(Quantity);
    end;

    procedure InitializeRequest(NewValuationDate: Date)
    begin
        ValuationDate := NewValuationDate;
    end;

    local procedure ClearTotals()
    begin
        CLEAR(NoOfEntries);
        CLEAR(ResultForTotalCostTotal);
        CLEAR(ResultForUnitCost);
        CLEAR(ResultForTotalCostAvg);
        ResultForTotalRemAvg := 0;
        ResultForTotalCost := 0;
        ResultForRemainingQty := 0;
        ResultForAvgCost := 0;
    end;

    local procedure ClearBufferVariables()
    begin
        CLEAR(TotalCostTotal);
        CLEAR(TotalCostAvg);
        TotalRemAvg := 0;
        TotalCost := 0;
        RemainingQty := 0;
    end;

    local procedure IncrTotals()
    begin
        FOR i := 1 TO ARRAYLEN(TotalCostTotal) DO BEGIN
            ResultForTotalCostTotal[i] += TotalCostTotal[i];
            ResultForTotalCostAvg[i] += TotalCostAvg[i];
        END;

        ResultForTotalRemAvg += TotalRemAvg;
        ResultForTotalCost += TotalCost;
        ResultForRemainingQty += RemainingQty;
    end;
}

