pageextension 50129 "Ext Machine Center Card" extends "Machine Center Card"
{
    layout
    {
        addlast(General)
        {
            field("No. Hours by turn"; "No. Hours by turn")
            {
                ApplicationArea = All;
            }
            field("Work Group"; "Work Group")
            {
                ApplicationArea = All;
            }
        }
    }
}