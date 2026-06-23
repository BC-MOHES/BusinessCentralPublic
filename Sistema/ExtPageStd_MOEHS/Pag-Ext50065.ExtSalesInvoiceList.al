pageextension 50065 "ExtSalesInvoiceList" extends "Sales Invoice List"
{
    layout
    {
        addlast(Control1)
        {
            field("Posting No."; "Posting No.")
            {
                ApplicationArea = All;
            }
            field("Nº pedido"; "Nº pedido")
            {
                ApplicationArea = All;
            }
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
            }
            field("Importe Flete"; "Importe Flete")
            {
                ApplicationArea = All;
            }
        }
    }
}