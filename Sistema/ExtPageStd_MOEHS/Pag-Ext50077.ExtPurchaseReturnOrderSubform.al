pageextension 50077 "ExtPurchaseReturnOrderSubform" extends "Purchase Return Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Manufacturer Code"; "Manufacturer Code")
            {
                ApplicationArea = All;
            }
            field("Manufacturer Name"; "Manufacturer Name")
            {
                ApplicationArea = All;
                Editable = false;
            }

        }

        modify("Variant Code")
        {
            Visible = true;
        }


    }

}
