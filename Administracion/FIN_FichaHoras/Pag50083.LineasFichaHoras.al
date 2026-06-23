page 50083 "Lineas Ficha Horas"

{

    Caption = 'Lineas Ficha Horas';
    PageType = ListPart;
    SourceTable = "Lineas Ficha Horas";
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
                field("OP No."; "OP No.")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                }
                field(Hours; Hours)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}