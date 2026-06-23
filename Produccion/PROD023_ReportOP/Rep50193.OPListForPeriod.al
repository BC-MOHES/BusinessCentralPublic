report 50193 "OP List for period"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD023_ReportOP/OPListForPeriod.rdl';
    UsageCategory = ReportsAndAnalysis;
    Caption = 'OP List for period';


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
                column(Item; recTemp50111.Item)
                {
                }
                column(OP; recTemp50111.OP)
                {
                }
                column(EndingDate; recTemp50111."Ending Date")
                {
                }
                column(Lot; recTemp50111.Lot)
                {
                }


                trigger OnPreDataItem()
                begin
                    SetRange(Number, 1, recTemp50111.Count);

                end;

                trigger OnAfterGetRecord()
                var
                    RecItemLedgEntry: Record "Item Ledger Entry";

                begin
                    // if Loop.Number = 1 then
                    //     temOP2.FindFirst()
                    // else
                    //     temOP2.Next();
                    // temOP.Reset();
                    // temOP.SetRange("No.", CopyStr(temOP2."Código", 2));
                    // temOP.FindFirst();
                    // OPLine.Reset();
                    // OPLine.SetRange(Status, temOP.Status);
                    // OPLine.SetRange("Prod. Order No.", temOP."No.");
                    // OPLine.SetRange("Line No.", 10000);
                    // OPLine.FindFirst();
                    //CÁLCULO SALIDAS MOV PROD
                    // RecItemLedgEntry.Reset();
                    // RecItemLedgEntry.SetRange("Entry Type", RecItemLedgEntry."Entry Type"::Output);
                    // RecItemLedgEntry.SetRange("Document No.", temOP."No.");
                    // RecItemLedgEntry.SetRange("Location Code", 'MOEHS');

                    // QtyOutput := 0;
                    // if RecItemLedgEntry.FindSet() then begin
                    //     repeat
                    //         //QtyLine += RecItemLedgEntry.Quantity;
                    //         QtyOutput += RecItemLedgEntry.Quantity;
                    //     until RecItemLedgEntry.Next() = 0;
                    //     //QtyDiffLine := QtyLine - QtyTotalLine;
                    // end;
                end;
            }



            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            var

            begin
                if not recTemp50111.GET("Production Order"."Source No.", "Production Order"."No.") THEN begin
                    recTemp50111.INIT;
                    recTemp50111.Item := "Production Order"."Source No.";
                    recTemp50111.OP := "Production Order"."No.";
                    recTemp50111."Ending Date" := "Production Order"."Finished Date";
                    recTemp50111.Lot := "Production Order"."Lot No.";
                    recTemp50111.INSERT;

                end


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
        recTemp50111: record 50111 temporary;
        LblTit: Label 'OP FOR PERIOD: %1';

}

