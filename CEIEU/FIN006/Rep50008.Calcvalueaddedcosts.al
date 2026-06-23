report 50008 "Calc value added costs"
{
    //Q17729 --> Q15932 FIN006 
    ApplicationArea = All;
    Caption = 'Calc value added costs', Comment = 'Cálculo costes valor añadido';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    dataset
    {
        dataitem(GLAccount; "G/L Account")
        {


            dataitem(GLEntry; "G/L Entry")
            {
                trigger OnPreDataItem() //GLEntry
                begin
                    SetRange("G/L Account No.", GLAccount."No.");
                    SetRange("Posting Date", DateFrom, DateTo);
                end;

                trigger OnAfterGetRecord() //GLEntry
                begin

                    case GLAccount."Added value" of
                        GLAccount."Added value"::"MOD":
                            AmountMOD += Amount;
                        GLAccount."Added value"::"AMT":
                            AmountAMT += Amount;
                        GLAccount."Added value"::"GGF":
                            AmountCGF += Amount;
                        GLAccount."Added value"::"MOI":
                            AmountMOI += Amount;
                        GLAccount."Added value"::"DQO":
                            AmountDQO += Amount;
                        GLAccount."Added value"::"RES":
                            AmountRES += Amount;
                    end;

                end;

            }

            trigger OnPreDataItem() //GLAccount
            begin
                if (MonthFilter < 1) or (MonthFilter > 12) then
                    Error('El mes no es correcto');

                DateFrom := DMY2Date(1, MonthFilter, YearFilter);
                DateTo := CalcDate('<CM>', DateFrom);
                DateFrom := DMY2Date(1, 1, YearFilter);
                //DateTo := CalcDate('PM', DateFrom);
                SetFilter("Added value", '<>%1', GLAccount."Added value"::" ");
                AccountNum := GLAccount.Count;
                Window.OPEN('#1####### #2####### / #3#######');
                Window.Update(1, 'Cuentas:');
                Window.Update(3, AccountNum);
            end;

            trigger OnAfterGetRecord()
            begin
                Cont += 1;
                Window.Update(2, Cont);
            end;

            trigger OnPostDataItem()
            var
                recCostesSetup: record "Cost Accounting Setup";
            begin
                //Obtenemos las horas de los mov. capacidad
                //Message("No.");
                Hours := 0;
                Cont := 0;
                CapacityLedgerEntry.Reset();
                CapacityLedgerEntry.SetRange("Posting Date", DateFrom, DateTo);
                if CapacityLedgerEntry.FindSet() then begin
                    Window.Update(1, 'Mov. Valor:');
                    Window.Update(3, CapacityLedgerEntry.Count);
                    repeat
                        Cont += 1;
                        Window.Update(2, Cont);
                        Hours += CapacityLedgerEntry.Quantity;
                    until CapacityLedgerEntry.Next = 0;
                end;

                recCostesSetup.GET;
                IF recCostesSetup."Horas acumuladas" <> 0 THEN
                    Hours := recCostesSetup."Horas acumuladas";

                //Insertamos los datos del periodo
                Valueaddedcosts.Reset;
                Valueaddedcosts.SetRange(Period, MonthFilter);
                Valueaddedcosts.SetRange(Year, YearFilter);
                if Valueaddedcosts.FindFirst() then begin
                    Valueaddedcosts."Amount AMT accounts" := AmountAMT;
                    Valueaddedcosts."Amount GGF accounts" := AmountCGF;
                    Valueaddedcosts."Amount MOD accounts" := AmountMOD;
                    Valueaddedcosts."Amount MOI accounts" := AmountMOI;
                    Valueaddedcosts."Amount DQO accounts" := AmountDQO;
                    Valueaddedcosts."Amount RES accounts" := AmountRES;
                    Valueaddedcosts."Total qty Capacity Ledg. Entry" := Hours;
                    if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                        Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                                                        / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    Valueaddedcosts.Modify();
                end
                else begin
                    Valueaddedcosts.Reset;
                    Valueaddedcosts.Init();
                    Valueaddedcosts.Period := MonthFilter;
                    Valueaddedcosts.Year := YearFilter;
                    Valueaddedcosts."Amount AMT accounts" := AmountAMT;
                    Valueaddedcosts."Amount GGF accounts" := AmountCGF;
                    Valueaddedcosts."Amount MOD accounts" := AmountMOD;
                    Valueaddedcosts."Amount MOI accounts" := AmountMOI;
                    Valueaddedcosts."Amount DQO accounts" := AmountDQO;
                    Valueaddedcosts."Amount RES accounts" := AmountRES;
                    Valueaddedcosts."Total qty Capacity Ledg. Entry" := Hours;
                    if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                        Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                                                        / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    Valueaddedcosts.Insert();
                end;

                //Acumulamos en el periodo 0
                Valueaddedcosts.Reset;
                Valueaddedcosts.SetRange(Period, 0);
                Valueaddedcosts.SetRange(Year, YearFilter);
                if Valueaddedcosts.FindFirst() then begin

                    // Valueaddedcosts."Amount AMT accounts" := 0;
                    // Valueaddedcosts."Amount GGF accounts" := 0;
                    // Valueaddedcosts."Amount MOD accounts" := 0;
                    // Valueaddedcosts."Amount MOI accounts" := 0;
                    // Valueaddedcosts."Amount DQO accounts" := 0;
                    // Valueaddedcosts."Amount RES accounts" := 0;
                    // Valueaddedcosts."Total qty Capacity Ledg. Entry" := 0;
                    // Valueaddedcosts."Hour Price" := 0;

                    // Valueaddedcosts2.Reset;
                    // Valueaddedcosts2.SetRange(Period, 1, 12);
                    // Valueaddedcosts2.SetRange(Year, YearFilter);
                    // if Valueaddedcosts2.findset then begin
                    //     repeat
                    //         Valueaddedcosts."Amount AMT accounts" += Valueaddedcosts2."Amount AMT accounts";
                    //         Valueaddedcosts."Amount GGF accounts" += Valueaddedcosts2."Amount GGF accounts";
                    //         Valueaddedcosts."Amount MOD accounts" += Valueaddedcosts2."Amount MOD accounts";
                    //         Valueaddedcosts."Amount MOI accounts" += Valueaddedcosts2."Amount MOI accounts";
                    //         Valueaddedcosts."Amount DQO accounts" += Valueaddedcosts2."Amount DQO accounts";
                    //         Valueaddedcosts."Amount RES accounts" += Valueaddedcosts2."Amount RES accounts";
                    //         Valueaddedcosts."Total qty Capacity Ledg. Entry" += Valueaddedcosts2."Total qty Capacity Ledg. Entry";
                    //     //Valueaddedcosts.Modify();
                    //     until Valueaddedcosts2.Next() = 0;
                    //     if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                    //         Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                    //                                         / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    //     Valueaddedcosts.Modify();

                    Valueaddedcosts."Amount AMT accounts" := AmountAMT;
                    Valueaddedcosts."Amount GGF accounts" := AmountCGF;
                    Valueaddedcosts."Amount MOD accounts" := AmountMOD;
                    Valueaddedcosts."Amount MOI accounts" := AmountMOI;
                    Valueaddedcosts."Amount DQO accounts" := AmountDQO;
                    Valueaddedcosts."Amount RES accounts" := AmountRES;
                    Valueaddedcosts."Total qty Capacity Ledg. Entry" := Hours;
                    if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                        Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                                                        / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    Valueaddedcosts.Modify();

                end
                else begin

                    // Valueaddedcosts2.Reset;
                    // Valueaddedcosts2.SetRange(Period, 1, 12);
                    // Valueaddedcosts2.SetRange(Year, YearFilter);
                    // if Valueaddedcosts2.findset then begin
                    //     Valueaddedcosts.Reset();
                    //     Valueaddedcosts.Init();
                    //     Valueaddedcosts.Period := 0;
                    //     Valueaddedcosts.Year := YearFilter;
                    //     repeat
                    //         Valueaddedcosts."Amount AMT accounts" += Valueaddedcosts2."Amount AMT accounts";
                    //         Valueaddedcosts."Amount GGF accounts" += Valueaddedcosts2."Amount GGF accounts";
                    //         Valueaddedcosts."Amount MOD accounts" += Valueaddedcosts2."Amount MOD accounts";
                    //         Valueaddedcosts."Amount MOI accounts" += Valueaddedcosts2."Amount MOI accounts";
                    //         Valueaddedcosts."Amount DQO accounts" += Valueaddedcosts2."Amount DQO accounts";
                    //         Valueaddedcosts."Amount RES accounts" += Valueaddedcosts2."Amount RES accounts";
                    //         Valueaddedcosts."Total qty Capacity Ledg. Entry" += Valueaddedcosts2."Total qty Capacity Ledg. Entry";
                    //     until Valueaddedcosts2.Next() = 0;
                    // end;
                    // if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                    //     Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                    //                                     / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    // Valueaddedcosts.Insert();

                    Valueaddedcosts.Init();
                    Valueaddedcosts.Period := 0;
                    Valueaddedcosts.Year := YearFilter;
                    Valueaddedcosts."Amount AMT accounts" := AmountAMT;
                    Valueaddedcosts."Amount GGF accounts" := AmountCGF;
                    Valueaddedcosts."Amount MOD accounts" := AmountMOD;
                    Valueaddedcosts."Amount MOI accounts" := AmountMOI;
                    Valueaddedcosts."Amount DQO accounts" := AmountDQO;
                    Valueaddedcosts."Amount RES accounts" := AmountRES;
                    Valueaddedcosts."Total qty Capacity Ledg. Entry" := Hours;
                    if Valueaddedcosts."Total qty Capacity Ledg. Entry" <> 0 then
                        Valueaddedcosts."Hour Price" := (Valueaddedcosts."Amount AMT accounts" + Valueaddedcosts."Amount GGF accounts" + Valueaddedcosts."Amount MOD accounts" + Valueaddedcosts."Amount MOI accounts" + Valueaddedcosts."Amount DQO accounts")
                                                        / Valueaddedcosts."Total qty Capacity Ledg. Entry";
                    Valueaddedcosts.Insert();

                end;

                Window.Close;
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
                    field(MonthFilter; MonthFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Moth', Comment = 'Mes';
                    }
                    Field(YearFilter; YearFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Year', Comment = 'Año';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            MonthFilter := Date2DMY(WorkDate(), 2);
            YearFilter := Date2DMY(WorkDate(), 3);
        end;

    }
    var
        Window: Dialog;
        MonthFilter: Integer;
        YearFilter: Integer;
        DateFrom: Date;
        DateTo: Date;
        AmountMOD: Decimal;
        AmountMOI: Decimal;
        AmountCGF: Decimal;
        AmountAMT: Decimal;
        AmountDQO: Decimal;
        AmountRES: Decimal;
        AccountNum: Integer;
        Cont: Integer;
        Hours: Decimal;
        Valueaddedcosts: Record "Value added costs";
        Valueaddedcosts2: Record "Value added costs";
        CapacityLedgerEntry: Record "Capacity Ledger Entry";

    procedure SetValues(Month: Integer; Year: Integer)
    begin
        MonthFilter := Month;
        YearFilter := Year;
    end;

}
