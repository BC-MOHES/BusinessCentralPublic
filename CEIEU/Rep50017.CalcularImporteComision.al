report 50017 CalcularImporteComision
{
    Caption = 'Calcular Importe Comision';
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; "Integer")
        {
            MaxIteration = 1;

            trigger OnAfterGetRecord()
            var
                GenJournalLine: Record "Gen. Journal Line";
                Salesperson: Record "Salesperson/Purchaser";
                Vendor: Record Vendor;
                GeneralLedgerSetup: Record "General Ledger Setup";
                SalesInvoiceHeader: Record "Sales Invoice Header";
                SalesInvoiceLine: Record "Sales Invoice Line";
                NoSeriesMgmt: Codeunit NoSeriesManagement;
                NLinea: Integer;
                Descripcion: Text;
                VatBaseAmountLines: Decimal;
                CalculoImportes: Decimal;
                CalculoComision: Decimal;
            begin
                GeneralLedgerSetup.Get();
                VatBaseAmountLines := 0;

                Salesperson.Get(CodVendedor);
                Salesperson.TestField("Vendor No.");

                Vendor.Get(Salesperson."Vendor No.");
                Vendor.TestField("Commission expense account");
                Vendor.TestField("Offset provision commission");

                SalesInvoiceHeader.Get(NFactura);

                SalesInvoiceLine.Reset();
                SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
                if SalesInvoiceLine.FindSet() then
                    repeat
                        VatBaseAmountLines += SalesInvoiceLine."VAT Base Amount";
                    until SalesInvoiceLine.Next() = 0;

                CalculoImportes := VatBaseAmountLines - ImporteFlete - ImporteSeguro;
                CalculoComision := (CalculoImportes * (Comision)) / 100;

                GenJournalLine.Reset();
                GenJournalLine.SetRange("Journal Template Name", CurrentTemplate);
                GenJournalLine.SetRange("Journal Batch Name", CurrentBatch);
                if GenJournalLine.FindLast() then
                    NLinea := GenJournalLine."Line No." + 10000
                else
                    NLinea := 10000;

                Clear(GenJournalLine);
                GenJournalLine.Init();
                GenJournalLine.Validate("Journal Template Name", CurrentTemplate);
                GenJournalLine.Validate("Journal Batch Name", CurrentBatch);
                GenJournalLine.Validate("Line No.", NLinea);
                GenJournalLine.Insert(true);

                GenJournalLine.Validate("Posting Date", WorkDate());
                GenJournalLine.Validate("Document No.", NFactura + '_2');
                GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::"G/L Account");
                GenJournalLine.Validate("Account No.", Vendor."Commission expense account");
                Descripcion := NoSeriesMgmt.GetNextNo(GeneralLedgerSetup."Commissions Nos.", WorkDate(), true) + ' ' + NFactura + ' ' + SalesInvoiceHeader."Sell-to Customer Name";
                GenJournalLine.Validate(Description, CopyStr(Descripcion, 1, 100));
                GenJournalLine.Validate(Amount, CalculoComision);
                GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
                GenJournalLine.Validate("Bal. Account No.", Vendor."Offset provision commission");
                GenJournalLine.Modify(true);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General)
                {
                    field(NFactura; NFactura)
                    {
                        ApplicationArea = All;
                        Caption = 'Nº factura de venta';
                        TableRelation = "Sales Invoice Header"."No.";

                        trigger OnValidate()
                        var
                            SalesInvoiceHeader: Record "Sales Invoice Header";
                        begin
                            if SalesInvoiceHeader.Get(NFactura) then begin
                                SalesInvoiceHeader.CalcFields("Importe Seguro (Divisa)");
                                ImporteFlete := SalesInvoiceHeader."Importe Flete (Divisa)";
                                ImporteSeguro := SalesInvoiceHeader."Importe Seguro (Divisa)";
                            end;
                        end;
                    }
                    field(CodVendedor; CodVendedor)
                    {
                        ApplicationArea = ALL;
                        Caption = 'Código vendedor';
                        TableRelation = "Salesperson/Purchaser";
                    }
                    field(Comision; Comision)
                    {
                        ApplicationArea = ALL;
                        Caption = '% comisión';
                    }
                    field(ImporteFlete; ImporteFlete)
                    {
                        ApplicationArea = ALL;
                        Caption = 'Importe flete divisa';
                    }
                    field(ImporteSeguro; ImporteSeguro)
                    {
                        ApplicationArea = ALL;
                        Caption = 'Importe seguro divisa';
                    }
                }
            }
        }
    }

    var
        CurrentTemplate: Code[10];
        CurrentBatch: Code[10];
        NFactura: Code[20];
        CodVendedor: Code[20];
        Comision: Decimal;
        ImporteFlete: Decimal;
        ImporteSeguro: Decimal;

    procedure SetCurrentJournal(JTemplate: Code[10]; JBatch: Code[10])
    begin
        CurrentTemplate := JTemplate;
        CurrentBatch := JBatch;
    end;
}
