pageextension 50200 ExtPageWorkShift extends "Work Shifts"
{
    layout
    {
        addlast(Control1)
        {
            field("Start Time"; "Start Time")
            {
                ApplicationArea = All;
            }
            field("End Time"; "End Time")
            {
                ApplicationArea = All;
            }
            field("Number of Staff"; "Number of Staff")
            {
                ApplicationArea = All;
            }
        }
    }
}