page 50075 "Producto Seveso"
{
    Caption = 'Item Seveso';
    DataCaptionFields = Item;
    PageType = List;
    SourceTable = "Item Seveso";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Item; Item)
                {
                    ApplicationArea = All;
                }
                field("Seveso Code"; "Seveso Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Lower Th"; "Lower Th")
                {
                    ApplicationArea = All;
                }
                field("Upper Th"; "Upper Th")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

