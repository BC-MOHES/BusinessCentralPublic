/// <summary>
/// Page Menú_Almacen_MOEHS (ID 50075).
/// </summary>
page 50238 "Menú_QA_MOEHS"
{
    Caption = 'QA_Menu_MOEHS';
    PageType = RoleCenter;


    layout
    {
        area(RoleCenter)
        {
            part(Control1; Cabecera_QA)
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
            group("Datos referencia")
            {
                Caption = 'Reference data';

                action("Productos")
                {
                    Caption = 'Items';
                    RunObject = page "Item List";
                    ApplicationArea = all;
                }
                action("Clientes")
                {
                    Caption = 'Customers';
                    RunObject = page "Customer List";
                    ApplicationArea = all;
                }
                action("Proveedores")
                {
                    Caption = 'Vendors';
                    RunObject = page "Vendor List";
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
                action("Estructuras")
                {
                    Caption = 'Production Structure List';
                    RunObject = page "Production Structure List";
                    ApplicationArea = all;
                }
                action("Ordenes lanzadas")
                {
                    Caption = 'Released Production Orders';
                    RunObject = page "Released Production Orders";
                    ApplicationArea = all;
                }
                action("Órdenes producción planificadas en firme")
                {
                    Caption = 'Firm Planned Prod. Orders';
                    RunObject = Page "Firm Planned Prod. Orders";
                    ApplicationArea = All;
                }
            }
            group("Historicos")
            {
                Caption = 'Posted documents';

                action("Hist. Albaranes venta")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = page "Posted Sales Shipments";
                    ApplicationArea = all;
                }
                action("Hist. Devoluciones venta")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = page "Posted Return Receipts";
                    ApplicationArea = all;
                }
                action("Hist. Doc. Transferencia")
                {
                    Caption = 'Posted Transfer Shipments';
                    RunObject = page "Posted Transfer Shipments";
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
            action("Inventario")
            {
                Caption = 'Inventory Overview';
                RunObject = page "Inventory Overview";
                ApplicationArea = all;
            }
            action("Fabricantes")
            {
                Caption = 'Manufacturer List';
                RunObject = page "Manufacturer Moehs List";
                ApplicationArea = all;
            }
            action("Contactos")
            {
                Caption = 'Contact List';
                RunObject = page "Contact List";
                ApplicationArea = all;
            }
            action("Certificar Estructuras")
            {
                Caption = 'Certify Structures';
                RunObject = page "Lista solicitud aprobación QA";
                RunPageLink = Type = filter('Production Structure');
                ApplicationArea = all;
            }
            action("Certificar Versiones")
            {
                Caption = 'Certify Versions';
                RunObject = page "Lista solicitud aprobación QA";
                RunPageLink = Type = filter('OP From Version');
                ApplicationArea = all;
            }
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
                Caption = 'Transfer Orders';
                RunObject = page "Transfer Orders";
                ApplicationArea = all;
            }
            action("Listas solicitudes reimpresión")
            {
                Caption = 'Reprint Request Lists';
                RunObject = page "Lista solicitudes reimpresion";
                ApplicationArea = all;
            }
            action("Estructuras Producción")
            {
                Caption = 'Production Structure List';
                RunObject = page "Production Structure List";
                ApplicationArea = all;
            }
            action("Registro Movimiento Calidad")
            {
                Caption = 'Quality Entries';
                RunObject = page "Registro Movimientos Calidad";
                ApplicationArea = all;
            }
            action("Lista Solicitudes QA")
            {
                Caption = 'QA Requests List';
                RunObject = page "Lista solicitudes QA";
                RunPageLink = "Clasificación" = filter(' |PA');
                ApplicationArea = all;
            }
            action("Lista Solicitudes QA aprobadas")
            {
                Caption = 'Approved QA Requests List';
                RunObject = page "Solicitudes QA aceptadas";
                ApplicationArea = all;
            }
            action("Lista Solicitudes QA rechazadas")
            {
                Caption = 'Rejected QA Requests List';
                RunObject = page "Solicitudes QA rechazada";
                ApplicationArea = all;
            }
            action("Auditoría Eliminación OP")
            {
                Caption = 'OP Elimination Audit';
                RunObject = page "Auditoría OP";
                ApplicationArea = all;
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
            action("Listado Producto/Fabricante")
            {
                Caption = 'Item/Manufacturer List';
                Image = "Report";
                RunObject = Report "Listado Producto/Fabricante";
            }
            action("Listado Producto/Fabricante BENECHIM")
            {
                Caption = 'Item/Manufacturer List BENECHIM';
                Image = "Report";
                RunObject = Report "Producto/Fabricante BEN";
            }
            action("Listado Entrada Materias Primas")
            {
                Caption = 'Raw Material Input Report';
                Image = "Report";
                RunObject = Report "Entrada materias primas";
            }
        }
    }
}
/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_QA_MOEHS
{
    ProfileDescription = 'Menú_QA_MOEHS';
    RoleCenter = Menú_QA_MOEHS;
    Caption = 'QA_Menu_MOEHS';
}
