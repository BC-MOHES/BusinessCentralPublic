pageextension 50195 ExtOutputJournal extends "Output Journal"
{
    layout
    {
        addlast(Control1)
        {
            field("Stop Code"; "Stop Code")
            {
                ApplicationArea = All;
            }
            field("Stop Time"; "Stop Time")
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