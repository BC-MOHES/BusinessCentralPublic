page 50322 "Devoluciones Fabrica"
{
    Caption = 'Production Returns';
    PageType = List;
    SourceTable = "Item Ledger Entry";
    UsageCategory = Lists;
    Permissions = tabledata "Item Ledger Entry" = rimd;


    layout
    {
        area(content)
        {
            repeater(General)
            {

                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                }
                field(LotOP; LotOP)
                {
                    ApplicationArea = All;
                    Caption = 'OP Lot';
                }
                field(ItemOP; ItemOP)
                {
                    ApplicationArea = All;
                    Caption = 'OP Item';
                }
                field(ItemOPDescription; ItemOPDescription)
                {
                    ApplicationArea = All;
                    Caption = 'OP Item Description';
                }
                field("Usuario RFID"; "Usuario RFID")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Devolver")
            {
                ApplicationArea = All;
                Caption = 'Return';
                Image = Return;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Filtros: Page "Fecha Retest";
                    RecMovProd: Record "Item Ledger Entry";
                    QtyAlm: Decimal;
                    QtyAlmLbl: Decimal;
                    Diferencia: Decimal;
                    ConfFabr: Record "Manufacturing Setup";
                    MovProdIguales: Record "Item Ledger Entry";
                    SumaCantidades: Decimal;
                    SumaRegistros: Integer;
                    Text000: Label '%1 records have been found with the same product, batch, variant of the same PO. Do you want to add up the quantities?';
                    CantidadFinal: Decimal;
                    CantidadFinalKG: Decimal;
                    RecMovProdActualizado: Record "Item Ledger Entry";
                    BoolSuma: Boolean;
                    UsuarioRFID: Text;
                    Item: record Item;
                    UOM: Record "Item Unit of Measure";

                begin
                    UsuarioRFID := CheckRFID();
                    ConfFabr.Get();
                    //PÁGINA PARA MOSTRAR CANTIDAD DEVUELTA
                    CurrPage.SETSELECTIONFILTER(RecMovProd);
                    if RecMovProd.FindFirst() then begin
                        //COMPROBACIÓN DE SI HAY MOVIMIENTOS MISMA OP, LOTE, PROD, VARIANTE Y CHECK DEVOLUCION DESMARCADO
                        MovProdIguales.Reset();
                        MovProdIguales.SetRange("Document No.", RecMovProd."Document No.");
                        MovProdIguales.SetRange("Lot No.", RecMovProd."Lot No.");
                        MovProdIguales.SetRange("Item No.", RecMovProd."Item No.");
                        MovProdIguales.SetRange("Variant Code", RecMovProd."Variant Code");
                        MovProdIguales.SetRange("Entry Type", MovProdIguales."Entry Type"::Transfer);
                        MovProdIguales.SetRange("Location Code", ConfFabr."Almacen Devoluciones");
                        MovProdIguales.SetRange(Devolucion, false);
                        SumaCantidades := 0;
                        SumaRegistros := 0;
                        if MovProdIguales.FindSet() then begin
                            repeat
                                SumaCantidades += MovProdIguales.Quantity;
                                SumaRegistros += 1;
                            until MovProdIguales.Next() = 0;
                        end;
                        Filtros.SetVisibilityDevol();
                        if (SumaCantidades > 0) and (SumaRegistros > 1) then begin
                            if Confirm(Text000, true, SumaRegistros) then begin
                                CantidadFinal := SumaCantidades;
                                BoolSuma := true;
                            end
                            else
                                CantidadFinal := RecMovProd.Quantity;
                        end
                        else
                            CantidadFinal := RecMovProd.Quantity;

                        Filtros.SetQtyFabr(CantidadFinal);
                        //CONVERTIR CANTIDAD ENVIADA POR FABRICA A KG EN CASO NECESARIO
                        if RecMovProd."Unit of Measure Code" <> 'KG' then begin
                            Item.GET(RecMovProd."Item No.");
                            IF Item."Base Unit of Measure" = 'L' then begin
                                UOM.Reset;
                                UOM.SetRange("Item No.", Item."No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    CantidadFinalKG := ROUND(CantidadFinal / UOM."Qty. per Unit of Measure", 0.00001);
                                Filtros.SetQtyFabrKG(CantidadFinalKG);

                            end;
                        end;
                        if Filtros.RunModal() = Action::OK then begin
                            QtyAlm := Filtros.GetQtyDevol();
                            QtyAlmLbl := Filtros.GetQtyDevol();
                            //cantidad introducida por ellos es simper KG, convertir a UM producto
                            Item.GET(RecMovProd."Item No.");
                            IF Item."Base Unit of Measure" = 'L' then begin
                                UOM.Reset;
                                UOM.SetRange("Item No.", Item."No.");
                                UOM.SetRange(Code, 'KG');
                                if UOM.FindFirst() then
                                    QtyAlm := ROUND(QtyAlm * UOM."Qty. per Unit of Measure", 0.00001);

                            end;

                            //COMPROBAR DIFERENCIA PARA SABER SI HACER UN MÁS O MENOS CONSUMO
                            Diferencia := CantidadFinal - QtyAlm;
                            if Diferencia < 0 then begin
                                //HACER UN MENOS CONSUMO DEL PRODUCTO SELECCIONADO Y PASAR LA CANTIDAD DEL ALMACÉN DE PRODUCCIÓN AL ALMACÉN GENERAL
                                //1) MENOS CONSUMO
                                RegistrarConsumo(RecMovProd, Diferencia, false);
                                //2) TRANSFERENCIA DE PRODUC A GENERAL (CANTIDAD DIFERENCIA)
                                TraspasarItemJnlLines(RecMovProd, Abs(Diferencia), ConfFabr."Almacén producción", ConfFabr."Components at Location");
                                //3) TRANSFERENCIA DE DEVOLUCIONES A GENERAL (CANTIDAD DEL MOVIMIENTO DE PRODUCTO)
                                TraspasarItemJnlLines(RecMovProd, CantidadFinal, ConfFabr."Almacen Devoluciones", ConfFabr."Components at Location");
                                //4) GENERAR ETIQUETAS CON LA CANTIDAD ENTRADA POR ALMACÉN
                                GenerateLabels(RecMovProd, QtyAlmLbl, UsuarioRFID);
                                //5) GENERAR REGISTRO DE HISTORIAL DE DEVOLUCIONES
                                if UsuarioRFID <> '' then
                                    GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UsuarioRFID)
                                else
                                    GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UserId);

                            end
                            else begin
                                If Diferencia > 0 then begin
                                    //HACER UN MÁS CONSUMO DEL PRODUCTO SELECCIONADO Y PASAR CANTIDAD PESADA AL ALMACÉN GENERAL
                                    //1) TRANSFERENCIA DE LA DIFERENCIA DE DEVOL A ALMACÉN PRODUC
                                    TraspasarItemJnlLines(RecMovProd, Diferencia, ConfFabr."Almacen Devoluciones", ConfFabr."Almacén producción");
                                    //2) CONSUMO ALMACÉN PRODUC (CANTIDAD DIFERENCIA) - CONSUMO
                                    RegistrarConsumo(RecMovProd, Diferencia, true);
                                    //3) TRANSFERENCIA DE ALMACÉN DEVOLUCIONES A GENERAL (CANTIDAD DEL MOVIMIENTO)
                                    if QtyAlm <> 0 then begin
                                        TraspasarItemJnlLines(RecMovProd, QtyAlm, ConfFabr."Almacen Devoluciones", ConfFabr."Components at Location");
                                        //4) GENERAR ETIQUETAS CON LA CANTIDAD ENTRADA POR ALMACÉN
                                        GenerateLabels(RecMovProd, QtyAlmLbl, UsuarioRFID);
                                    end;
                                    //5) GENERAR REGISTRO DE HISTORIAL DE DEVOLUCIONES
                                    if UsuarioRFID <> '' then
                                        GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UsuarioRFID)
                                    else
                                        GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UserId);
                                end
                                else begin
                                    //CANTIDAD IGUAL
                                    //1) TRANSFERENCIA DE ALMACÉN DEVOLUCIONES A GENERAL (CANTIDAD DEL MOVIMIENTO)
                                    TraspasarItemJnlLines(RecMovProd, CantidadFinal, ConfFabr."Almacen Devoluciones", ConfFabr."Components at Location");
                                    //2) GENERAR ETIQUETAS CON LA CANTIDAD ENTRADA POR ALMACÉN
                                    GenerateLabels(RecMovProd, QtyAlmLbl, UsuarioRFID);
                                    //5) GENERAR REGISTRO DE HISTORIAL DE DEVOLUCIONES
                                    if UsuarioRFID <> '' then
                                        GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UsuarioRFID)
                                    else
                                        GenerarHistorial(RecMovProd, CantidadFinal, QtyAlm, abs(Diferencia), UserId);
                                end;
                            end;

                            commit;

                            RecMovProdActualizado.Reset();
                            RecMovProdActualizado.SetRange("Document No.", RecMovProd."Document No.");
                            RecMovProdActualizado.SetRange("Lot No.", RecMovProd."Lot No.");
                            RecMovProdActualizado.SetRange("Item No.", RecMovProd."Item No.");
                            RecMovProdActualizado.SetRange("Variant Code", RecMovProd."Variant Code");
                            RecMovProdActualizado.SetRange("Entry Type", RecMovProdActualizado."Entry Type"::Transfer);
                            RecMovProdActualizado.SetRange("Location Code", ConfFabr."Almacen Devoluciones");
                            RecMovProdActualizado.SetRange(Devolucion, false);

                            if RecMovProdActualizado.FindSet() then begin
                                repeat
                                    RecMovProdActualizado.Devolucion := true;
                                    RecMovProdActualizado.Modify();
                                until RecMovProdActualizado.Next() = 0;
                            end;

                        end;
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        ConfFabr: Record "Manufacturing Setup";
    begin
        ConfFabr.Get();
        Rec.FilterGroup(2);
        Rec.SetRange("Entry Type", Rec."Entry Type"::Transfer);
        Rec.SetRange("Location Code", ConfFabr."Almacen Devoluciones");
        Rec.SetRange(Devolucion, false);
        Rec.SetFilter(Quantity, '>%1', 0);
        Rec.FilterGroup(0);
    end;

    trigger OnAfterGetRecord()
    var
        ProductionOrder: Record "Production Order";
    begin
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", Rec."Document No.");
        if ProductionOrder.FindFirst() then begin
            LotOP := ProductionOrder."Lot No.";
            ItemOP := ProductionOrder."Source No.";
            ItemOPDescription := ProductionOrder.Description;
        end;

    end;

    var
        LotOP: Code[20];
        ItemOP: Code[20];
        ItemOPDescription: Text[100];


    procedure RegistrarConsumo(RecItemLedgEntry: Record "Item Ledger Entry"; RecQty: Decimal; Negativo: boolean)
    var
        ItemJnlLine: record "Item Journal Line";
        ProductionJrnlMgt: Codeunit "Production Journal Mgt";
        NextLineNo: Integer;
        ProductionOrderLine: Record "Prod. Order Line";
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        MovConsumo: Record "Item Ledger Entry";
        ConfFabr: Record "Manufacturing Setup";
    begin

        //limpiar diario
        ItemJnlLine.RESET;
        ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'DEVFABR');
        ItemJnlLine.DELETEALL;

        NextLineNo := 10000;


        ConfFabr.Get();
        MovConsumo.Reset();
        MovConsumo.SetRange("Document No.", RecItemLedgEntry."Document No.");
        MovConsumo.SetRange("Item No.", RecItemLedgEntry."Item No.");
        MovConsumo.SetRange("Lot No.", RecItemLedgEntry."Lot No.");
        MovConsumo.SetRange("Variant Code", RecItemLedgEntry."Variant Code");
        MovConsumo.SetRange("Entry Type", MovConsumo."Entry Type"::Consumption);
        if MovConsumo.FindFirst() then begin
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := 'CONSUMO';
            ItemJnlLine."Journal Batch Name" := 'DEVFABR';
            ItemJnlLine."Line No." := NextLineNo;
            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", MovConsumo."Document No.");
            ItemJnlLine.VALIDATE("Prod. Order No.", MovConsumo."Document No.");
            ItemJnlLine.VALIDATE("Order Line No.", 10000);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", 10000);
            ItemJnlLine.VALIDATE("Item No.", MovConsumo."Item No.");
            ItemJnlLine.VALIDATE("Variant Code", MovConsumo."Variant Code");
            ItemJnlLine.VALIDATE("Location Code", ConfFabr."Almacén producción");


            ItemJnlLine.VALIDATE("Unit of Measure Code", MovConsumo."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Setup Time", 0);
            ItemJnlLine.VALIDATE("Run Time", 0);

            ItemJnlLine.VALIDATE(Quantity, RecQty);


            //2) REGISTRAR
            //insertar mov. reserva
            MovReserva.LOCKTABLE;
            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;


            // if not Negativo then begin
            //     MovReserva.INIT;
            //     MovReserva."Entry No." := NumMov;
            //     MovReserva.Positive := true;
            //     MovReserva."Item No." := ItemJnlLine."Item No.";
            //     MovReserva."Location Code" := ItemJnlLine."Location Code";
            //     MovReserva."Quantity (Base)" := RecQty;
            //     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            //     MovReserva.Description := ItemJnlLine.Description;
            //     MovReserva."Creation Date" := WORKDATE;
            //     MovReserva."Source Type" := 83;
            //     MovReserva."Source Subtype" := 5;
            //     MovReserva."Source ID" := 'CONSUMO';
            //     MovReserva."Source Batch Name" := 'DEVFABR';
            //     MovReserva."Source Ref. No." := ItemJnlLine."Line No.";
            //     MovReserva."Qty. per Unit of Measure" := 1;
            //     MovReserva.Quantity := RecQty;
            //     MovReserva."Qty. to Handle (Base)" := RecQty;
            //     MovReserva."Qty. to Invoice (Base)" := RecQty;
            //     MovReserva."Quantity Invoiced (Base)" := 0;
            //     MovReserva."Lot No." := RecItemLedgEntry."Lot No.";
            //     MovReserva."Variant Code" := RecItemLedgEntry."Variant Code";
            //     MovReserva.Correction := FALSE;
            //     //MovReserva."Location Code" := MovConsumo."Location Code";
            //     MovReserva."Item Tracking" := MovReserva."Item Tracking"::"Lot No.";
            //     MovReserva.INSERT;
            // end
            // else begin
            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := true;
            MovReserva."Item No." := ItemJnlLine."Item No.";
            MovReserva."Location Code" := ItemJnlLine."Location Code";
            MovReserva."Quantity (Base)" := -RecQty;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.Description := ItemJnlLine.Description;
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."Source Type" := 83;
            MovReserva."Source Subtype" := 5;
            MovReserva."Source ID" := 'CONSUMO';
            MovReserva."Source Batch Name" := 'DEVFABR';
            MovReserva."Source Ref. No." := ItemJnlLine."Line No.";
            MovReserva."Qty. per Unit of Measure" := 1;
            MovReserva.Quantity := -RecQty;
            MovReserva."Qty. to Handle (Base)" := -RecQty;
            MovReserva."Qty. to Invoice (Base)" := -RecQty;
            MovReserva."Quantity Invoiced (Base)" := 0;
            MovReserva."Lot No." := RecItemLedgEntry."Lot No.";
            MovReserva."Variant Code" := RecItemLedgEntry."Variant Code";
            MovReserva.Correction := FALSE;
            //MovReserva."Location Code" := MovConsumo."Location Code";
            MovReserva."Item Tracking" := MovReserva."Item Tracking"::"Lot No.";
            MovReserva.INSERT;
            // end;


            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
            // ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            Commit();

            //INSERTAR LINEA

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'DEVFABR');
            ItemJnlLine.SETRANGE("Prod. Order No.", MovConsumo."Document No.");
            ItemJnlLine.SETRANGE("Prod. Order Line No.", 10000);
            ItemJnlLine.FindSet();
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        end
        else begin
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := 'CONSUMO';
            ItemJnlLine."Journal Batch Name" := 'DEVFABR';
            ItemJnlLine."Line No." := NextLineNo;
            ItemJnlLine.VALIDATE("Posting Date", WorkDate());
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
            ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
            ItemJnlLine.VALIDATE("Order No.", RecItemLedgEntry."Document No.");
            ItemJnlLine.VALIDATE("Prod. Order No.", RecItemLedgEntry."Document No.");
            ItemJnlLine.VALIDATE("Order Line No.", 10000);
            ItemJnlLine.VALIDATE("Prod. Order Line No.", 10000);
            ItemJnlLine.VALIDATE("Item No.", RecItemLedgEntry."Item No.");
            ItemJnlLine.VALIDATE("Variant Code", RecItemLedgEntry."Variant Code");
            ItemJnlLine.VALIDATE("Location Code", ConfFabr."Almacén producción");


            ItemJnlLine.VALIDATE("Unit of Measure Code", RecItemLedgEntry."Unit of Measure Code");
            ItemJnlLine.VALIDATE("Setup Time", 0);
            ItemJnlLine.VALIDATE("Run Time", 0);

            ItemJnlLine.VALIDATE(Quantity, RecQty);


            //2) REGISTRAR
            //insertar mov. reserva
            MovReserva.LOCKTABLE;
            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;


            if not Negativo then begin
                MovReserva.INIT;
                MovReserva."Entry No." := NumMov;
                MovReserva.Positive := true;
                MovReserva."Item No." := ItemJnlLine."Item No.";
                MovReserva."Location Code" := ItemJnlLine."Location Code";
                MovReserva."Quantity (Base)" := RecQty;
                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                MovReserva.Description := ItemJnlLine.Description;
                MovReserva."Creation Date" := WORKDATE;
                MovReserva."Source Type" := 83;
                MovReserva."Source Subtype" := 5;
                MovReserva."Source ID" := 'CONSUMO';
                MovReserva."Source Batch Name" := 'DEVFABR';
                MovReserva."Source Ref. No." := ItemJnlLine."Line No.";
                MovReserva."Qty. per Unit of Measure" := 1;
                MovReserva.Quantity := RecQty;
                MovReserva."Qty. to Handle (Base)" := -RecQty;
                MovReserva."Qty. to Invoice (Base)" := -RecQty;
                MovReserva."Quantity Invoiced (Base)" := 0;
                MovReserva."Lot No." := RecItemLedgEntry."Lot No.";
                MovReserva."Variant Code" := RecItemLedgEntry."Variant Code";
                MovReserva.Correction := FALSE;
                //MovReserva."Location Code" := MovConsumo."Location Code";
                MovReserva."Item Tracking" := MovReserva."Item Tracking"::"Lot No.";
                MovReserva.INSERT;
            end
            else begin
                MovReserva.INIT;
                MovReserva."Entry No." := NumMov;
                MovReserva.Positive := true;
                MovReserva."Item No." := ItemJnlLine."Item No.";
                MovReserva."Location Code" := ItemJnlLine."Location Code";
                MovReserva."Quantity (Base)" := -RecQty;
                MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
                MovReserva.Description := ItemJnlLine.Description;
                MovReserva."Creation Date" := WORKDATE;
                MovReserva."Source Type" := 83;
                MovReserva."Source Subtype" := 5;
                MovReserva."Source ID" := 'CONSUMO';
                MovReserva."Source Batch Name" := 'DEVFABR';
                MovReserva."Source Ref. No." := ItemJnlLine."Line No.";
                MovReserva."Qty. per Unit of Measure" := 1;
                MovReserva.Quantity := -RecQty;
                MovReserva."Qty. to Handle (Base)" := -RecQty;
                MovReserva."Qty. to Invoice (Base)" := -RecQty;
                MovReserva."Quantity Invoiced (Base)" := 0;
                MovReserva."Lot No." := RecItemLedgEntry."Lot No.";
                MovReserva."Variant Code" := RecItemLedgEntry."Variant Code";
                MovReserva.Correction := FALSE;
                //MovReserva."Location Code" := MovConsumo."Location Code";
                MovReserva."Item Tracking" := MovReserva."Item Tracking"::"Lot No.";
                MovReserva.INSERT;
            end;


            ItemJnlLine."Num Lote" := MovReserva."Lot No.";
            ItemJnlLine."Expiration Date" := MovReserva."Expiration Date";
            ItemJnlLine."Retest Date" := MovReserva."Retest Date";
            // ItemJnlLine."Bin Code" := BinCode;
            ItemJnlLine.INSERT;

            Commit();

            //INSERTAR LINEA

            ItemJnlLine.RESET;
            ItemJnlLine.SETRANGE("Journal Template Name", 'CONSUMO');
            ItemJnlLine.SETRANGE("Journal Batch Name", 'DEVFABR');
            ItemJnlLine.SETRANGE("Prod. Order No.", RecItemLedgEntry."Document No.");
            ItemJnlLine.SETRANGE("Prod. Order Line No.", 10000);
            ItemJnlLine.FindSet();
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLine);
        end;

    end;




    local procedure TraspasarItemJnlLines(RecItemLedgEntry: Record "Item Ledger Entry"; QtyDevol: Decimal; AlmOrig: Code[10]; AlmDest: Code[10])
    VAR
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
        ItemJnlLineReclasif: Record 83;
        LineNo: Integer;
        Item: Record 27;
        ItemTrackingMgt: Codeunit 6500;
        //ConsumosDisponibles : Record 50055;
        Impresionetiquetas: Record 50009;
        intMov: Integer;
        ProductionOrder: Record 5405;
        ManufacturingSetup: Record 99000765;
        //PartidaComponentes : Record 50065;
        //PartidaOP : Record 50064;
        ProdOrderLine: Record 5406;
        ProdOrderComponent: Record 5407;
        MovReserva: Record 337;
        NumMov: Integer;
        MovsProducto: Record 32;
        LotNoInformation: Record 6505;
        rowID: Text[250];
        cduEvents: Codeunit 50000;
        Text001: Label 'There is no quantity to transfer.';
    begin



        //Limpiar diario
        ManufacturingSetup.GET;
        ManufacturingSetup.TESTFIELD("Libro diario Transferencias");
        ManufacturingSetup.TESTFIELD("Sección diario Transferencias");
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", ManufacturingSetup."Libro diario Transferencias");
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", ManufacturingSetup."Sección diario Transferencias");
        ItemJnlLineReclasif.DELETEALL;

        //Reclasificar
        ItemJnlLineReclasif.INIT;
        ItemJnlLineReclasif."Journal Template Name" := ManufacturingSetup."Libro diario Transferencias";
        ItemJnlLineReclasif."Journal Batch Name" := ManufacturingSetup."Sección diario Transferencias";
        ItemJnlLineReclasif."Document No." := RecItemLedgEntry."Document No.";
        ItemJnlLineReclasif."Line No." := 10000;

        ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
        ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
        ItemJnlLineReclasif.VALIDATE("Item No.", RecItemLedgEntry."Item No.");
        Item.GET(RecItemLedgEntry."Item No.");
        ItemJnlLineReclasif.Description := Item.Description;
        ItemJnlLineReclasif.VALIDATE(Quantity, QtyDevol);
        ItemJnlLineReclasif."Variant Code" := RecItemLedgEntry."Variant Code";
        ItemJnlLineReclasif.VALIDATE("Location Code", AlmOrig);
        //ItemJnlLineReclasif.VALIDATE("Bin Code", UbicacionOrigen);
        ItemJnlLineReclasif.VALIDATE("New Location Code", AlmDest);
        //ItemJnlLineReclasif.VALIDATE("New Bin Code", UbicacionDestino);
        ItemJnlLineReclasif.INSERT;

        IF Item."Item Tracking Code" <> '' THEN BEGIN
            if Item."Item Tracking Code" <> 'SIN LOTE' then
                LotNoInformation.GET(RecItemLedgEntry."Item No.", RecItemLedgEntry."Variant Code", RecItemLedgEntry."Lot No.");

            MovReserva.RESET;
            IF MovReserva.FINDLAST THEN
                NumMov := MovReserva."Entry No." + 1;

            MovReserva.INIT;
            MovReserva."Entry No." := NumMov;
            MovReserva.Positive := FALSE;
            MovReserva."Reservation Status" := MovReserva."Reservation Status"::Prospect;
            MovReserva.VALIDATE("Source Type", 83);
            MovReserva.VALIDATE("Source Subtype", 5);
            MovReserva.VALIDATE("Source ID", ManufacturingSetup."Libro diario Transferencias");
            MovReserva.VALIDATE("Source Batch Name", ManufacturingSetup."Sección diario Transferencias");
            MovReserva.VALIDATE("Source Ref. No.", 10000);
            MovReserva.VALIDATE("Item No.", ItemJnlLineReclasif."Item No.");
            MovReserva.VALIDATE("Variant Code", ItemJnlLineReclasif."Variant Code");
            MovReserva.VALIDATE("Location Code", ItemJnlLineReclasif."Location Code");
            MovReserva.VALIDATE("Quantity (Base)", -(ROUND(ItemJnlLineReclasif.Quantity * ItemJnlLineReclasif."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", RecItemLedgEntry."Lot No.");
            MovReserva."Creation Date" := WORKDATE;
            if Item."Item Tracking Code" <> 'SIN LOTE' then
                MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
            //CAMPOS PENDIENTES DE TRASPASAR
            MovReserva.INSERT;


            rowID := ItemTrackingMgt.ComposeRowID(MovReserva."Source Type", MovReserva."Source Subtype", MovReserva."Source ID", MovReserva."Source Batch Name", MovReserva."Source Prod. Order Line", MovReserva."Source Ref. No.");
            cduEvents.CopyItemTrackingTABLETS(rowID, ItemJnlLineReclasif.RowID1, FALSE);

        END;

        //Registrar diario de reclasificación
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", 'TRANSFEREN');
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", 'GENERICO');

        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLineReclasif);

        MovReserva.DELETE(TRUE);



    end;




    procedure GenerateLabels(RecItemLedgEntry: Record "Item Ledger Entry"; QtyDevol: Decimal; RecUsuarioRFID: Text)
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
        ItemJnlLineReclasif: Record 83;
        LineNo: Integer;
        Item: Record 27;
        ItemTrackingMgt: Codeunit 6500;
        ConsumosDisponibles: Record 50055;
        Impresionetiquetas: Record 50009;
        intMov: Integer;
        ProductionOrder: Record 5405;
        ManufacturingSetup: Record 99000765;
        PartidaComponentes: Record 50065;
        PartidaOP: Record 50064;
        ProdOrderLine: Record 5406;
        ProdOrderComponent: Record 5407;
        MovReserva: Record 337;
        NumMov: Integer;
        MovsProductos: Record 32;
        LotNoInformation: Record 6505;
        rowID: Text[250];
        MovReserva2: Record 337;
        Almacen: Record Location;
        UOMItem: Record "Item Unit of Measure";
        CantidadDevolucion: Decimal;
        Text001: Label 'There is no outstanding amount to transfer.';
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
    begin
        //insertar registro Bartender
        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            intMov := Impresionetiquetas."No. impresion" + 1
        ELSE
            intMov := 1;

        Impresionetiquetas.INIT;
        Impresionetiquetas."No. impresion" := intMov;
        intMov += 1;
        Impresionetiquetas."No. producto" := RecItemLedgEntry."Item No.";
        Impresionetiquetas.Fecha := WORKDATE;
        Impresionetiquetas.Lote := RecItemLedgEntry."Lot No.";
        //NUEVO FORMATO
        CompanyInfo.Reset();
        CompanyInfo.get();
        if CompanyInfo."Nuevo Formato Bartender" then begin
            LabelFormat.Reset();
            if LabelFormat.Get('DEVOLUCION') then begin
                Impresionetiquetas.Formato := 'DEVOLUCION';
                Impresionetiquetas.Printer := LabelFormat.Printer;
            end;
        end
        else begin
            Impresionetiquetas.Formato := 'DEVOLUCION';
        end;
        Impresionetiquetas.Descripcion := RecItemLedgEntry.Description;
        if RecUsuarioRFID <> '' then
            Impresionetiquetas."User ID" := RecUsuarioRFID
        else
            Impresionetiquetas."User ID" := UserId;
        Impresionetiquetas.Variante := RecItemLedgEntry."Variant Code";
        Impresionetiquetas.OP := RecItemLedgEntry."Document No.";
        //Impresionetiquetas."Posición OP" := Position;
        Impresionetiquetas."Código barras" := RecItemLedgEntry."Item No." + '$' + RecItemLedgEntry."Variant Code" + '$' + RecItemLedgEntry."Lot No.";
        Impresionetiquetas."No. etiqueta" := '1';
        Impresionetiquetas."Total etiquetas" := 1;
        //VCC: quito esto porque ya estamos enviando la variable en unidad de medida base.
        // //CÁLCULO DEL PESO DE LA DEVOLUCIÓN EN KG
        // if "Unit of Measure Code" <> 'KG' then begin
        //     UOMItem.Reset();
        //     if UOMItem.Get("Item No.", 'KG') then begin
        //         CantidadDevolucion := QtyDevol / UOMItem."Qty. per Unit of Measure";
        //     end

        // end
        // else
        CantidadDevolucion := QtyDevol;

        Impresionetiquetas.Peso := CantidadDevolucion;

        //AÑADIR LOTE DE LA OP PARA MOSTRAR EN LA ETIQUETA
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", RecItemLedgEntry."Document No.");
        if ProductionOrder.FindFirst() then begin
            Impresionetiquetas.TextEtiqueta := ProductionOrder."Lot No.";
        end;
        Impresionetiquetas.INSERT;
    end;

    procedure GenerarHistorial(RecItemLedgEntry: Record "Item Ledger Entry"; QtyProduction: Decimal; QtyWarehouse: Decimal; Difference: Decimal; Usuario: Text)
    var
        HistDev: Record "Historial Devoluciones";
        intMov: Integer;
        ProductionOrder: Record "Production Order";
    begin
        HistDev.Reset();
        IF HistDev.FINDLAST THEN
            intMov := HistDev."No." + 1
        ELSE
            intMov := 1;

        HistDev.Init();
        HistDev."No." := intMov;
        HistDev."No. OP" := RecItemLedgEntry."Document No.";
        HistDev."Item No." := RecItemLedgEntry."Item No.";
        HistDev."Variant Code" := RecItemLedgEntry."Variant Code";
        HistDev."Lot No." := RecItemLedgEntry."Lot No.";
        HistDev."Production Quantity Returned" := QtyProduction;
        HistDev."Warehouse Quantity Returned" := QtyWarehouse;
        HistDev.Difference := Difference;
        HistDev."Production User" := RecItemLedgEntry."Usuario RFID";
        //MIRAR SI HACE FALTA QUE HAYA RFID
        HistDev."Warehouse User" := Usuario;
        HistDev."Production Return Date" := RecItemLedgEntry."Posting Date";
        HistDev."Warehouse Return Date" := Today;
        //CÁLCULO CAMPOS OP
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", RecItemLedgEntry."Document No.");
        if ProductionOrder.FindFirst() then begin
            HistDev."OP Lot" := ProductionOrder."Lot No.";
            HistDev."OP Item" := ProductionOrder."Source No.";
        end;
        HistDev.Insert();
    end;


    procedure CheckRFID(): Text;
    var
        UsuarioRFID: Record "Usuarios RFID";
        IntroducirRFID: Page "Introducir RFID";
        UserSetup: Record "User Setup";
        //UserGroup: Record "User Group";
        Text003_RFID: Label 'You are not authorized to consume';
        Text004_RFID: Label 'Welcome %1';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text002: Label 'Choose one of the options:';
        Text005_RFID: Label 'You are not authorized to perform this operation';
    begin
        //-->INTERNA007
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        UsuarioServicio := ScannerPage.UsuarioServicio();
                        if UsuarioServicio = false then begin
                            Error('Canceled process');
                        end
                        else begin
                            exit(ScannerPage.GetUsuario());
                        end;
                    end;

                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID)
                            else begin
                                exit(UsuarioRFID."User Name");
                            end;
                        end
                        else
                            Error('You must validate yourself as a user');
                    end
                    else begin

                        Error('You must validate yourself as a user');
                    end;
                end;
            end;
        end;

    end;
}