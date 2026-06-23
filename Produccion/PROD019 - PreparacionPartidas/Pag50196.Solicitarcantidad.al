page 50196 "Solicitar cantidad"
{
    // 248 01.09.20 VCC: Pantalla solicitar cantidad.

    PageType = StandardDialog;
    SourceTable = 2000000026;
    Caption = 'Request Quantity';

    layout
    {
        area(content)
        {
            field("Cantidad etiquetas a imprimir:"; g_decNewQuantity)
            {
                ApplicationArea = All;
                Visible = Visibility;
                Caption = 'Labels quantity to print: ';
            }
            field("Nuevo peso:"; g_decNewQuantity2)
            {
                ApplicationArea = All;
                Visible = VisibilityPesadas;
                Caption = 'New weight: ';
            }
            field("Motivo cambio pesada:"; MotivoCambioPesada)
            {
                ApplicationArea = All;
                Visible = VisibilityPesadas;
                MultiLine = true;
                Caption = 'Change heavy weight reason: ';
            }
            field("No. Item"; NItem)
            {
                ApplicationArea = all;
                Visible = Visibility;
                Caption = 'Item No.';
            }
            field("No. Lote"; NLote)
            {
                ApplicationArea = all;
                Visible = Visibility;
                Caption = 'Lot No.';
            }
        }
    }

    actions
    {
    }

    var
        g_decNewQuantity: Decimal;
        g_decNewQuantity2: Decimal;
        NItem: Code[20];
        NLote: Code[20];
        Visibility: Boolean;
        VisibilityPesadas: Boolean;
        MotivoCambioPesada: Text;

    procedure GetNewQty(): Decimal
    begin
        EXIT(g_decNewQuantity);
    end;

    procedure GetNewQty2(): Decimal
    begin
        EXIT(g_decNewQuantity2);
    end;

    procedure GetMotivoCambioPesada(): Text
    begin
        EXIT(MotivoCambioPesada);
    end;



    procedure SetNewQty(decQty: Decimal): Decimal
    begin
        g_decNewQuantity := decQty;
    end;

    procedure SetNItemNLote(varNItem: Code[20]; varNLote: Code[20])
    begin
        NItem := varNItem;
        NLote := varNLote;
    end;

    procedure SetVisibilidad()
    begin
        Visibility := false;
        VisibilityPesadas := true;
    end;

    procedure SetVisibilidad2()
    begin
        Visibility := true;
        VisibilityPesadas := false;
    end;
}

