/// <summary>
/// Page Role IT Moehs (ID 50046).
/// </summary>
page 50046 "Menú_IT_MOEHS"
{
    Caption = 'IT_Menu_MOEHS';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control1; Cabecera_Produccion)
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        //Barra de navegación
        area(Embedding)
        {

            action("Órdenes de producción lanzadas")
            {
                Caption = 'Released Production Orders';
                RunObject = Page "Released Production Orders";
                ApplicationArea = All;

            }
            action("Movs. Productos")
            {
                Caption = 'Item Ledger Entries';
                RunObject = Page "Item Ledger Entries";
                ApplicationArea = All;

            }
            action("Inventario")
            {
                Caption = 'Inventory';
                RunObject = Page "Inventory Overview";
                ApplicationArea = All;

            }
            action("Colas de proyecto")
            {
                Caption = 'Job Queue Entries';
                RunObject = Page "Job Queue Entries";
                ApplicationArea = All;
            }
            action("Movimientos de reserva")
            {
                Caption = 'Reservation Entries';
                RunObject = Page "Movimientos Reserva";
                ApplicationArea = All;
            }

        }





    }

}

/************************************
****** Creamos el perfil en BC ******
************************************/

profile Menú_IT_MOEHS
{
    ProfileDescription = 'Menú_IT_MOEHS';
    RoleCenter = Menú_IT_MOEHS;
    Caption = 'IT_Menu_MOEHS';
}
