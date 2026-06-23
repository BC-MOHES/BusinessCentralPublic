pageextension 50181 "ExtPaymentTerms" extends "Payment Terms"
{
    layout
    {

    }

    actions
    {
        addlast(processing)
        {
            action("Copiar Terminos Pago entre empresas")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Copy CP between companies';
                Ellipsis = true;
                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction();
                begin
                    CopyPaymentTermsIntercompany;
                end;


            }
        }
    }

    local procedure CopyPaymentTermsIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        TraspasoPaymentTermsTodasEmpresas(Code);
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;


    local procedure TraspasoPaymentTermsTodasEmpresas(g_PaymentTermsCode: Code[10])
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: Label 'Payment Terms %1 has been copied to companies: %2';
        PaymentTerms: Record "Payment Terms";
        PaymentTermsRec: Record "Payment Terms";

    begin


        CurrPage.SETSELECTIONFILTER(PaymentTermsRec);
        PaymentTermsRec.SetRange(Code, g_PaymentTermsCode);
        if PaymentTermsRec.FindFirst() then begin
            IF Company.FINDSET then begin
                REPEAT
                    PaymentTerms.Reset();
                    PaymentTerms.ChangeCompany(Company.Name);
                    PaymentTerms.SetRange(Code, g_PaymentTermsCode);
                    if PaymentTerms.IsEmpty then begin
                        PaymentTerms.Init();
                        PaymentTerms.Copy(PaymentTermsRec);
                        PaymentTerms.Insert();
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end;
                until Company.NEXT = 0;
            end;
        end;
        Message(Text001, g_PaymentTermsCode, TextEmpresas);
    end;
}