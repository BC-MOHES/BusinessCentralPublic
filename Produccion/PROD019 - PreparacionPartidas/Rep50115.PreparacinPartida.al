report 50115 "Preparación Partida"
{
    // 207 16.09.20 VCC: Creación informe.
    // 254 17.02.21 VCC: Cambios debido a desarrollo de escoger variante.
    //DefaultLayout = Word;
    //WordLayout = './MIGRACION NAV-BC/Produccion/PROD019 - PreparacionPartidas/PreparacionPartida.docx';
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD019 - PreparacionPartidas/PreparaciónPartida.rdl';


    dataset
    {
        dataitem("Cab. preparación partidas"; 50063)
        {

            RequestFilterFields = "Nº Partida";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(PO_NO; "Cab. preparación partidas"."Nº Partida")
            {
                IncludeCaption = true;
            }
            dataitem("Partida Componentes"; 50065)
            {
                DataItemLink = "Nº Partida" = FIELD("Nº Partida");
                column(POL_No; "Partida Componentes"."Nº Partida")
                {
                    IncludeCaption = true;
                }
                column(POL_INo; "Partida Componentes".Producto)
                {
                    IncludeCaption = true;
                }
                column(POL_Desc; "Partida Componentes".Descripción)
                {
                    IncludeCaption = true;
                }
                column(POL_Quan; "Partida Componentes"."Cantidad total")
                {
                    IncludeCaption = true;
                }
                column(POL_UM; "Partida Componentes".Variante)
                {
                    IncludeCaption = true;
                }
                column(POL_Pos; FORMAT("Partida Componentes".Completado))
                {
                }
                column(POL_CdadPreparada; decCantidadPreparada)
                {
                }
                dataitem("Partidas OP"; 50064)
                {
                    DataItemLink = "Nº Partida" = FIELD("Nº Partida");
                    RequestFilterFields = "Prod. Order No.";
                    column(OP; "Partidas OP"."Prod. Order No.")
                    {
                    }
                    column(CantidadOP; decCantidadComponenteOP)
                    {
                    }
                    column(CantidadOPPreparada; decCantidadComponenteOPPreparada)
                    {
                    }
                    dataitem("Consumos disponibles O.P"; 50055)
                    {
                        DataItemLink = "Prod. Order No." = FIELD("Prod. Order No."),
                                       "Partida origen" = FIELD("Nº Partida");
                        column(DetalleLote; g_txtLote)
                        {
                        }
                        column(DetalleCantidad; "Consumos disponibles O.P"."Cantidad pendiente")
                        {
                        }
                        column(DetalleVariante; g_txtVariante)
                        {
                        }
                        column(DetallePosicion; "Consumos disponibles O.P".Position)
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            Item: Record 27;
                        begin
                            g_txtLote := "Consumos disponibles O.P"."Lot No.";
                            IF g_txtLote = '' THEN
                                g_txtLote := 'SIN LOTE';
                            g_txtVariante := "Consumos disponibles O.P"."Variant Code";
                        end;

                        trigger OnPreDataItem()
                        var
                            Item: Record 27;
                        begin
                            g_txtLote := '';
                            g_txtVariante := '';
                            SETRANGE("Consumos disponibles O.P"."Item No.", "Partida Componentes".Producto);
                            //SETRANGE("Consumos disponibles O.P"."Variant Code","Partida Componentes".Variante);
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        PartidaComponentesxOP: Record 50077;
                    begin
                        decCantidadComponenteOP := 0;
                        decCantidadComponenteOPPreparada := 0;
                        PartidaComponentesxOP.RESET;
                        PartidaComponentesxOP.SETRANGE("Nº Partida", "Nº Partida");
                        PartidaComponentesxOP.SETRANGE(OP, "Prod. Order No.");
                        PartidaComponentesxOP.SETRANGE(Producto, "Partida Componentes".Producto);
                        //PartidaComponentesxOP.SETRANGE(Variante,"Partida Componentes".Variante);
                        IF PartidaComponentesxOP.FINDSET THEN BEGIN
                            REPEAT
                                decCantidadComponenteOP += PartidaComponentesxOP."Cantidad OP";
                                decCantidadComponenteOPPreparada += PartidaComponentesxOP."Cantidad preparada";
                            UNTIL PartidaComponentesxOP.NEXT = 0;
                        END;
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    ConsumosdisponiblesOP: Record 50055;
                begin
                    decCantidadPreparada := 0;
                    txtLotes := '';

                    ConsumosdisponiblesOP.RESET;
                    ConsumosdisponiblesOP.SETRANGE("Item No.", "Partida Componentes".Producto);
                    //ConsumosdisponiblesOP.SETRANGE("Variant Code","Partida Componentes".Variante);
                    ConsumosdisponiblesOP.SETRANGE("Partida origen", "Partida Componentes"."Nº Partida");
                    IF ConsumosdisponiblesOP.FINDSET THEN BEGIN
                        REPEAT
                            decCantidadPreparada += ConsumosdisponiblesOP."Cantidad pendiente";
                            txtLotes += ConsumosdisponiblesOP."Lot No." + ';';
                        UNTIL ConsumosdisponiblesOP.NEXT = 0;
                    END;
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

    labels
    {
        lblCodFR = 'PO Code';
        lblCodCost = 'Cost Code';
        lblNoFr = 'PO. No.';
        lblLotNo = 'Batch No.';
        lblMP = 'Raw Materials';
        lblQtyStd = 'Total Qty.';
        lblQtyPrep = 'Prepare Quantity';
        lblLot = 'Batch';
        lblQtyReal = 'Real Quantity';
        lblFirm = 'Date/Signature';
        lblTransferido = 'Transfered';
        lblPosition = 'Position';
    }

    var
        CompanyInfo: Record 79;
        decCantidadPreparada: Decimal;
        txtLotes: Text;
        decCantidadComponenteOP: Decimal;
        decCantidadComponenteOPPreparada: Decimal;
        PartidasOP: Record 50064;
        g_txtLote: Text;
        g_txtVariante: Text;
}

