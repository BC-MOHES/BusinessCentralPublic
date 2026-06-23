pageextension 50185 ExtPostedPurchInvoice extends "Posted Purchase Invoice"
{
    layout
    {
        addafter(PurchInvLines)
        {
            part(CargosProducto; "Cargos producto")
            {
                ApplicationArea = all;
                SubPageLink = "Nº factura" = field("No.");
            }
        }
    }
}
