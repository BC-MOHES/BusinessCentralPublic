page 50031 "Añadir Cantidad Salida"
{

    PageType = StandardDialog;
    Caption = 'Add Output Quantity';
    layout
    {
        area(content)
        {
            field(Cantidad; Cantidad)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                Editable = true;
            }
            field(PesoNetoEnvase; PesoNetoEnvase)
            {
                ApplicationArea = All;
                Caption = 'Package Net Weight';
                Editable = true;
                Visible = BoolVisibility;
            }
            field(PesoBrutoEnvase; PesoBrutoEnvase)
            {
                ApplicationArea = All;
                Caption = 'Package Gross Weight';
                Editable = true;
                Visible = BoolVisibility;
            }
            field(PesoNetoResto; PesoNetoResto)
            {
                ApplicationArea = All;
                Caption = 'Remaining Net Weight';
                Editable = true;
                Visible = BoolVisibility;
            }
            field(PesoBrutoResto; PesoBrutoResto)
            {
                ApplicationArea = All;
                Caption = 'Remaining Gross Weight';
                Editable = true;
                Visible = BoolVisibility;
            }
            field(ItemNo; ItemNo."No.")
            {
                ApplicationArea = All;
                Caption = 'Item No';
                Editable = true;
                Visible = BoolDisolvent;
                TableRelation = Item."No.";
            }
            field(LotNo; LotNo)
            {
                ApplicationArea = All;
                Caption = 'Lot No';
                Editable = true;
                Visible = BoolDisolvent;
            }
            field(CreationDate; CreationDate)
            {
                ApplicationArea = All;
                Caption = 'Creation Date';
                Editable = true;
                Visible = BoolDisolvent;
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
        ItemNo: Record Item;
        VariantCode: Code[20];
        LotNo: Code[20];
        CreationDate: Date;
        BoolVisibility: Boolean;
        BoolDisolvent: Boolean;


    procedure GetCantidad(): Decimal
    begin
        exit(Cantidad);
    end;

    procedure GetPesoNetoEnvase(): Decimal
    begin
        exit(PesoNetoEnvase);
    end;

    procedure GetPesoBrutoEnvase(): Decimal
    begin
        exit(PesoBrutoEnvase);
    end;

    procedure GetPesoNetoResto(): Decimal
    begin
        exit(PesoNetoResto);
    end;

    procedure GetPesoBrutoResto(): Decimal
    begin
        exit(PesoBrutoResto);
    end;

    procedure setCantidad(VarCantidad: Decimal)
    begin
        Cantidad := VarCantidad;
    end;

    procedure SetVisibility()
    begin
        BoolVisibility := true;
    end;

    procedure setDisolvent()
    begin
        BoolDisolvent := true;
    end;

    procedure GetItem(): Code[20]
    begin
        exit(ItemNo."No.");
    end;

    procedure GetVariant(): Code[20]
    begin
        exit(VariantCode);
    end;

    procedure GetLotNo(): Code[20]
    begin
        exit(LotNo);
    end;

    procedure GetCreationDate(): Date
    begin
        exit(CreationDate);
    end;

}