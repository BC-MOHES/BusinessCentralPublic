pageextension 50127 "ExtVendorBankAccount" extends "Vendor Bank Account Card"
{
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast(Processing)
        {
            group(Intercompany)
            {
                action(CopiarProveedorIntercompany)
                {
                    Caption = 'Copy Vendor between Companies';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    trigger OnAction();
                    begin
                        CopyVendorBankAccountIntercompany;
                    end;
                }
            }
        }
    }

    local procedure CopyVendorBankAccountIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetVendorBankAccount("Vendor No.", Code);
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;
}