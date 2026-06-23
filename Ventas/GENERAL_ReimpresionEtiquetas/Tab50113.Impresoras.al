table 50113 "Printers MOEHS"
{

    fields
    {
        field(1; "Code"; Code[200])
        {
        }
        field(2; "Description"; Text[500])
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