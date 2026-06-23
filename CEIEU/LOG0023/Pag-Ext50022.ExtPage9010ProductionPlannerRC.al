/// <summary>
/// PageExtension ExtPage9010ProductionPlannerRC (ID 50022) extends Record Production Planner Role Center.
/// </summary>
/// DTM 20220530. Se añaden las entradas a los 3 tipos de ordenes de mantenimiento que tienen ordenes de produccion vinculadas, que son las ordenes de ajustes, 
///               las ordenes de mantenimiento y las ordenes de NONOrders
pageextension 50022 "ExtPage9010ProductionPlannerRC" extends "Production Planner Role Center"
{
    actions
    {
        addlast("Product Design")
        {

            action(ProductionStructures)
            {
                ApplicationArea = All;
                Caption = 'Production Structures';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Production Structure List";
                ToolTip = 'Open the item''s production structures.';
            }

        }
        addlast("Sales & Purchases")
        {

            action(ContratosCompra)
            {
                ApplicationArea = All;
                Caption = 'Purchase contracts';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Lista contratos abiertos";
                ToolTip = 'Open the purchase contract list';
            }

            action(PropuestasCompra)
            {
                ApplicationArea = All;
                Caption = 'Purchase proposal';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Lista propuestas compra";
                ToolTip = 'Open the purchase proposal list';
            }
            action(PedidoCompraMOEHS)
            {
                ApplicationArea = All;
                Caption = 'MOEHS Purchase Order';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Crear pedido MOEHS";
                RunPageMode = Create;
                ToolTip = 'Open purchases order MOEHS';
            }
            action(Recepciones)
            {
                ApplicationArea = All;
                Caption = 'Moehs Receptions';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Recepciones 1";
                ToolTip = 'Open recepciones MOEHS';
            }
            action("Traspaso almacenes")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Transfer';
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Transferencias;
                ToolTip = 'Open traspaso almacenes MOEHS';
            }
            action(Muestreo)
            {
                ApplicationArea = All;
                Caption = 'Moehs Sampling';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Muestreo 1";
                ToolTip = 'Open muestreo MOEHS';
            }
            action("Preparación de partidas")
            {
                ApplicationArea = All;
                Caption = 'MOEHS Picking';
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "NEW Preparación Partidas 0";
                ToolTip = 'Open preparación de partidas MOEHS';
            }

            action("Registro de consumos")
            {
                ApplicationArea = All;
                Caption = 'Registro de consumos MOEHS';
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page 50138;
            }
            action("Report actualizar")
            {
                ApplicationArea = All;
                Caption = 'Registro de consumos MOEHS';
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report 50170;
            }

        }

        // DTM 20220530. Se añaden las entradas a los 3 tipos de ordenes de mantenimiento que tienen ordenes de produccion vinculadas, que son las ordenes de ajustes, 
        //                las ordenes de mantenimiento y las ordenes de NONOrders
        addlast(sections)
        {
            group("Ordenes de Mantenimiento")
            {

                action("Adjustment Orders")
                {
                    RunObject = page "Ajustes Consumos Orders";
                    ApplicationArea = All;
                    Caption = 'Adjustment Orders';
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("Maintenance Orders")
                {
                    RunObject = page "Maintenance Orders";
                    ApplicationArea = All;
                    Caption = 'Maintenance Orders';
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("NON Orders")
                {
                    RunObject = page "NON Orders";
                    ApplicationArea = All;
                    Caption = 'NON Orders';
                    Promoted = true;
                    PromotedCategory = Process;
                }


            }
        }
    }

}
