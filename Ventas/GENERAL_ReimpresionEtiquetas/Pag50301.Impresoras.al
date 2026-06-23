page 50301 "Printers MOEHS"
{

    PageType = List;
    SourceTable = "Printers MOEHS";
    Editable = true;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}