/// <summary>
/// Report Stock List by Batch (ID 50016).
/// </summary>
report 50016 "Stock List by Batch"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/QA/CAL002_VisionGeneralInventario/StockListByBatch.rdl';
    Caption = 'Stock List by Batch';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Item"; 27)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Ascending)
                                WHERE(Inventory = FILTER(<> 0));
            RequestFilterFields = "No.";
            column(ListTitLbl; LisTLbl)
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(ItemN; Item."No.")
            {
            }
            column(Description; Item.Description)
            {
            }
            column(Stock; Item.Inventory)
            {
            }
            column(UM; Item."Base Unit of Measure")
            {
            }
            column(CProdLbl; CodLbl)
            {
            }
            column(DProdLbl; DescLbl)
            {
            }
            column(BatchProdLbl; BatchLbl)
            {
            }
            column(QaunProdLbl; QaunLbl)
            {
            }
            column(StsBProdLbl; StsBatchLbl)
            {
            }
            column(EDateLbl; EntDatLbl)
            {
            }
            column(ExDateLbl; ExpDatLbl)
            {
            }
            column(QdateLbl; QauDatLbl)
            {
            }
            column(RTDateLbl; RTestDatLbl)
            {
            }

            dataitem("Item Unit of Measure"; 5404)
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", Code);
                column(UM_QUAN; "Item Unit of Measure"."Qty. per Unit of Measure")
                {
                }
                column(Stock_Kg; StockKG)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    StockKG := Item.Inventory / "Item Unit of Measure"."Qty. per Unit of Measure";
                end;

                trigger OnPreDataItem()
                begin
                    //StockKG := Item.Inventory*"Item Unit of Measure"."Qty. per Unit of Measure";
                end;
            }
            dataitem("Inventory Overview"; 50010)
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", "Item Category Code")
                                    ORDER(Ascending);
                column(NProd; "Inventory Overview"."Item No.")
                {
                }
                column(DescProd; "Inventory Overview"."Item Description")
                {
                }
                column(Batch; "Inventory Overview"."Lot No.")
                {
                }
                column(ExtBatch; "Inventory Overview"."External Lot No. New")
                {
                }
                column(Quantity; "Inventory Overview".ItemQuantity)
                {
                }
                column(Status; "Inventory Overview"."Status Description")
                {
                }
                column(MovDate; FORMAT(FEntryDate))
                {
                }
                column(CadDate; FORMAT(FExpDate))
                {
                }
                column(QuaDate; FORMAT(FQuaDate))
                {
                }
                column(ReTestDate; FORMAT(FReTestDate))
                {
                }
                dataitem("Lot No. Information"; 6505)
                {
                    DataItemLink = "Item No." = FIELD("Item No."),
                                   "Lot No." = FIELD("Lot No.");
                    column(BatchNProd; "Lot No. Information"."Item No.")
                    {
                    }
                    column(BatchDesc; "Lot No. Information".Description)
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    "Inventory Overview".CalcFields("Fecha retest New");
                    "Inventory Overview".CalcFields("Fecha caducidad New");
                    FEntryDate := "Inventory Overview"."Entry Date";
                    FExpDate := "Inventory Overview"."Fecha caducidad New";
                    FQuaDate := "Inventory Overview"."Quarantine Date";
                    FReTestDate := "Inventory Overview"."Fecha retest New";
                end;
            }

            //     trigger OnPreDataItem()
            //     begin
            //         ActualizarInfoAlmacenes();
            //     end;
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
        FEntryDate: Date;
        FExpDate: Date;
        FQuaDate: Date;
        FReTestDate: Date;
        CodLbl: Label 'N. Product';
        DescLbl: Label 'Description';
        BatchLbl: Label 'Batch';
        QaunLbl: Label 'Quantity';
        StsBatchLbl: Label 'Batch Status';
        EntDatLbl: Label 'Entry Date';
        ExpDatLbl: Label 'Expiration Date';
        QauDatLbl: Label 'Quarentine Date';
        RTestDatLbl: Label 'Re-Test Date';
        LisTLbl: Label 'Stock List by Batch';
        StockKG: Decimal;

    // local procedure ActualizarInfoAlmacenes()
    // var
    //     recInfoxAlmacen: record "InfoLoteAlmacen";
    //     ItemLedgerEntry: record "Item ledger Entry";
    // begin

    //     recInfoxAlmacen.RESET;
    //     recInfoxAlmacen.DELETEALL;

    //     ItemLedgerEntry.RESET;
    //     ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
    //     ItemLedgerEntry.SETRANGE(Open, TRUE);
    //     IF ItemLedgerEntry.FINDFIRST THEN BEGIN
    //         REPEAT
    //             IF NOT recInfoxAlmacen.GET(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code", ItemLedgerEntry."Lot No.", ItemLedgerEntry."Location Code") THEN BEGIN
    //                 recInfoxAlmacen.INIT;
    //                 recInfoxAlmacen."Item No." := ItemLedgerEntry."Item No.";
    //                 recInfoxAlmacen."Variant Code" := ItemLedgerEntry."Variant Code";
    //                 recInfoxAlmacen."Lot No." := ItemLedgerEntry."Lot No.";
    //                 recInfoxAlmacen.Location := ItemLedgerEntry."Location Code";
    //                 recInfoxAlmacen.Quantity := ItemLedgerEntry."Remaining Quantity";
    //                 recInfoxAlmacen.INSERT;
    //             END ELSE BEGIN
    //                 recInfoxAlmacen.Quantity += ItemLedgerEntry."Remaining Quantity";
    //                 recInfoxAlmacen.MODIFY;
    //             END;
    //         UNTIL ItemLedgerEntry.NEXT = 0
    //     END;
    //end;
}

