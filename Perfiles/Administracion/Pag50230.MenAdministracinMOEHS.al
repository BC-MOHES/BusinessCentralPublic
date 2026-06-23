
/// <summary>
/// Page Menú_Administración_MOEHS (ID 50230).
/// </summary>
page 50230 "Menú_Administración_MOEHS"
{
    Caption = 'Menu_Administration_MOEHS';
    PageType = RoleCenter;


    //Cabecera
    layout
    {
        area(rolecenter)
        {
            part(Control1; "Cabecera_Administración")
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
            group("Finanzas")
            {
                Caption = 'Finanzas';
                //Image = RegisteredDocs;

                action("Plan de cuentas")
                {
                    Caption = 'Chart of accounts';
                    RunObject = Page "Chart of Accounts";
                    ApplicationArea = All;
                }
                action("Clientes ")
                {
                    Caption = 'Customer';
                    RunObject = page "Customer List";
                    ApplicationArea = all;
                }
                action("Proveedores ")
                {
                    Caption = 'List';
                    RunObject = page "Vendor List";
                    ApplicationArea = all;
                }
                action("Productos")
                {
                    Caption = 'Item';
                    RunObject = page "Item List";
                    ApplicationArea = all;
                }
                action("Contactos")
                {
                    Caption = 'Contacts';
                    RunObject = page "Contact List";
                    ApplicationArea = all;
                }
                action("Saldo cliente hasta la fecha")
                {
                    Caption = 'Customer balance to date';
                    RunObject = report 50069;
                    ApplicationArea = all;
                }
                action("Proveedor - Saldo por fechas")
                {
                    Caption = 'Supplier - Balance by dates';
                    RunObject = report 50068;
                    ApplicationArea = all;
                }
                action("Antigüedad pagos")
                {
                    Caption = 'Payment seniority';
                    RunObject = report 50074;
                    ApplicationArea = all;
                }
            }
            group("Ventas")
            {
                Caption = 'Sales';

                action("Pedido de venta")
                {
                    Caption = 'Sale order';
                    RunObject = page "Sales Order List";
                    ApplicationArea = all;
                }
                action("Factura venta")
                {
                    Caption = 'Sales Invoice';
                    RunObject = page "Sales Invoice List";
                    ApplicationArea = all;
                }
                action("Abono venta ")
                {
                    Caption = 'Sales Credit';
                    RunObject = page "Sales Credit Memos";
                    ApplicationArea = all;
                }
            }
            group("Compras")
            {
                Caption = 'Sales';

                action("Pedido de compra")
                {
                    Caption = 'Purchase Order';
                    RunObject = page "Purchase Order List";
                    ApplicationArea = all;
                }
                action("Devoluciones compras")
                {
                    Caption = 'Purchase Return Order';
                    RunObject = page "Purchase Return Order List";
                    ApplicationArea = all;
                }
                action("Factura compra")
                {
                    Caption = 'Purchase Invoices';
                    RunObject = page "Purchase Invoices";
                    ApplicationArea = all;
                }
                action("Abono compra")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = page "Purchase Credit Memos";
                    ApplicationArea = all;
                }
            }
            group("Diarios")
            {
                Caption = 'General journals';

                action("Diarios generales")
                {
                    Caption = 'General Journal Batches';
                    Image = Journal;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General),
                                        Recurring = CONST(false));
                    // ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                    ApplicationArea = All;
                }
                action("Diarios de recibo de efectivo")
                {
                    Caption = 'Cash Receipt Journal';
                    RunObject = Page "Cash Receipt Journal";
                    ApplicationArea = All;
                }
                action("Diarios de pagos")
                {
                    Caption = 'Payment Journal';
                    RunObject = Page "Payment Journal";
                    ApplicationArea = All;
                }
                action("Diario generales A/F")
                {
                    Caption = 'General Journal Batches A/F';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Assets),
                                        Recurring = CONST(false));
                    ApplicationArea = all;
                }
            }
            group("Tesorería")
            {
                Caption = 'Treasury';

                action("Bancos")
                {
                    Caption = 'Bank Account';
                    RunObject = page "Bank Account List";
                    ApplicationArea = all;
                }
                action("Banco de cobro Cliente")
                {
                    Caption = 'Collection Banks Client';
                    RunObject = page BancoCobroCliente;
                    ApplicationArea = all;
                }
                action("Ordenes de Pago")
                {
                    Caption = 'ayment Orders';
                    RunObject = page "Payment Orders List";
                    ApplicationArea = all;
                }
                action("Ordenes de Pago registradas")
                {
                    Caption = 'Posted Payment Orders';
                    RunObject = page "Posted Payment Orders List";
                    ApplicationArea = all;
                }

            }
            group("Activos")
            {
                Caption = 'Asset';

                action("Activos fijos")
                {
                    Caption = 'Fixed Asset';
                    RunObject = Page "Fixed Asset List";
                    ApplicationArea = All;
                }
                action("Calcular amortización ")
                {
                    Caption = 'Calculate Depreciation';
                    RunObject = report "Calculate Depreciation";
                    ApplicationArea = all;
                }
            }
            group("Documentos históricos")
            {
                Caption = 'Historical documents';

                action("Histórico facturas venta")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                    ApplicationArea = All;
                }
                action("Histórico notas abono venta")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                    ApplicationArea = All;
                }
                action("Histórico facturas compra")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ApplicationArea = All;
                }
                action("Histórico notas abono compra")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                    ApplicationArea = All;
                }
                action("Histórico Albaran Compras")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                    ApplicationArea = all;
                }
            }
            group("Costes")
            {
                group("INVENTARIO COSTES")
                {
                    action("Cálculo PMIS/PMP")
                    {
                        RunObject = report "Calc PMIS and PMP";
                        ApplicationArea = All;
                    }

                    action("Inventario Productos")
                    {
                        RunObject = page "Inventario PA";
                        ApplicationArea = All;
                    }
                    action("Inventario en Curso")
                    {
                        RunObject = page "Mes en curso OP";
                        ApplicationArea = All;
                    }
                    action("Config. Depreciacion")
                    {
                        RunObject = page "Depreciation Setup";
                        ApplicationArea = All;
                    }
                    action("Inventario Depreciacion")
                    {
                        RunObject = page "Inventario depreciacion";
                        ApplicationArea = All;
                    }
                }

                group("PRECIO HORA")
                {
                    action("Cálculo Precio Hora")
                    {
                        RunObject = report "Calc value added costs";
                        ApplicationArea = All;
                    }
                    action("Precio Hora ")
                    {
                        RunObject = page "Value added costs";
                        ApplicationArea = All;
                    }
                    action("Conf. contabilidad y costes")
                    {
                        RunObject = page "Cost Accounting Setup";
                        ApplicationArea = All;
                    }
                    action("Lista entradas horas")
                    {
                        RunObject = page "Lista Entradas Horas Editable";
                        ApplicationArea = All;
                    }
                    action("Movs. Capacidad")
                    {
                        RunObject = page "Capacity Ledger Entries";
                        ApplicationArea = All;
                    }
                }

                group("RESIDUOS")
                {
                    action("Informe Residuos")
                    {
                        RunObject = report "Waste Shipment Report";
                        ApplicationArea = All;
                    }
                    action("Waste Shipment List")
                    {
                        RunObject = page "Waste Shipment List";
                        ApplicationArea = All;
                    }
                }

                group("COSTES ")
                {
                    action("Costes mes")
                    {
                        RunObject = report "Production cost per month";
                        ApplicationArea = All;
                    }
                    action("Costes acumulados")
                    {
                        RunObject = page "Resumen producción acumulada";
                        ApplicationArea = All;
                    }
                    action("Costes lotes")
                    {
                        RunObject = report "Material consumption by Lot";
                        ApplicationArea = All;
                    }
                }

                group("ANALISIS")
                {
                    action("Analisis Margen Industrial")
                    {
                        RunObject = page "Analisis margen industrial";
                        ApplicationArea = All;
                    }
                }

            }
            group("Listados")
            {
                action("Ventas Pallets y envases")
                {
                    Caption = 'Ventas Pallets y envases';
                    RunObject = page "Temporal Envases";
                    ApplicationArea = all;
                }
                action("Compras Pallets y envases")
                {
                    Caption = 'Compras Pallets y envases';
                    RunObject = page "Temporal Compras";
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

            action("Plan de cuentas ")
            {
                Caption = 'Chart of Accounts';
                RunObject = Page "Chart of Accounts";
                ApplicationArea = All;
            }
            action("Clientes")
            {
                Caption = 'Customers';
                RunObject = Page "Customer List";
                ApplicationArea = All;
            }
            action("Proveedores")
            {
                Caption = 'Vendors';
                RunObject = page "Vendor List";
                ApplicationArea = All;
            }
            action("Contactos ")
            {
                Caption = 'Contacts';
                RunObject = Page "Contact List";
                ApplicationArea = All;
            }
            action("Productos ")
            {
                Caption = 'Products';
                RunObject = page "Item List";
                ApplicationArea = all;
            }
            action("Sincronización Maestros ")
            {
                Caption = 'Master Sinchronize';
                RunObject = page "Master Sinchronize List";
                ApplicationArea = all;
            }
            action("Inventario")
            {
                Caption = 'Inventory';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Inventario en stock")
            {
                Caption = 'Inventory in stock';
                RunObject = Page "Inventory Overview";
                //RunPageLink = "Item No." = filter('7*');
                RunPageLink = ItemQuantity = filter(> 0);
                ApplicationArea = All;

            }
            action("Facturas compra")
            {
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
                ApplicationArea = All;
            }
            action("Abono de compra")
            {
                Caption = 'Purchase Credit Memos';
                RunObject = page "Purchase Credit Memos";
                ApplicationArea = all;
            }
            action("Diario general")
            {
                Caption = 'General Journal';
                RunObject = Page "General Journal";
                ApplicationArea = All;
            }
            action("Diario de recibo de efectivo")
            {
                Caption = 'Cash Receipt Journal';
                RunObject = Page "Cash Receipt Journal";
                ApplicationArea = All;
            }
            action("Diario de pagos")
            {
                Caption = 'Payment Journal';
                RunObject = Page "Payment Journal";
                ApplicationArea = All;
            }
            action("Bancos ")
            {
                Caption = 'Bank Account';
                RunObject = page "Bank Account List";
                ApplicationArea = all;
            }
            action("Historial Factura Compra")
            {
                Caption = 'Posted Purchase Invoice';
                RunObject = Page "Posted Purchase Invoice";
                ApplicationArea = All;
            }
            action("Historial abono compra")
            {
                Caption = 'Posted Purchase Credit Memo';
                RunObject = Page "Posted Purchase Credit Memo";
                ApplicationArea = All;
            }
            action("Pedidos de compra")
            {
                Caption = 'Purchase Order';
                RunObject = page "Purchase Order List";
                ApplicationArea = All;
            }
            action("Listado OPs")
            {
                Caption = 'List OPs';
                RunObject = page "Diferencia OP";
                ApplicationArea = All;
            }
        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_Administración_MOEHS
{
    ProfileDescription = 'Menú_Administración_MOEHS';
    RoleCenter = Menú_Administración_MOEHS;
    Caption = 'Menú_Administración_MOEHS';
}
