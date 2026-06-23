
/// <summary>
/// Page "Menu_MedioAmbiente_MOEHS" (ID 50226).
/// </summary>
page 50226 Menu_MedioAmbiente_MOEHS
{
    Caption = 'Environment_Menu_MOEHS';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control1; "Cabecera_MedioAmbiente")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group("Productos")
            {
                Caption = 'Items';

                action("Productos ")
                {
                    Caption = 'Item List';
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
            }
            group("Propuestas de Compra")
            {
                Caption = 'Purchase Proposals';

                action("Propuestas de compra Aceptadas")
                {
                    Caption = 'Accepted Purchase Proposals';
                    RunObject = page "Propuestas de compra aceptadas";
                    ApplicationArea = all;
                }
                action("Propuestas de compra rechazadas")
                {
                    Caption = 'Rejected Purchase Proposals';
                    RunObject = page "Propuestas de compra rechazada";
                    ApplicationArea = all;
                }
                action("Propuestas de compra cerradas")
                {
                    Caption = 'Closed Purchae Proposals';
                    RunObject = page "Propuestas de compra cerradas";
                    ApplicationArea = all;
                }
                action("Lista propuestas compra")
                {
                    Caption = 'Purchase Proposals List';
                    RunObject = page "Lista propuestas compra";
                    ApplicationArea = all;
                }
            }
            group("Maintenance")
            {
                Caption = 'Maintenance Orders Ecology';

                action("Maintenance Orders Ecology")
                {
                    Caption = 'MO. Ecology';
                    RunObject = page "Eco Orders";
                    ApplicationArea = all;
                }
                // action("Maintenance Templates")
                // {
                //     Caption = 'Maintenance Templates';
                //     RunObject = page "Maintenance Templates";  //--> Es una list en Nav
                //     ApplicationArea = all;
                // }
                action("Eco Order Archives")
                {
                    Caption = 'Eco Order Archives';
                    RunObject = page "Eco Order Archives";
                    ApplicationArea = all;
                }
            }
            group("Recepción")
            {
                // action("Recepción Otros Materiales")
                // {
                //     Caption = 'Purchase Order List';
                //     RunObject = page "Purchase Order List";
                //     ApplicationArea = all;
                // }
                action("Pedidos compra")
                {
                    Caption = 'Purchase Order List';
                    RunObject = page "Purchase Order List";
                    ApplicationArea = all;
                }
                action("Histórico albaranes compra")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                    ApplicationArea = all;
                }
                action("Recepciones Almacén Seguridad")
                {
                    Caption = 'Security Warehouse Receipts';
                    RunObject = page "Warehouse Receipts";
                    ApplicationArea = all;
                    RunPageLink = "Location Code" = filter('SERVI');
                }
                // action("Recepción Almacén- Seguridad")
                // {
                //     Caption = 'Recepción Almacén- Seguridad';
                //     RunObject = page "";
                //     ApplicationArea = all;
                // }
            }
            group("SEVESO")
            {
                action("Conf. Categorías SEVESO")
                {
                    Caption = 'SEVESO Category Setup';
                    RunObject = page "Configuración Cat. SEVESO";
                    ApplicationArea = all;
                }
                action("Report SEVESO")
                {
                    Caption = 'SEVESO Report';
                    RunObject = report "SEVESO Report";
                    ApplicationArea = all;
                }
            }
            group("Mantimiento Pictogramas")
            {
                action("Lista Pictogramas GHS/SGA")
                {
                    Caption = 'GHS/GHS Pictograms List';
                    RunObject = page "List Pictograms GHS/SGA";
                    ApplicationArea = all;
                }
                action("Lista Pictogramas/Productos")
                {
                    Caption = 'Pictogram/Item List';
                    RunObject = page "Item Pictograms";
                    ApplicationArea = all;
                }

            }
            group("Listados")
            {
                action("Ventas Pallets y envases")
                {
                    Caption = 'Pallet and packaging sales';
                    RunObject = page "Temporal Envases";
                    ApplicationArea = all;
                }
                action("Compras Pallets y envases")
                {
                    Caption = 'Pallet and packaging purchases';
                    RunObject = page "Temporal Compras";
                    ApplicationArea = all;
                }
                action("Productos Reach")
                {
                    Caption = 'Reach Items';
                    RunObject = page "Productos Reach";
                    RunPageView = WHERE("Nº REACH" = FILTER(<> ''));
                    ApplicationArea = all;
                }
            }
            group("Residuos")
            {
                action("Listado Residuos")
                {
                    Caption = 'Waste List';
                    RunObject = page "Waste Shipment List";
                    ApplicationArea = all;
                }
                action("Proveedores")
                {
                    Caption = 'Vendor List';
                    RunObject = page "Vendor List";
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
        }
        area(Embedding)
        {

        }
    }
}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menu_MedioAmbiente_MOEHS
{
    ProfileDescription = 'Menu_MedioAmbiente_MOEHS';
    RoleCenter = Menu_MedioAmbiente_MOEHS;
    Caption = 'Environment_Menu_MOEHS';
}

