/// <summary>
/// Page Datos QR (ID 50192).
/// </summary>
page 50192 "Datos QR"
{

    PageType = StandardDialog;
    Caption = 'Datos QR';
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
            field(ManufacturingDate; ManufacturingDate)
            {
                ApplicationArea = All;
                Caption = 'Date of Manufacture';
                Editable = true;
            }
            field(ExpiryDate; ExpiryDate)
            {
                ApplicationArea = All;
                Caption = 'Date of Expiry';
                Editable = true;
            }

            field(BatchSize; BatchSize)
            {
                ApplicationArea = All;
                Caption = 'Batch Size';
                Editable = true;
            }

        }
    }

    var
        ExpiryDate: Date;
        ManufacturingDate: Date;
        ItemNo: Code[20];
        VariantNo: Code[10];
        LotNo: Code[50];
        Comentario: Text;
        BatchSize: Decimal;

    procedure GetExpiryDate(): Date
    begin
        exit(ExpiryDate);
    end;

    procedure GetManufactureDate(): Date
    begin
        exit(ManufacturingDate);
    end;

    procedure GetBatchSize(): Decimal
    begin
        exit(BatchSize);
    end;

    procedure GetComment(): Text
    begin
        exit(Comentario);
    end;

    procedure SetItemInfo(NewItemNo: Code[20]; NewVariantNo: Code[10]; NewLotNo: Code[50]; RecManufacturingDate: Date; RecExpiryDate: Date; RecBatchSize: Decimal)
    begin
        ItemNo := NewItemNo;
        VariantNo := NewVariantNo;
        LotNo := NewLotNo;
        ManufacturingDate := RecManufacturingDate;
        ExpiryDate := RecExpiryDate;
        BatchSize := RecBatchSize;
    end;

    // procedure ChangeDate() ReturnValue: Date
    // var
    //     RecAux: Record "Lot No. Information";

    // begin
    //     if RecAux.Get(ItemNo, VariantNo, LotNo) then begin
    //         RecAux."Retest Date" := GetDate();
    //         RecAux.Modify(true);
    //     end;
    //     ReturnValue := GetDate();
    // end;
}