pageextension 50190 "ExtFinishedProductionOrders" extends "Finished Production Orders"
{
    layout
    {
        addlast(Control1)
        {
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
            }
            field("Order Structure Type"; "Order Structure Type")
            {
                ApplicationArea = All;
            }

        }
    }

}