page 50141 "Consumos pendientes real"
{
    Editable = false;
    PageType = ListPart;
    SourceTable = 50055;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Position; Position)
                {
                }
                field(Position2; Position2)
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field("Cantidad pendiente"; "Cantidad pendiente")
                {
                }
                field("Cantidad devuleta"; "Cantidad devuleta")
                {
                    Caption = 'Returned Quantity';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {

                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Return)
            {
                Caption = 'Return';
                Ellipsis = true;
                Image = Return;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text001: Label 'Do you confirm that you want to return the quantity of the selected line to the MOEHS warehouse?';
                begin
                    IF CONFIRM(Text001, TRUE) THEN BEGIN
                        TraspasarItemJnlLines;
                    END;
                end;
            }
        }
    }
    var
        RFID_User: Code[50];

    procedure TraspasarItemJnlLines()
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
        IF "Cantidad pendiente" = 0 THEN
            ERROR(Text001);
        //Limpiar diario
        ManufacturingSetup.GET;
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", ManufacturingSetup."Libro diario Transferencias");
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", ManufacturingSetup."Sección diario Transferencias");
        ItemJnlLineReclasif.DELETEALL;

        //BORRAR SEGUIMIENTO DE TRANSFER
        MovReserva2.Reset();
        MovReserva2.SetRange("Source ID", ManufacturingSetup."Libro diario Transferencias");
        MovReserva2.SetRange("Source Batch Name", ManufacturingSetup."Sección diario Transferencias");
        MovReserva2.DeleteAll();

        //Reclasificar
        ItemJnlLineReclasif.INIT;
        ItemJnlLineReclasif."Journal Template Name" := ManufacturingSetup."Libro diario Transferencias";
        ItemJnlLineReclasif."Journal Batch Name" := ManufacturingSetup."Sección diario Transferencias";
        ItemJnlLineReclasif."Document No." := "Prod. Order No.";
        ItemJnlLineReclasif."Line No." := 10000;

        ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
        ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
        ItemJnlLineReclasif.VALIDATE("Item No.", "Item No.");
        Item.GET("Item No.");
        ItemJnlLineReclasif.VALIDATE("Unit of Measure Code", "Unit of Measure Code");
        ItemJnlLineReclasif.Description := Description;
        ItemJnlLineReclasif.VALIDATE(Quantity, "Cantidad pendiente");
        ItemJnlLineReclasif."Variant Code" := "Variant Code";
        ItemJnlLineReclasif.VALIDATE("Location Code", "Location Code");
        ItemJnlLineReclasif."Usuario RFID" := RFID_User;

        if ManufacturingSetup."Almacen Devoluciones" = '' then begin
            ItemJnlLineReclasif.VALIDATE("New Location Code", ManufacturingSetup."Components at Location");
            Almacen.Get(ManufacturingSetup."Components at Location");
        end
        else begin
            ItemJnlLineReclasif.VALIDATE("New Location Code", ManufacturingSetup."Almacen Devoluciones");
            Almacen.Get(ManufacturingSetup."Almacen Devoluciones");
        end;

        //control si almacén requiere ubicación
        if Almacen."Bin Mandatory" then begin
            Almacen.TestField("To-Production Bin Code");
            ItemJnlLineReclasif.Validate("New Bin Code", Almacen."To-Production Bin Code");
        end;

        ItemJnlLineReclasif.INSERT;

        IF Item."Item Tracking Code" <> '' THEN BEGIN
            LotNoInformation.GET("Item No.", "Variant Code", "Lot No.");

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
            MovReserva.VALIDATE("Item No.", "Item No.");
            MovReserva.VALIDATE("Variant Code", "Variant Code");
            MovReserva.VALIDATE("Location Code", "Location Code");
            MovReserva.VALIDATE("Quantity (Base)", -(ROUND("Cantidad pendiente" * ItemJnlLineReclasif."Qty. per Unit of Measure", 0.00001)));
            MovReserva.VALIDATE("Lot No.", "Lot No.");
            // MovReserva."Lot No. Trading Unit" := LotNoInformation."Lot No. Trading Unit";
            // MovReserva."Trading Unit No." := LotNoInformation."Trading Unit No.";
            MovReserva."Creation Date" := WORKDATE;
            MovReserva."Quarantine Date" := LotNoInformation."Quarantine Date";
            MovReserva."Expiration Date" := LotNoInformation."Expiration Date";
            MovReserva."Retest Date" := LotNoInformation."Retest Date";
            MovReserva."Entry Date" := LotNoInformation."Entry Date";
            MovReserva."No. of Units" := 1;
            MovReserva.Status := LotNoInformation.Status;
            MovReserva.INSERT;


            rowID := ItemTrackingMgt.ComposeRowID(MovReserva."Source Type", MovReserva."Source Subtype", MovReserva."Source ID", MovReserva."Source Batch Name", MovReserva."Source Prod. Order Line", MovReserva."Source Ref. No.");
            ItemTrackingMgt.CopyItemTracking(rowID, ItemJnlLineReclasif.RowID1, FALSE);

        END;



        //insertar registro Bartender
        Impresionetiquetas.RESET;
        IF Impresionetiquetas.FINDLAST THEN
            intMov := Impresionetiquetas."No. impresion" + 1
        ELSE
            intMov := 1;

        Impresionetiquetas.INIT;
        Impresionetiquetas."No. impresion" := intMov;
        intMov += 1;
        Impresionetiquetas."No. producto" := "Item No.";
        Impresionetiquetas.Fecha := WORKDATE;
        Impresionetiquetas.Lote := "Lot No.";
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
        Impresionetiquetas.Descripcion := Description;
        Impresionetiquetas."User ID" := RFID_User;
        Impresionetiquetas.Variante := "Variant Code";
        Impresionetiquetas.OP := "Prod. Order No.";
        Impresionetiquetas."Posición OP" := Position;
        Impresionetiquetas."Código barras" := "Item No." + '$' + "Variant Code" + '$' + "Lot No.";
        Impresionetiquetas."No. etiqueta" := '1';
        Impresionetiquetas."Total etiquetas" := 1;
        //CÁLCULO DEL PESO DE LA DEVOLUCIÓN EN KG
        if "Unit of Measure Code" <> 'KG' then begin
            UOMItem.Reset();
            if UOMItem.Get("Item No.", 'KG') then begin
                CantidadDevolucion := "Cantidad pendiente" / UOMItem."Qty. per Unit of Measure";
            end

        end
        else
            CantidadDevolucion := "Cantidad pendiente";

        Impresionetiquetas.Peso := CantidadDevolucion;

        //AÑADIR LOTE DE LA OP PARA MOSTRAR EN LA ETIQUETA
        ProductionOrder.Reset();
        ProductionOrder.SetRange("No.", "Prod. Order No.");
        if ProductionOrder.FindFirst() then begin
            Impresionetiquetas.TextEtiqueta := ProductionOrder."Lot No.";
        end;
        Impresionetiquetas.INSERT;


        //Registrar diario de reclasificación
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", 'TRANSFEREN');
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", 'GENERICO');

        //CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemJnlLineReclasif);
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLineReclasif);

        MovReserva.DELETE(TRUE);
        "Cantidad devuleta" := "Cantidad pendiente";
        "Cantidad pendiente" := 0;
        MODIFY;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; codPartida: Code[20])
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
    begin
        //>> ASB271016
        /*ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name",TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name",BatchName);
        ItemJnlLine2.SETRANGE("Order Type",ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Nº partida",codPartida);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
          REPEAT
            IF ReservEntryExist(ItemJnlLine2,ReservEntry) THEN
              ReservEntry.DELETEALL(TRUE);
          UNTIL ItemJnlLine2.NEXT = 0;
        
          ItemJnlLine2.DELETEALL(TRUE);
        END;*/
        //<< ASB271016

    end;

    procedure ReservEntryExist(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
    begin
        //>> ASB271016
        /*WITH ItemJnlLine2 DO BEGIN
          ReservEntry.RESET;
          ReservEntry.SETCURRENTKEY(
            "Source ID","Source Ref. No.","Source Type","Source Subtype","Source Batch Name","Source Prod. Order Line");
          ReservEntry.SETRANGE("Source ID","Journal Template Name");
          ReservEntry.SETRANGE("Source Ref. No.","Line No.");
          ReservEntry.SETRANGE("Source Type",DATABASE::"Item Journal Line");
          ReservEntry.SETRANGE("Source Subtype","Entry Type");
          ReservEntry.SETRANGE("Source Batch Name","Journal Batch Name");
          ReservEntry.SETRANGE("Source Prod. Order Line",0);
          IF NOT ReservEntry.ISEMPTY THEN
            EXIT(TRUE);
        
          EXIT(FALSE);
        END;*/
        //<< ASB271016

    end;

    procedure SetUsuario(VarRFIDUser: Code[50])
    begin
        RFID_User := VarRFIDUser;
    end;

    procedure CheckStatus(RecOP: Code[20]): Text
    var
        RecLot: Record "Lot No. Information";
        TextLotesCuarentena: Text;
        BoolCuarentena: Boolean;
        RecConsumos: Record 50055;
        Text001: Label 'Item: ';
        Text002: Label ' - Lot: ';
        Text003: Label ' - Position: ';
    begin
        RecConsumos.Reset();
        RecConsumos.SetRange("Prod. Order No.", RecOP);
        if RecConsumos.FindSet() then begin
            repeat
                RecLot.Reset();
                if RecLot.Get(RecConsumos."Item No.", RecConsumos."Variant Code", RecConsumos."Lot No.") then begin
                    if RecLot.Status = '1' then begin
                        RecLot.CalcFields("Item Description");
                        TextLotesCuarentena := TextLotesCuarentena + Text001 + RecLot."Item Description" + Text002 + RecLot."Lot No." + Text003 + RecConsumos.Position + '\';
                        BoolCuarentena := true;
                    end;
                end
            until RecConsumos.Next() = 0;
        end;

        exit(TextLotesCuarentena);
    end;
}

