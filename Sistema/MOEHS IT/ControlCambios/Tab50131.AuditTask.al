table 50131 "Audit Task"
{
    //LookupPageID = "Manufacturer Moehs List";
    DataPerCompany = false;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Task No."; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Task No.';
        }
        field(3; "Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(4; "User"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Initial Status"; Enum DevelopmentStatus)
        {
            DataClassification = ToBeClassified;
            Caption = 'Initial Status';
        }
        field(6; "Final Status"; Enum DevelopmentStatus)
        {
            DataClassification = ToBeClassified;
            Caption = 'Final Status';
        }
        field(7; "Entry DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}