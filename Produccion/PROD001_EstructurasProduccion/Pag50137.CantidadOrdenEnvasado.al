page 50137 "CantidadOrdenEnvasado"
{
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(Cantidad; Cantidad)
            {
                Caption = 'Quantity';
            }
        }
    }
    var
        Cantidad: Decimal;

    procedure GetComment(): Decimal
    begin
        exit(Cantidad);
    end;


}