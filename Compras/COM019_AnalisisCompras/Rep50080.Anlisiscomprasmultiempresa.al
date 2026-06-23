report 50080 "Análisis compras multiempresa"
{
    // 004 29/10/18 MOEHS VCC: creación informe.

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
                //recAnalisisCompras."Proyección a fecha" :=  Item.Inventory + Item."Qty. on Purch. Order" - Item."Qty. on Asm. Component";
                recAnalisisCompras."Proyección a fecha" := recAnalisisCompras.Stock + recAnalisisCompras."Pedidos compra" - recAnalisisCompras."Consumos OP";
                recAnalisisCompras.INSERT;

                //Resto de empresas
                Company.RESET;
                Company.SETFILTER(Name, '<>%1', COMPANYNAME);
                IF Company.FINDFIRST THEN BEGIN
                    REPEAT
                        ItemCompany.RESET;
                        ItemCompany.CHANGECOMPANY(Company.Name);
                        ItemCompany.COPYFILTERS(Item);
                        ItemCompany.SETRANGE("No.", Item."No.");
                        IF ItemCompany.FINDFIRST THEN BEGIN
                            ItemCompany.CALCFIELDS(ItemCompany.Inventory, ItemCompany."Qty. on Purch. Order", ItemCompany."Qty. on Component Lines");
                            recAnalisisCompras.INIT;
                            recAnalisisCompras."Proyección a fecha" := 0;
                            recAnalisisCompras."Cód. producto" := ItemCompany."No.";
                            recAnalisisCompras.Empresa := Company.Name;
                            recAnalisisCompras.Stock := ItemCompany.Inventory;
                            recAnalisisCompras."Pedidos compra" := ItemCompany."Qty. on Purch. Order";
                            recAnalisisCompras."Consumos OP" := ItemCompany."Qty. on Component Lines";
                            recAnalisisCompras.Descripción := Item.Description;
                            //recAnalisisCompras."Proyección a fecha" :=  Item.Inventory + Item."Qty. on Purch. Order" - Item."Qty. on Asm. Component";
                            recAnalisisCompras."Proyección a fecha" := recAnalisisCompras.Stock + recAnalisisCompras."Pedidos compra" - recAnalisisCompras."Consumos OP";
                            recAnalisisCompras.INSERT;
                        END;
                    UNTIL Company.NEXT = 0;
                END;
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
                //PAGE.RUNMODAL(50134,recAnalisisCompras);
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

