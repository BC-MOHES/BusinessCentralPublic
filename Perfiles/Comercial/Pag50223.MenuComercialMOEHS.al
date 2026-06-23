
/// <summary>
/// Page Menu_Comercial_MOEHS (ID 50223).
/// </summary>
page 50223 "Menu_Comercial_MOEHS"
{
    Caption = 'Commercial menu';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control1; "Cabecera_Comercial")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        //Menus
        area(Sections)
        {
            group("Productos ")
            {
                Caption = 'Items';

                action("Productos")
                {
                    Caption = 'Items';
                    RunObject = page "Item List";
                    ApplicationArea = all;
                }
                action("Movs. producto")
                {
                    Caption = 'Item Ledger Entries';
                    RunObject = page "Item Ledger Entries";
                    ApplicationArea = all;
                }
                action("Visión general inventario")
                {
                    Caption = 'Inventory Overview';
                    RunObject = page "Inventory Overview";
                    ApplicationArea = all;
                }
                action("Listado Stock Detalle Almacén")
                {
                    Caption = 'Warehouse Stock Detail List';
                    RunObject = report "Warehouse Stock Detail List";
                    ApplicationArea = all;
                }
            }
            group("Clientes / Contactos")
            {
                Caption = 'Cusromers / Contacts';

                action("Clientes ")
                {
                    Caption = 'Customer';
                    RunObject = page "Customer List";
                    ApplicationArea = all;
                }
                action("Contactos ")
                {
                    Caption = 'Contacts';
                    RunObject = page "Contact List";
                    ApplicationArea = all;
                }
                action("Lista especificaciones de envío")
                {
                    Caption = 'Shipment Specifications List';
                    RunObject = page "Shipment Specifications List";
                    ApplicationArea = all;
                }
            }
            group("Ofertas")
            {
                Caption = 'Quotes';

                action("Calidades")
                {
                    Caption = 'Qualities';
                    RunObject = page "Qualities MOEHS ";
                    ApplicationArea = all;
                }
                action("Ofertas  ")
                {
                    Caption = 'Quotes';
                    RunObject = page "Sales Quotes";
                    ApplicationArea = all;
                }
            }
            group("Pedidos")
            {
                Caption = 'Orders';

                action("Ped. en curso")
                {
                    Caption = 'Orders in progress';
                    RunObject = page "Pedidos Venta En Curso";
                    RunPageView = where("Completely Shipped" = const(false), "Document Type" = CONST(Order));
                    ApplicationArea = all;
                }
                action("Todos")
                {
                    Caption = 'All';
                    RunObject = page "Sales Order List";
                    ApplicationArea = all;
                }
            }
            group("Historicos")
            {
                action("Histórico albaranes venta")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = page "Posted Sales Shipments";
                    ApplicationArea = all;
                }
                action("Lista hist. factura venta")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = page "Posted Sales Invoices";
                    ApplicationArea = all;
                }
                action("Lista hist. abono venta")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = page "Posted Sales Credit Memos";
                    ApplicationArea = all;
                }
                action("Histórico recep. devolucion")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = page "Posted Return Receipts";
                    ApplicationArea = all;
                }
            }
            group(Incidents)
            {
                action("Lista incidencias")
                {
                    Caption = 'Incidents List';
                    RunObject = page "Lista Incidencias";
                    ApplicationArea = all;
                }
                action("Lista incidencias cerradas")
                {
                    Caption = 'Closed Incidents List';
                    RunObject = page "Lista Incidencias Cerradas";
                    ApplicationArea = all;
                }
            }
            group(Tareas)
            {
                Caption = 'BC Developments';
                action("Lista tareas")
                {
                    Caption = 'BC Developments List';
                    RunObject = page "Lista Gestion Tareas MOEHS";
                    ApplicationArea = all;
                }
            }
        }

        //Accesos directos
        area(Embedding)
        {
            action("Ofertas ")
            {
                Caption = 'Quotes';
                RunObject = page "Sales Quotes";
                ApplicationArea = all;
            }
            action("Movs. cola proyecto")
            {
                Caption = 'Job Queue Entries';
                RunObject = page "Job Queue Entries";
                ApplicationArea = all;
            }
            action("Cartera de pedidos de venta")
            {
                Caption = 'Sales order book';
                RunObject = report "Cartera de Pedidos de Venta"; //?
                ApplicationArea = all;
            }
            action("Pedidos en curso")
            {
                Caption = 'Orders in progress';
                RunObject = page "Pedidos Venta En Curso";
                RunPageView = where("Completely Shipped" = const(false), Ship = const(false), "Document Type" = CONST(Order));
                ApplicationArea = all;
            }
            action("Inventario")
            {
                Caption = 'Inventory PPAA';
                RunObject = page "Inventory Overview";
                RunPageLink = "Item No." = filter('7*');
                ApplicationArea = all;
            }
            action("Calidades ")
            {
                Caption = 'Qualities';
                RunObject = page "Qualities MOEHS ";  //????
                ApplicationArea = all;
            }
        }

        area(Creation)
        {
            action("Oferta")
            {
                Caption = 'Quote';
                RunObject = page "Sales Quote";
                RunPageMode = Create;
                ApplicationArea = all;
            }
            action("Pedido")
            {
                Caption = 'Order';
                RunObject = page "Sales Order";
                RunPageMode = Create;
                ApplicationArea = all;
            }
        }

        area(Processing)
        {

            action("Lista especificaciones de envío ")
            {
                Caption = 'Shipment Specifications List';
                RunObject = page "Shipment Specifications List";
                ApplicationArea = all;
            }
        }
        area(Reporting)
        {
            //
        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menu_Comercial_MOEHS
{
    ProfileDescription = 'Menu_Comercial_MOEHS';
    RoleCenter = Menu_Comercial_MOEHS;
    Caption = 'Commercial_Menu_MOEHS';
}


