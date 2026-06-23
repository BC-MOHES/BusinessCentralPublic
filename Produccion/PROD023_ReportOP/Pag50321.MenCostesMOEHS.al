page 50321 "Menú_Costes_MOEHS"
{
    Caption = 'Menu_Costes_MOEHS';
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
        area(Embedding)
        {
            action("Mes en curso OP")
            {
                RunObject = page "Mes en curso OP";
                ApplicationArea = All;
            }
            action("Inventario Productos")
            {
                RunObject = page "Inventario PA";
                ApplicationArea = All;
            }
            action("Depreciacion Setup")
            {
                RunObject = page "Depreciation Setup";
                ApplicationArea = All;
            }
            action("Inventario Depreciacion")
            {
                RunObject = page "Inventario depreciacion";
                ApplicationArea = All;
            }
            action("Relacion Ordenes Produccion")
            {
                RunObject = page "Lista productos coste";
                ApplicationArea = All;
            }
            action("Analisis Margen Industrial")
            {
                RunObject = page "Analisis margen industrial";
                ApplicationArea = All;
            }
            action("Resumen Produccion Acumulada")
            {
                RunObject = page "Resumen producción acumulada";
                ApplicationArea = All;
            }
        }
    }

}