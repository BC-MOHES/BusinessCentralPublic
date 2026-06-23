page 50180 "NEW Preparación Partidas 4"
{
    // 058 VCC 21.03.19
    // 077 VCC 09.05.19 Marcar OP como traspaso de consumos realizado.
    // 228 VCC 15.12.20 Al registrar ñínea de diario de preparación de partida, actualizar almacén línea de componente  en O.P.
    // 248 VCC 05.02.21 Añadir botón para impresión de etoquetas de MP de la línea/s seleccionada.
    // 253 VCC 10.02.21 Añadir código para asignación de partda completada.
    // 254 VCC 17.02.21 Cambios debido a escoger variantes en partidas.
    // 256 12.02.21 VCC: Preparación de partidas y consumos, tratar la posición como un entero para poder ordenar.
    // 265 03.03.21 VCC: Informar de posición 2 al rellenar tabla consumos disponibles OP.
    // 272 15.03.21 VCC: Corrección Unidad consumo Nº lote en trasferencia.

    AutoSplitKey = true;
    Caption = 'MOEHS Consumption Journal';
    PromotedActionCategories = 'Picking Actions';
    DataCaptionFields = "Journal Batch Name";
    DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = 83;

    layout
    {
        area(content)
        {
            field(CurrentJnlBatchName; CurrentJnlBatchName)
            {
                Caption = 'Batch Name';
                Editable = false;
                Lookup = true;
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SAVERECORD;
                    ItemJnlMgt.LookupName(CurrentJnlBatchName, Rec);
                    CurrPage.UPDATE(FALSE);
                end;

                trigger OnValidate()
                begin
                    ItemJnlMgt.CheckName(CurrentJnlBatchName, Rec);
                    CurrentJnlBatchNameOnAfterVali;
                end;
            }
            repeater(Repeater1)
            {
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ItemJnlMgt.GetConsump(Rec, ProdOrderDescription);
                    end;
                }
                field("Prod. Order Line No."; "Prod. Order Line No.")
                {
                    ApplicationArea = All;
                }
                field("Prod. Order Comp. Line No."; "Prod. Order Comp. Line No.")
                {
                    ApplicationArea = All;
                }
                field(Position; Position)
                {
                    ApplicationArea = All;
                }
                field("Document Date"; "Document Date")
                {
                    Visible = false;
                }
                field("Entry Type"; "Entry Type")
                {
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.';
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("External Document No."; "External Document No.")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Num Lote"; "Num Lote")
                {
                    Caption = 'Lot No.';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; "Expiration Date")
                {
                    ApplicationArea = All;
                }
                field("Retest Date"; "Retest Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        WMSManagement: Codeunit 7302;
                    begin
                        WMSManagement.CheckItemJnlLineLocation(Rec, xRec);
                    end;
                }
                field("Bin Code"; "Bin Code")
                {
                    Visible = false;
                }
                field("Cantidad en OP"; "Cantidad en OP")
                {
                    Caption = 'Total Quantity in Production Order';
                    ApplicationArea = All;
                }
                field("Cantidad línea componente"; "Cantidad línea componente")
                {
                    Caption = 'Qty. required component line';
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Nº etiquetas a imprimir"; "Nº etiquetas a imprimir")
                {
                    ApplicationArea = All;
                }
            }
            group(Group1)
            {
                fixed(FixeLayout)
                {
                    group("Item Description")
                    {
                        Caption = 'Item Description';

                        field(ProdOrderDescription; ProdOrderDescription)
                        {
                            Editable = false;
                            ApplicationArea = All;
                        }
                    }
                }
            }
        }
        area(factboxes)
        {
            part("1"; 9090)
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = false;
            }
            systempart("2"; Links)
            {
                Visible = false;
            }
            systempart("3"; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(ItemTrackingLines)
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Shift+Ctrl+I';
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        OpenItemTrackingLines(FALSE);
                    end;
                }
            }

            action(Split)
            {
                Caption = 'Split';
                Image = ItemTrackingLines;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Visible = true;
                trigger OnAction()
                var
                    ItemJournalLine: Record 83;
                    g_intSplit: Integer;
                    ItemJournalLineSplit: Record 83;
                    counter: Integer;
                    CantidadSplit: Page "Cantidad Split";
                    Text001: Label 'You only need to select one line to split.';
                    Text002: Label 'Are you sure you want to split on %1?';
                    Text003: Label 'Operation cancelled';
                begin

                    CurrPage.SETSELECTIONFILTER(ItemJournalLine);
                    if ItemJournalLine.count <> 1 then
                        error(Text001);

                    if CantidadSplit.RunModal() = Action::OK then begin
                        g_intSplit := CantidadSplit.GetCantidad();
                        IF CONFIRM(Text002, TRUE, g_intSplit) then begin
                            IF ItemJournalLine.FINDfirst THEN BEGIN
                                counter := 1;
                                REPEAT
                                    ItemJournalLineSplit.init;
                                    ItemJournalLineSplit.TransferFields(ItemJournalLine);
                                    ItemJournalLineSplit."Line No." += counter;
                                    ItemJournalLineSplit.insert;

                                    counter += 1;
                                UNTIL counter = g_intSplit;
                            END;
                        end
                        else
                            Error(Text003);
                    end;
                end;
            }
        }

        area(reporting)
        {
            group("F&unctions2")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Imprimir detalle picking")
                {
                    Caption = 'Print Picking Detail';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        ItemJournalBatch.SETRANGE("Journal Template Name", "Journal Template Name");
                        ItemJournalBatch.SETRANGE(Name, "Journal Batch Name");
                        PhysInventoryList.SETTABLEVIEW(ItemJournalBatch);
                        PhysInventoryList.GetDocument("Nº partida");
                        PhysInventoryList.GetItem("Item No.");
                        PhysInventoryList.UseRequestPage(false);
                        PhysInventoryList.RUN;

                        CLEAR(PhysInventoryList);
                    end;
                }
                action("Imprimir etiquetas MP")
                {
                    Caption = 'Print MP Labels';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ItemJournalLine: Record 83;
                        intEtiquetas: Integer;
                        Impresionetiquetas: Record 50009;
                        intMov: Integer;
                        inti: Integer;
                        Solicitarcantidad: Page 50196;
                        intQty: Integer;
                        ItemVariant: Record 5401;
                        InfoLote: record "Lot No. Information";
                        CompanyInfo: Record "Company Information";
                        LabelFormat: Record "Label Format";
                    begin
                        //-248
                        CurrPage.SETSELECTIONFILTER(ItemJournalLine);
                        IF ItemJournalLine.FINDSET THEN BEGIN
                            REPEAT
                                //solicitar Nº etiquetas
                                IF ItemJournalLine."Variant Code" <> '' THEN BEGIN
                                    ItemVariant.GET(ItemJournalLine."Item No.", ItemJournalLine."Variant Code");
                                    IF ItemVariant."Cdad. por envase" <> 0 THEN
                                        intQty := ROUND(ItemJournalLine.Quantity / ItemVariant."Cdad. por envase", 1, '>');
                                END;
                                IF intQty = 0 THEN
                                    intQty := 1;
                                Solicitarcantidad.LOOKUPMODE := TRUE;
                                Solicitarcantidad.SetNItemNLote(ItemJournalLine."Item No.", ItemJournalLine."Num Lote");
                                Solicitarcantidad.SetNewQty(intQty);
                                Solicitarcantidad.SetVisibilidad2();
                                IF Solicitarcantidad.RUNMODAL = ACTION::LookupOK THEN
                                    intEtiquetas := Solicitarcantidad.GetNewQty;
                                Impresionetiquetas.RESET;
                                IF Impresionetiquetas.FINDLAST THEN
                                    intMov := Impresionetiquetas."No. impresion" + 1
                                ELSE
                                    intMov := 1;

                                if ItemJournalLine."Num Lote" <> '' then
                                    InfoLote.GET(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Num Lote")
                                else
                                    InfoLote.init;

                                FOR inti := 1 TO intEtiquetas DO BEGIN
                                    Impresionetiquetas.INIT;
                                    Impresionetiquetas."No. impresion" := intMov;
                                    intMov += 1;
                                    Impresionetiquetas."No. etiqueta" := format(inti);
                                    Impresionetiquetas."No. producto" := ItemJournalLine."Item No.";
                                    Impresionetiquetas.Fecha := WORKDATE;
                                    Impresionetiquetas.Lote := ItemJournalLine."Num Lote";
                                    //NUEVO FORMATO BARTENDER
                                    CompanyInfo.Reset();
                                    CompanyInfo.get();
                                    if CompanyInfo."Nuevo Formato Bartender" then begin
                                        LabelFormat.Reset();
                                        if LabelFormat.Get('PICKING_MP') then begin
                                            Impresionetiquetas.Formato := 'PICKING_MP';
                                            Impresionetiquetas.Printer := LabelFormat.Printer;
                                        end;
                                    end
                                    else begin
                                        Impresionetiquetas.Formato := 'PICKING_MP';
                                    end;
                                    Impresionetiquetas.Descripcion := ItemJournalLine.Description;
                                    Impresionetiquetas."User ID" := USERID;
                                    Impresionetiquetas.Variante := ItemJournalLine."Variant Code";
                                    Impresionetiquetas.OP := ItemJournalLine."Prod. Order No.";
                                    Impresionetiquetas."Posición OP" := ItemJournalLine.Position;
                                    Impresionetiquetas."Total etiquetas" := intEtiquetas;
                                    Impresionetiquetas."Retest Date" := InfoLote."Retest Date";
                                    Impresionetiquetas."Mov Date" := InfoLote."Entry Date";
                                    Impresionetiquetas.Empresa := CompanyName;
                                    Impresionetiquetas.INSERT;
                                END;
                            UNTIL ItemJournalLine.NEXT = 0;
                        END;
                        //+248
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ItemJnlMgt.GetConsump(Rec, ProdOrderDescription);
    end;

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode);
        //StyleTxt := SetStyle;
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ReserveItemJnlLine: Codeunit 99000835;
    begin
        COMMIT;
        IF NOT ReserveItemJnlLine.DeleteLineConfirm(Rec) THEN
            EXIT(FALSE);
        ReserveItemJnlLine.DeleteLine(Rec);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetUpNewLine(xRec);
        VALIDATE("Entry Type", "Entry Type"::Consumption);
        CLEAR(ShortcutDimCode);
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin
        ConfFabri.GET;
        SETRANGE("Journal Template Name", ConfFabri."Libro diario Consumos");
        SETRANGE("Journal Batch Name", ConfFabri."Sección diario Consumos");
        //SETRANGE("Prod. Order No.",ProdOrder."No.");
        //SETRANGE("Prod. Order Line No.",ProdOrderLineNo);
        SETRANGE("Nº partida", NPartida);
        CurrentJnlBatchName := ConfFabri."Sección diario Consumos";
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        //>> ASB271016
        IF CONFIRM(MOEHS001) THEN
            TraspasarItemJnlLines("Journal Template Name", "Journal Batch Name", NPartida);

        DeleteJnlLines("Journal Template Name", "Journal Batch Name", NPartida)
        //<< ASB271016
    end;

    var
        Text000: Label 'You cannot use entry type %1 in this journal.';
        ItemJnlMgt: Codeunit 240;
        ReportPrint: Codeunit 228;
        ItemAvailFormsMgt: Codeunit 353;
        CalcWhseAdjmt: Report 7315;
        CurrentJnlBatchName: Code[10];
        ProdOrderDescription: Text[50];
        ShortcutDimCode: array[8] of Code[20];
        Text001: Label 'Item Journal lines have been successfully inserted from Standard Item Journal %1.';
        Text002: Label 'Standard Item Journal %1 has been successfully created.';
        OpenedFromBatch: Boolean;
        ConfFabri: Record 99000765;
        CalcConsumption: Report 5405;
        CantTotal: Decimal;
        ProdAnt: Code[20];
        ProdOrder: Record 5405;
        StyleTxt: Text[30];
        Var_ProdOrderNo: Code[20];
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        PostingDate: Date;
        xPostingDate: Date;
        ProdOrderLineNo: Integer;
        FlushingFilter: Option Manual,Forward,Backward,"Pick + Forward","Pick + Backward","All Methods";
        ItemJournalBatch: Record 233;
        PhysInventoryList: Report 50116;
        NumDoc: Code[20];
        TMovReser: Record 337;
        MOEHS: Label 'You must specify Lot on the finished product line of the PO.';
        TMovProd: Record 32;
        MOEHS001: Label 'Are you sure you want to transfer the lines to the production warehouse?';
        NPartida: Code[20];
        g_codComponente: Code[20];
        g_codVariante: Code[20];
        LotN: Code[20];

    local procedure CurrentJnlBatchNameOnAfterVali()
    begin
        CurrPage.SAVERECORD;
        ItemJnlMgt.SetName(CurrentJnlBatchName, Rec);
        CurrPage.UPDATE(FALSE);
    end;

    procedure NumeroOrdenProduccion(ProdOrderNo: Code[20])
    begin
        Var_ProdOrderNo := ProdOrderNo;
    end;

    procedure Setup(TemplateName: Code[10]; BatchName: Code[10]; codPartida: Code[20]; codComponente: Code[20]; codVariante: Code[20]; PostDate: Date)
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
        //ProdOrder:= ProductionOrder;
        //ProdOrderLineNo := ProdLineNo;
        NPartida := codPartida;
        g_codComponente := codComponente;
        g_codVariante := codVariante;
        PostingDate := PostDate;
        xPostingDate := PostingDate;

        FlushingFilter := FlushingFilter::Manual;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; codPartida: Code[20])
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
    begin
        //>> ASB271016
        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        ItemJnlLine2.SETRANGE("Nº partida", codPartida);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            REPEAT
                IF ReservEntryExist2(ItemJnlLine2, ReservEntry) THEN
                    ReservEntry.DELETEALL(TRUE);
            UNTIL ItemJnlLine2.NEXT = 0;

            ItemJnlLine2.DELETEALL(TRUE);
        END;
        //<< ASB271016
    end;

    procedure ReservEntryExist2(ItemJnlLine2: Record 83; var ReservEntry: Record 337): Boolean
    begin
        //>> ASB271016
        WITH ItemJnlLine2 DO BEGIN
            ReservEntry.RESET;
            ReservEntry.SETCURRENTKEY(
              "Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line");
            ReservEntry.SETRANGE("Source ID", "Journal Template Name");
            ReservEntry.SETRANGE("Source Ref. No.", "Line No.");
            ReservEntry.SETRANGE("Source Type", DATABASE::"Item Journal Line");
            ReservEntry.SETRANGE("Source Subtype", "Entry Type");
            ReservEntry.SETRANGE("Source Batch Name", "Journal Batch Name");
            ReservEntry.SETRANGE("Source Prod. Order Line", 0);
            IF NOT ReservEntry.ISEMPTY THEN
                EXIT(TRUE);

            EXIT(FALSE);
        END;
        //<< ASB271016
    end;

    procedure TraspasarItemJnlLines(TemplateName: Code[10]; BatchName: Code[10]; codPartida: Code[20])
    var
        ItemJnlLine2: Record 83;
        ReservEntry: Record 337;
        ReservEntry1: Record 337;
        TempReservEntry: Record 337 temporary;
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
        intQty: Integer;
        inti: Integer;
        PartidaComponentesxOP: Record 50077;
        blnLineaCompleta: Boolean;
        codLote: Code[20];
        LotNoInformation: Record 6505;
        blnPartidaCompleta: Boolean;
        CabPartida: Record 50063;
        intPos: Integer;
        TransLine: Record 5741;

        LotStatus: Record "Lot-/ Serial No. Status";
        Text001: Label 'The status of lot %1 is %2';
        Text002: Label 'Lot %1 has no status';
        Text003: Label 'Assigned lot %1 is in homologation status while the OP is not';
        CompanyInfo: Record "Company Information";
        LabelFormat: Record "Label Format";
        ProdOrder: Record "Production Order";
    begin
        CabPartida.GET(codPartida);
        //>> ASB271016
        //Limpiar diario
        ManufacturingSetup.GET;
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", ManufacturingSetup."Libro diario Transferencias");
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", ManufacturingSetup."Sección diario Transferencias");
        ItemJnlLineReclasif.DELETEALL;

        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        //ItemJnlLine2.SETRANGE("Order No.",ProdOrderNo);
        ItemJnlLine2.SETRANGE("Nº partida", codPartida);
        ItemJnlLine2.SETFILTER(Quantity, '<>%1', 0);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);

        //-->INTERNA004
        //CONTROL TODOS LOS LOTES DISPONIBLES
        If ItemJnlLine2.Find('-') then begin
            repeat
                IF LotNoInformation.GET(ItemJnlLine2."Item No.", ItemJnlLine2."Variant Code", ItemJnlLine2."Num Lote") THEN BEGIN
                    LotStatus.Reset();
                    if LotStatus.Get(LotNoInformation.Status) then begin
                        if not LotStatus."Consumo Manufacturing" then begin
                            LotNoInformation.CalcFields("Status Description");
                            Error(STRSUBSTNO(Text001, LotNoInformation."Lot No.", LotNoInformation."Status Description"));
                        end;
                    end
                    else
                        Error(Text002, ItemJnlLine2."Num Lote");

                    //CONTROL LOTES EN HOMOLOGACIÓN Y OP EN HOMOLOGACIÓN --> TIENEN QUE TENER EL MISMO ESTADO
                    if LotNoInformation."En Homologación" then begin
                        ProdOrder.Reset();
                        if ProdOrder.get(ProdOrder.Status::Released, ItemJnlLine2."Prod. Order No.") then begin
                            if not ProdOrder."Homologación" then
                                Error(Text003, LotNoInformation."Lot No.");
                        end;
                    end;
                END;
            until ItemJnlLine2.Next() = 0;
        end;
        //<--INTERNA004

        //CONTROL LOTES EN HOMOLOGACIÓN Y OP EN HOMOLOGACIÓN --> TIENEN QUE TENER EL MISMO ESTADO


        ItemJnlLine2.RESET;
        ItemJnlLine2.SETRANGE("Journal Template Name", TemplateName);
        ItemJnlLine2.SETRANGE("Journal Batch Name", BatchName);
        ItemJnlLine2.SETRANGE("Order Type", ItemJnlLine2."Order Type"::Production);
        //ItemJnlLine2.SETRANGE("Order No.",ProdOrderNo);
        ItemJnlLine2.SETRANGE("Nº partida", codPartida);
        ItemJnlLine2.SETFILTER(Quantity, '<>%1', 0);
        IF ProdOrderLineNo <> 0 THEN
            ItemJnlLine2.SETRANGE("Order Line No.", ProdOrderLineNo);
        IF ItemJnlLine2.FIND('-') THEN BEGIN
            LineNo := 10000;
            REPEAT
                //IF ReservEntryExist(ItemJnlLine2,ReservEntry) THEN
                //  ReservEntry.DELETEALL(TRUE);
                //CONTROL LOTE DISPONIBLE
                // IF LotNoInformation.GET(ItemJnlLine2."Item No.", ItemJnlLine2."Variant Code", ItemJnlLine2."Num Lote") THEN BEGIN
                //     IF LotNoInformation.Status <> '2' THEN
                //         Error(STRSUBSTNO('El estado del lote %1 es %2', LotNoInformation."Lot No.", LotNoInformation."Status Description"));
                // END;
                //Reclasificar
                ItemJnlLine2.TESTFIELD(ItemJnlLine2."Nº etiquetas a imprimir");
                ItemJnlLineReclasif.INIT;
                ItemJnlLineReclasif."Journal Template Name" := ManufacturingSetup."Libro diario Transferencias";
                ItemJnlLineReclasif."Journal Batch Name" := ManufacturingSetup."Sección diario Transferencias";
                ItemJnlLineReclasif."Document No." := ItemJnlLine2."Order No.";
                ItemJnlLineReclasif."Line No." := LineNo;
                LineNo += 10000;

                ItemJnlLineReclasif.VALIDATE("Entry Type", ItemJnlLineReclasif."Entry Type"::Transfer);
                ItemJnlLineReclasif.VALIDATE("Posting Date", WORKDATE);
                ItemJnlLineReclasif.VALIDATE("Item No.", ItemJnlLine2."Item No.");
                Item.GET(ItemJnlLine2."Item No.");
                ItemJnlLineReclasif.VALIDATE("Unit of Measure Code", ItemJnlLine2."Unit of Measure Code");
                ItemJnlLineReclasif.Description := ItemJnlLine2.Description;
                ItemJnlLineReclasif.VALIDATE(Quantity, ItemJnlLine2.Quantity);
                ItemJnlLineReclasif."Variant Code" := ItemJnlLine2."Variant Code";
                ItemJnlLineReclasif.VALIDATE("Location Code", ItemJnlLine2."Location Code");
                ItemJnlLineReclasif.VALIDATE("New Location Code", ManufacturingSetup."Almacén producción");

                ItemJnlLineReclasif."Usuario RFID" := CabPartida.Usuario;

                ItemJnlLineReclasif.INSERT;

                IF Item."Item Tracking Code" <> '' THEN
                    ItemTrackingMgt.CopyItemTracking(ItemJnlLine2.RowID1, ItemJnlLineReclasif.RowID1, FALSE);


                ItemJnlLineReclasif.MODIFY;
                //+272
                //-256
                EVALUATE(intPos, ItemJnlLine2.Position);
                //+256

                IF NOT ConsumosDisponibles.GET(ConsumosDisponibles.Status::Released, ItemJnlLine2."Prod. Order No.", ItemJnlLine2."Prod. Order Line No.", ItemJnlLine2."Prod. Order Comp. Line No.",
                                               //-256
                                               //ItemJnlLine2."Item No.",codLote,ItemJnlLine2.Position) THEN BEGIN
                                               ItemJnlLine2."Item No.", ItemJnlLine2."Num Lote", intPos) THEN BEGIN
                    //+256
                    ConsumosDisponibles.INIT;
                    ConsumosDisponibles.Status := ConsumosDisponibles.Status::Released;
                    ConsumosDisponibles."Prod. Order No." := ItemJnlLine2."Prod. Order No.";
                    ConsumosDisponibles."Prod. Order Line No." := ItemJnlLine2."Prod. Order Line No.";
                    ConsumosDisponibles."Line No." := ItemJnlLine2."Prod. Order Comp. Line No.";
                    ConsumosDisponibles."Item No." := ItemJnlLine2."Item No.";
                    ConsumosDisponibles.Description := ItemJnlLine2.Description;
                    ConsumosDisponibles."Unit of Measure Code" := ItemJnlLine2."Unit of Measure Code";
                    ConsumosDisponibles.Quantity := ItemJnlLine2.Quantity;
                    //-xx guardamos cantidad real de la op
                    ItemJnlLine2.CALCFIELDS("Cantidad en OP");
                    ConsumosDisponibles."Cantidad OP" := ItemJnlLine2."Cantidad en OP";
                    //+xx
                    ConsumosDisponibles."Cantidad pendiente" := ItemJnlLine2.Quantity;
                    ConsumosDisponibles."Variant Code" := ItemJnlLine2."Variant Code";
                    ConsumosDisponibles."Location Code" := ItemJnlLineReclasif."New Location Code";
                    ConsumosDisponibles.Position := ItemJnlLine2.Position;
                    //-256
                    ConsumosDisponibles.NumPos := intPos;
                    //+256
                    //ConsumosDisponibles."Lot No." := ItemTrackingMgt.GetItemTrackingToConsumoDisponible(ItemJnlLine2.RowID1, ItemJnlLineReclasif.RowID1, FALSE);
                    //------>NUEVO<------
                    ReservEntry.SetPointer(ItemJnlLine2.RowID1);
                    ReservEntry.SETCURRENTKEY(
                    "Source ID", "Source Ref. No.", "Source Type", "Source Subtype",
                    "Source Batch Name", "Source Prod. Order Line", "Reservation Status",
                    "Shipment Date", "Expected Receipt Date");
                    ReservEntry.SETRANGE("Source ID", ReservEntry."Source ID");
                    ReservEntry.SETRANGE("Source Ref. No.", ReservEntry."Source Ref. No.");
                    ReservEntry.SETRANGE("Source Type", ReservEntry."Source Type");
                    ReservEntry.SETRANGE("Source Subtype", ReservEntry."Source Subtype");
                    ReservEntry.SETRANGE("Source Batch Name", ReservEntry."Source Batch Name");
                    ReservEntry.SETRANGE("Source Prod. Order Line", ReservEntry."Source Prod. Order Line");
                    if ReservEntry.FindSet() then
                        ConsumosDisponibles."Lot No." := ReservEntry."Lot No.";


                    ConsumosDisponibles."Partida origen" := codPartida;
                    //-265
                    IF ProdOrderComponent.GET(ProdOrderComponent.Status::Released, ItemJnlLine2."Prod. Order No.", ItemJnlLine2."Prod. Order Line No.", ItemJnlLine2."Prod. Order Comp. Line No.") THEN BEGIN
                        ConsumosDisponibles.Position2 := ProdOrderComponent."Position 2";
                        IF EVALUATE(intPos, ProdOrderComponent."Position 2") THEN
                            ConsumosDisponibles.NumPos2 := intPos;
                    END;
                    //+265
                    ConsumosDisponibles.INSERT;
                END ELSE BEGIN
                    ConsumosDisponibles.Quantity += ItemJnlLine2.Quantity;
                    ConsumosDisponibles."Cantidad pendiente" += ItemJnlLine2.Quantity;
                    ConsumosDisponibles.MODIFY;
                END;


                //-xx actualizar tabla componentes y componenetes x OP
                //-254
                //IF PartidaComponentesxOP.GET(codPartida,ItemJnlLine2."Item No.",ItemJnlLine2."Variant Code",ItemJnlLine2."Prod. Order No.") THEN BEGIN
                IF PartidaComponentesxOP.GET(codPartida, ItemJnlLine2."Item No.", ItemJnlLine2."Prod. Order No.", ItemJnlLine2."Prod. Order Line No.", ItemJnlLine2."Prod. Order Comp. Line No.") THEN BEGIN
                    //+254
                    PartidaComponentesxOP."Cantidad preparada" += ItemJnlLine2.Quantity;
                    IF PartidaComponentesxOP."Cantidad preparada" >= PartidaComponentesxOP."Cantidad OP" THEN BEGIN
                        PartidaComponentesxOP.Completado := TRUE;
                        //-228
                        //actualizar línea componente de O.P
                        ProdOrderComponent.RESET;
                        ProdOrderComponent.SETRANGE("Prod. Order No.", ItemJnlLine2."Prod. Order No.");
                        ProdOrderComponent.SETRANGE("Prod. Order Line No.", ItemJnlLine2."Prod. Order Line No.");
                        ProdOrderComponent.SETRANGE("Line No.", ItemJnlLine2."Prod. Order Comp. Line No.");
                        IF ProdOrderComponent.FINDFIRST THEN BEGIN
                            ProdOrderComponent.VALIDATE("Location Code", ItemJnlLineReclasif."New Location Code");
                            ProdOrderComponent.MODIFY;
                        END;
                        //+228
                    END;
                    PartidaComponentesxOP.MODIFY;
                END;

                //marcar componente partida como realizado
                //-254
                //IF PartidaComponentes.GET(NPartida,g_codComponente,g_codVariante) THEN BEGIN
                IF PartidaComponentes.GET(NPartida, g_codComponente) THEN BEGIN
                    //+254
                    PartidaComponentes."Cantidad total preparada" += ItemJnlLine2.Quantity;
                    PartidaComponentes.MODIFY;
                END;

                //+xx

                //-077
                //maracr OP como consumos traspasados
                //ProductionOrder.GET(ProductionOrder.Status::Released,ItemJnlLine2."Prod. Order No.");
                //ProductionOrder."Traspaso consumos" := TRUE;
                //ProductionOrder.MODIFY;
                //+077
                Database.SelectLatestVersion();
                Impresionetiquetas.RESET;
                IF Impresionetiquetas.FINDLAST THEN
                    intMov := Impresionetiquetas."No. impresion" + 1
                ELSE
                    intMov := 1;

                ProductionOrder.GET(ProductionOrder.Status::Released, ItemJnlLine2."Prod. Order No.");
                LotN := ProductionOrder."Lot No.";
                ProdOrderLine.GET(ProdOrderLine.Status::Released, ItemJnlLine2."Prod. Order No.", ItemJnlLine2."Prod. Order Line No.");


                FOR inti := 1 TO ItemJnlLine2."Nº etiquetas a imprimir" DO BEGIN
                    Impresionetiquetas.INIT;
                    Impresionetiquetas."No. impresion" := intMov;
                    intMov += 1;
                    Impresionetiquetas."No. producto" := ItemJnlLine2."Item No.";
                    Impresionetiquetas.Fecha := WORKDATE;
                    Impresionetiquetas.Lote := LotN;
                    //NUEVO FORMATO BARTENDER
                    CompanyInfo.Reset();
                    CompanyInfo.get();
                    if CompanyInfo."Nuevo Formato Bartender" then begin
                        LabelFormat.Reset();
                        if LabelFormat.Get('PREPARACION_PARTIDA') then begin
                            Impresionetiquetas.Formato := 'PREPARACION_PARTIDA';
                            Impresionetiquetas.Printer := LabelFormat.Printer;
                        end;
                    end
                    else begin
                        Impresionetiquetas.Formato := 'PARTIDAS1';
                    end;
                    Impresionetiquetas.Descripcion := ConsumosDisponibles.Description;
                    Impresionetiquetas."User ID" := USERID;
                    Impresionetiquetas.Destino := ProdOrderLine.Description; //<------------ Debe de traer la Descripción del producto de la cabecera de la OP
                    Impresionetiquetas.Variante := ConsumosDisponibles."Variant Code";
                    Impresionetiquetas.OP := ConsumosDisponibles."Prod. Order No.";
                    Impresionetiquetas."Posición OP" := ConsumosDisponibles.Position;
                    Impresionetiquetas."Nº pedido venta" := ConsumosDisponibles."Lot No.";
                    Impresionetiquetas."Código barras" := ConsumosDisponibles."Item No." + '$' + ConsumosDisponibles."Variant Code" + '$' + ConsumosDisponibles."Lot No.";
                    Impresionetiquetas.INSERT;
                END;
            UNTIL ItemJnlLine2.NEXT = 0;
        END;
        //<< ASB271016

        //CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemJnlLineReclasif);
        //Registrar diario de reclasificación
        ItemJnlLineReclasif.RESET;
        ItemJnlLineReclasif.SETRANGE("Journal Template Name", 'TRANSFEREN');
        ItemJnlLineReclasif.SETRANGE("Journal Batch Name", 'GENERICO');

        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJnlLineReclasif);

        COMMIT;


        //REVISAR SI TODOS MARCADOS IMPRESIÓN ETOQUETAS PARTIDA
        blnLineaCompleta := TRUE;
        //-xx actualizar tabla componentes y componenetes x OP
        PartidaComponentesxOP.RESET;
        PartidaComponentesxOP.SETRANGE("Nº Partida", NPartida);
        PartidaComponentesxOP.SETRANGE(Producto, g_codComponente);
        //-254
        //PartidaComponentesxOP.SETRANGE(Variante,g_codVariante);
        //+254
        IF PartidaComponentesxOP.FINDSET THEN BEGIN
            REPEAT
                IF PartidaComponentesxOP.Completado = FALSE THEN
                    blnLineaCompleta := FALSE;
            UNTIL PartidaComponentesxOP.NEXT = 0;
            PartidaComponentes.Completado := blnLineaCompleta;
            PartidaComponentes.MODIFY;
        END;

        // IF blnLineaCompleta THEN BEGIN
        //     //insertar registro Bartender
        //     PartidaOP.RESET;
        //     PartidaOP.SETRANGE("Nº Partida", NPartida);
        //     IF PartidaOP.FINDFIRST THEN BEGIN
        //         REPEAT
        //             ProductionOrder.GET(ProductionOrder.Status::Released, PartidaOP."Prod. Order No.");
        //             ProdOrderLine.GET(ProdOrderLine.Status::Released, PartidaOP."Prod. Order No.", 10000);
        //             Impresionetiquetas.RESET;
        //             IF Impresionetiquetas.FINDLAST THEN
        //                 intMov := Impresionetiquetas."No. impresion" + 1
        //             ELSE
        //                 intMov := 1;
        //             Impresionetiquetas.INIT;
        //             Impresionetiquetas."No. impresion" := intMov;
        //             intMov += 1;
        //             Impresionetiquetas."No. producto" := ProdOrderLine."Item No.";
        //             Impresionetiquetas.Fecha := WORKDATE;
        //             Impresionetiquetas.Lote := ProductionOrder."Lot No.";
        //             Impresionetiquetas.Formato := 'PARTIDAS2';
        //             Impresionetiquetas.Descripcion := ProdOrderLine.Description;
        //             Impresionetiquetas."User ID" := USERID;
        //             Impresionetiquetas.Variante := ProdOrderLine."Variant Code";
        //             Impresionetiquetas.OP := ProductionOrder."No.";
        //             Impresionetiquetas."Nº pedido venta" := ConsumosDisponibles."Lot No.";
        //             Impresionetiquetas."Código barras" := ProdOrderLine."Item No." + '$' + ProdOrderLine."Variant Code" + '$' + ProductionOrder."Lot No.";
        //             Impresionetiquetas.INSERT;
        //         UNTIL PartidaOP.NEXT = 0;
        //     END;
        // END;

        COMMIT;

        //REVISAR SI TODOS LOS DE UNA OP MARCADOS, MARCAR LA OP COMO TRASPASO CONSUMOS.
        //RECORRER POR OP DE LA PARTIDA
        //-253
        blnPartidaCompleta := TRUE;
        //+253
        PartidaOP.RESET;
        PartidaOP.SETRANGE("Nº Partida", NPartida);
        IF PartidaOP.FINDFIRST THEN BEGIN
            REPEAT
                blnLineaCompleta := TRUE;
                PartidaComponentesxOP.RESET;
                PartidaComponentesxOP.SETRANGE("Nº Partida", NPartida);
                PartidaComponentesxOP.SETRANGE(OP, PartidaOP."Prod. Order No.");
                IF PartidaComponentesxOP.FINDSET THEN BEGIN
                    REPEAT
                        IF PartidaComponentesxOP.Completado = FALSE THEN
                            blnLineaCompleta := FALSE;
                    UNTIL PartidaComponentesxOP.NEXT = 0;
                    IF blnLineaCompleta THEN BEGIN
                        //vcc 02.09.25 
                        //la OP completa ya podría estar en estado terminado, no hacer GET, hacer setrange
                        //ProductionOrder.GET(ProductionOrder.Status::Released, PartidaOP."Prod. Order No.");
                        ProductionOrder.reset;
                        ProductionOrder.Setfilter(Status, '%1|%2', ProductionOrder.Status::Released, ProductionOrder.Status::Finished);
                        ProductionOrder.setrange("No.", PartidaOP."Prod. Order No.");
                        if ProductionOrder.FindFirst() then begin
                            ProductionOrder."Traspaso consumos" := TRUE;
                            ProductionOrder.MODIFY;
                        end;
                        //-253
                        //END;
                    END ELSE
                        blnPartidaCompleta := FALSE;
                    //+253
                END;
            UNTIL PartidaOP.NEXT = 0;
            //-253
            IF blnPartidaCompleta THEN BEGIN
                CabPartida.GET(PartidaOP."Nº Partida");
                CabPartida.Completada := TRUE;
                CabPartida.MODIFY;
            END;
            //+253
        END;
    end;
}

