pageextension 50188 ExtPurchaseOrderArchiveSubform extends "Purchase Order Archive Subform"
{
    layout
    {
        //-->INTERNA008
        addlast(Control1)
        {
            field("Manufacturer Code"; "Manufacturer Code")
            {
                ApplicationArea = All;
            }
            field("Manufacturer Name"; "Manufacturer Name")
            {
                ApplicationArea = All;
            }
        }
        //<--INTERNA008
    }
}