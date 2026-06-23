page 50096 "Filtros Temporal Envases"
{

    PageType = StandardDialog;
    Caption = 'Filtros Temporal Envases';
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
            field(Espana; Espana)
            {
                ApplicationArea = All;
                Caption = 'Spain';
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
        Espana: Boolean;


    procedure GetFechaDesde(): Date
    begin
        exit(FechaDesde);
    end;

    procedure GetFechaHasta(): Date
    begin
        exit(FechaHasta);
    end;

    procedure GetEspana(): Boolean
    begin
        exit(Espana);
    end;


}