/// <summary>
/// Page Menú_QC_MOEHS (ID 50040).
/// </summary>
page 50240 "Menú_QC_MOEHS"
{
    Caption = 'QC_Menu_MOEHS';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control1; Cabecera_QC)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        //Menú de navegación
        area(Sections)
        {
            group("Pedidos")
            {
                Caption = 'Pedidos';

                action("Pedidos venta")
                {
                    Caption = 'Sales Order List';
                    RunObject = page "Sales Order List";
                    ApplicationArea = all;
                }
                action("Pedidos compra")
                {
                    Caption = 'Purchase Order List';
                    RunObject = page "Purchase Order List";
                    ApplicationArea = all;
                }
                action("Pedidos abiertos")
                {
                    Caption = 'Blanket Purchase Orders';
                    RunObject = page "Blanket Purchase Orders";
                    ApplicationArea = all;
                }
                action("Reservas")
                {
                    Caption = 'Reservation Entries';
                    RunObject = page "Reservation Entries";
                    ApplicationArea = all;
                }
            }
            group("Inventario  ")
            {
                Caption = 'Inventario';

                action("Inventario ")
                {
                    Caption = 'Inventory Overview';
                    RunObject = page "Inventory Overview";
                    ApplicationArea = all;
                }
                action("Productos")
                {
                    Caption = 'Item List';
                    RunObject = page "Item List";
                    ApplicationArea = all;
                }
            }
            group("Producción")
            {
                Caption = 'Production';

                action("Lista Materiales")
                {
                    Caption = 'BOM List';
                    //RunObject = page "50045";
                    ApplicationArea = all;
                }
                action("Ordenes lanzadas")
                {
                    Caption = 'Released Production Orders';
                    RunObject = page "Released Production Orders";
                    ApplicationArea = all;
                }
            }
            group("Starlims - BC")
            {
                action("Entradas Lotes Starlims - BC")
                {
                    Caption = 'Starlims Lot Entry';
                    RunObject = page "Entrada Lotes NAV-Starlims";
                    ApplicationArea = all;
                }
                action("Cambio Estado Starlims")
                {
                    Caption = 'Starlims - BC Change Status';
                    RunObject = page "Cambio Estado LIMS-NAV";
                    ApplicationArea = all;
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
        //Barra de Navegación
        area(Embedding)
        {

            action("Movs. Producto")
            {
                Caption = 'Item Ledger Entries';
                RunObject = page "Item Ledger Entries";
                ApplicationArea = all;
            }
            action("Peds. trasnfer.")
            {
                Caption = 'Transfer Orders';
                RunObject = page "Transfer Orders";
                ApplicationArea = all;
            }
            action("Contenidos ubicación")
            {
                Caption = 'Bin Contents List';
                RunObject = page "Bin Contents List";
                ApplicationArea = all;
            }
            // action("Inventario")
            // {
            //     Caption = 'Inventario';
            //     RunObject = page "Inventory Overview";
            //     ApplicationArea = all;
            // }
            action("Fabricantes")
            {
                Caption = 'Manufacturers';
                RunObject = page "Manufacturers";
                ApplicationArea = all;
            }
            action("Contactos")
            {
                Caption = 'Contact List';
                RunObject = page "Contact List";
                ApplicationArea = all;
            }
            // action("Certificar Estructuras")
            // {
            //     Caption = 'Certificar Estrucutras';
            //     RunObject = page "Lista solicitud aprobación QA";
            //     ApplicationArea = all;
            // }
            action("Seguimiento Producto")
            {
                Caption = 'Item Tracking';
                RunObject = page "Item Tracing";
                ApplicationArea = all;
            }
            action("Pedidos de venta")
            {
                Caption = 'Sales Order List';
                RunObject = page "Sales Order List";
                ApplicationArea = all;
            }
            action("Devoluciones venta")
            {
                Caption = 'Sales Return Order List';
                RunObject = page "Sales Return Order List";
                ApplicationArea = all;
            }
            action("Trans. Devoluciones")
            {
                Caption = 'Return Transfer Orders';
                RunObject = page "Transfer Orders";
                ApplicationArea = all;
            }

            action("Estructuras Producción")
            {
                Caption = 'Production Structure List';
                RunObject = page "Production Structure List";
                ApplicationArea = all;
            }
            action("Movimiento Verificación")
            {
                Caption = 'Verification Entries';
                RunObject = page "Registro Movimientos Calidad";
                ApplicationArea = all;
            }
            action("Listas solicitudes pérdida de peso")
            {
                Caption = 'Weight loss request lists';
                RunObject = page "Lista solicitudes QA";
                RunPageLink = "Clasificación" = filter('PI');
                ApplicationArea = all;
            }
            action("Proyectos")
            {
                Caption = 'Projects';
                RunObject = page "Job List";
                ApplicationArea = all;
            }
            action("Consultar Horas Proyectos")
            {
                Caption = 'Check Project Time';
                RunObject = page "Resource Allocated per Job";
                ApplicationArea = all;
            }
            action("Entrada Horas Proyecto")
            {
                Caption = 'Project Time Entries';
                RunObject = page "Entrada Horas Proyecto";
                ApplicationArea = all;
            }
            action("Órdenes de destrucción")
            {
                Caption = 'Órdenes de destruction';
                RunObject = page "DestroyPAPIAPROB Orders";
                RunPageLink = "Order Description 2" = filter('QC');
                ApplicationArea = all;
            }
            action("Hist. órdenes de destrucción")
            {
                Caption = 'Hist. órdenes de destrucción';
                RunObject = page "DestroyPAPIAPROB Archives";
                RunPageLink = "Order Description 2" = filter('QC');
                ApplicationArea = all;
            }

        }
        //Acciones (Informes)
        area(Reporting)
        {
            action("Lista ubicación almacén")
            {
                Caption = 'Warehouse Bin List';
                RunObject = report "Warehouse Bin List";
                ApplicationArea = all;
            }
            action("Lista invet. fís. alm")
            {
                Caption = 'Whse. Phys. Inventory List';
                RunObject = report "Whse. Phys. Inventory List";
                ApplicationArea = all;
            }
            action("Etiquetas de clientes")
            {
                Caption = 'Customer - Labels';
                RunObject = report "Customer - Labels";
                ApplicationArea = all;
            }
            action("Listado Producto/Proveedor")
            {
                Caption = 'Item/Vendor List';
                Image = "Report";
                RunObject = Report "Listado Producto/Proveedor";
            }
            action("Lisatdo Movimientos Stock Detalle")
            {
                Caption = 'Listado Movimientos Stock Detalle';
                RunObject = report "Inventory - Transaction OP";
                ApplicationArea = all;
            }
        }
    }
}
/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_QC_MOEHS
{
    ProfileDescription = 'Menú_QC_MOEHS';
    RoleCenter = Menú_QC_MOEHS;
    Caption = 'QC_Menu_MOEHS';
}

