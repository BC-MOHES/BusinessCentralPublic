report 50020 "OP List in progress VCC"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/OPListInProgress.rdl';
    UsageCategory = ReportsAndAnalysis;
    Caption = 'List of OPs Consumptions';

    dataset
    {
        dataitem("Production Order"; 5405)
        {
            RequestFilterFields = Status, "No.", "Source No.", "Due Date";

            dataitem(Loop; Integer)
            {

                column(CompanyName; COMPANYNAME)
                {
                }
                column(LTit; LblTit)
                {
                }
                column(PO_No; temOP2."Código")
                {
                    IncludeCaption = true;
                }
                column(PO_No2; temOP."No.")
                {

                }
                column(PO_SourceNo; temOP."Source No.")
                {
                    IncludeCaption = true;
                }
                column(PO_Desc; temOP.Description)
                {
                    IncludeCaption = true;
                }
                column(PO_DescAlias; temOP."Search Description")
                {
                    IncludeCaption = true;
                }
                column(PO_Desc2; temOP."Description 2")
                {
                }
                column(PO_CreationDate; temOP."Creation Date")
                {
                    IncludeCaption = true;
                }
                column(PO_Quantity; OPLine.Quantity)
                {
                    IncludeCaption = true;
                }
                column(POLine_Quantity; QtyOutput)
                {
                    //IncludeCaption = true;
                }
                column(PO_EndDatePlanned; temOP."Ending Date")
                {
                    IncludeCaption = true;
                }
                column(PO_Status; temOP.Status)
                {
                }
                column(PO_Lote; temOP."Lot No.")
                {
                }
                column(LOrdP; LblOP)
                {
                }
                column(LProd; LblProd)
                {
                }
                column(LDateC; LblDateC)
                {
                }
                column(LDateE; LblDateE)
                {
                }
                column(LMeth; LblMethod)
                {
                }
                column(LOrdQua; LbLQOrder)
                {
                }
                column(LOrdLineQua; LbLLineQOrder)
                {
                }
                column(PStand; PStd)
                {
                }
                column(Rendim; PRendi)
                {
                }
                column(QtyFabr; QtyFabr)
                {
                }
                column(QtyEnv; QtyEnv)
                {
                }
                dataitem("Item Ledger Entry"; 32)
                {
                    //DataItemLink = "Document No." = FIELD("No.");
                    DataItemTableView = SORTING("Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.")
                                        ORDER(Ascending)
                                        WHERE("Order Type" = CONST(Production));
                    column(Mov_NoDoc; "Item Ledger Entry"."Document No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_NoProd; "Item Ledger Entry"."Item No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_Variant; "Item Ledger Entry"."Variant Code")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_Desc; "Item Ledger Entry".Description)
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_Date; FORMAT("Item Ledger Entry"."Posting Date", 0, '<Day,2>/<Month,2>/<Year>'))
                    {
                        //IncludeCaption = true;
                    }
                    column(Mov_Type; "Item Ledger Entry"."Entry Type")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_DType; "Item Ledger Entry"."Document Type")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_LotN; "Item Ledger Entry"."Lot No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_Quantity; "Item Ledger Entry".Quantity)
                    {
                        IncludeCaption = true;
                    }
                    column(Mov_UnitM; "Item Ledger Entry"."Unit of Measure Code")
                    {
                        IncludeCaption = true;
                    }
                    column(LLItem; LblLineItem)
                    {
                    }
                    column(LLDesc; LblLineDesc)
                    {
                    }
                    column(LLVar; LblLineVar)
                    {
                    }
                    column(LLMType; LblLineMovT)
                    {
                    }
                    column(LLBatch; LblLineBatch)
                    {
                    }
                    column(LLQUA; LblLineQuantity)
                    {
                    }
                    column(LLUm; LblLineUM)
                    {
                    }
                    column(LLDate; LblLineDate)
                    {
                    }
                    column(LRend; LbLRend)
                    {
                    }
                    column(POrd; POrder)
                    {
                    }
                    dataitem(Item; 27)
                    {
                        DataItemLink = "No." = FIELD("Item No.");
                        column(Prod_Desc; Item.Description)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    begin
                        //POrder := "Item Ledger Entry".Quantity;
                        IF "Item Ledger Entry"."Entry Type" = "Item Ledger Entry"."Entry Type"::Output THEN POrder := "Item Ledger Entry".Quantity;
                    end;

                    trigger OnPostDataItem()
                    begin
                        //IF "Item Ledger Entry"."Entry Type" = "Item Ledger Entry"."Entry Type"::Output THEN POrder := "Item Ledger Entry".Quantity;
                        IF "Item Ledger Entry"."Entry Type" = "Item Ledger Entry"."Entry Type"::Output THEN POrder := "Item Ledger Entry".Quantity;
                        IF PStd <> 0 THEN PRendi := (POrder / PStd) * 100;
                    end;

                    trigger OnPreDataItem()
                    begin
                        PStd := "Production Order".Quantity;
                        //POrder := 0;

                        "Item Ledger Entry".SetRange("Document No.", temOP."No.");
                    end;
                }

                trigger OnPreDataItem()
                begin
                    SetRange(Loop.Number, 1, temOP2.Count);

                end;

                trigger OnAfterGetRecord()
                var
                    RecItemLedgEntry: Record "Item Ledger Entry";

                begin
                    if Loop.Number = 1 then
                        temOP2.FindFirst()
                    else
                        temOP2.Next();
                    temOP.Reset();
                    temOP.SetRange("No.", CopyStr(temOP2."Código", 2));
                    temOP.FindFirst();
                    OPLine.Reset();
                    OPLine.SetRange(Status, temOP.Status);
                    OPLine.SetRange("Prod. Order No.", temOP."No.");
                    OPLine.SetRange("Line No.", 10000);
                    OPLine.FindFirst();
                    //CÁLCULO SALIDAS MOV PROD
                    RecItemLedgEntry.Reset();
                    RecItemLedgEntry.SetRange("Entry Type", RecItemLedgEntry."Entry Type"::Output);
                    RecItemLedgEntry.SetRange("Document No.", temOP."No.");
                    RecItemLedgEntry.SetRange("Location Code", 'MOEHS');

                    QtyOutput := 0;
                    if RecItemLedgEntry.FindSet() then begin
                        repeat
                            //QtyLine += RecItemLedgEntry.Quantity;
                            QtyOutput += RecItemLedgEntry.Quantity;
                        until RecItemLedgEntry.Next() = 0;
                        //QtyDiffLine := QtyLine - QtyTotalLine;
                    end;
                end;
            }



            trigger OnPreDataItem()
            begin
                PRendi := 0;
            end;

            trigger OnAfterGetRecord()
            var
                recOPEnvasado: Record "Production Order";
                MovProd: Record "Item Ledger Entry";
                Contador: Integer;
                LineProdOrder: Record "Prod. Order Line";
                LineProdOrderEnv: Record "Prod. Order Line";
                ItemLedgerEntryEnv: Record "Item Ledger Entry";
                ItemLedgerEntry: Record "Item Ledger Entry";

            begin
                //POrder := "Item Ledger Entry".Quantity;
                Contador := 1;
                temop2.reset;
                temop2.DeleteAll();

                temOP2.init;
                temOP2."Código" := format(Contador) + "Production Order"."No.";
                temOP2.Tipo := temOP2.Tipo::Package;
                temOP2.insert;

                //COMPARAR CANTIDAD
                // LineProdOrder.Reset();
                // LineProdOrder.SetRange(Status, "Production Order".Status);
                // LineProdOrder.SetRange("Prod. Order No.", "Production Order"."No.");
                // LineProdOrder.SetRange("Line No.", 10000);
                // LineProdOrder.FindFirst();
                // QtyFabr := LineProdOrder.Quantity;

                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Output);
                ItemLedgerEntry.SetRange("Document No.", "Production Order"."No.");
                ItemLedgerEntry.SetRange("Location Code", 'MOEHS');
                if ItemLedgerEntry.FindSet() then begin
                    repeat
                        QtyFabr += ItemLedgerEntry.Quantity;
                    until ItemLedgerEntry.Next() = 0;
                end;

                recOPEnvasado.Reset();
                recOPEnvasado.SetRange("Origin Production Order", "Production Order"."No.");
                if recOPEnvasado.FindSet() then begin
                    repeat
                        Contador += 1;
                        MovProd.Reset();
                        MovProd.SetRange("Document No.", recOPEnvasado."No.");
                        MovProd.SetRange("Order Type", MovProd."Order Type"::Production);
                        if not MovProd.IsEmpty then begin
                            temOP2.init;
                            temOP2."Código" := format(Contador) + recOPEnvasado."No.";
                            //COMPARAR CANTIDAD
                            // LineProdOrderEnv.Reset();
                            // LineProdOrderEnv.SetRange(Status, recOPEnvasado.Status);
                            // LineProdOrderEnv.SetRange("Prod. Order No.", recOPEnvasado."No.");
                            // LineProdOrderEnv.SetRange("Line No.", 10000);
                            // LineProdOrderEnv.FindFirst();
                            // QtyEnv += LineProdOrderEnv.Quantity;

                            ItemLedgerEntryEnv.Reset();
                            ItemLedgerEntryEnv.SetRange("Entry Type", ItemLedgerEntryEnv."Entry Type"::Output);
                            ItemLedgerEntryEnv.SetRange("Document No.", recOPEnvasado."No.");
                            ItemLedgerEntryEnv.SetRange("Location Code", 'MOEHS');
                            if ItemLedgerEntryEnv.FindSet() then begin
                                repeat
                                    QtyEnv += ItemLedgerEntryEnv.Quantity;
                                until ItemLedgerEntryEnv.Next() = 0;
                            end;
                            temOP2.Tipo := temOP2.Tipo::Pallet;
                            temOP2.insert;
                        end;
                    until recOPEnvasado.Next() = 0;
                end;

                QtyFabr := QtyFabr - QtyEnv;


            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LblOP: Label 'Prod. Ord. No.';
        LblProd: Label 'Item';
        LblDateC: Label 'Creation Date';
        LblDateE: Label 'End Planned Date';
        LblMethod: Label 'Method';
        LbLQOrder: Label 'Order Qty';
        LbLLineQOrder: Label 'Qty Produced';
        LblLineItem: Label 'No.';
        LblLineDesc: Label 'Description';
        LblLineVar: Label 'Variant';
        LblLineMovT: Label 'Mov. Type';
        LblLineBatch: Label 'Batch No.';
        LblLineQuantity: Label 'Quantity';
        LblLineUM: Label 'UM';
        LblLineDate: Label 'Due Date';
        LblTit: Label 'OP in Progress List';
        PRendi: Decimal;
        POrder: Decimal;
        PStd: Decimal;
        LbLRend: Label '% Prod. Performance :';
        temOP: Record "Production Order";
        temOP2: Record 50095 temporary;
        QtyFabr: Decimal;
        QtyEnv: Decimal;
        OPLine: Record "Prod. Order Line";
        QtyOutput: Decimal;

}

