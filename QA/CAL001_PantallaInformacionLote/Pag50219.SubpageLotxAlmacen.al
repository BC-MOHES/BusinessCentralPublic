page 50219 "Subpage Lot x Almacen"
{
    Caption = 'Subpage Lot x Warehouse';
    PageType = ListPart;
    SourceTable = InfoLoteAlmacen;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.';
                    ApplicationArea = All;
                    Editable = False;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    Editable = False;
                }
            }
        }
    }

}
