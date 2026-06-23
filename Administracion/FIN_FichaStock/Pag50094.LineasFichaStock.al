page 50094 "Lineas Ficha Stock"

{

    Caption = 'Lineas Ficha Stock';
    PageType = ListPart;
    SourceTable = "Lineas Ficha Stock";
    AutoSplitKey = true;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(No; rec."No.")
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field(Location; Location)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field(PMP; PMP)
                {
                    ApplicationArea = All;
                }
                field(PMIS; PMIS)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}