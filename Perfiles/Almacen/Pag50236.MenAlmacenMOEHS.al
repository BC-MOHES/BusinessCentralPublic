/// <summary>
/// Page Menú_Almacen_MOEHS (ID 50073).
/// </summary>
page 50236 "Menú_Almacen_MOEHS"
{
    Caption = 'MOEHS_Warehouse_Menu';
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
        area(Sections)
        {

            group("Ventas y compras")
            {
                Caption = 'Sales and purchases';

                action("Pedidos venta")
                {
                    Caption = 'Sales orders';
                    RunObject = page "Sales Order List";
                    ApplicationArea = all;
                }
                action("Devoluciones ventas")
                {
                    Caption = 'Sales Return';
                    RunObject = page "Sales Return Order List";
                    ApplicationArea = all;
                }
                action("Pedidos compra")
                {
                    Caption = 'Purchase Order';
                    RunObject = page "Purchase Order List";
                    ApplicationArea = all;
                }
                action("Devoluciones compras")
                {
                    Caption = 'Purchase Return';
                    RunObject = page "Purchase Return Order List";
                    ApplicationArea = all;
                }

                action("Reservas ")
                {
                    Caption = 'Reservation';
                    RunObject = page "Reservation Entries";
                    ApplicationArea = all;
                }
            }
            group("Datos referencia")
            {
                Caption = 'Datos referencia';

                action("Productos")
                {
                    Caption = 'Products';
                    RunObject = page "Item List";
                    ApplicationArea = all;
                }
                action("Clientes")
                {
                    Caption = 'Customer';
                    RunObject = page "Customer List";
                    ApplicationArea = all;
                }
                action("Proveedores")
                {
                    Caption = 'Suppliers';
                    RunObject = page "Vendor List";
                    ApplicationArea = all;
                }
                action("Almacen")
                {
                    Caption = 'Location';
                    RunObject = page "Location List";
                    ApplicationArea = all;
                }
                action("Transportista")
                {
                    Caption = 'Shipping';
                    RunObject = page "Shipping Agents";
                    ApplicationArea = all;
                }
            }
            group("Documentos históricos")
            {
                Caption = 'Historical documents';

                action("Histórico envíos almacén")
                {
                    Caption = 'Historical warehouse shipments';
                    RunObject = page "Posted Whse. Shipment List";
                    ApplicationArea = all;
                }
                action("Histórico albaranes venta")
                {
                    Caption = 'Historical sales delivery notes';
                    RunObject = page "Posted Sales Shipments";
                    ApplicationArea = all;
                }
                action("Histórico envíos transferencia")
                {
                    Caption = 'Historical transfer shipments';
                    RunObject = page "Posted Transfer Shipments";
                    ApplicationArea = all;
                }
                action("Histórico envíos devolución")
                {
                    Caption = 'Historical return shipments';
                    RunObject = page "Posted Return Shipments";
                    ApplicationArea = all;
                }
                action("Histórico recep. almacén")
                {
                    Caption = 'Reception history store';
                    RunObject = page "Posted Whse. Receipt List";
                    ApplicationArea = all;
                }
                action("Histórico albaranes compra")
                {
                    Caption = 'Historical purchase delivery notes';
                    RunObject = page "Posted Purchase Receipts";
                    ApplicationArea = all;
                }
                action("Report Recepciones Pendientes")
                {
                    Caption = 'Report Pending Receptions';
                    RunObject = Report "Estimated delivery order list";
                    ApplicationArea = All;
                }
                action("Histórico ajustes de consumo")
                {
                    Caption = 'Historical consumption adjustments';
                    RunObject = page "Ajuste Consumo Order Archives";
                    ApplicationArea = All;
                }
                action("Histórico órdenes de mantenimiento")
                {
                    Caption = 'Historical maintenance orders';
                    RunObject = page "Maintenance Order Archives";
                    ApplicationArea = All;
                }
                action("Histórico No en OP")
                {
                    Caption = 'Historical Not in OP';
                    RunObject = page "NON Order Archives";
                    ApplicationArea = All;
                }
                action("Historical destruction orders")
                {
                    Caption = 'Historical destruction orders';
                    RunObject = page "DestroyPAPIAPROB Archives";
                    ApplicationArea = All;
                }
                action("Histórico órdenes de ecologia")
                {
                    Caption = 'Historical orders of ecology';
                    RunObject = page "Eco Order Archives";
                    ApplicationArea = All;
                }
                action("Histórico órdenes de limpieza")
                {
                    Caption = 'Historical cleaning orders';
                    RunObject = page "Clean Order Archives";
                    ApplicationArea = All;
                }
            }
            group("Documentos registrados")
            {
                Caption = 'Registered documents';

                action("Picking registrados")
                {
                    Caption = 'Registered Picking';
                    RunObject = page "Registered Whse. Picks";
                    ApplicationArea = all;
                }
                action("Almacenamientos registrados")
                {
                    Caption = 'Registered storages';
                    RunObject = page "Registered Whse. Put-aways";
                    ApplicationArea = all;
                }
                action("Movimientos registrados")
                {
                    Caption = 'Recorded movements';
                    RunObject = page "Registered Whse. Movements";
                    ApplicationArea = all;
                }
            }
            group("Tareas ")
            {
                Caption = 'Tasks';

                action("Almacén")
                {
                    Caption = 'Store';
                    RunObject = page "Location List";
                    ApplicationArea = all;
                }
                action("Recepciones")
                {
                    Caption = 'Receipts';
                    RunObject = page "Recepciones 1";
                    ApplicationArea = all;
                }
                action("Recepciones Standares BC")
                {
                    Caption = 'BC Standard Receptions';
                    RunObject = page "Warehouse Receipts";
                    ApplicationArea = all;
                }
                action("Expediciones")
                {
                    Caption = 'Warehouse shipments';
                    RunObject = page "Expediciones 1";
                    ApplicationArea = all;
                }
                action("Envíos Almacén STD")
                {
                    Caption = 'STD Warehouse Shipments';
                    RunObject = page "Warehouse Shipment List";
                    ApplicationArea = all;
                }
                action("Preparación partida")
                {
                    Caption = 'Split preparation';
                    RunObject = page "NEW Preparación Partidas 0";
                    ApplicationArea = all;
                }

                group(Consulta)
                {
                    Caption = 'Consultation';

                    action("Inventario ")
                    {
                        Caption = 'Inventory Overview';
                        RunObject = page "Inventory Overview";
                        ApplicationArea = all;
                    }
                    action("Estados materiales")
                    {
                        Caption = 'Material states';
                        RunObject = page "Estado Materiales";
                        ApplicationArea = all;
                    }
                    action("Alerta Retest")
                    {
                        Caption = 'Retest Alert';
                        RunObject = page "Inventory Overview";
                        ApplicationArea = all;
                    }
                }
                action("Muestreo")
                {
                    Caption = 'Sampling';
                    RunObject = page "Muestreo 1";
                    ApplicationArea = all;
                }
                action("Traspaso Almacén")
                {
                    Caption = 'Warehouse/Location Transfer';
                    RunObject = page "Transferencias";
                    ApplicationArea = all;
                }

            }
            group("Propuestas de compra")
            {
                Caption = 'Purchase proposals';

                action("Lista de Compra")
                {
                    Caption = 'Purchase proposals';
                    RunObject = page "Lista propuestas compra";
                    ApplicationArea = all;
                }
                action("Lista de aceptables")
                {
                    Caption = 'Accepted Purchase Proposals';
                    RunObject = page "Propuestas de compra aceptadas";
                    ApplicationArea = all;
                }
                action("Lista de Compras Rechazadas")
                {
                    Caption = 'Rejected Purchase Proposals';
                    RunObject = page "Propuestas de compra rechazada";
                    ApplicationArea = all;
                }
                action("Lista de Compras Cerradas")
                {
                    Caption = 'Closed Purchase Proposals';
                    RunObject = page "Propuestas de compra cerradas";
                    ApplicationArea = all;
                }

            }
            group("Ordenes de Mantenimiento")
            {
                Caption = 'Maintenance Orders';

                action("Ordenes de Ajustes Consumos")
                {
                    Caption = 'Consumption Adjustment Orders';
                    RunObject = Page "Ajustes Consumos Orders";
                    ApplicationArea = All;
                }
                action("Ordenes de Mantenimiento ")
                {
                    Caption = 'Maintenance Orders';
                    RunObject = Page "Maintenance Orders";
                    ApplicationArea = All;
                }
                action("NO en OPs")
                {
                    Caption = 'Orders vs Production';
                    RunObject = Page "NON Orders";
                    ApplicationArea = All;
                }

                action("Destrucción")
                {
                    Caption = 'Destruction';
                    RunObject = page "DestroyPAPIAPROB Orders";
                    ApplicationArea = all;
                }
                action("Ecologia")
                {
                    Caption = 'Ecology';
                    RunObject = page "Eco Orders";
                    ApplicationArea = all;
                }
                action("Limpieza")
                {
                    Caption = 'Cleaning';
                    RunObject = page "Clean Orders";
                    ApplicationArea = all;
                }
            }
            group("Histórico Ordenes de Mantenimiento")
            {
                Caption = 'Historical Ord. Maintenance';

                action("Hist. Ord. de Ajustes Consumos")
                {
                    Caption = 'Hist. Ord. Consumption Adjustments';
                    RunObject = Page "Ajuste Consumo Order Archives";
                    ApplicationArea = All;
                }
                action("Hist. Ord. de Mantenimiento ")
                {
                    Caption = 'Hist. Ord. of maintenance';
                    RunObject = Page "Maintenance Order Archives";
                    ApplicationArea = All;
                }
                action("Hist. NO en OPs")
                {
                    Caption = 'Hist. Orders vs Production';
                    RunObject = Page "NON Order Archives";
                    ApplicationArea = All;
                }

                action("Hist. Destrucción")
                {
                    Caption = 'Hist. Destruction';
                    RunObject = page "DestroyPAPIAPROB Archives";
                    ApplicationArea = all;
                }
                action("Hist. Ecologia")
                {
                    Caption = 'Hist. Ecology';
                    RunObject = page "Eco Order Archives";
                    ApplicationArea = all;
                }
                action("Hist. Limpieza")
                {
                    Caption = 'Hist. Cleaning';
                    RunObject = page "Clean Order Archives";
                    ApplicationArea = all;
                }
            }
            group("Tablets")
            {
                Caption = 'Tablets';

                action("Picking")
                {
                    Caption = 'Picking';
                    RunObject = page "NEW Preparación Partidas 0";
                    ApplicationArea = all;
                }
                action("Recepción")
                {
                    Caption = 'Reception';
                    RunObject = page "Recepciones 1";
                    ApplicationArea = all;
                }
                action("Muestreo ")
                {
                    Caption = 'Sampling';
                    RunObject = page "Muestreo 1";
                    ApplicationArea = all;
                }
            }
            group(Incidencias)
            {
                action("Lista incidencias")
                {
                    Caption = 'Incident list';
                    RunObject = page "Lista Incidencias";
                    ApplicationArea = all;
                }
                action("Lista incidencias cerradas")
                {
                    Caption = 'List of closed incidents';
                    RunObject = page "Lista Incidencias Cerradas";
                    ApplicationArea = all;
                }
            }
        }
        //Barra de navegación
        area(Embedding)
        {
            action("Gestión Impresión Etiquetas LIMS")
            {
                Caption = 'Gestión Impresión Etiquetas';
                RunObject = page "GestiónEtiquetasLink";
                ApplicationArea = All;
            }
            action("Editar etiquetas")
            {
                Caption = 'Label Printing Management';
                RunObject = report 50090;
                ApplicationArea = All;
            }

            action("Envíos Almacén")
            {
                Caption = 'Warehouse Shipping';
                RunObject = page "Expediciones 1";
                ApplicationArea = all;

            }
            action("Recepciones Almacén")
            {
                Caption = 'Warehouse Receptions';
                RunObject = page "Recepciones 1";
                ApplicationArea = all;
            }
            action("Peds. Transfer")
            {
                Caption = 'Peds. Transfer';
                RunObject = page "Transfer Orders";
                ApplicationArea = all;
            }
            action("Órdenes Producción lanzadas")
            {
                Caption = 'Released Production Orders';
                RunObject = page "Released Production Orders";
                ApplicationArea = all;
            }
            action("Almacén ")
            {
                Caption = 'Store';
                RunObject = page "Location List";
                ApplicationArea = all;
            }
            action("Contenidos ubicación")
            {
                Caption = 'Location contents';
                RunObject = page "Bin Contents List";
                ApplicationArea = all;
            }

            action("Inventario")
            {
                Caption = 'Inventory';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Movs. Productos")
            {
                Caption = 'Movs. Products';
                RunObject = Page "Item Ledger Entries";
                ApplicationArea = All;

            }
            action("Reservas")
            {
                Caption = 'Reservation Entries';
                RunObject = Page "Reservation Entries";
                ApplicationArea = All;

            }
            action("Listas solicitudes reimpresión")
            {
                Caption = 'Listas solicitudes reimpresión';
                RunObject = page "Lista solicitudes reimpresion";
                ApplicationArea = all;
            }
            action("Lisatdo Movimientos Stock Detalle")
            {
                Caption = 'Listado Movimientos Stock Detalle';
                RunObject = report "Inventory - Transaction OP";
                ApplicationArea = all;
            }
            action("Report SEVESO")
            {
                Caption = 'SEVESO Report';
                RunObject = report "SEVESO Report";
                ApplicationArea = all;
            }
            action("Limpieza de salas")
            {
                Caption = 'Room cleaning';
                RunObject = page CleaningRooms_List;
                ApplicationArea = all;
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

        }
        // area(Processing)
        // {
        //     action("Traspaso entre Almacenes/Ubicaciones")
        //     {
        //         Caption = 'Transfer between Warehouses/Locations';
        //         RunObject = page "Transferencias";
        //         ApplicationArea = all;
        //     }

        // }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Almacen_MOEHS
{
    ProfileDescription = 'Menú_Almacen_MOEHS';
    RoleCenter = Menú_Almacen_MOEHS;
    Caption = 'MOEHS_Warehouse_Menu';
}
