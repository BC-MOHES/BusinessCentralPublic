/// <summary>
/// Page Lin. Propuestas Compra (ID 50164).
/// </summary>
page 50164 "Lin. Propuestas Compra"

{

    Caption = 'Purchase Proposal Lines';
    PageType = ListPart;
    SourceTable = "Purchase Proposal Lines";
    AutoSplitKey = true;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Nº línea"; Rec."Nº línea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Type Line"; Rec."Type Line")
                {
                    ToolTip = 'Specifies the value of the Type Line field';
                    ApplicationArea = All;
                    editable = g_blnEditable;

                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;
                }
                field(Item; Rec.Item)
                {
                    ToolTip = 'Specifies the value of the Item field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;
                }
                field("Variant"; Rec."Variant")
                {
                    ToolTip = 'Specifies the value of the Variant field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        TestField(Rec.Variant);

                        begin
                            CabPropCompra.SetRange(No, Rec.No);
                            if CabPropCompra.FindFirst() then begin
                                if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                    Error(Text001);
                            end;
                        end;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;
                }
                field(UM; Rec.UM)
                {
                    ToolTip = 'Specifies the value of the UM field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;

                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field';
                    ApplicationArea = All;
                    editable = true;

                }
                field("Delivery Date"; Rec."Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Delivery Date field';
                    ApplicationArea = All;
                    editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;
                }
                field(Observaciones; Rec.Observaciones)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                    editable = true;
                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = 'Specifies the value of the Converted field';
                    ApplicationArea = All;
                    editable = true;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ToolTip = 'Specifies the value of the Purchase Order field';
                    ApplicationArea = All;
                    editable = true;
                }
                field("Nº pedido abierto"; Rec."Nº contrato")
                {
                    ToolTip = 'Specifies the value of the Nº pedido abierto field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Confirmado; Rec.Confirmado)
                {
                    ToolTip = 'Specifies the value of the Confirmado field';
                    ApplicationArea = All;
                    editable = true;

                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Editable = g_blnEditable;
                    trigger OnValidate()
                    var
                        CabPropCompra: Record "Purchase Proposal Header";
                        Text001: Label 'You cannot edit value if the proposal has been approved';
                    begin
                        CabPropCompra.SetRange(No, Rec.No);
                        if CabPropCompra.FindFirst() then begin
                            if CabPropCompra.Status = CabPropCompra.Status::Aprobado then
                                Error(Text001);
                        end;
                    end;

                }
            }
        }
    }
    //ACCIONES(BOTONES)
    actions
    {
        area(Processing)
        {
            action("Convertir en pedido")
            {
                ApplicationArea = All;

                trigger OnAction();
                var
                    PurchaseProposalHeader: Record "Purchase Proposal Header";
                    Text001: Label 'You cannot convert a proposal that has not been launched by you into a purchase order.';
                begin
                    // PurchaseProposalHeader.get(Rec.No);
                    // if UserId <> PurchaseProposalHeader."User ID" then
                    //     Error(Text001);
                    ConvertirEnPedidoMultilinea;
                end;
            }
        }
    }
    //VARIABLES GLOBALES
    var
        g_blnEditable: Boolean;
    //TRIGGERS DE LA PÁGINA

    trigger OnOpenPage()
    begin
        g_blnEditable := TRUE;
    end;

    trigger OnAfterGetRecord();
    var
        CabPropuestaCompra: Record "Purchase Proposal Header";
    BEGIN
        CabPropuestaCompra.Reset();
        if CabPropuestaCompra.Get(Rec.No) then begin
            IF (CabPropuestaCompra.Status = CabPropuestaCompra.Status::Rechazado) OR (CabPropuestaCompra.Status = CabPropuestaCompra.Status::Lanzado) OR (CabPropuestaCompra.Status = CabPropuestaCompra.Status::Aprobado) THEN
                g_blnEditable := FALSE
            ELSE
                g_blnEditable := TRUE;
        end;
    END;
    //FUNCIONES DE LA PÁGINA
    /// <summary>
    /// ConvertirEnPedidoMultilinea.
    /// </summary>
    LOCAL procedure ConvertirEnPedidoMultilinea()
    var
        PurchaseProposalHeader: record "Purchase Proposal Header";
        PurchaseProposalLines: record "Purchase Proposal Lines";
        PurchaseOrders: record "Purchase Orders MOEHS";
        recPurchaseLine: record "Purchase Line";
        codPedidoMultilinea: code[20];
        PurchaseHeader: record "Purchase Header";
        intContadorRegistros: integer;
        Item: record Item;
        ItemUnitofMeasure: record "Item Unit of Measure";
        decCantidad: decimal;
        ItemUnitofMeasureCompra: record "Item Unit of Measure";
        PurchaseOrder: Page "Purchase Order";
        CrearPedidoMoehsPage: Page "Crear pedido MOEHS";

        Text001: Label 'No purchase order has been created';

    BEGIN
        //-147
        CurrPage.SETSELECTIONFILTER(PurchaseProposalLines);
        intContadorRegistros := PurchaseProposalLines.COUNT;
        //-155
        //PRIMERO Hacemos los controles
        IF PurchaseProposalLines.FINDFIRST THEN BEGIN
            PurchaseProposalHeader.GET(No);
            PurchaseProposalHeader.TESTFIELD(Status, PurchaseProposalHeader.Status::Aprobado);
            REPEAT
                PurchaseProposalLines.TESTFIELD(Converted, FALSE);
                IF PurchaseProposalLines."Type Line" = PurchaseProposalLines."Type Line"::Item THEN BEGIN
                    Item.GET(PurchaseProposalLines.Item);
                    Item.TESTFIELD(Blocked, FALSE);
                END;
            UNTIL PurchaseProposalLines.NEXT = 0;
        END;
        //+155

        IF PurchaseProposalLines.FINDFIRST THEN BEGIN
            //-155
            //PurchaseProposalHeader.GET(No);
            //PurchaseProposalHeader.TESTFIELD(Status,PurchaseProposalHeader.Status::Aprobado);
            //+155
            REPEAT
                //-155
                //PurchaseProposalLines.TESTFIELD(Converted,FALSE);
                //+155
                //pagPedidoMOEHS.SetDatos(Item,Variant,Quantity,PurchaseProposalHeader.No);
                //pagPedidoMOEHS.RUNMODAL;
                IF PurchaseProposalLines."Type Line" = PurchaseProposalLines."Type Line"::Item THEN BEGIN
                    //-155
                    //(mirar si hay línea colgada)
                    PurchaseOrders.RESET;
                    PurchaseOrders.SETRANGE("Item No.", PurchaseProposalLines.Item);
                    PurchaseOrders.SETRANGE("Variant Code", PurchaseProposalLines.Variant);
                    PurchaseOrders.SETRANGE("Nº propuesta compra", PurchaseProposalHeader.No);
                    PurchaseOrders.SETRANGE("Nº línea propuesta compra", PurchaseProposalLines."Nº línea");
                    IF PurchaseOrders.FINDFIRST THEN
                        PurchaseOrders.DELETE;
                    //+155

                    CLEAR(PurchaseOrders);
                    PurchaseOrders.INIT;
                    //-147
                    //PurchaseOrders."Item No." := PurchaseProposalLines.Item;
                    //+147
                    PurchaseOrders."Document Type" := PurchaseOrders."Document Type"::Order;
                    PurchaseOrders."Variant Code" := PurchaseProposalLines.Variant;
                    //147
                    COMMIT;
                    PurchaseOrders.VALIDATE("Item No.", PurchaseProposalLines.Item);
                    //+147
                    //-158
                    //PurchaseOrders.Quantity := PurchaseProposalLines.Quantity;
                    ItemUnitofMeasure.GET(PurchaseProposalLines.Item, PurchaseProposalLines.UM);
                    Item.GET(PurchaseProposalLines.Item);
                    ItemUnitofMeasureCompra.GET(PurchaseProposalLines.Item, Item."Purch. Unit of Measure");
                    decCantidad := (PurchaseProposalLines.Quantity * ItemUnitofMeasure."Qty. per Unit of Measure") / ItemUnitofMeasureCompra."Qty. per Unit of Measure";
                    PurchaseOrders.Quantity := decCantidad;
                    //+158
                    PurchaseOrders."Nº propuesta compra" := PurchaseProposalHeader.No;
                    PurchaseOrders."Nº línea propuesta compra" := PurchaseProposalLines."Nº línea";
                    //-141
                    PurchaseOrders."Fecha solicitada" := PurchaseProposalLines."Delivery Date";
                    //+141
                    //-147
                    PurchaseOrders."Nº pedido compra" := codPedidoMultilinea;
                    IF intContadorRegistros > 1 THEN
                        PurchaseOrders.Multipedido := TRUE;
                    //+147
                    //-306
                    PurchaseOrders."Location Code" := PurchaseProposalLines."Location Code";
                    //+306
                    PurchaseOrders.INSERT;
                    COMMIT;
                    //PAGE.RUNMODAL(50166, PurchaseOrders);
                    Clear(CrearPedidoMoehsPage);
                    CrearPedidoMoehsPage.SetEditable(true);
                    CrearPedidoMoehsPage.RunModal();
                    COMMIT;
                    recPurchaseLine.RESET;
                    recPurchaseLine.SETRANGE("Document Type", recPurchaseLine."Document Type"::Order);
                    recPurchaseLine.SETRANGE("Nº propuesta compra", PurchaseProposalHeader.No);
                    recPurchaseLine.SETRANGE("Nº lín. propuesta compra", PurchaseProposalLines."Nº línea");
                    IF recPurchaseLine.FINDFIRST THEN BEGIN
                        PurchaseProposalLines."Purchase Order" := recPurchaseLine."Document No.";
                        PurchaseProposalLines.Converted := TRUE;
                        PurchaseProposalLines.MODIFY;
                        //-147
                        codPedidoMultilinea := recPurchaseLine."Document No.";
                        //+147
                    END ELSE
                        MESSAGE(Text001);
                END ELSE BEGIN
                    PurchaseProposalLines.Converted := TRUE;
                    PurchaseProposalLines.MODIFY;
                END;
            UNTIL PurchaseProposalLines.NEXT = 0;
        END;

        IF intContadorRegistros > 1 THEN BEGIN
            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Order);
            PurchaseHeader.SETRANGE("No.", codPedidoMultilinea);
            IF PurchaseHeader.FINDFIRST THEN BEGIN
                PurchaseOrder.LOOKUPMODE(TRUE);
                PurchaseOrder.SETTABLEVIEW(PurchaseHeader);
                PurchaseOrder.RUN;
            END;
        END;

        IF TodoConvertido THEN BEGIN
            PurchaseProposalHeader.GET(No);
            PurchaseProposalHeader.Converted := TRUE;
            PurchaseProposalHeader.Status := PurchaseProposalHeader.Status::Finalizado;
            PurchaseProposalHeader.MODIFY;
        END;
        //+147
    END;

    local procedure TodoConvertido() Returnvalue: boolean
    var
        PurchaseProposalLines: record "Purchase Proposal Lines";
    begin
        COMMIT;
        PurchaseProposalLines.RESET;
        PurchaseProposalLines.SETRANGE(No, No);
        PurchaseProposalLines.SETRANGE(Converted, FALSE);
        EXIT(PurchaseProposalLines.ISEMPTY);
    end;
}
