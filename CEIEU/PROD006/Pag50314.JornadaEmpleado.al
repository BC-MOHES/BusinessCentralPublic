page 50314 "Jornada Empleado"
{
    PageType = ListPart;
    SourceTable = "Jornada Empleado";
    Editable = false;


    layout
    {
        area(Content)
        {
            repeater(List)
            {

                field(Resource; Resource)
                {
                    ApplicationArea = All;
                }
                field("Resource Name"; "Resource Name")
                {
                    ApplicationArea = All;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                }
                field(Turno; Turno)
                {
                    ApplicationArea = All;
                }
                field(Hours; Hours)
                {
                    ApplicationArea = All;
                }
                field(Minutes; Minutes)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        DecimalFinal: Decimal;
    begin
        //CONVERSIÓN DE DECIMAL A HORAS Y MINUTOS
        DecimalFinal := round(Rec.TiempoDecimal * 60, 1, '>');
        Rec.Hours := DecimalFinal DIV 60;
        Rec.Minutes := DecimalFinal MOD 60;
        Rec.Modify();
    end;

    // trigger OnOpenPage()
    // begin
    //     SetCurrentKey(Hours);
    //     SetAscending(Hours, true);
    // end;
}