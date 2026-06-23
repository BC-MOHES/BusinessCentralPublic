page 50076 "Filtro Almacén"
{

    PageType = StandardDialog;
    Caption = 'Warehouse Filters';
    layout
    {
        area(content)
        {
            field(Almacen; Almacen.Code)
            {
                ApplicationArea = All;
                Caption = 'Warehouse';
                Editable = true;
                TableRelation = Location;
            }

        }
    }

    var

        Almacen: Record Location;

    procedure GetAlmacen(): Code[10]
    begin
        exit(Almacen.Code);
    end;


}