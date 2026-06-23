/// <summary>
/// Page Menú_Producción_MOEHS (ID 50036).
/// </summary>
page 50218 "Menú_JefTurProducción_MOEHS"
{
    Caption = 'Menú_JefTurProducción_MOEHS';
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
                Caption = 'Órdenes de producción';
                //Image = RegisteredDocs;

                action("Órdenes producción simuladas")
                {
                    Caption = 'Órdenes producción simuladas';
                    RunObject = Page "Simulated Production Orders";
                    ApplicationArea = All;
                }

                action("Órdenes producción planificadas")
                {
                    Caption = 'Órdenes producción planificadas';
                    //RunObject = Page "GPlanned Production Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción planificadas en firme")
                {
                    Caption = 'Órdenes producción planificadas en firme';
                    RunObject = Page "Firm Planned Prod. Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción lanzadas")
                {
                    Caption = 'Órdenes producción lanzadas';
                    RunObject = Page "Released Production Orders";
                    ApplicationArea = All;
                }
                action("Órdenes producción terminadas")
                {
                    Caption = 'Órdenes producción terminadas';
                    RunObject = Page "Finished Production Orders";
                    ApplicationArea = All;
                }

            }


        }
        //Barra de navegación
        area(Embedding)
        {

            action("Productos ")
            {
                Caption = 'Productos';
                RunObject = Page "Item List";
                ApplicationArea = All;

            }
            action("Estructuras")
            {
                Caption = 'Estructuras';
                RunObject = Page "Production Structure List";
                ApplicationArea = All;

            }
            action("Inventario")
            {
                Caption = 'Inventario';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Movs. Productos")
            {
                Caption = 'Movs. Productos';
                RunObject = Page "Item Ledger Entries";
                ApplicationArea = All;

            }
            action("Validar Preparación Partidas")
            {
                Caption = 'Validar Preparación Partidas';
                RunObject = page "Validar Preparación Partidas";
                ApplicationArea = All;
            }
            action("Validar Entrada Horas")
            {
                Caption = 'Validar Entrada Horas';
                RunObject = page "Lista Entradas Horas Editable";
                ApplicationArea = All;
            }
            action("Registrar Entrada Horas")
            {
                Caption = 'Registrar Entrada Horas';
                RunObject = page "MOEHS_Output Jnl Buffers";
                ApplicationArea = All;
            }

        }





    }

}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_JefTurProducción_MOEHS
{
    ProfileDescription = 'Menú_JefTurProducción_MOEHS';
    RoleCenter = Menú_JefTurProducción_MOEHS;
    Caption = 'ShiftManager_Menu_MOEHS';
}
