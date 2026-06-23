report 50159 "AF Coste Adquisicion"
{
    Caption = 'AF Acquisition Cost';
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Finanzas/AFCosteAdquisicion.rdl';


    dataset
    {
        dataitem("Fixed Asset"; 5600)
        {
            DataItemTableView = SORTING("FA Posting Group")
                                ORDER(Ascending);
            RequestFilterFields = "No.", "FA Posting Group";
            column(NActivo; "Fixed Asset"."No.")
            {
            }
            column(GrupoContable; "Fixed Asset"."FA Posting Group")
            {
            }
            column(TodayFormatted; Format(Today, 0, 4))
            {
            }
            column(CurrReportPAGENOCaption; CurrReportPAGENOCaptionLbl)
            {
            }
            dataitem("FA Ledger Entry"; 5601)
            {
                DataItemLink = "FA No." = FIELD("No.");
                DataItemTableView = SORTING("FA No.", "Depreciation Book Code", "FA Posting Date")
                                    ORDER(Ascending)
                                    WHERE("FA Posting Type" = FILTER("Acquisition Cost"));
                RequestFilterFields = "Posting Date";
                column(Fecha; FORMAT("FA Ledger Entry"."FA Posting Date"))
                {
                }
                column(Importe; "FA Ledger Entry".Amount)
                {
                }
                column(ImporteConIncremento; g_decImporte2)
                {
                }

                trigger OnAfterGetRecord()
                var

                    PeriodoContable: Record "Accounting Period";
                    FechaInicioPeriodo: date;
                    GrupoContable: Text;
                begin

                    g_decImporte2 := 0;
                    FechaInicioPeriodo := DMY2Date(1, 1, Date2DMY("FA Ledger Entry"."FA Posting Date", 3));

                    PeriodoContable.Reset();
                    PeriodoContable.SetRange("Starting Date", FechaInicioPeriodo);
                    PeriodoContable.SetRange("New Fiscal Year", true);
                    PeriodoContable.SetRange("Date Locked", true);
                    if PeriodoContable.FindFirst() then begin
                        GrupoContable := "Fixed Asset"."FA Posting Group";
                        if GrupoContable.StartsWith('ED') then
                            g_decImporte2 := "FA Ledger Entry".Amount * PeriodoContable."% Incremento AF"
                        else
                            g_decImporte2 := "FA Ledger Entry".Amount * PeriodoContable."% Incremento AF 2";
                    end;


                end;
            }

            // trigger OnAfterGetRecord()
            // var
            //     MovFA: Record "FA Ledger Entry";
            // begin
            //     MovFA.Reset();
            //     MovFA.SetRange("FA No.", "No.");
            //     MovFA.SetRange("FA Posting Type", MovFA."FA Posting Type"::"Acquisition Cost");
            //     if not MovFA.FindFirst() then
            //         CurrReport.Skip();
            // end;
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
        g_decImporte2: Decimal;
        CurrReportPAGENOCaptionLbl: Label 'Page';
}

