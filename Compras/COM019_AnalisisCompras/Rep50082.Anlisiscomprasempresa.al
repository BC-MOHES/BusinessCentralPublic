report 50082 "Análisis compras empresa"
{
    // 329 30.06.22 VCC: Informe compras ejecución para solo empresa.

    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Date Filter";

            trigger OnAfterGetRecord()
            var
                Company: Record 2000000006;
                ItemCompany: Record 27;
            begin
                Item.CALCFIELDS(Item.Inventory, Item."Qty. on Purch. Order", Item."Qty. on Component Lines");
                //empresa actual

                recAnalisisCompras.INIT;
                recAnalisisCompras."Proyección a fecha" := 0;
                recAnalisisCompras."Cód. producto" := Item."No.";
                recAnalisisCompras.Empresa := COMPANYNAME;
                recAnalisisCompras.Stock := Item.Inventory;
                recAnalisisCompras."Pedidos compra" := Item."Qty. on Purch. Order";
                recAnalisisCompras."Consumos OP" := Item."Qty. on Component Lines";
                recAnalisisCompras.Descripción := Item.Description;
                recAnalisisCompras."Proyección a fecha" := recAnalisisCompras.Stock + recAnalisisCompras."Pedidos compra" - recAnalisisCompras."Consumos OP";
                recAnalisisCompras.INSERT;


            end;

            trigger OnPostDataItem()
            var
                pagAnalisiaCompras: Page 50134;
            begin
                COMMIT;
                recAnalisisCompras.RESET;
                pagAnalisiaCompras.SetFiltroProducto(g_txtFiltroProducto);
                pagAnalisiaCompras.SetFiltroFecha(g_txtFiltroFecha);
                pagAnalisiaCompras.SETTABLEVIEW(recAnalisisCompras);
                pagAnalisiaCompras.RUNMODAL;

            end;

            trigger OnPreDataItem()
            begin
                recAnalisisCompras.RESET;
                recAnalisisCompras.DELETEALL;

                g_txtFiltroProducto := Item.GETFILTER("No.");
                g_txtFiltroFecha := Item.GETFILTER("Date Filter");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        recAnalisisCompras: Record 50049;
        g_txtFiltroProducto: Text;
        g_txtFiltroFecha: Text;
}

