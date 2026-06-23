page 50134 "Análisis compras"
{
    // 004 29/10/18 MOEHS VCC: creación informe.

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Analisis compras";

    layout
    {
        area(content)
        {
            field("Filtro producto"; g_txtFiltroProducto)
            {
                Caption = 'Item Filter';
            }
            field("Filtro fecha"; g_txtFiltroFecha)
            {
                Caption = 'Date Filter';
            }
            repeater(Group)
            {
                field("Cód. producto"; "Cód. producto")
                {
                }
                field(Descripción; Descripción)
                {
                }
                field(Empresa; Empresa)
                {
                }
                field(Stock; Stock)
                {
                }
                field("Pedidos compra"; "Pedidos compra")
                {
                }
                field("Consumos OP"; "Consumos OP")
                {
                }
                field("Proyección a fecha"; "Proyección a fecha")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        g_txtFiltroProducto: Text[100];
        g_txtFiltroFecha: Text[100];

    procedure SetFiltroProducto(txtFiltroProducto: Text[100])
    begin
        g_txtFiltroProducto := txtFiltroProducto;
    end;

    procedure SetFiltroFecha(txtFiltroFecha: Text[100])
    begin
        g_txtFiltroFecha := txtFiltroFecha;
    end;
}

