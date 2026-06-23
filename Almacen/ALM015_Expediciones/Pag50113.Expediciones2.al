
/// <summary>
/// Page Expediciones 2 (ID 50113).
/// </summary>

page 50113 "Expediciones 2"
{
    // 270 10.03.21 VCC: Mejoras circuito expediciones. Mostrar Cdad pendiente.
    /// DTM 20220510 . Se quita toda la comprobnacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
    PromotedActionCategories = 'Acciones Expediciones';
    Caption = 'Línea envío almacén';
    DataCaptionExpression = 'Línea envío almacén';
    PageType = Card;
    SourceTable = 7321;
    InsertAllowed = false;
    DeleteAllowed = false;


    layout
    {
        area(content)
        {
            field("Source No."; "Source No.")
            {
                Caption = 'Source No.';
                Style = Strong;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            field("Qty. Outstanding"; "Qty. Outstanding")
            {
                ApplicationArea = All;
            }
            group("Campos")
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Item No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Description';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Variant Code';
                }
                field("Qty. to Ship"; "Qty. to Ship")
                {
                    ApplicationArea = All;
                    Editable = true;
                    Caption = 'Qty. to Ship';
                }
                field("Sell-to Customer No."; g_recPedidoVenta."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Ship-to Name"; g_recPedidoVenta."Ship-to Name")
                {
                    Caption = 'Ship-to Name';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Shipping Agent Code"; g_recPedidoVenta."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Shipment Date"; g_recPedidoVenta."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    Editable = false;
                    ApplicationArea = All;
                }
                group(Features)
                {
                    Caption = 'Features';
                    Editable = false;
                    //The GridLayout property is only supported on controls of type Grid
                    //GridLayout = Columns;
                    field("Código Producto"; g_recItem."No.")
                    {
                        Caption = 'No.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Descripción"; g_recItem.Description)
                    {
                        Caption = 'Description';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Descripción alias"; g_recItem."Search Description")
                    {
                        Caption = 'Search Description';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Nº CAS"; g_recItem."Nº CAS")
                    {
                        Caption = 'Nº CAS';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Nº REACH."; g_recItem."Nº REACH")
                    {
                        Caption = 'Nº REACH';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Partida arancelaria"; g_recItem."Tariff No.")
                    {
                        Caption = 'Tariff No.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Nº ONU"; g_recItem."Nº ONU")
                    {
                        Caption = 'Nº ONU';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field(ADR; g_recItem.ADR)
                    {
                        Caption = 'ADR';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            //MOEHS UPGRADE
                        end;
                    }
                    field("Descripción ADR"; g_recItem."ADR Description")
                    {

                        ApplicationArea = All;
                    }
                    group("Work Description")
                    {
                        Caption = 'Work Description';
                        Editable = false;
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field(WorkDescription; WorkDescription)
                        {
                            ApplicationArea = Basic, Suite;
                            MultiLine = true;
                            ShowCaption = false;
                            ToolTip = 'Specifies the products or service being offered';
                            Width = 30;
                        }
                    }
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
            // Caption = 'F&unctions';
            // Image = "Action";
            action(Siguiente)
            {
                Caption = 'Next';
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
                    Expediciones2: Page 50113;
                    Expediciones3: Page 50111;
                    /// DTM 20220510 . Se quita toda la comprobnacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
                    // lcCabPrePacking: Record 50012;
                    GenerarPacking: Boolean;
                    lcCabpacking: Record 50038;
                    WhseShptHeader: Record 7320;
                begin
                    IF "Qty. to Ship" = 0 THEN
                        ERROR(Text001);
                    WarehouseShipLine.RESET;
                    WarehouseShipLine.SETRANGE("No.", "No.");
                    WarehouseShipLine.SETRANGE("Line No.", "Line No.");
                    WarehouseShipLine.FINDSET;

                    //Expediciones3.LOOKUPMODE := TRUE;
                    Expediciones3.SETTABLEVIEW := WarehouseShipLine;
                    Expediciones3.RUN();

                    WarehouseShipLine.INIT;
                    CurrPage.CLOSE;
                end;
            }
            action("Abrir Pedido")
            {
                Caption = 'Open Order';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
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
            // } End del group 
        }
    }

    trigger OnAfterGetRecord()
    begin
        //-270 condicionar para evitar error
        IF g_recPedidoVenta.GET(g_recPedidoVenta."Document Type"::Order, "Source No.") THEN;
        IF g_recItem.GET("Item No.") THEN;
        //+270

        //-001
        CLEAR(WorkDescription);
        g_recPedidoVenta.CALCFIELDS("Work Description");
        IF g_recPedidoVenta."Work Description".HASVALUE THEN BEGIN
            g_recPedidoVenta."Work Description".CREATEINSTREAM(Streamin);
            Streamin.READ(WorkDescription);
        END;
        //+001
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF CloseAction = ACTION::LookupOK THEN BEGIN
            //nada
        END ELSE BEGIN
            IF "No." <> '' THEN BEGIN
                VALIDATE("Qty. to Ship", 0);
                MODIFY;
            END;
        END;
    end;

    var
        Envases: Integer;
        Validacion1: Boolean;
        Validacion2: Boolean;
        Validacion3: Boolean;
        Validacion4: Boolean;
        Validacion5: Boolean;
        Validacion6: Boolean;
        Validacion7: Boolean;
        Text001: Label 'You must inform the amount to be sent.';
        g_recPedidoVenta: Record 36;
        g_recItem: Record 27;
        WorkDescription: Text;
        Text: BigText;
        Streamin: InStream;

    /// <summary>
    /// GetEnvases.
    /// </summary>
    /// <returns>Return value of type Integer.</returns>
    procedure GetEnvases(): Integer
    begin
        EXIT(Envases);
    end;

    /// DTM 20220510 . Se quita toda la comprobnacion de PREPacking porque ahora no se hace tal comprobacion. es simplemente packing
    /*
    local procedure RecuperarPrePacking(var WhseShptHeader: Record 7320;var CodPedido: Code[20])
    var
        CabPrepacking: Record 50012;
        LinPrePacking: Record 50013;
        Cabpacking: Record 50038;
        LinPacking: Record 50039;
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

