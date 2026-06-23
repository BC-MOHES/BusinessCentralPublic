page 50147 "Transferencias"
{
    Caption = 'Transfers';
    PageType = Card;
    SourceTable = "Integer";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Producto; Producto)
                {
                    TableRelation = Item;
                    ApplicationArea = All;
                    Caption = 'Item';
                }
                field(Variante; Variante)
                {
                    ApplicationArea = All;
                    Caption = 'Variant';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemVariant: record "Item Variant";
                    begin

                        ItemVariant.RESET;
                        ItemVariant.SETRANGE("Item No.", Producto);
                        IF PAGE.RUNMODAL(0, ItemVariant) = ACTION::LookupOK THEN
                            Variante := ItemVariant.Code;

                    end;

                }
                field(AlmacenOrigen; AlmacenOrigen)
                {
                    TableRelation = Location;
                    ApplicationArea = All;
                    Caption = 'Origin Warehouse';
                }
                field(UbicacionOrigen; UbicacionOrigen)
                {
                    ApplicationArea = All;
                    Caption = 'Origin Bin';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Bin: record "Bin";
                    begin


                        Bin.RESET;
                        Bin.SETRANGE("Location Code", AlmacenOrigen);
                        IF PAGE.RUNMODAL(0, Bin) = ACTION::LookupOK THEN
                            UbicacionOrigen := Bin.Code;

                    end;
                }

                field(AlmacenDestino; AlmacenDestino)
                {
                    TableRelation = Location;
                    ApplicationArea = All;
                    Caption = 'Destination Warehouse';
                }
                field(UbicacionDestino; UbicacionDestino)
                {
                    ApplicationArea = All;
                    Caption = 'Destination Bin';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Bin: record "Bin";
                    begin


                        Bin.RESET;
                        Bin.SETRANGE("Location Code", AlmacenDestino);
                        IF PAGE.RUNMODAL(0, Bin) = ACTION::LookupOK THEN
                            UbicacionDestino := Bin.Code;

                    end;

                }
                field(Cantidad; Cantidad)
                {
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                    Caption = 'Quantity';
                }
                field(Lote; Lote)
                {
                    ApplicationArea = All;
                    Caption = 'Lot';
                    trigger OnLookup(var Text: Text): Boolean
                    var

                        ItemLot: Record "Lot No. Information";
                        Inventory: Record "Inventory Overview";
                    begin


                        // ItemLot.Reset();
                        // ItemLot.SetRange("Item No.", Producto);
                        // IF PAGE.RUNMODAL(0, ItemLot) = ACTION::LookupOK THEN
                        //     Lote := ItemLot."Lot No.";

                        Inventory.SetRange("Item No.", Producto);
                        Inventory.SetRange("Location Code", AlmacenOrigen);
                        IF PAGE.RUNMODAL(0, Inventory) = ACTION::LookupOK THEN
                            Lote := Inventory."Lot No.";

                    end;
                }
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

                action(Post)
                {
                    Caption = 'Post';
                    Image = NextSet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;
                    trigger OnAction()

                    begin
                        //COMPORBAR QUE ERES USUARIO ALMACÉN PARA PODER HACER EL TRASPASO
                        CheckWarehouseEmployee;
                        TraspasarItemJnlLines;
                        CurrPage.CLOSE;
                    end;
                }

            }
        }
    }
    var
        ItemJnlMgt: Codeunit ItemJnlManagement;
        ReportPrint: Codeunit "Test Report-Print";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        CurrentJnlBatchName: Code[10];
        ItemDescription: Text[50];
        ShortcutDimCode: Code[20];
        NewShortcutDimCode: Code[20];
        Producto: Code[20];
        Variante: Code[20];
        AlmacenOrigen: Code[10];
        UbicacionOrigen: Code[10];
        AlmacenDestino: Code[10];
        UbicacionDestino: Code[10];
        Lote: Code[10];
        Cantidad: decimal;

    local procedure TraspasarItemJnlLines()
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

        IF Cantidad = 0 THEN
            ERROR(Text001);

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
        ItemJnlLineReclasif."Document No." := 'TRANSFER_TABLET';
        ItemJnlLineReclasif."Line No." := 10000;

        ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
        ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
        ItemJnlLineReclasif.VALIDATE("Item No.", Producto);
        Item.GET(Producto);
        ItemJnlLineReclasif.Description := Item.Description;
        ItemJnlLineReclasif.VALIDATE(Quantity, Cantidad);
        ItemJnlLineReclasif."Variant Code" := Variante;
        ItemJnlLineReclasif.VALIDATE("Location Code", AlmacenOrigen);
        ItemJnlLineReclasif.VALIDATE("Bin Code", UbicacionOrigen);
        ItemJnlLineReclasif.VALIDATE("New Location Code", AlmacenDestino);
        ItemJnlLineReclasif.VALIDATE("New Bin Code", UbicacionDestino);
        ItemJnlLineReclasif.INSERT;

        IF Item."Item Tracking Code" <> '' THEN BEGIN
            if Item."Item Tracking Code" <> 'SIN LOTE' then
                LotNoInformation.GET(Producto, Variante, Lote);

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
            MovReserva.VALIDATE("Lot No.", Lote);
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

        Producto := '';
        Variante := '';
        AlmacenOrigen := '';
        UbicacionOrigen := '';
        AlmacenDestino := '';
        UbicacionDestino := '';
        Lote := '';
        Cantidad := 0;

    end;

    local procedure CheckWarehouseEmployee()
    var
        WhseEmployee: Record "Warehouse Employee";
        Text001: Label 'User %1 is not authorised to operate with warehouse %2. Configure the user in Warehouse employees.';
    begin
        WhseEmployee.Reset();
        WhseEmployee.SetRange("Location Code", AlmacenOrigen);
        WhseEmployee.SetRange("User ID", UserId);
        if not WhseEmployee.FindFirst() then
            Error(Text001, UserId, AlmacenOrigen);

        WhseEmployee.Reset();
        WhseEmployee.SetRange("Location Code", AlmacenDestino);
        WhseEmployee.SetRange("User ID", UserId);
        if not WhseEmployee.FindFirst() then
            Error(Text001, UserId, AlmacenDestino);
    end;
}
