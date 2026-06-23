tableextension 50066 ExtTabWorkShift extends "Work Shift"
{
    fields
    {
        field(50000; "Start Time"; Time)
        {
            Caption = 'Hours day';
            DataClassification = ToBeClassified;
        }
        field(50010; "End Time"; Time)
        {
            Caption = 'End Time';
            DataClassification = ToBeClassified;
        }
        field(50020; "Number of Staff"; Integer)
        {
            Caption = 'Number of Staff';
            DataClassification = ToBeClassified;
        }
    }
}
