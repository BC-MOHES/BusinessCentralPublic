pageextension 50189 "ExtCurrencies" extends "Currency Exchange Rates"
{

    actions
    {
        addfirst(processing)
        {
            action("Traspasar a empresas")
            {
                Caption = 'Copy Currency Factor between Companies';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                Visible = true;
                trigger OnAction();
                begin
                    CopyCurrencyIntercompany;
                end;
            }
        }
    }

    local procedure CopyCurrencyIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';
        Currency: Record "Currency Exchange Rate";
        TextoCopia: Label 'Do you want to copy the currency factor to the rest of the plants?';

    begin
        CurrPage.SETSELECTIONFILTER(Currency);
        IF CONFIRM(TextoCopia, TRUE) THEN BEGIN
            if Currency.FindSet() then begin
                repeat
                    TraspasoCurrencyTodasEmpresas(Currency."Currency Code", Currency."Starting Date");
                until Currency.Next() = 0;
            end;
            MESSAGE(TXT50002);
        end;
        CurrPage.UPDATE;
    END;


    local procedure TraspasoCurrencyTodasEmpresas(g_cod: Code[20]; g_date: Date)
    var
        Company: Record 2000000006;
        Vendor: Record Vendor;
        VendorRec: Record Vendor;

        Currency: Record "Currency Exchange Rate";
        CurrencyRec: Record "Currency Exchange Rate";
        TextEmpresasInsertadas: Text;
        TextEmpresasModificadas: Text;
        Text001: Label 'Currency %1 has been copied to companies: %2 and has been modified in companies: %3';
    begin


        CurrencyRec.get(g_cod, g_date);
        IF Company.FINDSET THEN BEGIN

            REPEAT
                Currency.RESET;
                Currency.CHANGECOMPANY(Company.Name);
                Currency.SETRANGE("Currency Code", g_cod);
                Currency.SETRANGE("Starting Date", g_date);
                IF NOT Currency.ISEMPTY THEN begin
                    //ERROR(STRSUBSTNO(TXT50000, g_codVendor, Company.Name));
                    Currency.TransferFields(CurrencyRec);
                    Currency.Modify();
                    TextEmpresasModificadas := TextEmpresasModificadas + Company.Name + ', ';

                end
                else begin

                    Currency.INIT;
                    Currency.COPY(CurrencyRec);
                    Currency.INSERT;
                    TextEmpresasInsertadas := TextEmpresasInsertadas + Company.Name + ', ';
                end;

            UNTIL Company.NEXT = 0;
        END;

    end;

}