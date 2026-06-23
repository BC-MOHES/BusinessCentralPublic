pageextension 50039 "ExtSalespersonPurchaserCard" extends "Salesperson/Purchaser Card"
{
    layout
    {
        addlast(General)
        {
            //+Q17181 FIN005
            field("Vendor No."; "Vendor No.")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
    }
}
