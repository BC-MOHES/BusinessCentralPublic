page 50323 "Historial Devoluciones"
{
    Caption = 'Returns History';
    PageType = List;
    SourceTable = "Historial Devoluciones";
    UsageCategory = Lists;
    ModifyAllowed = false;
    DeleteAllowed = false;
    InsertAllowed = false;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("No. OP"; "No. OP")
                {
                    ApplicationArea = All;
                }
                field("OP Lot"; "OP Lot")
                {
                    ApplicationArea = All;
                }
                field("OP Item"; "OP Item")
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Production Quantity Returned"; "Production Quantity Returned")
                {
                    ApplicationArea = All;
                }
                field("Warehouse Quantity Returned"; "Warehouse Quantity Returned")
                {
                    ApplicationArea = All;
                }
                field("Difference"; "Difference")
                {
                    ApplicationArea = All;
                }
                field("Production User"; "Production User")
                {
                    ApplicationArea = All;
                }
                field("Warehouse User"; "Warehouse User")
                {
                    ApplicationArea = All;
                }
                field("Production Return Date"; "Production Return Date")
                {
                    ApplicationArea = All;
                }
                field("Warehouse Return Date"; "Warehouse Return Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}