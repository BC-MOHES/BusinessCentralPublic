pageextension 50046 "ExtShipmentMethods" extends "Shipment Methods"
{
    layout
    {
        addlast(Control1)
        {
            field("% Insurance"; "% Insurance")
            {
                ApplicationArea = All;
            }
            field("CHUBB Mention"; "CHUBB Mention")
            {
                ApplicationArea = All;
            }
            field("Freight calculation"; "Freight calculation")
            {
                ApplicationArea = All;
            }
        }

    }

}