/// <summary>
/// PageExtension ExtPostedPurchaseInvoice (ID 50186) extends Record Purchase Invoice.
/// </summary>
pageextension 50186 "ExtPostedPurchaseInvoice" extends "Purchase Invoice"
{
    layout
    {
        addafter("Vendor Bank Acc. Code")
        {
            field(IBAN; IBAN)
            {
                ApplicationArea = All;
            }
        }


    }


}