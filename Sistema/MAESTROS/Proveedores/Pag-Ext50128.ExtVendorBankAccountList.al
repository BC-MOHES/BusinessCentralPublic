pageextension 50128 "ExtVendorBankAccountList" extends "Vendor Bank Account List"
{
    layout
    {
        modify(IBAN)
        {
            Visible = true;
        }
        modify(Contact)
        {
            Visible = false;
        }
        modify("Phone No.")
        {
            Visible = false;
        }
    }
}