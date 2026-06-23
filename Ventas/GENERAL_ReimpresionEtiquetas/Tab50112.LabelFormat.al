table 50112 "Label Format"
{

    fields
    {
        field(1; "Code"; Code[200])
        {
        }
        field(2; "Description"; Text[500])
        {
        }
        field(3; Printer; Code[200])
        {
            TableRelation = "Printers MOEHS";
        }
        field(4; Image; MediaSet)
        {

        }
        field(5; "Source Table ID"; Integer)
        {

        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Description")
        {
        }
    }
}