table 50077 "Partida Componentes x OP"
{
    // 245 05.02.21 VCC: Controles al eliminar.
    // 254 15.02.21 VCC: desarrollo variantes, a este nivel acul¡mular por  O.P, variante, posición. Sepodrá cambiar la variante aquí.
    // 274 22.03.21 VCC: Quitar DataPerCompany = No en tablas de partidas: 50063,50064,50065,50077
    Caption = 'Components x Production Order Picking';


    fields
    {
        field(10; "Nº Partida"; Code[10])
        {
            Caption = 'Picking No.';
        }
        field(20; Producto; Code[20])
        {
            Caption = 'Item';
        }
        field(21; Variante; Code[20])
        {
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD(Producto));
            Caption = 'Variant';

            trigger OnValidate()
            var
                ProdOrderComponent: Record 5407;
                intNextLine: Integer;
                ProdOrderComponentNew: Record 5407;
                PartidaComponentesxOP: Record 50077;
            begin
                //-254
                IF Variante <> xRec.Variante THEN BEGIN
                    IF "Cantidad preparada" = 0 THEN BEGIN
                        ProdOrderComponent.GET(ProdOrderComponent.Status::Released, OP, "Línea OP", "Línea Componente");
                        ProdOrderComponent.VALIDATE("Variant Code", Variante);
                        ProdOrderComponent.MODIFY;
                    END ELSE BEGIN
                        ProdOrderComponent.RESET;
                        ProdOrderComponent.SETRANGE("Prod. Order No.", OP);
                        ProdOrderComponent.SETRANGE("Prod. Order Line No.", "Línea OP");
                        IF ProdOrderComponent.FINDLAST THEN
                            intNextLine := ProdOrderComponent."Line No." + 10000
                        ELSE
                            intNextLine := 10000;

                        //1 modificar la línea actual a la que apunta
                        ProdOrderComponent.GET(ProdOrderComponent.Status::Released, OP, "Línea OP", "Línea Componente");
                        ProdOrderComponent.VALIDATE("Expected Quantity", "Cantidad preparada");
                        ProdOrderComponent."Location Code" := 'PRODUC';
                        ProdOrderComponent.MODIFY(TRUE);

                        //INSERTAR NUEVA LÍNEA
                        ProdOrderComponentNew.INIT;
                        ProdOrderComponentNew := ProdOrderComponent;
                        ProdOrderComponentNew."Line No." := intNextLine;
                        ProdOrderComponentNew.VALIDATE("Variant Code", Variante);
                        ProdOrderComponentNew.VALIDATE("Expected Quantity", "Cantidad OP" - "Cantidad preparada");
                        ProdOrderComponentNew."Location Code" := 'MOEHS';
                        ProdOrderComponentNew.INSERT(TRUE);

                        //INSERTAMOS NUEVA LÍNEA
                        PartidaComponentesxOP.INIT;
                        PartidaComponentesxOP."Nº Partida" := "Nº Partida";
                        PartidaComponentesxOP.Producto := Producto;
                        PartidaComponentesxOP.OP := OP;
                        PartidaComponentesxOP."Línea OP" := "Línea OP";
                        PartidaComponentesxOP."Línea Componente" := intNextLine;
                        PartidaComponentesxOP.Posición := Posición;
                        PartidaComponentesxOP.Variante := Variante;
                        PartidaComponentesxOP.Descripción := ProdOrderComponentNew.Description;
                        PartidaComponentesxOP."Cantidad OP" := "Cantidad OP" - "Cantidad preparada";
                        PartidaComponentesxOP.Completado := FALSE;
                        PartidaComponentesxOP.INSERT;

                        //MODIFICAR REGISTRO ACTUAL
                        Variante := xRec.Variante;
                        "Cantidad OP" := "Cantidad preparada";
                        Completado := TRUE;

                    END;
                END;
                //+254
            end;
        }
        field(22; "Descripción"; Text[50])
        {
            Caption = 'Description';
        }
        field(23; "Cantidad OP"; Decimal)
        {
            Caption = 'Production Order Quantity';
        }
        field(24; Completado; Boolean)
        {
            Caption = 'Completed';
        }
        field(25; OP; Code[20])
        {
            Caption = 'Production Order';
        }
        field(26; "Cantidad preparada"; Decimal)
        {
            Caption = 'Prepared Quantity';
        }
        field(27; "Posición"; Code[10])
        {
            Caption = 'Position';
        }
        field(28; "Línea OP"; Integer)
        {
            Caption = 'Production Order Line';
        }
        field(29; "Línea Componente"; Integer)
        {
            Caption = 'Component Line';
        }
    }

    keys
    {
        key(Key1; "Nº Partida", Producto, OP, "Línea OP", "Línea Componente")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        //-245
        TESTFIELD("Cantidad preparada", 0);
        //+245
    end;

    trigger OnInsert()
    var

    begin
    end;
}

