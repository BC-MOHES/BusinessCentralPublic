page 50029 "Imagenes Pedidos List"
{

    ApplicationArea = All;
    Caption = 'Imágenes Pedidos List';
    PageType = List;
    SourceTable = "Imagenes pedidos";
    //SourceTableView = sorting("No Registro");
    Editable = false;
    //CardPageId = "Production Structure";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No. pedido"; "No. pedido")
                {
                    ToolTip = 'No. del pedido';
                    ApplicationArea = All;
                }
                field("Tipo pedido"; "Tipo pedido")
                {
                    ToolTip = 'Tipo de pedido';
                    ApplicationArea = All;
                }
                field(Imagen; Imagen)
                {
                    ToolTip = 'Imagen';
                    ApplicationArea = All;
                }
            }
        }
    }
}