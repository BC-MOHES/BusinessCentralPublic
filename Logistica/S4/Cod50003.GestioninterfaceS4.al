codeunit 50003 "Gestion interface S4"
{
    PROCEDURE ActualizarDesdeFacturaVenta(codPrmNoFactura: Code[20]);
    VAR
        recCabFacturaVenta: Record 36;
        recLinFacturaVenta: Record 37;
        recCabS4: Record 50018;
        recLinS4: Record 50019;
        recTransportMethod: Record 259;
        recItem: Record 27;
        recCabPakingList: Record 50036;
    BEGIN
        IF NOT CONFIRM('Confirma que desea enviar los datos a S4?', TRUE) THEN
            ERROR('Proceso cancelado por el usuario');

        recCabFacturaVenta.GET(recCabFacturaVenta."Document Type"::Invoice, codPrmNoFactura);
        recCabFacturaVenta.CALCFIELDS("Importe Seguro (Divisa) New");
        //Comprobar S4
        IF recCabS4.GET(codPrmNoFactura) THEN BEGIN
            recCabS4.TESTFIELD(Enviado, FALSE);
            recCabS4.Nombre_Destinatario := recCabFacturaVenta."Ship-to Name";
            recCabS4.Calle_Destinatario := recCabFacturaVenta."Ship-to Address";
            recCabS4.Ciudad_Destinatario := recCabFacturaVenta."Ship-to City";
            recCabS4.Codigo_Postal_Destinatario := recCabFacturaVenta."Ship-to Post Code";
            recCabS4.Codigo_Pais_Destinatario := recCabFacturaVenta."Ship-to Country/Region Code";
            IF recTransportMethod.GET(recCabFacturaVenta."Transport Method") THEN
                recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
            recCabS4."Incoterm New" := recCabFacturaVenta."Shipment Method Code";
            recCabS4."Lugar_Incoterm New" := recCabFacturaVenta."Población Incoterm";
            recCabS4."Divisa_Factura New" := recCabFacturaVenta."Currency Code";
            IF recCabS4."Divisa_Factura New" = '' THEN
                recCabS4."Divisa_Factura New" := 'EUR';
            recCabS4."Nº cargas" += 1;
            recCabS4.Empresa := COMPANYNAME;
            recCabS4.Status := 'M';
            recCabS4.MODIFY;
            recLinFacturaVenta.RESET;
            recLinFacturaVenta.SETRANGE("Document Type", recCabFacturaVenta."Document Type");
            recLinFacturaVenta.SETRANGE("Document No.", recCabFacturaVenta."No.");
            recLinFacturaVenta.SETRANGE(Type, recLinFacturaVenta.Type::Item);
            IF recLinFacturaVenta.FINDSET THEN BEGIN
                REPEAT
                    IF recLinS4.GET(recLinFacturaVenta."Document No.", recLinFacturaVenta."Line No.") THEN BEGIN
                        recItem.GET(recLinFacturaVenta."No.");
                        recLinS4.Partida_Estadistica := recItem."Tariff No.";
                        recLinS4.Pais_Origen_Mercancia := 'ES';
                        recLinS4.Importe := recLinFacturaVenta."Line Amount";
                        recLinS4.Flete_Exterior := recCabFacturaVenta."Importe Flete (Divisa)"; //IMPORTE FLEYTE DIVISA
                        recLinS4.Seguro_Exterior := recCabFacturaVenta."Importe Seguro (Divisa) New"; // HACER CALLFIELD
                        recLinS4.Factura := recCabFacturaVenta."Posting Description";
                        recLinS4.Factura_Fecha := recCabFacturaVenta."Posting Date";
                        //003
                        recLinS4.Status := 'M';
                        //003
                        recCabPakingList.RESET;
                        recCabPakingList.SETRANGE("Albarán venta", recLinFacturaVenta."Shipment No.");
                        IF recCabPakingList.FINDFIRST THEN BEGIN
                            recCabPakingList.CALCFIELDS("Total Cdad. Packages", "Total Cdad. Pallets", "Total Peso Bruto (Kg)", "Total Peso Neto (Kg)");
                            recLinS4.Peso_Bruto := recCabPakingList."Total Peso Bruto (Kg)";
                            recLinS4.Peso_Neto := recCabPakingList."Total Peso Neto (Kg)";
                            recLinS4.Bultos := recCabPakingList."Total Cdad. Pallets";
                            IF recLinS4.Bultos = 0 THEN
                                recLinS4.Bultos := recCabPakingList."Total Cdad. Packages";
                        END;
                        recLinS4.MODIFY;
                    END ELSE BEGIN
                        recLinS4.INIT;
                        recLinS4.Referencia := recLinFacturaVenta."Document No.";
                        recLinS4."Nº línea" := recLinFacturaVenta."Line No.";
                        recItem.GET(recLinFacturaVenta."No.");
                        recLinS4.Partida_Estadistica := recItem."Tariff No.";
                        recLinS4.Pais_Origen_Mercancia := 'ES';
                        recLinS4.Importe := recLinFacturaVenta."Line Amount";
                        recLinS4.Flete_Exterior := recCabFacturaVenta."Importe Flete (Divisa)";
                        recLinS4.Seguro_Exterior := recCabFacturaVenta."Importe Seguro (Divisa) New";
                        recLinS4.Factura := recCabFacturaVenta."Posting Description";
                        recLinS4.Factura_Fecha := recCabFacturaVenta."Posting Date";
                        //003
                        recLinS4.Status := 'M';
                        //003
                        recCabPakingList.RESET;
                        recCabPakingList.SETRANGE("Albarán venta", recLinFacturaVenta."Shipment No.");
                        IF recCabPakingList.FINDFIRST THEN BEGIN
                            recCabPakingList.CALCFIELDS("Total Cdad. Packages", "Total Cdad. Pallets", "Total Peso Bruto (Kg)", "Total Peso Neto (Kg)");
                            recLinS4.Peso_Bruto := recCabPakingList."Total Peso Bruto (Kg)";
                            recLinS4.Peso_Neto := recCabPakingList."Total Peso Neto (Kg)";
                            recLinS4.Bultos := recCabPakingList."Total Cdad. Pallets";
                            IF recLinS4.Bultos = 0 THEN
                                recLinS4.Bultos := recCabPakingList."Total Cdad. Packages";
                        END;
                        //-002
                        //recLinS4.Fecha_Registro := WORKDATE;
                        //+002
                        recLinS4.INSERT;
                    END;
                UNTIL recLinFacturaVenta.NEXT = 0;
            END ELSE BEGIN
                recLinS4.RESET;
                recLinS4.SETRANGE(Referencia, recCabS4.Referencia);
                recLinS4.DELETEALL;
            END;
        END ELSE BEGIN
            recCabS4.INIT;
            recCabS4.Referencia := recCabFacturaVenta."No.";
            recCabS4.Nombre_Destinatario := recCabFacturaVenta."Ship-to Name";
            recCabS4.Calle_Destinatario := recCabFacturaVenta."Ship-to Address";
            recCabS4.Ciudad_Destinatario := recCabFacturaVenta."Ship-to City";
            recCabS4.Codigo_Postal_Destinatario := recCabFacturaVenta."Ship-to Post Code";
            recCabS4.Codigo_Pais_Destinatario := recCabFacturaVenta."Ship-to Country/Region Code";
            IF recTransportMethod.GET(recCabFacturaVenta."Transport Method") THEN
                recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
            recCabS4."Incoterm New" := recCabFacturaVenta."Shipment Method Code";
            recCabS4."Lugar_Incoterm New" := recCabFacturaVenta."Población Incoterm";
            recCabS4."Divisa_Factura New" := recCabFacturaVenta."Currency Code";
            IF recCabS4."Divisa_Factura New" = '' THEN
                recCabS4."Divisa_Factura New" := 'EUR';
            recCabS4."Nº cargas" := 1;
            recCabS4.Empresa := COMPANYNAME;
            recCabS4.Status := 'M';
            //-002
            //recCabS4.Fecha_Registro := WORKDATE;
            //+002
            recCabS4.INSERT;
            recLinFacturaVenta.RESET;
            recLinFacturaVenta.SETRANGE("Document Type", recCabFacturaVenta."Document Type");
            recLinFacturaVenta.SETRANGE("Document No.", recCabFacturaVenta."No.");
            recLinFacturaVenta.SETRANGE(Type, recLinFacturaVenta.Type::Item);
            IF recLinFacturaVenta.FINDSET THEN BEGIN
                REPEAT
                    recLinS4.INIT;
                    recLinS4.Referencia := recLinFacturaVenta."Document No.";
                    recLinS4."Nº línea" := recLinFacturaVenta."Line No.";
                    recItem.GET(recLinFacturaVenta."No.");
                    recLinS4.Partida_Estadistica := recItem."Tariff No.";
                    recLinS4.Pais_Origen_Mercancia := 'ES';
                    recLinS4.Importe := recLinFacturaVenta."Line Amount";
                    recLinS4.Flete_Exterior := recCabFacturaVenta."Importe Flete (Divisa)"; //IMPORTE FLEYTE DIVISA
                    recLinS4.Seguro_Exterior := recCabFacturaVenta."Importe Seguro (Divisa) New"; // HACER CALLFIELD
                    recLinS4.Factura := recCabFacturaVenta."Posting Description";
                    recLinS4.Factura_Fecha := recCabFacturaVenta."Posting Date";
                    //003
                    recLinS4.Status := 'M';
                    //003
                    recCabPakingList.RESET;
                    recCabPakingList.SETRANGE("Albarán venta", recLinFacturaVenta."Shipment No.");
                    IF recCabPakingList.FINDFIRST THEN BEGIN
                        recCabPakingList.CALCFIELDS("Total Cdad. Packages", "Total Cdad. Pallets", "Total Peso Bruto (Kg)", "Total Peso Neto (Kg)");
                        recLinS4.Peso_Bruto := recCabPakingList."Total Peso Bruto (Kg)";
                        recLinS4.Peso_Neto := recCabPakingList."Total Peso Neto (Kg)";
                        recLinS4.Bultos := recCabPakingList."Total Cdad. Pallets";
                        IF recLinS4.Bultos = 0 THEN
                            recLinS4.Bultos := recCabPakingList."Total Cdad. Packages";
                    END;
                    //-002
                    //recLinS4.Fecha_Registro := WORKDATE;
                    //+002
                    recLinS4.INSERT;
                UNTIL recLinFacturaVenta.NEXT = 0;
            END;
        END;
        MESSAGE('Proceso finalizado');
    END;

    PROCEDURE ActualizarDesdePedidoCompra(codPrmNoFactura: Code[20]);
    VAR
        recCabPedidoCompra: Record 38;
        recLinPedidoCompra: Record 39;
        recCabS4: Record 50018;
        recLinS4: Record 50019;
        recTransportMethod: Record 259;
        recItem: Record 27;
    BEGIN
        IF NOT CONFIRM('Confirma que desea enviar los datos a S4?', TRUE) THEN
            ERROR('Proceso cancelado por el usuario');

        recCabPedidoCompra.GET(recCabPedidoCompra."Document Type"::Order, codPrmNoFactura);
        //Comprobar S4
        IF recCabS4.GET(codPrmNoFactura) THEN BEGIN
            recCabS4.TESTFIELD(Enviado, FALSE);
            recCabS4.Nombre_Destinatario := recCabPedidoCompra."Buy-from Vendor Name";
            recCabS4.Calle_Destinatario := recCabPedidoCompra."Buy-from Address";
            recCabS4.Ciudad_Destinatario := recCabPedidoCompra."Buy-from City";
            recCabS4.Codigo_Postal_Destinatario := recCabPedidoCompra."Buy-from Post Code";
            recCabS4.Codigo_Pais_Destinatario := recCabPedidoCompra."Buy-from Country/Region Code";
            IF recTransportMethod.GET(recCabPedidoCompra."Transport Method") THEN
                recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
            recCabS4."Incoterm New" := recCabPedidoCompra."Shipment Method Code";
            recCabS4."Lugar_Incoterm New" := recCabPedidoCompra."Entry Point";
            recCabS4."Divisa_Factura New" := recCabPedidoCompra."Currency Code";
            IF recCabS4."Divisa_Factura New" = '' THEN
                recCabS4."Divisa_Factura New" := 'EUR';
            recCabS4."Nº cargas" += 1;
            recCabS4.Empresa := COMPANYNAME;
            recCabS4.Status := 'O';
            recCabS4.MODIFY;
            recLinPedidoCompra.RESET;
            recLinPedidoCompra.SETRANGE("Document Type", recCabPedidoCompra."Document Type");
            recLinPedidoCompra.SETRANGE("Document No.", recCabPedidoCompra."No.");
            recLinPedidoCompra.SETRANGE(Type, recLinPedidoCompra.Type::Item);
            IF recLinPedidoCompra.FINDSET THEN BEGIN
                REPEAT
                    IF recLinS4.GET(recLinPedidoCompra."Document No.", recLinPedidoCompra."Line No.") THEN BEGIN
                        recItem.GET(recLinPedidoCompra."No.");
                        recLinS4.Partida_Estadistica := recItem."Tariff No.";
                        recLinS4.Importe := recLinPedidoCompra."Line Amount";
                        //003
                        recLinS4.Status := 'O';
                        //003
                        recLinS4.MODIFY;
                    END ELSE BEGIN
                        recLinS4.INIT;
                        recLinS4.Referencia := recLinPedidoCompra."Document No.";
                        recLinS4."Nº línea" := recLinPedidoCompra."Line No.";
                        recItem.GET(recLinPedidoCompra."No.");
                        recLinS4.Partida_Estadistica := recItem."Tariff No.";
                        recLinS4.Importe := recLinPedidoCompra."Line Amount";
                        //003
                        recLinS4.Status := 'O';
                        //003
                        //-002
                        //recLinS4.Fecha_Registro := WORKDATE;
                        //+002
                        recLinS4.INSERT;
                    END;
                UNTIL recLinPedidoCompra.NEXT = 0;
            END ELSE BEGIN
                recLinS4.RESET;
                recLinS4.SETRANGE(Referencia, recCabS4.Referencia);
                recLinS4.DELETEALL;
            END;
        END ELSE BEGIN
            recCabS4.INIT;
            recCabS4.Referencia := recCabPedidoCompra."No.";
            recCabS4.Nombre_Destinatario := recCabPedidoCompra."Buy-from Vendor Name";
            recCabS4.Calle_Destinatario := recCabPedidoCompra."Buy-from Address";
            recCabS4.Ciudad_Destinatario := recCabPedidoCompra."Buy-from City";
            recCabS4.Codigo_Postal_Destinatario := recCabPedidoCompra."Buy-from Post Code";
            recCabS4.Codigo_Pais_Destinatario := recCabPedidoCompra."Buy-from Country/Region Code";
            IF recTransportMethod.GET(recCabPedidoCompra."Transport Method") THEN
                recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
            recCabS4."Incoterm New" := recCabPedidoCompra."Shipment Method Code";
            recCabS4."Lugar_Incoterm New" := recCabPedidoCompra."Entry Point";
            recCabS4."Divisa_Factura New" := recCabPedidoCompra."Currency Code";
            IF recCabS4."Divisa_Factura New" = '' THEN
                recCabS4."Divisa_Factura New" := 'EUR';
            recCabS4."Nº cargas" := 1;
            recCabS4.Empresa := COMPANYNAME;
            recCabS4.Status := 'O';
            //-002
            //recCabS4.Fecha_Registro := WORKDATE;
            //+002
            recCabS4.INSERT;
            recLinPedidoCompra.RESET;
            recLinPedidoCompra.SETRANGE("Document Type", recCabPedidoCompra."Document Type");
            recLinPedidoCompra.SETRANGE("Document No.", recCabPedidoCompra."No.");
            recLinPedidoCompra.SETRANGE(Type, recLinPedidoCompra.Type::Item);
            IF recLinPedidoCompra.FINDSET THEN BEGIN
                REPEAT
                    recLinS4.INIT;
                    recLinS4.Referencia := recLinPedidoCompra."Document No.";
                    recLinS4."Nº línea" := recLinPedidoCompra."Line No.";
                    recItem.GET(recLinPedidoCompra."No.");
                    recLinS4.Partida_Estadistica := recItem."Tariff No.";
                    recLinS4.Importe := recLinPedidoCompra."Line Amount";
                    //003
                    recLinS4.Status := 'O';
                    //003
                    //-002
                    //recLinS4.Fecha_Registro := WORKDATE;
                    //+002
                    recLinS4.INSERT;
                UNTIL recLinPedidoCompra.NEXT = 0;
            END;
        END;
        MESSAGE('Proceso finalizado');
    END;

    Procedure ActualizarDesdeLineaPedidoCompra(codPrmNoFactura: Code[20]; intPrmLineNo: Integer);
    VAR
        recCabPedidoCompra: Record 38;
        recLinPedidoCompra: Record 39;
        recCabS4: Record 50018;
        recLinS4: Record 50019;
        recTransportMethod: Record 259;
        recItem: Record 27;
        NoEnvioS4: integer;
        NoDocumentoS4: code[20];
    begin
        //-073
        IF NOT CONFIRM('Confirma que desea enviar los datos a S4?', TRUE) THEN
            ERROR('Proceso cancelado por el usuario');

        recCabPedidoCompra.GET(recCabPedidoCompra."Document Type"::Order, codPrmNoFactura);
        recLinPedidoCompra.GET(recCabPedidoCompra."Document Type"::Order, codPrmNoFactura, intPrmLineNo);
        recLinPedidoCompra.TESTFIELD(Type, recLinPedidoCompra.Type::Item);

        NoEnvioS4 := recCabPedidoCompra."Nº envio S4" + 1;
        NoDocumentoS4 := recCabPedidoCompra."No." + '_' + FORMAT(NoEnvioS4);

        recCabS4.INIT;
        recCabS4.Referencia := NoDocumentoS4;
        recCabS4.Nombre_Destinatario := recCabPedidoCompra."Buy-from Vendor Name";
        recCabS4.Calle_Destinatario := recCabPedidoCompra."Buy-from Address";
        recCabS4.Ciudad_Destinatario := recCabPedidoCompra."Buy-from City";
        recCabS4.Codigo_Postal_Destinatario := recCabPedidoCompra."Buy-from Post Code";
        recCabS4.Codigo_Pais_Destinatario := recCabPedidoCompra."Buy-from Country/Region Code";
        IF recTransportMethod.GET(recCabPedidoCompra."Transport Method") THEN
            recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
        recCabS4."Incoterm New" := recCabPedidoCompra."Shipment Method Code";
        recCabS4."Lugar_Incoterm New" := recCabPedidoCompra."Entry Point";
        recCabS4."Divisa_Factura New" := recCabPedidoCompra."Currency Code";
        IF recCabS4."Divisa_Factura New" = '' THEN
            recCabS4."Divisa_Factura New" := 'EUR';
        recCabS4."Nº cargas" := 1;
        recCabS4.Empresa := COMPANYNAME;
        recCabS4.Status := 'O';
        //-002
        //recCabS4.Fecha_Registro := WORKDATE;
        //+002
        recCabS4.INSERT;

        recCabPedidoCompra."Nº envio S4" += 1;
        recCabPedidoCompra.MODIFY;

        recLinS4.INIT;
        recLinS4.Referencia := NoDocumentoS4;
        recLinS4."Nº línea" := recLinPedidoCompra."Line No.";
        recItem.GET(recLinPedidoCompra."No.");
        recLinS4.Partida_Estadistica := recItem."Tariff No.";
        recLinS4.Importe := recLinPedidoCompra."Line Amount";
        //003
        recLinS4.Status := 'O';
        //003
        //-002
        //recLinS4.Fecha_Registro := WORKDATE;
        //+002
        recLinS4.INSERT;

        MESSAGE('Proceso finalizado');
        //+073
    end;

    procedure ActualizarDesdeLineaFacturaVenta(codPrmNoFactura: Code[20]; intPrmLineNo: Integer);
    VAR
        recCabFacturaVenta: Record 36;
        recLinFacturaVenta: Record 37;
        recCabS4: Record 50018;
        recLinS4: Record 50019;
        recTransportMethod: Record 259;
        recItem: Record 27;
        recCabPakingList: Record 50036;
        NoEnvioS4: integer;
        NoDocumentoS4: code[20];
    begin
        //-073
        IF NOT CONFIRM('Confirma que desea enviar los datos a S4?', TRUE) THEN
            ERROR('Proceso cancelado por el usuario');

        recCabFacturaVenta.GET(recCabFacturaVenta."Document Type"::Invoice, codPrmNoFactura);
        recLinFacturaVenta.GET(recCabFacturaVenta."Document Type"::Invoice, codPrmNoFactura, intPrmLineNo);
        recCabFacturaVenta.CALCFIELDS("Importe Seguro (Divisa) New");

        recLinFacturaVenta.TESTFIELD(Type, recLinFacturaVenta.Type::Item);

        NoEnvioS4 := recCabFacturaVenta."Nº envio S4" + 1;
        NoDocumentoS4 := recCabFacturaVenta."No." + '_' + FORMAT(NoEnvioS4);


        recCabS4.INIT;
        recCabS4.Referencia := NoDocumentoS4;
        recCabS4.Nombre_Destinatario := recCabFacturaVenta."Ship-to Name";
        recCabS4.Calle_Destinatario := recCabFacturaVenta."Ship-to Address";
        recCabS4.Ciudad_Destinatario := recCabFacturaVenta."Ship-to City";
        recCabS4.Codigo_Postal_Destinatario := recCabFacturaVenta."Ship-to Post Code";
        recCabS4.Codigo_Pais_Destinatario := recCabFacturaVenta."Ship-to Country/Region Code";
        IF recTransportMethod.GET(recCabFacturaVenta."Transport Method") THEN
            recCabS4.Medio_Transporte_Frontera := recTransportMethod."Intrastat Code";
        recCabS4."Incoterm New" := recCabFacturaVenta."Shipment Method Code";
        recCabS4."Lugar_Incoterm New" := recCabFacturaVenta."Población Incoterm";
        recCabS4."Divisa_Factura New" := recCabFacturaVenta."Currency Code";
        IF recCabS4."Divisa_Factura New" = '' THEN
            recCabS4."Divisa_Factura New" := 'EUR';
        recCabS4."Nº cargas" := 1;
        recCabS4.Empresa := COMPANYNAME;
        recCabS4.Status := 'M';
        //-002
        //recCabS4.Fecha_Registro := WORKDATE;
        //+002
        recCabS4.INSERT;

        recCabFacturaVenta."Nº envio S4" += 1;
        recCabFacturaVenta.MODIFY;


        recLinS4.INIT;
        recLinS4.Referencia := NoDocumentoS4;
        recLinS4."Nº línea" := recLinFacturaVenta."Line No.";
        recItem.GET(recLinFacturaVenta."No.");
        recLinS4.Partida_Estadistica := recItem."Tariff No.";
        recLinS4.Pais_Origen_Mercancia := 'ES';
        recLinS4.Importe := recLinFacturaVenta."Line Amount";
        recLinS4.Flete_Exterior := recCabFacturaVenta."Importe Flete (Divisa)"; //IMPORTE FLEYTE DIVISA
        recLinS4.Seguro_Exterior := recCabFacturaVenta."Importe Seguro (Divisa) New"; // HACER CALLFIELD
        recLinS4.Factura := recCabFacturaVenta."Posting Description";
        recLinS4.Factura_Fecha := recCabFacturaVenta."Posting Date";
        //003
        recLinS4.Status := 'M';
        //003
        recCabPakingList.RESET;
        recCabPakingList.SETRANGE("Nº Pedido", recCabFacturaVenta."Nº pedido");
        IF recCabPakingList.FINDFIRST THEN BEGIN
            recCabPakingList.CALCFIELDS("Total Cdad. Packages", "Total Cdad. Pallets", "Total Peso Bruto (Kg)", "Total Peso Neto (Kg)");
            recLinS4.Peso_Bruto := recCabPakingList."Total Peso Bruto (Kg)";
            recLinS4.Peso_Neto := recCabPakingList."Total Peso Neto (Kg)";
            recLinS4.Bultos := recCabPakingList."Total Cdad. Pallets";
            IF recLinS4.Bultos = 0 THEN
                recLinS4.Bultos := recCabPakingList."Total Cdad. Packages";
        END;
        //-002
        //recLinS4.Fecha_Registro := WORKDATE;
        //+002
        recLinS4.INSERT;
        MESSAGE('Proceso finalizado');
        //+073
    end;
}
