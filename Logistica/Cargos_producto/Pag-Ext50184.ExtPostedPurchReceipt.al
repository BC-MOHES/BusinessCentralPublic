pageextension 50184 ExtPostedPurchReceipt extends "Posted Purchase Receipt"
{
    layout
    {
        addafter(PurchReceiptLines)
        {
            part(CargosProducto; "Cargos producto")
            {
                ApplicationArea = all;
                SubPageLink = "Nº albarán" = field("No.");
            }
        }
    }
}
