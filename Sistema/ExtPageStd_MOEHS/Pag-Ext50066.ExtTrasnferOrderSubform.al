pageextension 50066 "ExtTrasnferOrderSubform" extends "Transfer Order Subform"
{
    layout
    {
        modify("Variant Code")
        {
            Visible = true;
        }
        moveafter("Item No."; "Variant Code")
    }
}