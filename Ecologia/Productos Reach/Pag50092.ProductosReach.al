page 50092 "Productos Reach"
{
    Caption = 'Productos Reach';
    CardPageID = "Item Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    UsageCategory = Lists;
    //SourceTableView = WHERE("Nº REACH" = FILTER(<> ''));


    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Inventory; Inventory)
                {
                    ApplicationArea = All;
                }
                field("Nº CAS"; "Nº CAS")
                {
                    ApplicationArea = All;
                }
                field("Nº REACH"; "Nº REACH")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}