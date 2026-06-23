page 50026 "Solicitación Motivo Cambio"
{

    PageType = StandardDialog;
    Caption = 'Solicitación Motivo Cambio';
    layout
    {
        area(content)
        {
            field(ItemNo; ItemNo)
            {
                ApplicationArea = All;
                Caption = 'Item No';
                Editable = false;
            }
            field(VariantNo; VariantNo)
            {
                ApplicationArea = All;
                Caption = 'Variant No';
                Editable = false;
            }
            field(LotNo; LotNo)
            {
                ApplicationArea = All;
                Caption = 'Lot No';
                Editable = false;
            }
            field(ValOriginal; ValOriginal)
            {
                ApplicationArea = All;
                Caption = 'Original Value';
                Editable = false;
            }
            field(ValFinal; ValFinal)
            {
                ApplicationArea = All;
                Caption = 'Final Value';
                Editable = false;
            }
            field(Comentario; Comentario)
            {
                ApplicationArea = All;
                Caption = 'Reason for change';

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


    trigger OnQueryClosePage(CloseAction: Action): Boolean;

    var

    begin

        // if CloseAction = Action::OK then begin
        //     if Comentario = '' then
        //         Error('Debe poner motivo del cambio')
        //     else
        //         exit(true);
        // end;
    end;

    procedure GetComment(): Text
    begin
        exit(Comentario);
    end;

    procedure SetItemInfo(NewItemNo: Code[20]; NewVariantNo: Code[10]; NewLotNo: Code[50]; NewValOriginal: Code[20]; NewValFinal: Code[20])
    begin
        ItemNo := NewItemNo;
        VariantNo := NewVariantNo;
        LotNo := NewLotNo;
        ValOriginal := NewValOriginal;
        ValFinal := NewValFinal;
    end;

    procedure PutComment() ReturnValue: text
    var
        RecAux: Record "Lot No. Information";

    begin
        if RecAux.Get(ItemNo, VariantNo, LotNo) then begin
            ReturnValue := GetComment();
        end;

    end;
}