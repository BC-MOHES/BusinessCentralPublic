page 50115 "Auditoría OP"
{

    ApplicationArea = All;
    Caption = 'Production Order Audit';
    PageType = List;
    SourceTable = "Auditoría OP";
    Editable = false;
    UsageCategory = Lists;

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
                field("OP No."; "OP No.")
                {
                    ApplicationArea = All;
                }
                field("Item No"; "Item No")
                {
                    ApplicationArea = All;
                }
                field("Item Name"; "Item Name")
                {
                    ApplicationArea = All;
                }
                field("Lot No"; "Lot No")
                {
                    ApplicationArea = All;
                }
                field("Deletion Reason"; "Deletion Reason")
                {
                    ApplicationArea = All;
                }
                field("Deletion Date"; "Deletion Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}