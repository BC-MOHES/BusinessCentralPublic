page 50033 "Perdida de Peso"
{

    PageType = StandardDialog;
    Caption = 'Weightloss';
    layout
    {
        area(content)
        {
            field(Cantidad; Cantidad)
            {
                ApplicationArea = All;
                CaptionClass = CaptionField;
                Editable = true;
                Caption = 'Quantity';
            }

        }
    }

    var
        Cantidad: Decimal;
        CaptionField: Text[120];


    procedure GetCantidad(): Decimal
    begin
        exit(Cantidad);
    end;

    procedure SetCaption(valCaption: Text[120])
    begin
        CaptionField := valCaption;
    end;


}