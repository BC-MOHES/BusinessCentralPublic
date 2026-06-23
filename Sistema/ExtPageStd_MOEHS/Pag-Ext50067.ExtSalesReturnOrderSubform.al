pageextension 50067 "ExtSalesReturnOrderSubform" extends "Sales Return Order Subform"
{
    layout
    {
        modify("Variant Code")
        {
            Visible = true;
            ApplicationArea = All;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
            ApplicationArea = All;
        }
        modify("Return Reason Code")
        {
            Visible = true;
            ApplicationArea = All;
            ShowMandatory = true;
        }
    }
}