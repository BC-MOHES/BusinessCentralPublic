report 50019 "Marcar Movs. Banco Procesado"
{
    Caption = 'Marcar/Desmarcar movimientos de banco';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;
    Permissions = tabledata 271 = rm;

    dataset
    {
        dataitem(BankLedgEntry; "Bank Account Ledger Entry")
        {
            RequestFilterFields = "Bank Account No.";

            trigger OnPreDataItem()
            begin
                if FechaInicial = 0D then
                    Error('Debes indicar una fecha inicial.');

                if FechaFinal = 0D then
                    Error('Debes indicar una fecha final.');

                if FechaInicial > FechaFinal then
                    Error('La fecha inicial no puede ser mayor que la fecha final.');

                SetRange("Posting Date", FechaInicial, FechaFinal);
            end;

            trigger OnAfterGetRecord()
            begin
                if BankLedgEntry."Exportado a XRT" <> Marcar then begin
                    BankLedgEntry."Exportado a XRT" := Marcar;
                    BankLedgEntry.Modify(false);
                    Contador += 1;
                end;
            end;

            trigger OnPostDataItem()
            begin
                if Marcar then
                    Message('Se han marcado %1 movimientos de banco como procesados.', Contador)
                else
                    Message('Se han desmarcado %1 movimientos de banco como procesados.', Contador);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Opciones)
                {
                    Caption = 'Opciones';

                    field(FechaInicial; FechaInicial)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha inicial';
                    }

                    field(FechaFinal; FechaFinal)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha final';
                    }

                    field(Marcar; Marcar)
                    {
                        ApplicationArea = All;
                        Caption = 'Marcar como procesado';
                        ToolTip = 'Si está activado, marca los movimientos como procesados. Si está desactivado, los desmarca.';
                    }
                }
            }
        }
    }

    var
        FechaInicial: Date;
        FechaFinal: Date;
        Marcar: Boolean;
        Contador: Integer;
}
