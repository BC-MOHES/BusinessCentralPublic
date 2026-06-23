page 50176 "NEW Prepración Partidas 2"
{
    // 167 12.05.20 VCC Creación page.
    // 253 10.02.21 VCC Añadir campo Completada.
    // 254 15.02.21 VCC Al pasar a siguiente pantalla agrupar información en tablas diferente (modificación variantes).
    Caption = 'NEW Picking 2';
    PageType = Card;
    SourceTable = 50063;
    PromotedActionCategories = 'Picking Actions';

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Nº Partida"; "Nº Partida")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Completada; Completada)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            part("Líneas"; 50177)
            {
                SubPageLink = "Nº Partida" = FIELD("Nº Partida");
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(Aceptar)
                {
                    Caption = 'Accept';
                    Image = NextSet;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ProductionOrder: Record 5405;
                        CabeceraPartida: Record 50063;
                        PartidasOP: Record 50064;
                        PartidaComponentes: Record 50065;
                        ProdOrderComponent: Record 5407;
                        ManufacturingSetup: Record 99000765;
                        blnInsertar: Boolean;
                        Item: Record 27;
                        ProdOrderLine: Record 5406;
                        CalcBasedOn: Option "Actual Output","Expected Output";
                        NeededQty: Decimal;
                        PartidaComponentesxOP: Record 50077;
                    begin
                        //recorrer OP's y rellenar table datelle componentes
                        CabeceraPartida.GET("Nº Partida");


                        //si ya existe la tabla siguiente no hago recorrido
                        PartidaComponentes.RESET;
                        PartidaComponentes.SETRANGE("Nº Partida", "Nº Partida");
                        IF PartidaComponentes.ISEMPTY THEN BEGIN

                            ManufacturingSetup.GET;
                            PartidasOP.RESET;
                            PartidasOP.SETRANGE("Nº Partida", "Nº Partida");
                            IF PartidasOP.FINDFIRST THEN BEGIN
                                REPEAT
                                    ProductionOrder.GET(ProductionOrder.Status::Released, PartidasOP."Prod. Order No.");
                                    ProdOrderComponent.RESET;
                                    ProdOrderComponent.SETRANGE(Status, ProductionOrder.Status);
                                    ProdOrderComponent.SETRANGE("Prod. Order No.", ProductionOrder."No.");
                                    ProdOrderComponent.SETFILTER("Flushing Method", '<>%1&<>%2', ProdOrderComponent."Flushing Method"::Backward, ProdOrderComponent."Flushing Method"::"Pick + Backward");
                                    //-->INTERNA011
                                    ProdOrderComponent.SetFilter("Location Code", '%1|%2', ManufacturingSetup."Components at Location", ManufacturingSetup."Almacén Rechaces");
                                    //<--INTERNA011
                                    IF ProdOrderComponent.FINDFIRST THEN BEGIN
                                        REPEAT
                                            blnInsertar := FALSE;
                                            Item.GET(ProdOrderComponent."Item No.");
                                            IF NOT Item.Bulk THEN
                                                blnInsertar := TRUE;
                                            IF blnInsertar THEN BEGIN
                                                //-254
                                                ProdOrderComponent.TESTFIELD(Position);
                                                //+254
                                                ProdOrderLine.GET(ProdOrderComponent.Status, ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.");
                                                CalcBasedOn := CalcBasedOn::"Expected Output";
                                                NeededQty := ProdOrderComponent.GetNeededQty(CalcBasedOn, TRUE);
                                                IF NeededQty <> 0 THEN BEGIN
                                                    //-254
                                                    //IF NOT PartidaComponentes.GET(PartidasOP."Nº Partida",ProdOrderComponent."Item No.",ProdOrderComponent."Variant Code") THEN BEGIN
                                                    IF NOT PartidaComponentes.GET(PartidasOP."Nº Partida", ProdOrderComponent."Item No.") THEN BEGIN
                                                        //+254
                                                        PartidaComponentes.INIT;
                                                        PartidaComponentes."Nº Partida" := PartidasOP."Nº Partida";
                                                        PartidaComponentes.Producto := ProdOrderComponent."Item No.";
                                                        //-254
                                                        //PartidaComponentes.Variante := ProdOrderComponent."Variant Code";
                                                        //+254
                                                        PartidaComponentes.Descripción := ProdOrderComponent.Description;
                                                        PartidaComponentes."Cantidad total" := NeededQty;
                                                        PartidaComponentes.Completado := FALSE;
                                                        PartidaComponentes.INSERT;
                                                    END ELSE BEGIN
                                                        PartidaComponentes."Cantidad total" += NeededQty;
                                                        PartidaComponentes.MODIFY;
                                                    END;
                                                    //-254
                                                    //IF NOT PartidaComponentesxOP.GET(PartidasOP."Nº Partida",ProdOrderComponent."Item No.",ProdOrderComponent."Variant Code",ProdOrderComponent."Prod. Order No.") THEN BEGIN
                                                    IF NOT PartidaComponentesxOP.GET(PartidasOP."Nº Partida", ProdOrderComponent."Item No.", ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.", ProdOrderComponent."Line No.") THEN BEGIN
                                                        //+254
                                                        PartidaComponentesxOP.INIT;
                                                        PartidaComponentesxOP."Nº Partida" := PartidasOP."Nº Partida";
                                                        PartidaComponentesxOP.Producto := ProdOrderComponent."Item No.";
                                                        PartidaComponentesxOP.OP := ProdOrderComponent."Prod. Order No.";
                                                        //-254
                                                        PartidaComponentesxOP."Línea OP" := ProdOrderComponent."Prod. Order Line No.";
                                                        PartidaComponentesxOP."Línea Componente" := ProdOrderComponent."Line No.";
                                                        PartidaComponentesxOP.Posición := ProdOrderComponent.Position;
                                                        //+254
                                                        PartidaComponentesxOP.Variante := ProdOrderComponent."Variant Code";
                                                        PartidaComponentesxOP.Descripción := ProdOrderComponent.Description;
                                                        PartidaComponentesxOP."Cantidad OP" := NeededQty;
                                                        PartidaComponentesxOP.Completado := FALSE;
                                                        PartidaComponentesxOP.INSERT;
                                                    END ELSE BEGIN
                                                        PartidaComponentesxOP."Cantidad OP" += NeededQty;
                                                        PartidaComponentesxOP.MODIFY;
                                                    END;
                                                END;
                                            END;
                                        UNTIL ProdOrderComponent.NEXT = 0;
                                    END;
                                UNTIL PartidasOP.NEXT = 0;
                            END;
                        END;

                        //Ejecutar page
                        COMMIT;
                        PAGE.RUNMODAL(50178, CabeceraPartida);
                    end;
                }
            }
        }
    }

    var
        g_codUsuario: code[50];

    procedure SetUsuario(codUsuario: code[50])
    begin
        g_codUsuario := codUsuario;
    end;


    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        CabeceraPartida: Record 50063;
    begin
        /*IF (CloseAction = ACTION::OK) THEN BEGIN
          CabeceraPartida.GET("Nº Partida");
          CabeceraPartida.DELETE(TRUE);
        END;*/

    end;
}

