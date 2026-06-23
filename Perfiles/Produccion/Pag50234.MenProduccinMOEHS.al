/// <summary>
/// Page Menú_Producción_MOEHS (ID 50036).
/// </summary>
page 50234 "Menú_Producción_MOEHS"
{
    Caption = 'Production_Menu_MOEHS';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control1; Cabecera_Produccion)
            {
                ApplicationArea = All;
            }
            part("Terminales Activities Fabric."; "Terminales Activities Fabric.")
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
            group("Órdenes de producción")
            {
                Caption = 'Production Orders';
                //Image = RegisteredDocs;

                action("Órdenes producción simuladas")
                {
                    Caption = 'Simulated Production Orders';
                    RunObject = Page "Simulated Production Orders";
                    ApplicationArea = All;
                }

                action("Órdenes producción planificadas")
                {
                    Caption = 'Planned Production Orders';
                    //RunObject = Page "GPlanned Production Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción planificadas en firme")
                {
                    Caption = 'Firm Planned Prod. Orders';
                    RunObject = Page "Firm Planned Prod. Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción lanzadas")
                {
                    Caption = 'Released Production Orders';
                    RunObject = Page "Released Production Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción terminadas")
                {
                    Caption = 'Finished Production Orders';
                    RunObject = Page "Finished Production Orders";
                    ApplicationArea = All;
                }
                action("Entrada Horas")
                {
                    Caption = 'Time entry';
                    RunObject = Page "MOEHS_Output Jnl Buffers";
                    ApplicationArea = All;
                }

            }
            group("Ventas y compras")
            {
                Caption = 'Sales and purchases';

                action("Clientes")
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                    ApplicationArea = All;
                }

                // action("Pedidos abiertos venta")
                // {
                //     Caption = 'Pedidos abiertos venta';
                //     RunObject = Page "Posted Purchase Receipts";
                //     ApplicationArea = All;
                // }
                action("Pedidos venta")
                {
                    Caption = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                    ApplicationArea = All;
                }
                // action("Pedidos abiertos compra")
                // {
                //     Caption = 'Pedidos abiertos compra';
                //     RunObject = Page "Blanket Purchase Orders";
                //     ApplicationArea = All;
                // }
                action("Proveedores ")
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                    ApplicationArea = All;
                }
                action("Pedidos compra")
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                    ApplicationArea = All;
                }
                // action("Contratos de compra")
                // {
                //     Caption = 'Contratos de compra';
                //     RunObject = Page "Lista contratos abiertos";
                //     ApplicationArea = All;
                // }
                // action("Presupuesto de compra")
                // {
                //     Caption = 'Presupuesto de compra';
                //     RunObject = Page "Lista propuestas compra";
                //     ApplicationArea = All;
                // }
                // action("Pedido compra MOEHS")
                // {
                //     Caption = 'Pedido compra MOEHS';
                //     RunObject = Page "Crear pedido MOEHS";
                //     ApplicationArea = All;
                // }
                // action("Recepciones Moehs")
                // {
                //     Caption = 'Presupuesto de compra';
                //     RunObject = Page "Recepciones 1";
                //     ApplicationArea = All;
                // }
                // action("Muestreo Moehs")
                // {
                //     Caption = 'Muestreo MOEHS';
                //     //RunObject = Page "Muestreo 1";
                //     ApplicationArea = All;
                // }
                action("Reservas ")
                {
                    Caption = 'Reservation entries';
                    RunObject = page "Reservation Entries";
                    ApplicationArea = all;
                }
            }
            group("Diarios")
            {
                Caption = 'Journals';
                //Image = RegisteredDocs;

                // action("Diario de productos  ")
                // {
                //     Caption = 'Diarios de productos';
                //     RunObject = page "Item Journal";
                //     ApplicationArea = All;
                // }

                // action("Diario reclasificación producto")
                // {
                //     Caption = 'Diarios reclasificación producto';
                //     RunObject = Page "Item Reclass. Journal";
                //     ApplicationArea = All;
                // }
                // action("Diario revalorización")
                // {
                //     Caption = 'Diarios revalorización';
                //     RunObject = Page "Revaluation Journal";
                //     ApplicationArea = All;
                // }
                action("Diario de consumo")
                {
                    Caption = 'Consumption Journal';
                    RunObject = Page "Diario de Consumos";
                    ApplicationArea = All;
                }

                action("Diarios salida")
                {
                    Caption = 'Output Journal';
                    RunObject = Page "Output Journal";
                    ApplicationArea = All;
                }
                action("Lista libros diario prod.")
                {
                    Caption = 'Item Journal Templates';
                    RunObject = Page "Item Journal Templates";
                    ApplicationArea = All;
                }
                action("Diario salida periódicos")
                {
                    Caption = 'Output Journal Templates';
                    RunObject = Page "Item Journal Templates";
                    ApplicationArea = All;
                }

                action("Diarios capacidad")
                {
                    Caption = 'Capacity Journal';
                    RunObject = Page "Capacity Journal";
                    ApplicationArea = All;
                }
                action("Lista periódicos capacidad")
                {
                    Caption = 'Recurring Capacity Journal';
                    RunObject = Page "Recurring Capacity Journal";
                    ApplicationArea = All;
                }

            }
            group("Hojas de cálculo")
            {
                Caption = 'Calculation sheets';

                action("Hojas planificación")
                {
                    Caption = 'Req. Wksh. Names';
                    RunObject = Page "Req. Wksh. Names";
                    ApplicationArea = All;
                }
                action("Hojas de demanda")
                {
                    Caption = 'Demand sheets';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = All;
                }
                action("Hojas subcontratación")
                {
                    Caption = 'Subcontracting sheets';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = All;
                }
                // action("Hoja trab. coste estándar")
                // {
                //     Caption = 'Hoja trab. coste estándar';
                //     RunObject = Page "Posted Purchase Receipts";
                //     ApplicationArea = All;
                // }
            }
            group("Diseño de productos")
            {
                Caption = 'Item design';
                //Image = RegisteredDocs;

                action("L.M. producción")
                {
                    Caption = 'Production BOM List';
                    RunObject = Page "Production BOM List";
                    ApplicationArea = All;
                }

                action("Rutas")
                {
                    Caption = 'Routing List';
                    RunObject = Page "Routing List";
                    ApplicationArea = All;
                }
                action("Vínculos de rutas")
                {
                    Caption = 'Routing Links';
                    RunObject = Page "Routing Links";
                    ApplicationArea = All;
                }
                action("Tareas estándar")
                {
                    Caption = 'Standard Tasks';
                    RunObject = Page "Standard Tasks";
                    ApplicationArea = All;
                }
                action("Familias")
                {
                    Caption = 'Family List';
                    RunObject = Page "Family List";
                    ApplicationArea = All;
                }
                // action("Diarios de seguros")
                // {
                //     Caption = 'Diarios de seguros';
                //     RunObject = Page "Posted Purchase Credit Memos";
                //     ApplicationArea = All;
                // }
                action("Productos")
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ApplicationArea = All;
                }
                action("Uds. de almacenam.")
                {
                    Caption = 'Stockkeeping Unit List';
                    RunObject = Page "Stockkeeping Unit List";
                    ApplicationArea = All;
                }
                action("Estructuras de produccion")
                {
                    Caption = 'Production Structure List';
                    RunObject = Page "Production Structure List";
                    ApplicationArea = All;
                }

            }
            group("Capacidades")
            {
                Caption = 'Capacity';

                action("Centros trabajo")
                {
                    Caption = 'Work Center List';
                    RunObject = Page "Work Center List";
                    ApplicationArea = All;
                }
                action("Centros máquina")
                {
                    Caption = 'Machine Center List';
                    RunObject = Page "Machine Center List";
                    ApplicationArea = All;
                }
                action("Ausencia registrada")
                {
                    Caption = 'Registered Absences';
                    RunObject = Page "Registered Absences";
                    ApplicationArea = All;
                }
                action("Turnos trabajo")
                {
                    Caption = 'Work Shifts';
                    RunObject = Page "Work Shifts";
                    ApplicationArea = All;
                }
                action("Calendarios planta")
                {
                    Caption = 'Plant calendars';
                    RunObject = Page "Shop Calendars";
                    ApplicationArea = All;
                }
                action("Grupos centros trabajo")
                {
                    Caption = 'Work Center Groups';
                    RunObject = Page "Work Center Groups";
                    ApplicationArea = All;
                }
                action("Códigos paro")
                {
                    Caption = 'Stop Codes';
                    RunObject = Page "Stop Codes";
                    ApplicationArea = All;
                }
                action("Códigos rechazo")
                {
                    Caption = 'Scrap Codes"';
                    RunObject = Page "Scrap Codes";
                    ApplicationArea = All;
                }
            }
            group("Propuestas de compra")
            {
                Caption = 'Purchase Proposals';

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
            group(Incidencias)
            {
                Caption = 'Incidents';
                action("Lista incidencias")
                {
                    Caption = 'Incident list';
                    RunObject = page "Lista Incidencias";
                    ApplicationArea = all;
                }
                action("Lista incidencias cerradas")
                {
                    Caption = 'Closed Incident list';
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

            // action("Gestión Impresión Etiquetas LIMS")
            // {
            //     Caption = 'Gestión Impresión Etiquetas';
            //     RunObject = page "GestiónEtiquetasLink";
            //     ApplicationArea = All;
            // }

            action("Previsión de la demanda")
            {
                Caption = 'Demand Forecast';
                RunObject = Page "Demand Forecast Names";
                ApplicationArea = All;
            }

            action("Productos ")
            {
                Caption = 'Items';
                RunObject = Page "Item List";
                ApplicationArea = All;

            }
            action("Estructuras")
            {
                Caption = 'Production Structure List';
                RunObject = Page "Production Structure List";
                ApplicationArea = All;

            }
            action("Ord. Producción Lanzadas")
            {
                Caption = 'Released Production Orders';
                RunObject = Page "Released Production Orders";
                ApplicationArea = All;

            }
            action("Inventario")
            {
                Caption = 'Inventory Overview';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Report SEVESO")
            {
                Caption = 'SEVESO Report';
                RunObject = report "SEVESO Report";
                ApplicationArea = all;
            }
            action("Listas solicitudes reimpresión")
            {
                Caption = 'Reprint Request List';
                RunObject = page "Lista solicitudes reimpresion";
                ApplicationArea = all;
            }
            action("Listado OPs")
            {
                Caption = 'OPs List';
                RunObject = page "Diferencia OP";
                ApplicationArea = All;
            }
            action("Validar Preparación Partidas")
            {
                Caption = 'Validate Picking Preparation';
                RunObject = page "Validar Preparación Partidas";
                ApplicationArea = All;
            }
            action("Validar Entrada Horas")
            {
                Caption = 'Validate Hours Entry';
                RunObject = page "Lista Entradas Horas Editable";
                ApplicationArea = All;
            }
            action("Registrar Entrada Horas")
            {
                Caption = 'Register Entry Hours';
                RunObject = page "MOEHS_Output Jnl Buffers";
                ApplicationArea = All;
            }
            action("Registro Limpieza Salas")
            {
                Caption = 'Cleaning Room Orders';
                RunObject = page CleaningRooms_List;
                ApplicationArea = all;
            }
            action("Lista Salas")
            {
                Caption = 'Room List';
                RunObject = page Salas;
                ApplicationArea = all;
            }

        }

        //ACCIONES
        //Las acciones en este control aparecerán después de los area(creation)elementos. Puede agrupar acciones en submenús usando un groupcontrol.
        area(Processing)
        {
            /* group(Tareas)
             {
                 Caption = 'Tareas';

                 action("Diarios de productos")
                 {
                     Caption = 'Diarios de productos';
                     RunObject = Page "Item Journal";
                     Image = Payment;
                 }

                 action("Hojas de demanda ")
                 {
                     Caption = 'Hojas de demanda ';
                     RunObject = Page "Req. Worksheet";
                     Image = Payment;
                 }
                 action("Hojas de planificación")
                 {
                     Caption = 'Hojas de planificación';
                     RunObject = Page "Planning Worksheet";
                     Image = Payment;
                 }

                 action("Hojas de subcontratación")
                 {
                     Caption = 'Hojas de subcontratación';
                     RunObject = Page "Subcontracting Worksheet";
                     Image = Payment;
                 }
                 action("Cambiar estado orden prod.")
                 {
                     Caption = 'Cambiar estado orden prod.';
                     RunObject = Page "Change Production Order Status";
                     Image = Payment;
                 }

                 action("HPlanificación de pedidos")
                 {
                     Caption = 'Planificación de pedidos';
                     RunObject = Page "Order Planning";
                     Image = Payment;
                 }

             }
             group(Administración)
             {
                 Caption = 'Administración';

                 action("Config. compr. entrega ped.")
                 {
                     Caption = 'Config. compr. entrega ped.';
                     RunObject = Page "Order Promising Setup";
                     Image = ShowList;
                 }
                 action("Configuración fabricación")
                 {
                     Caption = 'Configuración fabricación';
                     RunObject = Page "Manufacturing Setup";
                     Image = ShowList;
                 }
             }
             group(Historial)
             {
                 Caption = 'Historial';

                 action("Seguimiento productos")
                 {
                     Caption = 'Seguimiento productos';
                     RunObject = page "Item Tracing";
                     Image = CalculateBalanceAccount;
                 }

                 action("Buscar movs")
                 {
                     Caption = 'Buscar movs';
                     RunObject = page "Navigate";
                     Image = CalculateBalanceAccount;
                 }
             }
 */

        }

        //Las acciones en este control aparecerán primero en el área de acción y se mostrarán con un ícono más (+)
        area(Creation)
        {
            action("Estructura")
            {
                Caption = 'Production Structure';
                Image = NewInvoice;
                RunObject = Page "Production Structure";
                RunPageMode = Create;
            }
            action("Orden producción planificada")
            {
                Caption = 'Planned Production Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Planned Production Order";
                RunPageMode = Create;
            }
            action("Orden produc. planif. en firme")
            {
                Caption = 'Firm Planned Prod. Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Firm Planned Prod. Order";
                RunPageMode = Create;
            }
            action("Orden producción lanzada")
            {
                Caption = 'Released Production Order';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Released Production Order";
                RunPageMode = Create;
            }
            action("L.M. producción ")
            {
                Caption = 'Production BOM';
                //Que es esto?
                Image = NewInvoice;
                RunObject = Page "Production BOM";
                RunPageMode = Create;
            }
            /* action("Ruta")
             {
                 Caption = 'Ruta';
                 //Que es esto?
                 Image = NewInvoice;
                 RunObject = Page "Routing";
                 RunPageMode = Create;
             }
             action("Pedido compra")
             {
                 Caption = 'Pedido compra';
                 //Que es esto?
                 Image = NewInvoice;
                 RunObject = Page "Purchase Order";
                 RunPageMode = Create;
             }*/


        }
        //Las acciones en este control aparecerán en último lugar en el área de acción. Se muestran con un icono de informe predeterminado.
        area(Reporting)
        {

            group("Capacitat")
            {
                Caption = 'Capacity';

                action("Hoja ruta")
                {
                    Caption = 'Routing Sheet';
                    Image = "Report";
                    RunObject = Report "Routing Sheet";
                }
                action("Stock - Proyección existencias")
                {
                    Caption = 'Inventory - Availability Plan';
                    Image = "Report";
                    RunObject = Report "Inventory - Availability Plan";
                }
                action("Planif. disponibilidad")
                {
                    Caption = 'Planning Availability';
                    Image = "Report";
                    RunObject = Report "Planning Availability";
                }
                action("Lista tareas capacidad")
                {
                    Caption = 'Capacity Task List6';
                    Image = "Report";
                    RunObject = Report "Capacity Task List";
                }
                action("Subcontratista - Prioridades")
                {
                    Caption = 'Subcontractor - Dispatch List';
                    Image = "Report";
                    RunObject = Report "Subcontractor - Dispatch List";
                }

            }
            group("Producción")
            {

                Caption = 'Production';

                action("Ord. prod. - Lista carencias")
                {
                    Caption = 'Prod. Order - Shortage List';
                    Image = "Report";
                    RunObject = Report "Prod. Order - Shortage List";
                }
                action("Cálculo detallado")
                {
                    Caption = 'Detailed Calculation';
                    Image = "Report";
                    RunObject = Report "Detailed Calculation";
                }
                action("Orden producción - Cálculo")
                {
                    Caption = 'Prod. Order - Calculation';
                    Image = "Report";
                    RunObject = Report "Prod. Order - Calculation";
                }
                action("Estado")
                {
                    Caption = 'Status';
                    Image = "Report";
                    RunObject = Report "Status";
                }
                action("Orden de producción - WIP")
                {
                    Caption = 'Production Order - WIP';
                    Image = "Report";
                    RunObject = Report "Inventory Valuation - WIP";
                }
                action("Ord. prod. - Ficha trabajo")
                {
                    Caption = 'Prod. Order - Job Card';
                    Image = "Report";
                    RunObject = Report "Prod. Order - Job Card";
                }

            }

        }
    }

}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Producción_MOEHS
{
    ProfileDescription = 'Menú_Producción_MOEHS';
    RoleCenter = Menú_Producción_MOEHS;
    Caption = 'Production_Menu_MOEHS';
}
