
/// <summary>
/// Page Menú_Logistica_MOEHS (ID 50231).
/// </summary>
page 50232 "Menú_Logistica_MOEHS"
{
    Caption = 'Logistics_Menu_MOEHS';
    PageType = RoleCenter;


    //Cabecera
    layout
    {
        area(rolecenter)
        {
            part(Control1; "Cabecera_Logistica")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        //Menús de navegación
        area(Sections)
        {
            group("Ventas")
            {
                Caption = 'Sales';

                action("Contactos ")
                {
                    Caption = 'Contacts';
                    RunObject = Page "Contact List";
                    ApplicationArea = All;
                }

                action("Oferta venta")
                {
                    Caption = 'Sales Quotes';
                    RunObject = Page "Sales Quotes";
                    ApplicationArea = All;
                }
                action("Pedidos ventas")
                {
                    Caption = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                    ApplicationArea = All;
                }

                action("Pedidos de venta abiertos")
                {
                    Caption = 'Blanket Sales Orders';
                    RunObject = Page "Blanket Sales Orders";
                    ApplicationArea = All;
                }
                action("Pedidos bloqueados")
                {
                    Caption = 'Blocked orders';
                    RunObject = Page "Comandes Bloquejades";
                    ApplicationArea = All;
                }
                action("Facturas venta")
                {
                    Caption = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                    ApplicationArea = All;
                }

                action("Pedidos de devoluciones de venta")
                {
                    Caption = 'Sales Return Orders';
                    RunObject = Page "Sales Return Order List";
                    ApplicationArea = All;
                }
                action("Notas de abono de venta")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                    ApplicationArea = All;
                }

                action("Clientes ")
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                    ApplicationArea = All;
                }
                action("Productos ")
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ApplicationArea = All;
                }
                action("Devolución de ventas")
                {
                    Caption = 'Sales Return Orders';
                    RunObject = page "Sales Return Order List";
                    ApplicationArea = all;
                }


            }
            group("Documentos registrados")
            {
                Caption = 'Posted documents';

                action("Histórico facturas venta")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                    ApplicationArea = All;
                }
                action("Históricos notas abono venta")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                    ApplicationArea = All;
                }
                action("Histórico recep. devolución")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                    ApplicationArea = All;
                }
                action("Históricos albaranes venta")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                    ApplicationArea = All;
                }
                action("Archivos oferta venta")
                {
                    Caption = 'Sales Quote Archives';
                    RunObject = Page "Sales Quote Archives";
                    ApplicationArea = All;
                }
                action("Archivos pedido venta")
                {
                    Caption = 'Sales Order Archives';
                    RunObject = Page "Sales Order Archives";
                    ApplicationArea = All;
                }
                action("Archivos pedido devolucion venta")
                {
                    Caption = 'Sales Return List Archive';
                    RunObject = Page "Sales Return List Archive";
                    ApplicationArea = All;
                }
                action("Archivos de pedidos abiertos de venta")
                {
                    Caption = 'Blanket Sales Order Archives';
                    RunObject = Page "Blanket Sales Order Archives";
                    ApplicationArea = All;
                }

            }
            group("Instrastat")
            {
                Caption = 'Instrastat/S4';

                action("Lista Informes Intrastat")
                {
                    Caption = 'Intrastat Report List';
                    RunObject = Page "Intrastat Report List";
                    ApplicationArea = All;
                }
                // action("Libros diarios instrastat")
                // {
                //     Caption = 'Intrastat Journal Templates';
                //     RunObject = Page "Intrastat Journal Templates";
                //     ApplicationArea = All;
                // }
                action("Configuración de instrastat")
                {
                    Caption = 'Intrastat Setup';
                    RunObject = Page "Intrastat Report Setup";
                    ApplicationArea = All;
                }
                // action("Intrastat-test")
                // {
                //     Caption = 'Intrastat - Checklist';
                //     RunObject = Report "Intrastat - Checklist";
                //     ApplicationArea = All;
                // }
                action("Instrastat-formulario")
                {
                    Caption = 'Intrastat - Form';
                    RunObject = Report "Intrastat Report Get Lines";
                    ApplicationArea = All;
                }
                action("Carga Documentos S4")
                {
                    Caption = 'S4 Document Upload';
                    RunObject = Page "Ficha S4";
                    ApplicationArea = All;
                }
            }
            group("Informes")
            {
                Caption = 'Reports';

                action("Listado de pedidos luz verde ")
                {
                    Caption = 'Orders green light';
                    RunObject = Report "Orders green light";
                    ApplicationArea = All;
                }
                action("Cartera de pedidos venta")
                {
                    Caption = 'Sales order portfolio';
                    RunObject = Report "Cartera de Pedidos de Venta";
                    ApplicationArea = All;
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
                    Caption = 'Closed incident list';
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
        //Barra de navegación
        area(Embedding)
        {

            action("Contactos")
            {
                Caption = 'Contacts';
                RunObject = Page "Contact List";
                ApplicationArea = All;
            }

            action("Ofertas ventas")
            {
                Caption = 'Sales Quotes';
                RunObject = Page "Sales Quotes";
                ApplicationArea = All;

            }
            action("Pedidos venta")
            {
                Caption = 'Sales Order List';
                RunObject = Page "Sales Order List";
                ApplicationArea = All;

            }
            action("Clientes")
            {
                Caption = 'Customers';
                RunObject = Page "Customer List";
                ApplicationArea = All;

            }
            action("Productos")
            {
                Caption = 'Items';
                RunObject = Page "Item List";
                ApplicationArea = All;

            }

            action("Facturas")
            {
                Caption = 'Sales Invoice List';
                RunObject = Page "Sales Invoice List";
                ApplicationArea = All;

            }
            action("Transportistas")
            {
                Caption = 'Shipping Agents';
                RunObject = Page "Shipping Agents";
                ApplicationArea = All;

            }
            action("Visión general Inventario")
            {
                Caption = 'Inventory Overview';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            // action("Intrastat")
            // {
            //     Caption = 'Intrastat Journal Templates';
            //     RunObject = Page "Intrastat Journal Templates";
            //     ApplicationArea = All;

            // }
            action("Pedidos de transferencia")
            {
                Caption = 'Transfer Orders';
                RunObject = Page "Transfer Orders";
                ApplicationArea = All;

            }

            action("Envios almacén")
            {
                Caption = 'Warehouse shipments';
                RunObject = Page "Analysis Report Inventory";
                ApplicationArea = All;

            }
            action("Pedidos de compra")
            {
                Caption = 'Purchase Order List';
                RunObject = Page "Purchase Order List";
                ApplicationArea = All;

            }


        }
        //ACCIONES
        //Las acciones en este control aparecerán después de los area(creation)elementos. Puede agrupar acciones en submenús usando un groupcontrol.
        area(Processing)
        {
            /* action(SeeSalesInvoices)
             {
                 Caption = 'See Sales Invoices';
                 RunObject = Page "Posted Sales Invoices";
             }*/

        }
        //Las acciones en este control aparecerán primero en el área de acción y se mostrarán con un ícono más (+)
        area(Creation)
        {
            action("Pedido de compra")
            {
                Caption = 'Purchase Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Purchase Order";
                RunPageMode = Create;
            }
            action("Pedido transferencia")
            {
                Caption = 'Transfer Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Transfer Order";
                RunPageMode = Create;
            }

        }
        //Las acciones en este control aparecerán en último lugar en el área de acción. Se muestran con un icono de informe predeterminado.
        area(Reporting)
        {
            action("Cartera de compra")
            {
                Caption = 'Cartera Journal';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Cartera Journal";
                RunPageMode = Create;
            }
        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Logistica_MOEHS
{
    ProfileDescription = 'Menú_Logistica_MOEHS';
    RoleCenter = Menú_Logistica_MOEHS;
    Caption = 'Logistics_Menu_MOEHS';
}


