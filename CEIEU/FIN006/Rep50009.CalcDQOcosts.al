report 50009 "Calc DQO costs"
{
    //Q17729 --> Q15932 FIN006
    ApplicationArea = All;
    Caption = 'Calc DQO costs', Comment = 'Cálculo costes DQO';
    UsageCategory = Tasks;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            trigger OnPreDataItem() //"Item Ledger Entry"
            var
                Text001: Label 'The month is not correct';
            begin
                if (MonthFilter < 1) or (MonthFilter > 12) then
                    Error(Text001);

                DateFrom := DMY2Date(1, MonthFilter, YearFilter);
                //DateTo := CalcDate('PM', DateFrom);
                DateTo := CalcDate('<CM>', DateFrom);

                SetRange("Entry Type", "Item Ledger Entry"."Entry Type"::Output);
                SetRange("Posting Date", DateFrom, DateTo);
                setrange("Variant Code", ''); //solo fabricación, no envasado.
                QuantityDQO := 0;
                MovNum := "Item Ledger Entry".Count;
                // Window.OPEN('#1####### #2####### / #3#######');
                // Window.Update(1, 'Movs. producto:');
                // Window.Update(3, MovNum);
                //message(format(DateFrom) + ' ' + format(DateTo));
            end;

            trigger OnAfterGetRecord() //"Item Ledger Entry"
            var
                Item: Record Item;
                ProductionOrder: Record "Production Order";
            begin
                Cont += 1;
                // Window.Update(2, Cont);
                //if Item.Get("Item No.") then begin
                //QuantityDQO += Quantity * Item."DQO Coefficient";
                ProductionOrder.Reset();
                ProductionOrder.SetRange("No.", "Document No.");
                if ProductionOrder.FindFirst() then begin
                    //QuantityDQO += ProductionOrder.Quantity;
                    TMPitem.Reset();
                    TMPitem.SetRange("No.", ProductionOrder."Source No.");
                    if not TMPitem.FindFirst() then begin
                        TMPitem.Init();
                        TMPitem."No." := ProductionOrder."Source No.";
                        TMPitem."Reorder Quantity" := ProductionOrder.Quantity;
                        TMPitem.Insert();
                    end
                    else begin
                        TMPitem."Reorder Quantity" += ProductionOrder.Quantity;
                        TMPitem.Modify();
                    end;
                end;
                //end;

            end;

            trigger OnPostDataItem()
            var
                ProductionOrder: Record "Production Order";
                ItemLE: Record "Item Ledger Entry";
                Item: Record Item;
            begin
                cont := 1;
                // TMPitem.Reset();
                // if TMPitem.FindSet() then
                //     repeat
                //         ProductionOrder.Reset();
                //         ProductionOrder.SetRange("Source No.", TMPitem."No.");
                //         if ProductionOrder.FindSet then
                //             repeat
                //                 ItemLE.Reset();
                //                 ItemLE.SetRange("Order Type", ItemLE."Order Type"::Production);
                //                 ItemLE.SetRange("Entry Type", "Entry Type"::Consumption);
                //                 ItemLE.SetRange("Document No.", ProductionOrder."No.");
                //                 ItemLE.SetRange("Posting Date", DateFrom, DateTo);
                //                 if ItemLE.FindSet() then
                //                     repeat
                //                         TMPitemLE.Reset();
                //                         TMPitemLE.SetRange("Item No.", TMPitem."No.");
                //                         TMPitemLE.SetRange("Source No.", ItemLE."Item No.");
                //                         if TMPItemLE.FindFirst() then begin
                //                             TMPitemLE.Quantity += ABS(ItemLE.Quantity);
                //                             // QuantityDQO += ABS(ItemLE.Quantity);
                //                             TMPitemLE.Modify();
                //                         end
                //                         else begin
                //                             cont += 1;
                //                             TMPitemLE.Init;
                //                             TMPitemLE."Entry No." := cont;
                //                             TMPitemLE."Item No." := TMPitem."No.";
                //                             TMPitemLE."Source No." := ItemLE."Item No.";
                //                             TMPitemLe.Quantity := ABS(ItemLE.Quantity);
                //                             // QuantityDQO += ABS(ItemLE.Quantity);
                //                             TMPitemLE.Insert();
                //                         end;
                //                     until ItemLE.Next = 0;
                //             until ProductionOrder.Next() = 0;
                //     until TMPitem.Next = 0;

                TMPitem.Reset();
                if TMPitem.FindSet() then
                    repeat
                        // TMPitemLE.Reset();
                        // tmpitemLE.SetRange("Item No.", TMPitem."No.");
                        // if TMPitemLE.FindSet() then
                        //     repeat
                        //         Item.Reset();
                        //         Item.SetRange("No.", TMPitemLe."Source No.");
                        //         if Item.FindFirst() then begin
                        //             QuantityDQO += Item."DQO Coefficient" * TMPitem."Reorder Quantity";
                        //         end;
                        //     until TMPItemLE.Next() = 0;
                        Item.get(TMPitem."No.");
                        QuantityDQO += Item."DQO Coefficient" * TMPitem."Reorder Quantity";
                    until TMPitem.Next = 0;

                //Insertamos los datos del periodo
                Valueaddedcosts.Reset;
                Valueaddedcosts.SetRange(Period, MonthFilter);
                Valueaddedcosts.SetRange(Year, YearFilter);
                if Valueaddedcosts.FindFirst() then begin
                    Valueaddedcosts."Total qty DQO" := QuantityDQO;
                    if Valueaddedcosts."Total qty DQO" <> 0 then
                        Valueaddedcosts."DQO Price" := Valueaddedcosts."Amount DQO accounts" / Valueaddedcosts."Total qty DQO";
                    Valueaddedcosts.Modify();
                end
                else begin
                    Valueaddedcosts.Reset;
                    Valueaddedcosts.Init();
                    Valueaddedcosts.Period := MonthFilter;
                    Valueaddedcosts.Year := YearFilter;
                    Valueaddedcosts."Total qty DQO" := QuantityDQO;
                    if Valueaddedcosts."Total qty DQO" <> 0 then
                        Valueaddedcosts."DQO Price" := Valueaddedcosts."Amount DQO accounts" / Valueaddedcosts."Total qty DQO";
                    Valueaddedcosts.Insert();
                end;

                //Acumulamos en el periodo 0
                Valueaddedcosts.Reset;
                Valueaddedcosts.SetRange(Period, 0);
                Valueaddedcosts.SetRange(Year, YearFilter);
                if Valueaddedcosts.FindFirst() then begin
                    Valueaddedcosts."Total qty DQO" := 0;
                    Valueaddedcosts2.Reset;
                    Valueaddedcosts2.SetRange(Period, 1, 12);
                    Valueaddedcosts2.SetRange(Year, YearFilter);
                    if Valueaddedcosts2.findset then begin
                        repeat
                            Valueaddedcosts."Total qty DQO" += Valueaddedcosts2."Total qty DQO";

                        //Valueaddedcosts.Modify();
                        until Valueaddedcosts2.Next() = 0;
                        if Valueaddedcosts."Total qty DQO" <> 0 then
                            Valueaddedcosts."DQO Price" := Valueaddedcosts."Amount DQO accounts" / Valueaddedcosts."Total qty DQO";
                        Valueaddedcosts.Modify();
                    end;
                end
                else begin

                    Valueaddedcosts2.Reset;
                    Valueaddedcosts2.SetRange(Period, 1, 12);
                    Valueaddedcosts2.SetRange(Year, YearFilter);
                    if Valueaddedcosts2.findset then begin
                        Valueaddedcosts.Reset();
                        Valueaddedcosts.Init();
                        Valueaddedcosts.Period := 0;
                        Valueaddedcosts.Year := YearFilter;
                        Valueaddedcosts."Total qty DQO" := 0;
                        repeat
                            Valueaddedcosts."Total qty DQO" += Valueaddedcosts2."Total qty DQO";
                        until Valueaddedcosts2.Next() = 0;
                    end;
                    Valueaddedcosts.Insert();
                end;

                // Window.Close;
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
                        Caption = 'Month', Comment = 'Mes';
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
        QuantityDQO: Decimal;
        Cont: Integer;
        Valueaddedcosts: Record "Value added costs";
        Valueaddedcosts2: Record "Value added costs";
        MovNum: Integer;
        TMPitem: Record Item temporary;
        TMPitemLE: Record "Item Ledger Entry" temporary;
}
