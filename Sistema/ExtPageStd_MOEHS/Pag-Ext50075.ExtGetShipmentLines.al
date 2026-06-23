pageextension 50075 "ExtGetShipmentLines" extends "Get Shipment Lines"
{
    layout
    {
        addafter("Document No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = All;
            }

        }
    }

}