page 50246 "Solicitar Pedido Venta"
{
    // 248 01.09.20 VCC: Pantalla solicitar cantidad.

    PageType = StandardDialog;
    SourceTable = 2000000026;

    layout
    {
        area(content)
        {
            field(CodPedVenta; CodPedVenta)
            {
                ApplicationArea = All;
                Caption = 'Sales Order';

                trigger OnLookup(var Text: Text): Boolean
                var
                    EtiqQR: Record "Etiquetas QR";
                begin
                    EtiqQR.Reset();
                    EtiqQR.SetRange("No. etiqueta", '1');
                    EtiqQR.SetFilter(NPedido, '<>%1', '');
                    if Page.RunModal(Page::"Etiquetas QR", EtiqQR) = Action::LookupOK then
                        CodPedVenta := EtiqQR.NPedido;
                end;
            }
            field(NEtiqueta; NEtiqueta)
            {
                ApplicationArea = All;
                Caption = 'Label No.';
            }
        }
    }

    actions
    {
    }

    var
        CodPedVenta: Code[20];
        NEtiqueta: Integer;

    procedure GetCodPedVenta(): Code[20]
    begin
        EXIT(CodPedVenta);
    end;

    procedure GetNEtiqueta(): Integer
    begin
        EXIT(NEtiqueta);
    end;
}