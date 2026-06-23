
/// <summary>
/// Page Menú_Compras_MOEHS (ID 50228).
/// </summary>
page 50228 "Menú_Compras_MOEHS"
{
    Caption = 'Purchase_Menu_MOEHS';
    PageType = RoleCenter;

    //Cabecera
    layout
    {
        area(rolecenter)
        {
            part(Control1; "Cabecera_Compras")
            {
                ApplicationArea = All;
                Caption = 'Purchase_Header';
            }
        }

    }

    actions
    {
        //Menús de navegación
        area(Sections)
        {
            group("Documentos Históricos")
            {
                Caption = 'Posted Documents';
                //Image = RegisteredDocs;

                action("Histórico albaranes compra")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = All;
                }

                action("Histórico facturas compra")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ApplicationArea = All;
                }
                action("Histórico envíos devolución")
                {
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                    ApplicationArea = All;
                }
                /*
                action("Histórico notas abono compra")
                {
                    Caption = 'Histórico notas abono compra';
                    RunObject = Page "Posted Purchase Credit Memos";
                    ApplicationArea = All;
                }
                */
            }
            group("Informes")
            {
                Caption = 'Reports';

                action("Recepción Prevista")
                {
                    Caption = 'Expected Reception';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = All;
                }
                action("Informe Dos")
                {
                    Caption = 'Report Two';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = All;
                }


            }
            group(Incidencias)
            {
                action("Lista incidencias")
                {
                    Caption = 'Incident List';
                    RunObject = page "Lista Incidencias";
                    ApplicationArea = all;
                }
                action("Lista incidencias cerradas")
                {
                    Caption = 'Closed Incident List';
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

            action("Pedidos Compra")
            {
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ApplicationArea = All;
            }

            action("Pedidos Compra Moehs")
            {
                Caption = 'Moehs Purchase Orders';
                RunObject = Page "Crear pedido MOEHS";
                ApplicationArea = All;

            }
            action("Devoluciones de Compra")
            {
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
                ApplicationArea = All;

            }
            action("Contratos de Compra")
            {
                Caption = 'Purchase Contracts';
                RunObject = Page "Lista contratos abiertos";
                ApplicationArea = All;

            }
            action("Propuestas de Compra Aceptadas")
            {
                Caption = 'Accepted Purchase Proposals';
                RunObject = Page "Propuestas de compra aceptadas";
                ApplicationArea = All;

            }
            action("Propuestas de Compra Rechazadas")
            {
                Caption = 'Rejected Purchase Proposals';
                RunObject = Page "Propuestas de compra rechazada";
                ApplicationArea = All;

            }
            action("Productos")
            {
                Caption = 'Item List';
                RunObject = Page "Item List";
                ApplicationArea = All;

            }
            action("Proveedores")
            {
                Caption = 'Vendor List';
                RunObject = Page "Vendor List";
                ApplicationArea = All;

            }
            action("Visión general Inventario")
            {
                Caption = 'Inventory Overview';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Informes Analisis Compras")
            {
                Caption = 'Analysis Report Purchase';
                RunObject = Page "Analysis Report Purchase";
                ApplicationArea = All;

            }
            action("Informes Analisis Inventario")
            {
                Caption = 'Analysis Report Inventory';
                RunObject = Page "Analysis Report Inventory";
                ApplicationArea = All;

            }
            action("Lista líneas propuestas compra")
            {
                Caption = 'Proposed Purchase Line List';
                RunObject = Page "Lista líneas propuesta compra";
                ApplicationArea = All;

            }
            action("Panorama Pedidos Compra")
            {
                Caption = 'Purchase Order Overview';
                RunObject = Page "Panorama pedidos compra";
                ApplicationArea = All;

            }
            action("Report Panorama Pedidos Compra")
            {
                Caption = 'Report Purchase Order Overview';
                RunObject = Report "Panorama pedidos compra";
                ApplicationArea = All;

            }
            action("Líneas Recepciones Compras")
            {
                Caption = 'Purchase Reception Lines';
                RunObject = page "Líneas recepciones compra";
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
            action("Devolución de compra")
            {
                Caption = 'Purchase Return Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Purchase Return Order";
                RunPageMode = Create;
            }
            action("Planificación de pedidos")
            {
                Caption = 'Order Planning';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Order Planning";
                RunPageMode = Create;
            }
            action("Precios compra")
            {
                Caption = 'Purchase Prices';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Purchase Prices";
                RunPageMode = Create;
            }
            action("Buscar movimientos")
            {
                Caption = 'Navigate';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Navigate";
                RunPageMode = Create;
            }
        }
        //Las acciones en este control aparecerán en último lugar en el área de acción. Se muestran con un icono de informe predeterminado.
        area(Reporting)
        {
            action("Previsión recepciones")
            {
                Caption = 'Estimated delivery order list';
                Image = "Report";
                RunObject = Report "Estimated delivery order list";
            }
            action("Listado Producto/Proveedor")
            {
                Caption = 'Item/Vendor Report';
                Image = "Report";
                RunObject = Report "Listado Producto/Proveedor";
            }
            action("Inventory Purchase Order Moehs")
            {
                Caption = 'Inventory Purchase Order Moehs';
                RunObject = report 50032;
                Image = Report;
                ApplicationArea = All;
            }
        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Compras_MOEHS
{
    ProfileDescription = 'Menú_Compras_MOEHS';
    RoleCenter = Menú_Compras_MOEHS;
    Caption = 'Purchase_Menu_MOEHS';
}

