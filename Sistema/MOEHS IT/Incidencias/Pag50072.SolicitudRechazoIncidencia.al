page 50072 "Sol. Rechazo Incidencia"
{

    PageType = StandardDialog;
    Caption = 'Solicitación Rechazo Incidencia';
    layout
    {
        area(content)
        {
            field(Comentario; Comentario)
            {
                ApplicationArea = All;
                Caption = 'Comentario';
                Editable = true;
                MultiLine = true;
            }
        }
    }

    var
        Comentario: Text;
        ItemNo: Code[20];
        VariantNo: Code[10];
        LotNo: Code[50];
        ValOriginal: Code[20];
        ValFinal: Code[20];


    procedure GetComment(): Text
    begin
        exit(Comentario);
    end;

    procedure PutComment() ReturnValue: text
    var
        RecAux: Record "Lot No. Information";

    begin
        ReturnValue := GetComment();

    end;
}