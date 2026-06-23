pageextension 50076 "ExtItemTracing" extends "Item Tracing"
{
    layout
    {
        addafter("Lot No.")
        {
            field("External Lot No."; "External Lot No.")
            {
                ApplicationArea = All;
            }

        }
    }

}