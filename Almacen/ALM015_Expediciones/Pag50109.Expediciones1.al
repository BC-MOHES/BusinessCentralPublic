/// <summary>
/// Page Expediciones 1 (ID 50109).
/// </summary>
page 50109 "Expediciones 1"
{
    // 270 10.03.21 VCC: Corrección Expediciones Tablets. acces a ficha pedido y depleglable.
    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
    PromotedActionCategories = 'Expeditions Actions';
    Caption = 'EXPEDITIONS';

    layout
    {
        area(content)
        {
            field(NoPedido; NoPedido)
            {
                ApplicationArea = All;
                Caption = 'Order No.';

                trigger OnLookup(var Text: Text): Boolean
                var
                    WhseRqst: Record 5765;
                    SourceDocSelection: Page 5793;
                    SalesHeader: Record 36;
                    Startdate: Date;
                    enddate: Date;
                    PurchaseHeader: Record "Purchase Header";
                begin
                    //-270
                    //XGG Filtro mes -219
                    //Startdate := CALCDATE('-PM', TODAY);
                    //enddate := CALCDATE('1M', TODAY);
                    Startdate := CALCDATE('<-CM>', TODAY);
                    enddate := CALCDATE('<1M>', TODAY);
                    //XGG   +219
                    WhseRqst.RESET;
                    WhseRqst.SETRANGE(Type, WhseRqst.Type::Outbound);
                    WhseRqst.SETRANGE("Document Status", WhseRqst."Document Status"::Released);
                    WhseRqst.SETRANGE("Completely Handled", FALSE);
                    //-219
                    WhseRqst.SETRANGE("Shipment Date", Startdate, enddate);
                    //,('1M',today);
                    //+219
                    SourceDocSelection.LOOKUPMODE(TRUE);
                    SourceDocSelection.SETTABLEVIEW(WhseRqst);
                    IF SourceDocSelection.RUNMODAL <> ACTION::LookupOK THEN
                        EXIT;

                    SourceDocSelection.GetResult(WhseRqst);
                    IF WhseRqst.FINDSET THEN BEGIN
                        if WhseRqst."Source Document" = WhseRqst."Source Document"::"Purchase Return Order" then begin
                            PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::"Return Order");
                            PurchaseHeader.SETRANGE("No.", WhseRqst."Source No.");

                            IF NOT PurchaseHeader.FINDSET THEN
                                ERROR(Text004, NoPedido);
                            TipoDocumento := true;
                        end
                        else begin
                            SalesHeader.SETRANGE("Document Type", SalesHeader."Document Type"::Order);
                            SalesHeader.SETRANGE("No.", WhseRqst."Source No.");
                            IF NOT SalesHeader.FINDSET THEN
                                ERROR(Text001, NoPedido);
                            SalesHeader.TESTFIELD(Status, SalesHeader.Status::Released);
                            TipoDocumento := false;
                        end;

                        NoPedido := WhseRqst."Source No.";
                    END;
                    //+161
                end;

                trigger OnValidate()
                var
                    SalesHeader: Record 36;
                begin
                    WITH SalesHeader DO BEGIN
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
            //     group("F&unctions")
            //     {
            //         Caption = 'F&unctions';
            //         Image = "Action";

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
                    Expediciones1: Page 50109;
                    GetSourceDocOutbound: Codeunit 5752;
                    SalesHeader: Record 36;
                    WarehouseShipLine: Record 7321;
                    Expediciones2: Page 50113; // DTM 20220511. Antes era page 50110 pero se ha tenido que camvbiar a Page 50113 pq la 50110 esta cogida por page "Moehs Manufacturing RC"
                    Expediciones3: Page 50111;
                    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
                    // lcCabPrePacking: Record 50012;
                    GenerarPacking: Boolean;
                    lcCabpacking: Record 50038;
                    WhseShptHeader: Record 7320;
                    PurchaseHeader: Record "Purchase Header";
                begin
                    //ped dev venta
                    if TipoDocumento then begin
                        PurchaseHeader.GET(PurchaseHeader."Document Type"::"Return Order", GetNoPedido);
                        GetSourceDocOutbound.CreateFromPurchaseReturnOrder(PurchaseHeader);
                    end
                    else begin
                        SalesHeader.GET(SalesHeader."Document Type"::Order, GetNoPedido);
                        GetSourceDocOutbound.CreateFromSalesOrderHideDialog(SalesHeader);
                    end;
                    COMMIT;



                    if TipoDocumento then begin
                        WarehouseShipLine.SETCURRENTKEY("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                        WarehouseShipLine.SETRANGE("Source Type", DATABASE::"Purchase Line");
                        WarehouseShipLine.SETRANGE("Source Subtype", PurchaseHeader."Document Type");
                        WarehouseShipLine.SETRANGE("Source No.", PurchaseHeader."No.");
                    end
                    else begin
                        WarehouseShipLine.SETCURRENTKEY("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                        WarehouseShipLine.SETRANGE("Source Type", DATABASE::"Sales Line");
                        WarehouseShipLine.SETRANGE("Source Subtype", SalesHeader."Document Type");
                        WarehouseShipLine.SETRANGE("Source No.", SalesHeader."No.");
                    end;

                    //-270
                    //IF NOT WarehouseShipLine.FINDSET THEN
                    //  ERROR(Text003);
                    IF NOT WarehouseShipLine.FINDSET THEN BEGIN
                        ERROR(STRSUBSTNO(Text001, SalesHeader."No."));
                    END ELSE BEGIN
                        REPEAT
                            WarehouseShipLine.VALIDATE("Qty. to Ship", 0);
                            WarehouseShipLine.MODIFY;
                        UNTIL WarehouseShipLine.NEXT = 0;
                    END;

                    //+270
                    //Revisar si el pedido tiene prepaking y traerlo

                    // DTM 20220517. Se comenta temporalmente porque no tendremos datos de packing. Entonces es para validar todo el proceso de wokflow
                    //lcCabpacking.RESET;
                    //lcCabpacking.SETRANGE(lcCabpacking."Tipo Registro", 0);
                    //lcCabpacking.SETRANGE(lcCabpacking.Envío, WarehouseShipLine."No.");


                    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
                    // IF lcCabpacking.FINDFIRST THEN BEGIN                           
                    // GenerarPacking := FALSE
                    // ELSE BEGIN
                    //  lcCabPrePacking.RESET;
                    //  lcCabPrePacking.SETRANGE(lcCabPrePacking."Tipo Registro",0);
                    //  lcCabPrePacking.SETRANGE(lcCabPrePacking."Nº Pedido",SalesHeader."No.");
                    //  IF lcCabPrePacking.FINDFIRST THEN
                    //    GenerarPacking:=TRUE
                    // END;
                    // IF GenerarPacking THEN BEGIN
                    //   WhseShptHeader.GET(WarehouseShipLine."No.");
                    //   RecuperarPrePacking(WhseShptHeader,SalesHeader."No.");
                    // END;

                    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packin
                    //IF NOT lcCabpacking.FINDFIRST THEN BEGIN
                    //    Error(txtErrorPedidoNoPackingList)
                    //END;

                    //-270
                    //WarehouseShipLine.VALIDATE("Qty. to Ship",0);
                    //WarehouseShipLine.MODIFY;
                    //+270
                    COMMIT;

                    Expediciones2.LOOKUPMODE := TRUE;
                    Expediciones2.SETTABLEVIEW := WarehouseShipLine;
                    // IF Expediciones2.RUNMODAL <> ACTION::LookupOK THEN
                    //     EXIT;
                    Expediciones2.Run()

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
                    SalesHeader: Record 36;
                    SalesOrder: Page 42;
                begin
                    //-270
                    IF NoPedido = '' THEN
                        ERROR(Text002);

                    SalesHeader.SETRANGE("No.", NoPedido);
                    SalesOrder.SETTABLEVIEW(SalesHeader);
                    SalesOrder.LOOKUPMODE := TRUE;
                    SalesOrder.RUNMODAL;
                    //+270
                end;
            }
        }
        // } //End del Group
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF (CloseAction = ACTION::LookupOK) AND (NoPedido = '') THEN
            ERROR(Text002);
    end;

    var
        txtErrorPedidoNoPackingList: Label 'The order does not have a packing list';
        NoPedido: Code[20];
        Text001: Label 'Sales order number %1 does not exist.';
        Text002: Label 'You have not reported the order number.';
        Text003: Label 'The warehouse shipping document could not be created, review order.';
        Text004: Label 'Purchase return order number %1 does not exist.';
        TipoDocumento: Boolean;


    /// <summary>
    /// GetNoPedido.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetNoPedido(): Code[20]
    begin
        EXIT(NoPedido);
    end;

    procedure SetNoPedido(VarNoPedido: Code[20])
    begin
        NoPedido := VarNoPedido;
    end;

    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
    /*
     local procedure RecuperarPrePacking(var WhseShptHeader: Record 7320;var CodPedido: Code[20])
     var
         CabPrepacking: Record "50012";
         LinPrePacking: Record "50013";
         Cabpacking: Record "50038";
         LinPacking: Record "50039";
         MOEHS004: Label 'Se ha generado el packing List';
     begin
         CabPrepacking.RESET;
         CabPrepacking.SETRANGE(CabPrepacking."Tipo Registro",0);
         CabPrepacking.SETRANGE(CabPrepacking."Nº Pedido",CodPedido);
         IF CabPrepacking.FINDFIRST THEN
         BEGIN
           Cabpacking.INIT;
           Cabpacking.TRANSFERFIELDS(CabPrepacking);
           Cabpacking.Envío:=WhseShptHeader."No.";
           Cabpacking.INSERT;

           LinPrePacking.RESET;
           LinPrePacking.SETRANGE(LinPrePacking."Nº Pedido",CodPedido);
           IF LinPrePacking.FINDFIRST THEN
           REPEAT
             LinPacking.INIT;
             LinPacking.TRANSFERFIELDS(LinPrePacking);
             LinPacking.Envío:=WhseShptHeader."No.";
             LinPacking."Nº Linea envío":=LinPrePacking."Nº Linea Prepacking";;
             LinPacking.INSERT;
           UNTIL LinPrePacking.NEXT=0;
         END;
     end;
     */
}

