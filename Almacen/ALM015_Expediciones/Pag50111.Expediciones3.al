
/// <summary>
/// Page Expediciones 3 (ID 50111).
/// </summary>
page 50111 "Expediciones 3"
{
    // 270 10.03.21 VCC: Impresión de report 50052 Albarán MOEHS
    // 302 22.06.21 VCC: Impresió de prepacking en expediciones, dos copias.
    // DTM 20220510 . Se quita toda la comprobacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
    PromotedActionCategories = 'Expeditions Actions';
    Caption = 'Data Validation';
    PageType = Card;
    SourceTable = 7321;
    DeleteAllowed = false;

    layout
    {
        area(content)
        {

            field(PedidoNo; "Source No.")
            {
                Caption = 'Source No.';
                Style = Strong;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            field(FechaRegistro; FechaRegistro)
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = TRUE;
                Caption = 'Registration date';
            }
            repeater(Group)
            {
                field("Line No."; "Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = All;
                }
                field("Source Document"; "Source Document")
                {
                    Caption = 'Source Document';
                    ApplicationArea = All;
                }
                field("Source No."; "Source No.")
                {
                    Caption = 'Source No.';
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    Caption = 'Item No.';
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    Caption = 'Variant Code';
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                }
                field("Qty. to Ship"; "Qty. to Ship")
                {
                    Caption = 'Qty. to Ship';
                    ApplicationArea = All;
                }
                field("Qty. Shipped"; "Qty. Shipped")
                {
                    Caption = 'Qty. Shipped';
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    Caption = 'Qty. Outstanding';
                    ApplicationArea = All;
                }
                field("Due Date"; "Due Date")
                {
                    Caption = 'Due Date';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ApplicationArea = All;
                }
            }
            group(Envio)
            {
                Editable = false;
                field("Código Envío"; g_recCabPakingList.Envío)
                {

                    ApplicationArea = All;
                }
                field("Documento origen"; g_recCabPakingList."Documento origen")
                {

                    ApplicationArea = All;
                }
                field("Nº pedido"; g_recCabPakingList."Nº Pedido")
                {

                    ApplicationArea = All;
                }
                field(Producto; g_recCabPakingList.Producto)
                {

                    ApplicationArea = All;
                }
                field("Descripción"; g_recCabPakingList.Descripción)
                {

                    ApplicationArea = All;
                }
                field("Total Cdad. Pllets"; g_recCabPakingList."Total Cdad. Pallets")
                {

                    ApplicationArea = All;
                }
                field("Total Cdad. Packages"; g_recCabPakingList."Total Cdad. Packages")
                {

                    ApplicationArea = All;
                }
                field("al Peso Neto (Kg)"; g_recCabPakingList."Total Peso Neto (Kg)")
                {

                    ApplicationArea = All;
                }
                field("Total Peso Bruto (Kg)"; g_recCabPakingList."Total Peso Bruto (Kg)")
                {

                    ApplicationArea = All;
                }
                field("Total Vol. Real (m3)"; g_recCabPakingList."Total Vol. Real (m3)")
                {

                    ApplicationArea = All;
                }
                field("Total Vol. Ap. (m3)"""; g_recCabPakingList."Total Vol. Ap. (m3)")
                {

                    ApplicationArea = All;
                }
                field("Fecha Preparación"; g_recCabPakingList."Fecha Preparación")
                {

                    ApplicationArea = All;
                }
                field("Fecha Disponibilidad"; g_recCabPakingList."Fecha Disponibilidad")
                {

                    ApplicationArea = All;
                }
                field(Comentario; g_recCabPakingList.Comment)
                {

                    ApplicationArea = All;
                }
                field(Observaciones; g_recCabPakingList.Commets)
                {

                    ApplicationArea = All;
                }
            }
            group(SubPagina)
            {
                part(Part_SubPagina; 50112)
                {
                    SubPageLink = "Tipo Registro" = CONST("Cab. Packing List"),
                                  "Nº Pedido" = FIELD("Source No."),
                                  Producto = FIELD("Item No.");
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            // group("F&unctions")
            // {
            //     Caption = 'F&unctions';
            //     Image = "Action";
            action("Registrar envío")
            {
                Caption = 'Post Shipment';
                Image = NextSet;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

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
                    lcCabpacking: Record "Lineas Pre-Packing List";
                    WhseShptHeader: Record 7320;
                    ReleaseWhseShptDoc: Codeunit 7310;
                    recWarehouseShipHdr: Record 7320;
                    recCabAlbaran: Record "Cab. Pre-Packing List";
                    recAlbImpresion: Record 110;
                    recCabPakingList: Record "Cab. Pre-Packing List";

                    Packing: Record "Cab. Pre-Packing List";
                    Text001: Label 'Sales must have packing';
                    Text002: Label 'Sales must have Item Type';
                    Text003: Label 'Batch %1 does not have the quality required in Product Type %2';
                    Text004: Label 'Cannot consume batch %1 in the state it is in (%2)';
                    Text005: Label 'Cannot consume batch %1 since the retest date has expired';
                    Text006: Label 'Batch %1 cannot be consumed since it does not have any associated quality';
                    SalesLine: Record "Sales Line";
                    ItemType: Record "Tipo  Producto";
                    ReservEntry: Record 337;
                    InfoLote: Record "Lot No. Information";
                    Calidades: Record "Calidades por lote LIMS";
                    BoolEncontrado: Boolean;
                    BoolDisponible: Boolean;
                    Status: Record "Lot-/ Serial No. Status";
                    AuxText: Text;
                    intaux: Integer;
                    ManufSetup: Record "Manufacturing Setup";
                begin
                    // HACER EL CONTROL PACKING LIST EXISTENTE, LOTES NO CADUCADOS O EN CUARENTENA, CALIDAD DIFERENTE A LA INDICADA.
                    Packing.SetRange(Packing."Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
                    Packing.SetRange("Nº Pedido", Rec."Source No.");
                    if not Packing.FindFirst() then
                        Error(Text001);

                    //PEDIDO DE COMPRA DEBE TENER ITEM TYPE --> CONDICIONARLO A QUE COJA LA ÚNICA LÍNEA QUE HAY
                    //SalesLine.get(SalesLine."Document Type"::Order, Rec."Source No.", 10000);
                    SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                    SalesLine.SetRange("Document No.", Rec."Source No.");
                    if SalesLine.FindFirst() then begin
                        if SalesLine."Item Type" <> '' then begin
                            //MIRA A VER QUE LOS LOTES DEL SEGUIMIENTO SON DE LA CALIDAD QUE TIENE QUE TENER
                            ItemType.SetRange("Item Type", SalesLine."Item Type");
                            ItemType.FindFirst();
                            ReservEntry.SetRange("Item No.", Rec."Item No.");
                            ReservEntry.SetRange("Source ID", Rec."Source No.");
                            ManufSetup.Get();
                            if ReservEntry.FindSet() then begin
                                repeat
                                    //MIRA SI EL LOTE TIENE ACTIVADO EL BOOL DE CONSUMO MANUFACTURING SEGÚN EL ESTADO
                                    InfoLote.SetRange("Item No.", ReservEntry."Item No.");
                                    InfoLote.SetRange("Lot No.", ReservEntry."Lot No.");
                                    InfoLote.SetRange("Variant Code", ReservEntry."Variant Code");
                                    InfoLote.FindFirst();
                                    Status.get(InfoLote.Status);
                                    if InfoLote."Retest Date" < WorkDate() then
                                        Error(Text005, ReservEntry."Lot No.");

                                    if InfoLote.Status <> '2' then
                                        Error(Text004, ReservEntry."Lot No.", Status.Description);


                                    if SalesLine."Item Type" <> '' then begin

                                        //MIRA SI EXISTE LAS CALIDADES
                                        Calidades.SetRange("Item No.", ReservEntry."Item No.");
                                        Calidades.SetRange("Lot No.", ReservEntry."Lot No.");
                                        Calidades.SetRange("Variant Code", ReservEntry."Variant Code");
                                        //Text.DelStr("Item Type", 1, intaux);
                                        if Calidades.FindSet() then begin
                                            intaux := Text.StrLen(ItemType."Item Type");
                                            if intaux <> 0 then
                                                intaux := intaux - 2;
                                            AuxText := Text.DelStr(ItemType."Item Type", 1, intaux);
                                            repeat
                                                if Calidades.Calidad = AuxText then
                                                    BoolEncontrado := true;
                                            until Calidades.Next() = 0;
                                            if BoolEncontrado = false then
                                                Error(Text003, ReservEntry."Lot No.", ItemType."Item Type");
                                        end
                                        else begin
                                            if not ManufSetup."Sin calidades" then
                                                Error(Text006, ReservEntry."Lot No.");
                                        end;
                                    end;

                                until ReservEntry.Next() = 0;
                            end;
                        end;
                    end;


                    // recCabPakingList.RESET;
                    // recCabPakingList.SETRANGE("Tipo Registro", recCabPakingList."Tipo Registro"::"Cab. Packing List");
                    // recCabPakingList.SETRANGE(Envío, "Source No.");
                    // if recCabPakingList.FindFirst() then begin
                    //     recCabPakingList.SetRange("Nº Prepacking", recCabPakingList."Nº Prepacking");
                    // end;
                    // REPORT.RUNMODAL(50038, TRUE, FALSE, recCabPakingList);



                    // recCabPakingList.RESET;
                    // recCabPakingList.SETRANGE("Tipo Registro", recCabPakingList."Tipo Registro"::"Cab. Packing List");
                    // recCabPakingList.SETRANGE(Envío, "Source No.");
                    // REPORT.RUNMODAL(50047, TRUE, FALSE, recCabPakingList);


                    recWarehouseShipHdr.GET("No.");
                    recWarehouseShipHdr."Posting Date" := FechaRegistro;
                    recWarehouseShipHdr.Modify();
                    ReleaseWhseShptDoc.Release(recWarehouseShipHdr);
                    COMMIT;
                    CODEUNIT.RUN(CODEUNIT::"Whse.-Post Shipment", Rec);
                    COMMIT;

                    //impresion
                    recCabAlbaran.RESET;
                    recCabAlbaran.SETRANGE("Nº Pedido", Rec."Source No.");
                    REPORT.RunModal(REPORT::"Albarán MOEHS", true, true, recCabAlbaran);

                    COMMIT;
                    CurrPage.CLOSE;
                end;
            }
            action("Abrir Pedido")
            {
                Caption = 'Open Order';
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    SalesHeader: Record 36;
                    SalesOrder: Page 42;
                begin
                    //-270
                    SalesHeader.SETRANGE("No.", "Source No.");
                    SalesOrder.SETTABLEVIEW(SalesHeader);
                    SalesOrder.LOOKUPMODE := TRUE;
                    SalesOrder.RUNMODAL;
                    //+270
                end;
            }
            // } end del group
        }
    }

    trigger OnAfterGetRecord()
    begin
        g_recCabPakingList.SetRange("Tipo Registro", g_recCabPakingList."Tipo Registro"::"Cab. Packing List");
        g_recCabPakingList.SetRange("Nº Pedido", "Source No.");
        IF g_recCabPakingList.FindFirst() THEN BEGIN
            g_recCabPakingList.CALCFIELDS(g_recCabPakingList."Total Cdad. Pallets", g_recCabPakingList."Total Cdad. Packages",
            g_recCabPakingList."Total Peso Neto (Kg)", g_recCabPakingList."Total Peso Bruto (Kg)",
            g_recCabPakingList."Total Vol. Real (m3)", g_recCabPakingList."Total Vol. Ap. (m3)");
        END;
    end;

    var
        g_recCabPakingList: Record "Cab. Pre-Packing List";
        FechaRegistro: Date;
}

