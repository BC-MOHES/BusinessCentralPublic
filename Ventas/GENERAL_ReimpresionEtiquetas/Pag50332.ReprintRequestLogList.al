page 50332 "Reprint Request Log List"
{
    PageType = ListPart;
    SourceTable = "Reprint Request Log";
    Caption = 'Reprint Request Log';
    Editable = false;
    SourceTableView = sorting("Entry DateTime") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry DateTime"; Rec."Entry DateTime") { ApplicationArea = All; }
                field("Entry Type"; Rec."Entry Type") { ApplicationArea = All; }
                field("User ID"; Rec."User ID") { ApplicationArea = All; }
                field("Comment"; Rec."Comment") { ApplicationArea = All; }
            }
        }
    }

}