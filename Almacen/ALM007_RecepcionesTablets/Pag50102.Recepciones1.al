page 50102 "Recepciones 1"
{
    // //XGG 310120 Se añade un boton para poder abrir el pedido y desde allí los documentos del DMS
    // 161 20.03.20  VCC Poder seleccionar pedidos de una lista.
    // 219 09.11.20 VCC Filtro al mostrar pedidos.
    // 221 13.11.20 VCC Corrección llamada a funcion SetSubPage con filtro de Nº de línea.
    // 224 20.11.20 VCC: Corrección Recepciones Tablets, solucionar recepciones con más de una línea y parciales.
    // 297 09.06.21 VCC: Traspaso de campos Inspecion envases, certificado limpieza y comentarios a info lote.
    // 321 29.11.21 VCC: Fecha registro workdate en recepciones tablet.

    Caption = 'RECEPTIONS';
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Card;
    PromotedActionCategories = 'Receptions Actions';
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            field(NoPedido; NoPedido)
            {
                ApplicationArea = All;
                Caption = 'ORDER No.';

                trigger OnLookup(var Text: Text): Boolean
                var
                    WhseRqst: Record 5765;
                    SourceDocSelection: Page 5793;
                    PurchaseHeader: Record 38;
                    SalesHeader: Record "Sales Header";
                begin
                    //-161
                    //XGG Filtro mes -219
                    //Startdate := CALCDATE('-PM', TODAY);
                    //enddate := CALCDATE('1M', TODAY);
                    Startdate := CALCDATE('<-CM>', TODAY);
                    enddate := CALCDATE('<1M>', TODAY);
                    //XGG   +219
                    WhseRqst.RESET;
                    WhseRqst.SETRANGE(Type, WhseRqst.Type::Inbound);
                    WhseRqst.SETRANGE("Document Status", WhseRqst."Document Status"::Released);
                    WhseRqst.SETRANGE("Completely Handled", FALSE);
                    //-219
                    WhseRqst.SETRANGE("Expected Receipt Date", Startdate, enddate);
                    //,('1M',today);
                    //+219
                    SourceDocSelection.LOOKUPMODE(TRUE);
                    SourceDocSelection.SETTABLEVIEW(WhseRqst);
                    IF SourceDocSelection.RUNMODAL <> ACTION::LookupOK THEN
                        EXIT;

                    SourceDocSelection.GetResult(WhseRqst);
                    IF WhseRqst.FINDSET THEN BEGIN
                        //PEDDIDO DEVOLUCIÓN VENTA
                        if WhseRqst."Source Document" = WhseRqst."Source Document"::"Sales Return Order" then begin
                            SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Return Order");
                            SalesHeader.SETRANGE("No.", WhseRqst."Source No.");
                            IF NOT SalesHeader.FINDSET THEN
                                ERROR(Text003, NoPedido);
                            TipoDocumento := true;
                        end
                        else begin
                            //PEDIDO DE COMPRA
                            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Order);
                            PurchaseHeader.SETRANGE("No.", WhseRqst."Source No.");
                            IF NOT PurchaseHeader.FINDSET THEN
                                ERROR(Text001, NoPedido);
                            PurchaseHeader.TESTFIELD(Status, PurchaseHeader.Status::Released);
                            TipoDocumento := false;
                        end;

                        NoPedido := WhseRqst."Source No.";
                    END;
                    //+161
                end;

                trigger OnValidate()
                var
                    PurchaseHeader: Record 38;
                begin
                    IF NoPedido <> '' THEN
                        WITH PurchaseHeader DO BEGIN
                            SETRANGE("Document Type", "Document Type"::Order);
                            SETRANGE("No.", NoPedido);
                            IF NOT FINDSET THEN
                                ERROR(Text001, NoPedido);
                            TESTFIELD(Status, Status::Released);
                        END;
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Aceptar)
            {
                Caption = 'Accept';
                ApplicationArea = All;
                Image = NextSet;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Recepciones1: Page 50102;
                    Recepciones2: Page 50103;
                    Recepciones3: Page 50104;
                    Recepciones4: Page 50105;
                    Recepciones5: Page 50107;
                    GetSourceDocInbound: Codeunit 5751;
                    PurchaseHeader: Record 38;
                    WarehouseReceiptLine: Record 7317;
                    Envases: Integer;
                    Pallets: Integer;
                    InspeccionEnvases: Boolean;
                    CerificadoEnvases: Boolean;
                    ConformeSpecs: Boolean;
                    Comentario: Text;
                    WarehouseReceiptHeader: Record 7316;
                    SalesHeader: Record "Sales Header";
                    ReservEntry: Record "Tracking Specification";
                begin
                    //ped dev venta
                    if TipoDocumento then begin
                        SalesHeader.get(SalesHeader."Document Type"::"Return Order", GetNoPedido);
                        GetSourceDocInbound.CreateFromSalesReturnOrderHideDialog(SalesHeader);
                    end
                    else begin
                        PurchaseHeader.GET(PurchaseHeader."Document Type"::Order, GetNoPedido);
                        GetSourceDocInbound.CreateFromPurchOrderHideDialog(PurchaseHeader);
                    end;
                    COMMIT;

                    if TipoDocumento then begin
                        WarehouseReceiptLine.SETCURRENTKEY("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                        WarehouseReceiptLine.SETRANGE("Source Type", DATABASE::"Sales Line");
                        WarehouseReceiptLine.SETRANGE("Source Subtype", SalesHeader."Document Type");
                        WarehouseReceiptLine.SETRANGE("Source No.", SalesHeader."No.");
                    end
                    else begin
                        WarehouseReceiptLine.SETCURRENTKEY("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                        WarehouseReceiptLine.SETRANGE("Source Type", DATABASE::"Purchase Line");
                        WarehouseReceiptLine.SETRANGE("Source Subtype", PurchaseHeader."Document Type");
                        WarehouseReceiptLine.SETRANGE("Source No.", PurchaseHeader."No.");
                    end;
                    //-224
                    //IF NOT WarehouseReceiptLine.FINDSET THEN
                    //  ERROR(Text001);
                    //WarehouseReceiptLine.VALIDATE("Qty. to Receive",0);
                    //-002
                    //WarehouseReceiptLine."Envases almacenamiento" := 0;
                    //+002
                    //WarehouseReceiptLine.MODIFY;

                    IF NOT WarehouseReceiptLine.FINDSET THEN BEGIN
                        ERROR(STRSUBSTNO(Text001, PurchaseHeader."No."));
                    END ELSE BEGIN
                        REPEAT
                            WarehouseReceiptLine.VALIDATE("Qty. to Receive", 0);
                            WarehouseReceiptLine."Envases almacenamiento" := 0;
                            WarehouseReceiptLine.MODIFY;
                        UNTIL WarehouseReceiptLine.NEXT = 0;
                    END;
                    //+224

                    //-321
                    WarehouseReceiptHeader.GET(WarehouseReceiptLine."No.");
                    WarehouseReceiptHeader."Posting Date" := WORKDATE;
                    WarehouseReceiptHeader."Usuario RFID" := g_codUsario;
                    WarehouseReceiptHeader.MODIFY;
                    //+321

                    COMMIT;


                    Recepciones2.LOOKUPMODE := TRUE;
                    Recepciones2.SETTABLEVIEW := WarehouseReceiptLine;
                    IF Recepciones2.RUNMODAL <> ACTION::LookupOK THEN begin
                        WarehouseReceiptHeader.Delete(true);
                        EXIT;
                    end;

                    Envases := Recepciones2.GetEnvases;
                    Pallets := Recepciones2.GetPallets;
                    //-297
                    InspeccionEnvases := Recepciones2.GetInspeccionEnvases;
                    CerificadoEnvases := Recepciones2.GetCerificadoEnvases;
                    ConformeSpecs := Recepciones2.GetConformeSpecs;
                    Comentario := Recepciones2.GetComentarios;
                    //+297

                    Recepciones3.LOOKUPMODE := TRUE;
                    Recepciones3.SETTABLEVIEW := WarehouseReceiptLine;
                    Recepciones3.SetEnvases(Envases);
                    Recepciones3.SetPallets(Pallets);
                    IF Recepciones3.RUNMODAL <> ACTION::LookupOK THEN begin
                        WarehouseReceiptHeader.Delete(true);
                        EXIT;
                    end;

                    BorrarSeguimiento(SalesHeader."No.");
                    BorrarSeguimiento(PurchaseHeader."No.");
                    COMMIT;

                    Recepciones4.LOOKUPMODE := TRUE;
                    Recepciones4.SETTABLEVIEW := WarehouseReceiptLine;
                    WarehouseReceiptLine.FINDSET;
                    //-221
                    //Recepciones4.SetSubPage(PurchaseHeader."No.",WarehouseReceiptLine."Qty. to Receive (Base)");
                    if TipoDocumento then
                        Recepciones4.SetSubPage2(SalesHeader."No.", WarehouseReceiptLine."Source Line No.", WarehouseReceiptLine."Qty. to Receive (Base)")
                    else
                        Recepciones4.SetSubPage(PurchaseHeader."No.", WarehouseReceiptLine."Source Line No.", WarehouseReceiptLine."Qty. to Receive (Base)");
                    //+221
                    IF Recepciones4.RUNMODAL <> ACTION::LookupOK THEN BEGIN
                        WarehouseReceiptHeader.Delete(true);
                        if TipoDocumento then
                            BorrarSeguimiento2(SalesHeader."No.")
                        else
                            BorrarSeguimiento(PurchaseHeader."No.");
                        EXIT;
                    END;

                    Recepciones5.LOOKUPMODE := TRUE;
                    Recepciones5.SETTABLEVIEW := WarehouseReceiptLine;
                    //Nuevo cálculo de envases según lo puesto en la asignación de lotes
                    //Recepciones5.SetEnvases(Envases);
                    Recepciones5.SetPallets(Pallets);
                    //-297
                    Recepciones5.SetInspeccionEnvases(InspeccionEnvases);
                    Recepciones5.SetCertificadoEnvases(CerificadoEnvases);
                    Recepciones5.SetComentarios(Comentario);
                    //+297
                    IF Recepciones5.RUNMODAL <> ACTION::LookupOK THEN BEGIN
                        WarehouseReceiptHeader.Delete(true);
                        if TipoDocumento then
                            BorrarSeguimiento2(SalesHeader."No.")
                        else
                            BorrarSeguimiento(PurchaseHeader."No.");
                        EXIT;
                    END;
                end;
            }
            action("Abrir Pedido")
            {
                Caption = 'Open Order';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    PurchaseHeader: Record 38;
                    PPOrder: Page 50;
                    SalesHeader: Record "Sales Header";
                    SOrder: Page "Sales Return Order";
                begin
                    //<<XGG 310120
                    IF NoPedido = '' THEN
                        ERROR(Text002);
                    if TipoDocumento then begin
                        SalesHeader.SETRANGE("No.", NoPedido);
                        SOrder.SETTABLEVIEW(SalesHeader);
                        SOrder.LOOKUPMODE := TRUE;
                        SOrder.RUNMODAL;
                    end
                    else begin
                        PurchaseHeader.SETRANGE("No.", NoPedido);
                        PPOrder.SETTABLEVIEW(PurchaseHeader);
                        PPOrder.LOOKUPMODE := TRUE;
                        PPOrder.RUNMODAL;
                    end;
                    //>>XGG 310120
                end;
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF (CloseAction = ACTION::LookupOK) AND (NoPedido = '') THEN
            ERROR(Text002);
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        IntroducirRFID: Page "Introducir RFID";
        UsuarioRFID: Record "Usuarios RFID";
        Text003_RFID: Label 'You are not authorized to receive';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        Text003: Label 'Canceled process';
        Text004: Label 'You must validate yourself as a user';
    begin
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        g_codUsario := ScannerPage.GetUsuario();
                    end;
                    if g_codUsario = '' then begin
                        Error(Text003);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);

                            g_codUsario := UsuarioRFID."User Name";
                        end
                        else
                            Error(Text004);
                    end
                    else begin
                        if g_codUsario = '' then
                            Error(Text004);
                    end;
                end;
            end;
        end;
    end;

    var
        NoPedido: Code[20];
        Text001: Label 'Purchase order number %1 does not exist.';
        Text002: Label 'You have not reported the order number.';
        Text003: Label 'Sales return order number %1 does not exist.';
        Startdate: Date;
        enddate: Date;
        TipoDocumento: Boolean;

        g_codUsario: code[50];

    procedure GetNoPedido(): Code[20]
    begin
        EXIT(NoPedido);
    end;

    local procedure BorrarSeguimiento(NoPedido: Code[20])
    var
        ReservationEntry: Record 337;
    begin
        ReservationEntry.SETCURRENTKEY("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");
        ReservationEntry.SETRANGE("Source ID", NoPedido);
        ReservationEntry.SETRANGE("Source Type", DATABASE::"Purchase Line");
        ReservationEntry.SETRANGE("Source Subtype", 1);
        ReservationEntry.DELETEALL(FALSE);
    end;

    local procedure BorrarSeguimiento2(NoPedido: Code[20])
    var
        ReservationEntry: Record 337;
    begin
        ReservationEntry.SETCURRENTKEY("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");
        ReservationEntry.SETRANGE("Source ID", NoPedido);
        ReservationEntry.SETRANGE("Source Type", DATABASE::"Sales Line");
        ReservationEntry.SETRANGE("Source Subtype", 1);
        ReservationEntry.DELETEALL(FALSE);
    end;
}

