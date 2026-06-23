page 50064 "Verificacion Producto Partida"
{
    // 248 01.09.20 VCC: Pantalla solicitar cantidad.

    PageType = StandardDialog;
    SourceTable = 2000000026;
    Caption = 'Picking Verification';

    layout
    {
        area(content)
        {

            field("No. Item"; NItem)
            {
                ApplicationArea = all;
                Caption = 'Item Scan';
            }
        }
    }

    actions
    {
    }

    var
        NItem: Code[20];

    procedure GetItem(): Code[20]
    begin
        EXIT(NItem);
    end;
}