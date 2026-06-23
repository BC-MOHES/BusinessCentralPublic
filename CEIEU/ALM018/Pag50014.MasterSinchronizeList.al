page 50014 "Master Sinchronize List"
{
    //Q15936 ALM018
    Caption = 'Master Sinchronize List';
    PageType = List;
    SourceTable = "Master Sinchronize";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {

        area(content)
        {
            repeater(Group)
            {

                field("Destination company"; "Destination company")
                {
                    ApplicationArea = All;
                }

                field("Table"; "Table")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}