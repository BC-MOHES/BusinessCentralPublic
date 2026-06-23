pageextension 50069 "ExtProductionOrderList" extends "Production Order List"
{
    layout
    {
        addlast(Control1)
        {
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
            }
            field("Verificado por"; "Verificado por")
            {
                Caption = 'Validated by';
                ApplicationArea = All;
            }

        }
    }
}