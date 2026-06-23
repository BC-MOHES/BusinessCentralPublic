page 50330 "Audit Task"
{
    ApplicationArea = All;
    Caption = 'Audit Task';
    PageType = List;
    SourceTable = "Audit Task";
    UsageCategory = Lists;
    //Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {

                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Task No."; "Task No.")
                {
                    ApplicationArea = All;
                }
                field("Initial Status"; "Initial Status")
                {
                    ApplicationArea = All;
                }
                field("Final Status"; "Final Status")
                {
                    ApplicationArea = All;
                }
                field("Entry DateTime"; "Entry DateTime")
                {
                    ApplicationArea = All;
                }
                field(User; User)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    procedure SetViewMode()
    begin
        CurrPage.Editable(false);
    end;
}