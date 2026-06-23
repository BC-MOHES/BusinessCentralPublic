page 50071 "Panorama pedidos compra"
{
    // 129 19.09.19 MOEHS VCC: creación.

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = 50092;

    layout
    {
        area(content)
        {
            field("Filtro producto"; g_txtFiltroProducto)
            {
                Caption = 'Item Filter';
            }
            field("Filtro proveedor"; g_txtFiltroProveedor)
            {
                Caption = 'Vendor Filter';
            }
            field("Filtro fabricante"; g_txtFiltroFabricante)
            {
                Caption = 'Manufacturer Filter';
            }
            field("Filtro fecha emisión documento"; g_txtFiltroFecha)
            {
                Caption = 'Document issue date Filter';
            }
            field("Filtro fecha prometida"; g_txtFiltroFechaPrometida)
            {
                Caption = 'Promised date Filter';
            }
            field("Filtro fecha vencimiento"; g_txtFiltroFechaVencimiento)
            {
                Caption = 'Due date Filter';
            }
            repeater(Group)
            {
                field("Cód. producto"; "Cód. producto")
                {
                }

                field(Descripción; Descripción)
                {
                }
                field(Variante; Variante)
                {

                }
                field(Empresa; Empresa)
                {
                }
                field("Nº pedido compra"; "Nº pedido compra")
                {
                }
                field("Nº línea"; "Nº línea")
                {
                }
                field(Proveedor; Proveedor)
                {
                }
                field("Nombre proveedor"; "Nombre proveedor")
                {
                }
                field("Vendor Email"; "Vendor Email")
                {

                }
                field(Fabricante; Fabricante)
                {
                }
                field("Nombre fabricante"; "Nombre fabricante")
                {
                }
                field(Cantidad; Cantidad)
                {
                }
                field("Cantidad recepcionada"; "Cantidad recepcionada")
                {
                }
                field("Coste unitario"; "Coste unitario")
                {
                }
                field(Divisa; Divisa)
                {
                }
                field("Fecha recepción requerida"; "Fecha recepción requerida")
                {
                }
                field("Nº pedido abierto"; "Nº pedido abierto")
                {
                }
                field("Transaction Specification"; "Transaction Specification")
                {

                }
                field("Transport Method"; "Transport Method")
                {

                }
                field("Entry Point"; "Entry Point")
                {

                }
                field("Country Code Manufacturer"; "Country Code Manufacturer")
                {

                }
                field("Country Name Manufacturer"; "Country Name Manufacturer")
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
        g_txtFiltroFecha: Text;
        g_txtFiltroProveedor: Text[100];
        g_txtFiltroFabricante: Text[100];
        g_txtFiltroFechaPrometida: Text;
        g_txtFiltroFechaVencimiento: Text[100];


    procedure SetFiltroProducto(txtFiltroProducto: Text[100])
    begin
        g_txtFiltroProducto := txtFiltroProducto;
    end;

    procedure SetFiltroFecha(txtFiltroFecha: Text)
    begin
        g_txtFiltroFecha := txtFiltroFecha;
    end;

    procedure SetFiltroProveedor(txtFiltroProveedor: Text[100])
    begin
        g_txtFiltroProveedor := txtFiltroProveedor;
    end;

    procedure SetFiltroFabricante(txtFiltroFabricante: Text[100])
    begin
        g_txtFiltroFabricante := txtFiltroFabricante;
    end;

    procedure SetFiltroFechaPrometida(txtFiltroFechaPrometida: Text)
    begin
        g_txtFiltroFechaPrometida := txtFiltroFechaPrometida;
    end;

    procedure SetFiltroFechaVencimiento(txtFiltroFechaVencimiento: Text)
    begin
        g_txtFiltroFechaVencimiento := txtFiltroFechaVencimiento;
    end;
}

