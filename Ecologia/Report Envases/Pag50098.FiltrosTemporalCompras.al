page 50098 "Filtros Temporal Compras"
{

    PageType = StandardDialog;
    Caption = 'Filtros Temporal Compras';
    layout
    {
        area(content)
        {
            field(FechaDesde; FechaDesde)
            {
                ApplicationArea = All;
                Caption = 'Date from';
                Editable = true;
            }
            field(FechaHasta; FechaHasta)
            {
                ApplicationArea = All;
                Caption = 'Date until';
                Editable = true;
            }
            field(Extranjero; Extranjero)
            {
                ApplicationArea = All;
                Caption = 'Foreign';
                Editable = true;
            }

        }
    }

    var
        Cantidad: Decimal;
        PesoNetoEnvase: Decimal;
        PesoBrutoEnvase: Decimal;
        PesoNetoResto: Decimal;
        PesoBrutoResto: Decimal;
        CantidadSet: Decimal;
        FechaDesde: Date;
        FechaHasta: Date;
        Extranjero: Boolean;


    procedure GetFechaDesde(): Date
    begin
        exit(FechaDesde);
    end;

    procedure GetFechaHasta(): Date
    begin
        exit(FechaHasta);
    end;

    procedure Getextranjero(): Boolean
    begin
        exit(Extranjero);
    end;


}