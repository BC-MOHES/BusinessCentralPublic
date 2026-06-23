/// <summary>
/// PageExtension Ext Item Vendor Catalog (ID 50014) extends Record Item Vendor Catalog.
/// </summary>
pageextension 50014 "Ext Item Vendor Catalog" extends "Item Vendor Catalog"
{
    layout
    {
        modify("Item No.")
        {
            Visible = True;
        }
        addbefore("Lead Time Calculation")
        {

            field("Manufacturer Code"; "Manufacturer Code")
            {
                ApplicationArea = Planning;
            }
            field("Manufacturer Name"; "Manufacturer Name")
            {
                ApplicationArea = Planning;
            }
            field("Vendor Name"; "Vendor Name")
            {
                ApplicationArea = Planning;
            }
            field("Manufacturer Status"; "Manufacturer Status")
            {
                ApplicationArea = Planning;
            }
            field("Max. Quantity"; "Max. Quantity")
            {
                ApplicationArea = Planning;
            }
            field(Approved; Approved)
            {
                ApplicationArea = Planning;
            }
        }
        addlast(Control1)
        {
            //+Q17183 FR
            field("Sampling Rules Code"; Rec."Sampling Rules Code")
            {
                ApplicationArea = All;
            }
            //-Q17183 FR

        }
    }
}
