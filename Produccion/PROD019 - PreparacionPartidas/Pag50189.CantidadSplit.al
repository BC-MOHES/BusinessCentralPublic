page 50189 "Cantidad Split"
{

    PageType = StandardDialog;
    Caption = 'Add Split';
    layout
    {
        area(content)
        {
            field(Cantidad; Cantidad)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                Editable = true;
            }

        }
    }

    var
        Cantidad: Integer;


    procedure GetCantidad(): Decimal
    begin
        exit(Cantidad);
    end;


}