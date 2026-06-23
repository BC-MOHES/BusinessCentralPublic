page 50025 "Cambiar RetestDate"
{

    PageType = StandardDialog;
    Caption = 'Cambiar Fecha';
    layout
    {
        area(content)
        {
            field(ItemNo; ItemNo)
            {
                ApplicationArea = All;
                Caption = 'Item No.';
                Editable = false;
            }
            field(VariantNo; VariantNo)
            {
                ApplicationArea = All;
                Caption = 'Variant No.';
                Editable = false;
            }
            field(LotNo; LotNo)
            {
                ApplicationArea = All;
                Caption = 'Lot No.';
                Editable = false;
            }
            field(OldRetestDate; OldRestestDate)
            {
                ApplicationArea = All;
                Caption = 'Original Date';
                Editable = false;
            }
            field(RestestDate; RestestDate)
            {
                ApplicationArea = All;
                Caption = 'New Date';
            }

            field(Comentario; Comentario)
            {
                ApplicationArea = All;
                Caption = 'Reason for change';
            }

        }
    }

    var
        RestestDate: Date;
        OldRestestDate: Date;
        ItemNo: Code[20];
        VariantNo: Code[10];
        LotNo: Code[50];
        Comentario: Text;

    procedure GetDate(): Date
    begin
        exit(RestestDate);
    end;

    procedure GetComment(): Text
    begin
        exit(Comentario);
    end;

    procedure SetItemInfo(NewItemNo: Code[20]; NewVariantNo: Code[10]; NewLotNo: Code[50]; NewOldRetestDate: Date)
    begin
        ItemNo := NewItemNo;
        VariantNo := NewVariantNo;
        LotNo := NewLotNo;
        OldRestestDate := NewOldRetestDate;
    end;

    procedure ChangeDate() ReturnValue: Date
    var
        RecAux: Record "Lot No. Information";

    begin
        if RecAux.Get(ItemNo, VariantNo, LotNo) then begin
            RecAux."Retest Date" := GetDate();
            RecAux.Modify(true);
        end;
        ReturnValue := GetDate();
    end;

    procedure ChangeDateCreacion() ReturnValue: Date
    var
        RecAux: Record "Lot No. Information";

    begin
        if RecAux.Get(ItemNo, VariantNo, LotNo) then begin
            RecAux."Fecha de creación" := GetDate();
            RecAux.Modify(true);
        end;
        ReturnValue := GetDate();
    end;
}