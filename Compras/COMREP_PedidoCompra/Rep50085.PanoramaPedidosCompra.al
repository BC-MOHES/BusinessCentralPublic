report 50085 "Panorama pedidos compra"
{
    // 129 19.09.19 MOEHS VCC: creación.

    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; 27)
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            var
                Company: Record 2000000006;
                ItemCompany: Record 27;
                LinPedidosCompra: Record 39;
                PedidoCompra: Record 38;
                PedidoCompra2: Record 38;
                RecManufacturer: Record "Manufacturer Moehs";
                RecCountryRegionCode: Record "Country/Region";
                RecVendor: Record Vendor;
            begin
                //empresa actual
                //RECORRIDO E INSERCION
                LinPedidosCompra.RESET;
                LinPedidosCompra.SETRANGE("Document Type", LinPedidosCompra."Document Type"::Order);
                LinPedidosCompra.SETRANGE(Type, LinPedidosCompra.Type::Item);
                LinPedidosCompra.SETRANGE("No.", Item."No.");
                IF g_txtFiltroFecha <> '' THEN
                    LinPedidosCompra.SETFILTER("Document Date", g_txtFiltroFecha);
                IF g_txtFiltroProveedor <> '' THEN
                    LinPedidosCompra.SETFILTER("Buy-from Vendor No.", g_txtFiltroProveedor);
                IF g_txtFiltroFabricante <> '' THEN
                    LinPedidosCompra.SETFILTER("Manufacturer Code", g_txtFiltroFabricante);
                IF g_txtFiltroFechaPrometida <> '' THEN
                    LinPedidosCompra.SETFILTER("Promised Receipt Date", g_txtFiltroFechaPrometida);
                IF LinPedidosCompra.FINDSET THEN BEGIN
                    REPEAT
                        if g_txtFiltroFechaVencimiento <> '' then begin
                            PedidoCompra.GET(LinPedidosCompra."Document Type", LinPedidosCompra."Document No.");
                            PedidoCompra2.Reset();
                            PedidoCompra2.SetRange("Document Type", PedidoCompra."Document Type");
                            PedidoCompra2.SetRange("No.", PedidoCompra."No.");
                            PedidoCompra2.SetFilter("Due Date", g_txtFiltroFechaVencimiento);
                            if not PedidoCompra2.IsEmpty() then begin
                                LinPedidosCompra.CALCFIELDS("Manufacturer Name");
                                recAnalisisCompras.INIT;
                                recAnalisisCompras."Cód. producto" := LinPedidosCompra."No.";
                                recAnalisisCompras.Variante := LinPedidosCompra."Variant Code";
                                recAnalisisCompras.Empresa := Company.Name;
                                recAnalisisCompras."Nº pedido compra" := LinPedidosCompra."Document No.";
                                recAnalisisCompras."Nº línea" := LinPedidosCompra."Line No.";
                                recAnalisisCompras.Fabricante := LinPedidosCompra."Manufacturer Code";
                                recAnalisisCompras."Nombre fabricante" := LinPedidosCompra."Manufacturer Name";
                                recAnalisisCompras.Proveedor := LinPedidosCompra."Buy-from Vendor No.";
                                recAnalisisCompras."Nombre proveedor" := PedidoCompra."Buy-from Vendor Name";
                                recAnalisisCompras.Cantidad := LinPedidosCompra.Quantity;
                                recAnalisisCompras.Descripción := LinPedidosCompra.Description;
                                recAnalisisCompras."Coste unitario" := LinPedidosCompra."Unit Cost";
                                recAnalisisCompras."Fecha recepción requerida" := LinPedidosCompra."Expected Receipt Date";
                                recAnalisisCompras."Cantidad recepcionada" := LinPedidosCompra."Quantity Received";
                                recAnalisisCompras."Nº pedido abierto" := LinPedidosCompra."Blanket Order No.";
                                recAnalisisCompras.Divisa := LinPedidosCompra."Currency Code";
                                recAnalisisCompras."Transaction Specification" := PedidoCompra2."Transaction Specification";
                                recAnalisisCompras."Transport Method" := PedidoCompra2."Transport Method";
                                recAnalisisCompras."Entry Point" := PedidoCompra2."Entry Point";
                                if RecManufacturer.Get(LinPedidosCompra."Manufacturer Code") then begin
                                    recAnalisisCompras."Country Code Manufacturer" := RecManufacturer."Country/Region Code";
                                    if RecCountryRegionCode.get(RecManufacturer."Country/Region Code") then
                                        recAnalisisCompras."Country Name Manufacturer" := RecCountryRegionCode.Name;
                                end;
                                if RecVendor.get(LinPedidosCompra."Buy-from Vendor No.") then begin
                                    recAnalisisCompras."Vendor Email" := RecVendor."E-Mail";
                                end;
                                recAnalisisCompras.INSERT;
                            end;
                        end
                        else begin
                            PedidoCompra.GET(LinPedidosCompra."Document Type", LinPedidosCompra."Document No.");
                            recAnalisisCompras.INIT;
                            recAnalisisCompras."Cód. producto" := LinPedidosCompra."No.";
                            recAnalisisCompras.Variante := LinPedidosCompra."Variant Code";
                            recAnalisisCompras.Empresa := COMPANYNAME;
                            recAnalisisCompras."Nº pedido compra" := LinPedidosCompra."Document No.";
                            recAnalisisCompras."Nº línea" := LinPedidosCompra."Line No.";
                            recAnalisisCompras.Fabricante := LinPedidosCompra."Manufacturer Code";
                            recAnalisisCompras."Nombre fabricante" := LinPedidosCompra."Manufacturer Name";
                            recAnalisisCompras.Proveedor := LinPedidosCompra."Buy-from Vendor No.";
                            recAnalisisCompras."Nombre proveedor" := PedidoCompra."Buy-from Vendor Name";
                            recAnalisisCompras.Cantidad := LinPedidosCompra.Quantity;
                            recAnalisisCompras.Descripción := LinPedidosCompra.Description;
                            recAnalisisCompras."Coste unitario" := LinPedidosCompra."Unit Cost";
                            recAnalisisCompras."Fecha recepción requerida" := LinPedidosCompra."Expected Receipt Date";
                            recAnalisisCompras."Cantidad recepcionada" := LinPedidosCompra."Quantity Received";
                            recAnalisisCompras."Nº pedido abierto" := LinPedidosCompra."Blanket Order No.";
                            recAnalisisCompras.Divisa := LinPedidosCompra."Currency Code";
                            recAnalisisCompras."Transaction Specification" := PedidoCompra."Transaction Specification";
                            recAnalisisCompras."Transport Method" := PedidoCompra."Transport Method";
                            recAnalisisCompras."Entry Point" := PedidoCompra."Entry Point";
                            if RecManufacturer.Get(LinPedidosCompra."Manufacturer Code") then begin
                                recAnalisisCompras."Country Code Manufacturer" := RecManufacturer."Country/Region Code";
                                if RecCountryRegionCode.get(RecManufacturer."Country/Region Code") then
                                    recAnalisisCompras."Country Name Manufacturer" := RecCountryRegionCode.Name;
                            end;
                            if RecVendor.get(LinPedidosCompra."Buy-from Vendor No.") then begin
                                recAnalisisCompras."Vendor Email" := RecVendor."E-Mail";
                            end;
                            recAnalisisCompras.INSERT;
                        end;
                    UNTIL LinPedidosCompra.NEXT = 0;
                END;


                //Resto de empresas
                Company.RESET;
                Company.SETFILTER(Name, '<>%1', COMPANYNAME);
                IF Company.FINDFIRST THEN BEGIN
                    REPEAT
                        LinPedidosCompra.RESET;
                        LinPedidosCompra.CHANGECOMPANY(Company.Name);
                        LinPedidosCompra.RESET;
                        LinPedidosCompra.SETRANGE("Document Type", LinPedidosCompra."Document Type"::Order);
                        LinPedidosCompra.SETRANGE(Type, LinPedidosCompra.Type::Item);
                        LinPedidosCompra.SETRANGE("No.", Item."No.");
                        IF g_txtFiltroFecha <> '' THEN
                            LinPedidosCompra.SETFILTER("Document Date", g_txtFiltroFecha);
                        IF g_txtFiltroProveedor <> '' THEN
                            LinPedidosCompra.SETFILTER("Buy-from Vendor No.", g_txtFiltroProveedor);
                        IF g_txtFiltroFabricante <> '' THEN
                            LinPedidosCompra.SETFILTER("Manufacturer Code", g_txtFiltroFabricante);
                        IF g_txtFiltroFechaPrometida <> '' THEN
                            LinPedidosCompra.SETFILTER("Promised Receipt Date", g_txtFiltroFechaPrometida);

                        IF LinPedidosCompra.FINDFIRST THEN BEGIN
                            REPEAT
                                PedidoCompra.CHANGECOMPANY(Company.Name);
                                PedidoCompra.GET(LinPedidosCompra."Document Type", LinPedidosCompra."Document No.");
                                if g_txtFiltroFechaVencimiento <> '' then begin
                                    PedidoCompra2.Reset();
                                    PedidoCompra2.SetRange("Document Type", PedidoCompra."Document Type");
                                    PedidoCompra2.SetRange("No.", PedidoCompra."No.");
                                    PedidoCompra2.SetFilter("Due Date", g_txtFiltroFechaVencimiento);
                                    if not PedidoCompra2.IsEmpty() then begin
                                        LinPedidosCompra.CALCFIELDS("Manufacturer Name");
                                        recAnalisisCompras.INIT;
                                        recAnalisisCompras."Cód. producto" := LinPedidosCompra."No.";
                                        recAnalisisCompras.Variante := LinPedidosCompra."Variant Code";
                                        recAnalisisCompras.Empresa := Company.Name;
                                        recAnalisisCompras."Nº pedido compra" := LinPedidosCompra."Document No.";
                                        recAnalisisCompras."Nº línea" := LinPedidosCompra."Line No.";
                                        recAnalisisCompras.Fabricante := LinPedidosCompra."Manufacturer Code";
                                        recAnalisisCompras."Nombre fabricante" := LinPedidosCompra."Manufacturer Name";
                                        recAnalisisCompras.Proveedor := LinPedidosCompra."Buy-from Vendor No.";
                                        recAnalisisCompras."Nombre proveedor" := PedidoCompra."Buy-from Vendor Name";
                                        recAnalisisCompras.Cantidad := LinPedidosCompra.Quantity;
                                        recAnalisisCompras.Descripción := LinPedidosCompra.Description;
                                        recAnalisisCompras."Coste unitario" := LinPedidosCompra."Unit Cost";
                                        recAnalisisCompras."Fecha recepción requerida" := LinPedidosCompra."Expected Receipt Date";
                                        recAnalisisCompras."Cantidad recepcionada" := LinPedidosCompra."Quantity Received";
                                        recAnalisisCompras."Nº pedido abierto" := LinPedidosCompra."Blanket Order No.";
                                        recAnalisisCompras.Divisa := LinPedidosCompra."Currency Code";
                                        recAnalisisCompras."Transaction Specification" := PedidoCompra2."Transaction Specification";
                                        recAnalisisCompras."Transport Method" := PedidoCompra2."Transport Method";
                                        recAnalisisCompras."Entry Point" := PedidoCompra2."Entry Point";
                                        if RecManufacturer.Get(LinPedidosCompra."Manufacturer Code") then begin
                                            recAnalisisCompras."Country Code Manufacturer" := RecManufacturer."Country/Region Code";
                                            if RecCountryRegionCode.get(RecManufacturer."Country/Region Code") then
                                                recAnalisisCompras."Country Name Manufacturer" := RecCountryRegionCode.Name;
                                        end;
                                        if RecVendor.get(LinPedidosCompra."Buy-from Vendor No.") then begin
                                            recAnalisisCompras."Vendor Email" := RecVendor."E-Mail";
                                        end;
                                        recAnalisisCompras.INSERT;
                                    end;
                                end
                                else begin
                                    LinPedidosCompra.CALCFIELDS("Manufacturer Name");
                                    recAnalisisCompras.INIT;
                                    recAnalisisCompras."Cód. producto" := LinPedidosCompra."No.";
                                    recAnalisisCompras.Variante := LinPedidosCompra."Variant Code";
                                    recAnalisisCompras.Empresa := Company.Name;
                                    recAnalisisCompras."Nº pedido compra" := LinPedidosCompra."Document No.";
                                    recAnalisisCompras."Nº línea" := LinPedidosCompra."Line No.";
                                    recAnalisisCompras.Fabricante := LinPedidosCompra."Manufacturer Code";
                                    recAnalisisCompras."Nombre fabricante" := LinPedidosCompra."Manufacturer Name";
                                    recAnalisisCompras.Proveedor := LinPedidosCompra."Buy-from Vendor No.";
                                    recAnalisisCompras."Nombre proveedor" := PedidoCompra."Buy-from Vendor Name";
                                    recAnalisisCompras.Cantidad := LinPedidosCompra.Quantity;
                                    recAnalisisCompras.Descripción := LinPedidosCompra.Description;
                                    recAnalisisCompras."Coste unitario" := LinPedidosCompra."Unit Cost";
                                    recAnalisisCompras."Fecha recepción requerida" := LinPedidosCompra."Expected Receipt Date";
                                    recAnalisisCompras."Cantidad recepcionada" := LinPedidosCompra."Quantity Received";
                                    recAnalisisCompras."Nº pedido abierto" := LinPedidosCompra."Blanket Order No.";
                                    recAnalisisCompras.Divisa := LinPedidosCompra."Currency Code";
                                    recAnalisisCompras."Transaction Specification" := PedidoCompra."Transaction Specification";
                                    recAnalisisCompras."Transport Method" := PedidoCompra."Transport Method";
                                    recAnalisisCompras."Entry Point" := PedidoCompra."Entry Point";
                                    if RecManufacturer.Get(LinPedidosCompra."Manufacturer Code") then begin
                                        recAnalisisCompras."Country Code Manufacturer" := RecManufacturer."Country/Region Code";
                                        if RecCountryRegionCode.get(RecManufacturer."Country/Region Code") then
                                            recAnalisisCompras."Country Name Manufacturer" := RecCountryRegionCode.Name;
                                    end;
                                    if RecVendor.get(LinPedidosCompra."Buy-from Vendor No.") then begin
                                        recAnalisisCompras."Vendor Email" := RecVendor."E-Mail";
                                    end;
                                    recAnalisisCompras.INSERT;
                                end;
                            UNTIL LinPedidosCompra.NEXT = 0;
                        END;
                    UNTIL Company.NEXT = 0;
                END;
            end;

            trigger OnPostDataItem()
            var
                pagAnalisiaCompras: Page 50071;
            begin
                COMMIT;
                recAnalisisCompras.RESET;
                if g_txtFiltroProducto <> '' then
                    pagAnalisiaCompras.SetFiltroProducto(g_txtFiltroProducto)
                else
                    pagAnalisiaCompras.SetFiltroProducto('Sin filtro');

                if g_txtFiltroFecha <> '' then
                    pagAnalisiaCompras.SetFiltroFecha(g_txtFiltroFecha)
                else
                    pagAnalisiaCompras.SetFiltroFecha('Sin filtro');

                if g_txtFiltroProveedor <> '' then
                    pagAnalisiaCompras.SetFiltroProveedor(g_txtFiltroProveedor)
                else
                    pagAnalisiaCompras.SetFiltroProveedor('Sin filtro');

                if g_txtFiltroFabricante <> '' then
                    pagAnalisiaCompras.SetFiltroFabricante(g_txtFiltroFabricante)
                else
                    pagAnalisiaCompras.SetFiltroFabricante('Sin filtro');

                if g_txtFiltroFechaPrometida <> '' then
                    pagAnalisiaCompras.SetFiltroFechaPrometida(g_txtFiltroFechaPrometida)
                else
                    pagAnalisiaCompras.SetFiltroFechaPrometida('Sin filtro');

                if g_txtFiltroFechaVencimiento <> '' then
                    pagAnalisiaCompras.SetFiltroFechaVencimiento(g_txtFiltroFechaVencimiento)
                else
                    pagAnalisiaCompras.SetFiltroFechaVencimiento('Sin filtro');

                pagAnalisiaCompras.SETTABLEVIEW(recAnalisisCompras);
                pagAnalisiaCompras.RUNMODAL;
            end;

            trigger OnPreDataItem()
            begin
                recAnalisisCompras.RESET;
                recAnalisisCompras.DELETEALL;

                g_txtFiltroProducto := Item.GETFILTER("No.");
                //g_txtFiltroFecha := Item.GETFILTER("Date Filter");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {

                field("Filtro Proveedor"; g_txtFiltroProveedor)
                {
                    TableRelation = Vendor;
                }
                field("Filtro Fabricante"; g_txtFiltroFabricante)
                {
                    TableRelation = "Manufacturer Moehs";
                }
                field("Filtro Fecha Emisión Documento"; g_txtFiltroFecha)
                {

                }
                field("Filtro Fecha Prometida"; g_txtFiltroFechaPrometida)
                {

                }
                field("Filtro fecha Vencimiento"; g_txtFiltroFechaVencimiento)
                {

                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        recAnalisisCompras: Record 50092;
        g_txtFiltroProducto: Text;
        g_txtFiltroFecha: Text;
        g_txtFiltroProveedor: Text;
        g_txtFiltroFabricante: Text;
        g_txtFiltroFechaPrometida: Text;
        g_txtFiltroFechaVencimiento: Text;
}

