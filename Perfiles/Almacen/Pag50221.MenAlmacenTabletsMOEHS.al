page 50221 "Menú_Almacen_Tablets_MOEHS"
{
    Caption = 'Menu_Warehouse_Tablets_MOEHS';
    PageType = RoleCenter;
    //SourceTable = "";

    layout
    {
        area(RoleCenter)
        {
            part(Control1; "Cabecera_Almacén")
            {
                ApplicationArea = All;
            }
            /*part(Control2; "Tablets_Almacen")
            {
                ApplicationArea = All;
            }*/
        }


    }


    actions
    {
        //Menús de navegación

        //Barra de navegación
        area(Embedding)
        {
            action("Recepciones Almacén")
            {
                Caption = 'Warehouse Receptions';
                RunObject = page "Recepciones 1";
                ApplicationArea = all;
            }
            action("Recepciones Standares BC")
            {
                Caption = 'BC Standard Receptions';
                RunObject = page "Warehouse Receipts";
                ApplicationArea = all;
            }
            action("Muestreo")
            {
                Caption = 'Sampling';
                RunObject = page "Muestreo 1";
                ApplicationArea = all;
            }
            action("Preparación partida")
            {
                Caption = 'Split preparation';
                RunObject = page "NEW Preparación Partidas 0";
                ApplicationArea = all;
            }
            action("Lista limpieza de salas")
            {
                Caption = 'Room cleaning list';
                RunObject = page CleaningRooms_List;
                ApplicationArea = all;
            }
            action("Pedidos compra")
            {
                Caption = 'Purchase orders';
                RunObject = page "Purchase Order List";
                ApplicationArea = all;
            }
            action("Pedidos venta")
            {
                Caption = 'Sales orders';
                RunObject = page "Sales Order List";
                ApplicationArea = all;
            }
            action("Inventario")
            {
                Caption = 'Inventory';
                RunObject = Page "Inventory Overview";
                RunPageLink = "Location Code" = const('MOEHS');
                ApplicationArea = All;
            }
            action("Listado Stock Detalle Almacén")
            {
                Caption = 'Stock List by Lots';
                RunObject = report "Warehouse Stock Detail List";
                ApplicationArea = all;
            }
            action("Movs. Productos")
            {
                Caption = 'Movs. Products';
                RunObject = Page "Item Ledger Entries";
                ApplicationArea = All;

            }
            action("Productos por Almacén")
            {
                Caption = 'Products by Warehouse';
                RunObject = page "Productos por Almacen";
                ApplicationArea = All;
            }
            action("Devoluciones")
            {
                Caption = 'Returns';
                RunObject = page "Devoluciones Fabrica";
                ApplicationArea = All;
            }
            action("Traspaso Almacén")
            {
                Caption = 'Warehouse/Location Transfer';
                RunObject = page "Transferencias";
                ApplicationArea = all;
            }
            action("Expediciones")
            {
                Caption = 'Warehouse shipments';
                RunObject = page "Expediciones 1";
                ApplicationArea = all;
            }
        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Almacen_Tablets_MOEHS
{
    ProfileDescription = 'Menú_Almacen_Tablets_MOEHS';
    RoleCenter = Menú_Almacen_Tablets_MOEHS;
    Caption = 'Menu_Warehouse_Tablets_MOEHS';
}
