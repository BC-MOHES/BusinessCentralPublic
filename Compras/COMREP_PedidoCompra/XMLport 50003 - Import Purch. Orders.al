xmlport 50003 "Import Purch. Orders"
{
    Direction = Import;
    FieldDelimiter = 'None';
    FieldSeparator = ';';
    Format = VariableText;
    Permissions = TableData 38 = rimd,
                  TableData 39 = rimd;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement(Table2000000026; 2000000026)
            {
                AutoSave = false;
                XmlName = 'Integer';
                UseTemporary = true;
                textelement(CodProveedor)
                {
                }
                textelement(CodProducto)
                {
                }
                textelement(CodVariante)
                {
                }
                textelement(Descripcion)
                {
                }
                textelement(Cantidad)
                {
                }
                textelement(Precio)
                {
                }
                textelement(FechaPedido)
                {
                }

                trigger OnBeforeInsertRecord()
                begin
                    //Paramos la importación si el producto no existe
                    CLEAR(Producto);
                    IF NOT Producto.GET(CodProducto) THEN
                        ERROR('El producto %1 no existe. Debe crearlo primero.', CodProducto);

                    //Insertamos las líneas en una tabla temporal
                    TempLinPedido.INIT;
                    TempLinPedido."Line No." := NumLin;
                    TempLinPedido."Buy-from Vendor No." := CodProveedor;
                    TempLinPedido.Type := TempLinPedido.Type::Item;
                    TempLinPedido."No." := CodProducto;
                    TempLinPedido."Variant Code" := CodVariante;
                    EVALUATE(DecimalPrecio, CONVERTSTR(Precio, '.', ','));
                    TempLinPedido."Direct Unit Cost" := DecimalPrecio;
                    EVALUATE(DecimalCantidad, CONVERTSTR(Cantidad, '.', ','));
                    TempLinPedido.Quantity := DecimalCantidad;
                    EVALUATE(DateFechaPedido, FechaPedido);
                    TempLinPedido."Order Date" := DateFechaPedido;
                    TempLinPedido.INSERT;

                    NumLin += 10000;
                end;
            }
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

    trigger OnPostXmlPort()
    begin
        //Creamos el pedido con los datos recogidos en la tabla temporal
        IF TempLinPedido.FINDSET THEN BEGIN
            CLEAR(CabPedido);
            CabPedido.INIT;
            CabPedido.VALIDATE("Document Type", CabPedido."Document Type"::Order);
            CabPedido.VALIDATE("Buy-from Vendor No.", TempLinPedido."Buy-from Vendor No.");
            CabPedido.INSERT(TRUE);
            CabPedido.VALIDATE("Order Date", TempLinPedido."Order Date");
            CLEAR(Vendor);
            Vendor.GET(CabPedido."Buy-from Vendor No.");
            IF Vendor."Location Code" <> '' THEN
                CabPedido.VALIDATE("Location Code", Vendor."Location Code");
            CabPedido.MODIFY;

            REPEAT
                CLEAR(LinPedido);
                LinPedido.INIT;
                LinPedido."Document No." := CabPedido."No.";
                LinPedido."Document Type" := CabPedido."Document Type";
                LinPedido."Line No." := TempLinPedido."Line No.";
                LinPedido."Document Date" := CabPedido."Document Date";
                LinPedido."Order Date" := CabPedido."Order Date";
                LinPedido."Buy-from Vendor No." := CabPedido."Buy-from Vendor No.";
                LinPedido.VALIDATE(Type, LinPedido.Type::Item);
                LinPedido.VALIDATE("No.", TempLinPedido."No.");
                LinPedido.VALIDATE("Variant Code", TempLinPedido."Variant Code");
                LinPedido.VALIDATE("Direct Unit Cost", TempLinPedido."Direct Unit Cost");
                LinPedido.VALIDATE(Quantity, TempLinPedido.Quantity);
                LinPedido.INSERT(TRUE);
            UNTIL TempLinPedido.NEXT = 0;
        END;


        MESSAGE('Se ha importado el pedido %1.', CabPedido."No.");
    end;

    trigger OnPreXmlPort()
    begin
        //Limpiamos la tabla temporal
        CLEAR(TempLinPedido);
        TempLinPedido.DELETEALL;

        NumLin := 10000;
    end;

    var
        CabPedido: Record 38;
        LinPedido: Record 39;
        TempLinPedido: Record 39 temporary;
        Producto: Record 27;
        Vendor: Record 23;
        DecimalCantidad: Decimal;
        DecimalPrecio: Decimal;
        DateFechaPedido: Date;
        NumLin: Integer;
}

