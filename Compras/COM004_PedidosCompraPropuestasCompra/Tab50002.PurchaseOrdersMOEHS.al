/// <summary>
/// Table Purchase Orders (ID 50002).
/// </summary>
table 50002 "Purchase Orders MOEHS"
{
    Caption = 'Purchase Orders';
    DataClassification = ToBeClassified;
    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
            trigger OnValidate()
            begin
                //>> P0012
                g_Item.GET("Item No.");
                IF g_Item."Use Only Approved Manufact" THEN BEGIN
                    g_ItemVendor.SETRANGE("Item No.", "Item No.");
                    g_ItemVendor.SETRANGE(Approved, TRUE);
                    IF NOT g_ItemVendor.FIND('><=') THEN BEGIN
                        ERROR(Text_MOEHS003, "Item No.");
                    END;
                END;
                //<< P0012
                "Item Description" := g_Item.Description;
                //>> [04]:P0014
                IF "Document Type" = "Document Type"::Order THEN
                    //<< [04]:P0014
                    //>> P0001_01
                    CheckContrato;
                //<< P0001_01    
            end;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
            trigger OnValidate()
            begin
                CheckContrato;
            end;
        }
        field(3; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Vendor moehs"."Manufacturer Code" WHERE("Item No." = FIELD("Item No."));
            trigger OnValidate()
            begin
                "Nombre fabricante" := GetNombreFabricante("Manufacturer Code");
            end;

            trigger OnLookup()
            var
                ItemVendor: Record "Item Vendor Moehs";
                MOEHS_Text_002: TextConst ESP = 'Proveedor %1 no está aprobado para producto %2';
                MOEHS_Text_001: TextConst ESP = 'Proveedor Rechazado o Bloqueado';
                RecItem: Record Item;
            begin
                ItemVendor.RESET;
                ItemVendor.SETRANGE("Item No.", "Item No.");
                IF PAGE.RUNMODAL(0, ItemVendor) = ACTION::LookupOK THEN BEGIN
                    if RecItem.get("Item No.") then begin
                        if RecItem."Use Only Approved Manufact" then begin
                            IF NOT ItemVendor.Approved THEN
                                ERROR(MOEHS_Text_002, g_ItemVendor."Vendor No.", g_ItemVendor."Item No.");
                            IF (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::Bloqueado) OR
                                (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::Rechazado) THEN
                                ERROR(MOEHS_Text_001);
                        end;

                        VALIDATE("Manufacturer Code", ItemVendor."Manufacturer Code");
                        IF NOT Relacionado THEN
                            VALIDATE("Buy-from Vendor No.", ItemVendor."Vendor No.");
                        IF (ItemVendor."Manufacturer Status" = ItemVendor."Manufacturer Status"::"Muestras I+D") THEN
                            MESSAGE('%1', FORMAT(ItemVendor."Manufacturer Status"));
                    end;
                END;
            end;
        }
        field(4; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            DataClassification = ToBeClassified;
            TableRelation = "Item Vendor moehs"."Vendor No." WHERE("Item No." = FIELD("Item No."), "Manufacturer Code" = FIELD("Manufacturer Code"));
            trigger OnValidate()
            begin
                //-017
                "Nombre proveedor" := GetVendorName("Buy-from Vendor No.");
                //+017    
            end;
        }
        field(5; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // begin
            //     //>> P0001_01 CheckBlanketPurchOrder;
            //     QuantityAvailable("Outstanding Quantity");
            //     //<< P0001_01
            // end;
        }
        field(7; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DataClassification = ToBeClassified;
        }
        field(8; "Contract No."; Code[20])
        {
            Caption = 'Nº contrato';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Contract Line No."; Integer)
        {
            Caption = 'Nº línea contrato';
            DataClassification = ToBeClassified;
            editable = false;
        }
        field(10; Relacionado; Boolean)
        {
            Caption = 'Relacionado';
            DataClassification = ToBeClassified;
        }
        field(11; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            OptionMembers = Order;
        }
        field(12; "Fecha pedido"; Date)
        {
            Caption = 'Fecha pedido';
            DataClassification = ToBeClassified;
        }
        field(13; "Fecha solicitada"; Date)
        {
            Caption = 'Fecha solicitada';
            DataClassification = ToBeClassified;
        }
        field(14; "Nombre proveedor"; Text[50])
        {
            Caption = 'Nombre proveedor';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Nombre fabricante"; Text[50])
        {
            Caption = 'Nombre fabricante';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Nº propuesta compra"; Code[20])
        {
            Caption = 'Nº propuesta compra';
            DataClassification = ToBeClassified;
        }
        field(17; "Nº línea propuesta compra"; Integer)
        {
            Caption = 'Nº línea propuesta compra';
            DataClassification = ToBeClassified;
        }
        field(18; Observaciones; Text[250])
        {
            Caption = 'Observaciones';
            DataClassification = ToBeClassified;
        }
        field(25; "Nº pedido compra"; Code[20])
        {
            Caption = 'Nº pedido compra';
            DataClassification = ToBeClassified;
        }
        field(26; Multipedido; Boolean)
        {
            Caption = 'Multipedido';
            DataClassification = ToBeClassified;
        }
        field(27; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location WHERE("Use As In-Transit" = filter(false));
        }
        field(28; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;

        }
    }
    keys
    {
        key(PK; "Item No.", "Variant Code", "Manufacturer Code", "Buy-from Vendor No.")
        {
            Clustered = true;
        }
    }

    var
        g_PurchSetup: Record "Purchases & Payables Setup";
        OrderNo: code[20];
        g_TCompany: record Company;
        g_TPurchLine: record "Purchase Line";
        i: Integer;
        g_ContractNo: code[20];
        g_ContractLineNo: integer;
        g_Item: record Item;
        g_ItemVendor: record "Item Vendor moehs";
        g_TPurchHeader: record "Purchase Header";
        ManufacturerMOEHS: record "Manufacturer Moehs";
        Vendor: record Vendor;
        g_pagListaContratos: page "Lista contratos abiertos";
        Text_MOEHS003: Label 'No hay proveedores aprobados para Producto Nº %1';
        Text_MOEHS001: Label 'Se han encontrado contratos abiertos. ¿Desea relacionar el nuevo pedido con alguno de ellos?.';
        Text_MOEHS002: Label 'Se ha generado el pedido nº %1.';
        MOEHS_005: Label 'La cantidad debe ser menor o igual que la cantidad pendiente del Contrato. Cantidad Actual %1 Cantidad Contrato %2.';

    /// <summary>
    /// CheckBlanketPurchOrder.
    /// </summary>
    procedure CheckContrato()
    var
        recLinasContrato: record "Líneas contrato";
    begin

        Relacionado := FALSE;

        recLinasContrato.RESET;
        recLinasContrato.SETRANGE("No.", "Item No.");
        // recLinasContrato.SETRANGE(Cerrado, FALSE);
        recLinasContrato.SetRange(Cerrado, false);
        recLinasContrato.CalcFields("Cerrado Cabecera");
        recLinasContrato.SetRange("Cerrado Cabecera", false);
        IF "Variant Code" <> '' THEN
            recLinasContrato.SETRANGE("Variant Code", "Variant Code");

        IF NOT recLinasContrato.ISEMPTY THEN BEGIN
            IF CONFIRM(Text_MOEHS001, TRUE) THEN BEGIN
                CLEAR(g_pagListaContratos);
                g_pagListaContratos.SETTABLEVIEW(recLinasContrato);
                g_pagListaContratos.LOOKUPMODE(TRUE);
                g_pagListaContratos.EDITABLE(FALSE);
                IF g_pagListaContratos.RUNMODAL = ACTION::LookupOK THEN BEGIN
                    g_pagListaContratos.GETRECORD(recLinasContrato);
                    g_ContractNo := recLinasContrato."Document No.";
                    g_ContractLineNo := recLinasContrato."Line No.";
                    VALIDATE("Manufacturer Code", recLinasContrato."Manufacturer Code");
                    "Buy-from Vendor No." := recLinasContrato."Buy-from Vendor No.";
                    "Nombre proveedor" := GetVendorName("Buy-from Vendor No.");
                    "Nombre fabricante" := GetNombreFabricante("Manufacturer Code");
                    "Outstanding Quantity" := recLinasContrato."Outstanding Quantity";
                    "Contract No." := recLinasContrato."Document No.";
                    "Contract Line No." := recLinasContrato."Line No.";
                    "Variant Code" := recLinasContrato."Variant Code";
                    Relacionado := TRUE;
                END;
            END;
        END;
    end;

    /// <summary>
    /// GetNombreFabricante.
    /// </summary>
    /// <param name="ManufCode">code[20].</param>
    /// <returns>Return value of type Text[50].</returns>
    procedure GetNombreFabricante(ManufCode: code[20]): Text[50]
    begin
        IF ManufacturerMOEHS.GET(ManufCode) THEN
            EXIT(ManufacturerMOEHS.Name)
        ELSE
            EXIT('');
    end;

    /// <summary>
    /// GetVendorName.
    /// </summary>
    /// <param name="VendorNo">code[20].</param>
    /// <returns>Return value of type Text[50].</returns>
    procedure GetVendorName(VendorNo: code[20]): Text[50]
    begin
        //>>[04]:P0014
        IF Vendor.GET(VendorNo) THEN
            EXIT(Vendor.Name)
        ELSE
            EXIT('');
        //<<[04]:P0014
    end;

    /// <summary>
    /// QuantityAvailable.
    /// </summary>
    /// <param name="OutsQty">decimal.</param>
    procedure QuantityAvailable(OutsQty: decimal)
    var

    begin
        //-068
        IF Relacionado THEN
            IF OutsQty < Quantity THEN
                Message(MOEHS_005, Quantity, OutsQty);


        //-147

        if Confirm('¿Desea hacer el pedido con las siguientes especificaciones? \\ Nº Item: %1\\ Variante: %2\\ Location: %3\\ Manufacturer: %4\\ Proveedor: %5\\ Posting Date: %6\\ Quantity: %7', true, "Item No.", "Variant Code", "Location Code", "Nombre fabricante", "Nombre proveedor", "Posting Date", Quantity) then begin
            IF NOT Multipedido THEN BEGIN
                //+147
                IF Relacionado THEN BEGIN

                    IF CreatePurchOrder("Contract No.", "Contract Line No.") THEN BEGIN
                        MESSAGE(Text_MOEHS002, OrderNo);
                        AbrirPedido(OrderNo);
                        EXIT;
                    END ELSE
                        EXIT;

                END ELSE BEGIN
                    IF CreatePurchOrder('', 0) THEN BEGIN
                        MESSAGE(Text_MOEHS002, OrderNo);
                        AbrirPedido(OrderNo);
                    END ELSE
                        EXIT;
                END;
                //-147
            END ELSE BEGIN
                IF Relacionado THEN BEGIN
                    CreatePurchOrder("Contract No.", "Contract Line No.");
                    EXIT;
                END ELSE BEGIN
                    CreatePurchOrder('', 0);
                    EXIT;
                END;
            END;
            //+147
            //+068    
        end;




    end;



    /// <summary>
    /// CreatePurchOrder.
    /// </summary>
    /// <param name="ContratoRelacionado">code[20].</param>
    /// <param name="LinContratoRelacionado">integer.</param>
    /// <returns>Return variable Generado of type Boolean.</returns>
    procedure CreatePurchOrder(ContratoRelacionado: code[20]; LinContratoRelacionado: integer) Generado: Boolean
    var
        l_Vend: Record 23;
        NoSeriesMgt: Codeunit 396;
        l_PurchOrderHeader: Record 38;
        l_PurchOrderLine: Record 39;
        l_NoSeries: Code[10];
        l_Nped: Code[20];
        l_PrepmtMgt: Codeunit 441;
        l_CompInf: Record 79;
        l_Item: Record 27;
        l_VATPostingSetup: Record 325;
        l_GLSetup: Record 98;
        l_ItemTranslation: Record 30;
        ContratoHeader: Record "Cabecera contrato";
        ContratoLine: record "Líneas contrato";
        intLineNo: Integer;
        CosteUnitario: decimal;
        ItemVendorMoehs: Record "Item Vendor Moehs";
    begin
        //-068
        l_Vend.GET("Buy-from Vendor No.");
        l_Vend.CheckBlockedVendOnDocs(l_Vend, FALSE);

        l_Item.GET("Item No.");
        l_Item.TESTFIELD(Blocked, FALSE);
        l_Item.TESTFIELD("Gen. Prod. Posting Group");
        IF l_Item.Type = l_Item.Type::Inventory THEN
            l_Item.TESTFIELD("Inventory Posting Group");
        l_Nped := '';

        //-147
        IF "Nº pedido compra" = '' THEN BEGIN
            //+147

            l_GLSetup.GET;
            g_PurchSetup.GET;
            IF "Document Type" = "Document Type"::Order THEN BEGIN
                g_PurchSetup.TESTFIELD("Order Nos.");
                l_NoSeries := g_PurchSetup."Order Nos.";
                NoSeriesMgt.InitSeries(g_PurchSetup."Order Nos.", l_NoSeries, "Posting Date", l_Nped, l_NoSeries);
            END ELSE BEGIN
                g_PurchSetup.TESTFIELD("Blanket Order Nos.");
                l_NoSeries := g_PurchSetup."Blanket Order Nos.";
                NoSeriesMgt.InitSeries(g_PurchSetup."Blanket Order Nos.", l_NoSeries, "Posting Date", l_Nped, l_NoSeries);
            END;


            l_PurchOrderHeader.INIT;
            l_PurchOrderHeader."Document Type" := l_PurchOrderHeader."Document Type"::Order;
            l_PurchOrderHeader."No. Printed" := 0;
            l_PurchOrderHeader.Status := l_PurchOrderHeader.Status::Open;
            l_PurchOrderHeader."No." := l_Nped;

            IF ContratoHeader.GET("Contract No.") THEN BEGIN
                //l_PurchOrderHeader."Transaction Specification" := ContratoHeader"Transaction Specification";
                //l_PurchOrderHeader."Transport Method" := ContratoHeader."Transport Method";
                //l_PurchOrderHeader."Entry Point" := ContratoHeader."Entry Point";
                //l_PurchOrderHeader.Area := ContratoHeader.Area;
                //l_PurchOrderHeader."Prepmt. Payment Terms Code" := ContratoHeader."Prepmt. Payment Terms Code";
                //l_PurchOrderHeader.VALIDATE("Currency Code", ContratoHeader."Currency Code");
                l_PurchOrderHeader.VALIDATE("Payment Terms Code", ContratoHeader."Payment Terms Code");
                //l_PurchOrderHeader.VALIDATE("Payment Method Code", ContratoHeader."Payment Method Code");
                l_PurchOrderHeader.VALIDATE("Shipment Method Code", ContratoHeader."Shipment Method Code");
                //+001
                //<< [MOEHS080618] Terminos de Pago
            END;
            //<<[04]:P0014

            //>>[05]:P0018
            CosteUnitario := 0;
            IF ContratoLine.GET("Contract No.", "Contract Line No.") THEN BEGIN
                CosteUnitario := ContratoLine."Direct Unit Cost";
            END;
            //<<[05]:P0018

            l_PurchOrderLine.LOCKTABLE;
            l_PurchOrderHeader.INSERT(TRUE);

            l_PurchOrderHeader.VALIDATE("Buy-from Vendor No.", "Buy-from Vendor No.");
            //>> MOEHS151018
            //-001
            //volver a hacer validaciones poqrue se pierden los datos...
            IF ContratoHeader.GET("Contract No.") THEN BEGIN
                l_PurchOrderHeader.VALIDATE("Payment Terms Code", ContratoHeader."Payment Terms Code");
                l_PurchOrderHeader.VALIDATE("Shipment Method Code", ContratoHeader."Shipment Method Code");
            END;
            //+001
            //<< MOEHS151018

            //>>[04]:P0014
            //l_PurchOrderHeader."Order Date" := "Posting Date";
            l_PurchOrderHeader."Order Date" := "Fecha pedido";
            l_PurchOrderHeader."Requested Receipt Date" := "Fecha solicitada";
            //<<[04]:P0014
            IF "Posting Date" <> 0D THEN
                l_PurchOrderHeader."Posting Date" := "Posting Date";
            //-090
            IF l_PurchOrderHeader."Posting Date" = 0D THEN
                l_PurchOrderHeader."Posting Date" := WORKDATE;
            //+090
            l_PurchOrderHeader."Document Date" := "Posting Date";
            l_PurchOrderHeader."Expected Receipt Date" := "Posting Date";
            //-090
            //IF l_PurchOrderHeader."Posting Date" = 0D THEN
            //  l_PurchOrderHeader."Posting Date" := WORKDATE;
            //+090
            //-049
            l_PurchOrderHeader."Nº propuesta compra" := "Nº propuesta compra";
            //l_PurchOrderHeader."Numero de Propuesta" := "Nº propuesta compra";
            //+049
            //-141
            IF "Nº propuesta compra" <> '' THEN BEGIN
                l_PurchOrderHeader."Requested Receipt Date" := "Fecha solicitada";
                l_PurchOrderHeader."Promised Receipt Date" := "Fecha solicitada";
                l_PurchOrderHeader."Expected Receipt Date" := "Fecha solicitada";
                IF Multipedido THEN BEGIN
                    l_PurchOrderHeader."Requested Receipt Date" := 0D;
                    l_PurchOrderHeader."Promised Receipt Date" := 0D;
                    l_PurchOrderHeader."Expected Receipt Date" := 0D;
                END;
            END;
            //+141
            //-072
            IF Observaciones <> '' THEN BEGIN
                l_PurchOrderHeader.SetComentario(Observaciones);
            END;
            //+072
            //-306
            IF "Location Code" <> '' THEN
                l_PurchOrderHeader."Location Code" := "Location Code";
            //+306

            //CAMPO PEDIDO EN HOMOLOGACIÓN
            ItemVendorMoehs.Reset();
            ItemVendorMoehs.SetRange("Vendor No.", "Buy-from Vendor No.");
            ItemVendorMoehs.SetRange("Manufacturer Code", "Manufacturer Code");
            ItemVendorMoehs.SetRange("Item No.", "Item No.");
            if ItemVendorMoehs.FindFirst() then begin
                if ItemVendorMoehs."Manufacturer Status" = ItemVendorMoehs."Manufacturer Status"::"En Homologación" then
                    l_PurchOrderHeader."Pedido en homologación" := true;
            end;
            l_PurchOrderHeader.MODIFY;

            //-147
        END ELSE BEGIN
            l_PurchOrderHeader.GET(l_PurchOrderHeader."Document Type"::Order, "Nº pedido compra");
            l_PurchOrderLine.RESET;
            l_PurchOrderLine.SETRANGE("Document Type", l_PurchOrderHeader."Document Type");
            l_PurchOrderLine.SETRANGE("Document No.", l_PurchOrderHeader."No.");
            IF l_PurchOrderLine.FINDLAST THEN
                intLineNo := l_PurchOrderLine."Line No." + 10000
            ELSE
                intLineNo := 10000;

            //-157
            g_PurchSetup.GET;
            g_PurchSetup.TESTFIELD("Consolidated Company");

            CosteUnitario := 0;
            IF ContratoLine.GET("Contract No.", "Contract Line No.") THEN BEGIN
                CosteUnitario := ContratoLine."Direct Unit Cost";
            END;
            //+157

        END;
        //+147


        l_PurchOrderLine.INIT;
        //-147
        IF "Nº pedido compra" <> '' THEN
            l_PurchOrderLine."Line No." := intLineNo
        ELSE
            //+147
            l_PurchOrderLine."Line No." := 10000;

        l_PurchOrderLine."Document Type" := l_PurchOrderHeader."Document Type";
        l_PurchOrderLine."Document No." := l_PurchOrderHeader."No.";
        l_PurchOrderLine."Buy-from Vendor No." := l_PurchOrderHeader."Buy-from Vendor No.";
        l_PurchOrderLine.Type := l_PurchOrderLine.Type::Item;
        l_PurchOrderLine.INSERT(TRUE);
        l_PurchOrderLine.VALIDATE("No.", "Item No.");
        l_PurchOrderLine.VALIDATE("Variant Code", "Variant Code");
        //-306
        IF "Location Code" <> '' THEN
            l_PurchOrderLine.VALIDATE("Location Code", "Location Code");
        //+306
        l_PurchOrderLine.VALIDATE(Quantity, Quantity);
        //>> [05]:P0018
        //-023
        IF Relacionado THEN
            //+023
            l_PurchOrderLine.VALIDATE("Direct Unit Cost", CosteUnitario);
        //<< [05]:P0018

        l_PurchOrderLine."Nº contrato compra" := Contratorelacionado;
        l_PurchOrderLine."Nº lín. contrato compra" := LinContratoRelacionado;
        //l_PurchOrderLine."Consol. Company":=TRUE;
        l_PurchOrderLine."Manufacturer Code" := "Manufacturer Code";
        //-049
        l_PurchOrderLine."Nº propuesta compra" := "Nº propuesta compra";
        l_PurchOrderLine."Nº lín. propuesta compra" := "Nº línea propuesta compra";
        //+049
        //-147
        IF Multipedido THEN BEGIN
            l_PurchOrderLine."Requested Receipt Date" := "Fecha solicitada";
            l_PurchOrderLine."Promised Receipt Date" := "Fecha solicitada";
            l_PurchOrderLine."Expected Receipt Date" := "Fecha solicitada";
        END;
        //+147

        l_PurchOrderLine.MODIFY;
        IF g_PurchSetup."Default Posting Date" = g_PurchSetup."Default Posting Date"::"No Date" THEN BEGIN
            l_PurchOrderHeader."Posting Date" := 0D;
            l_PurchOrderHeader.MODIFY;
        END;

        COMMIT;
        OrderNo := l_PurchOrderHeader."No.";
        ModifyContrato(l_PurchOrderLine, ContratoRelacionado, LinContratoRelacionado);
        EXIT(TRUE);
        //+068
    end;

    /// <summary>
    /// AbrirPedido.
    /// </summary>
    /// <param name="OrderNo">code[20].</param>
    procedure AbrirPedido(OrderNo: code[20])
    var
        PurchaseHeader: record "Purchase Header";
        PurchaseOrder: page "Purchase Order";

    begin

        PurchaseHeader.RESET;
        PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SETRANGE("No.", OrderNo);
        IF PurchaseHeader.FINDFIRST THEN BEGIN
            PurchaseOrder.LOOKUPMODE(TRUE);
            PurchaseOrder.SETTABLEVIEW(PurchaseHeader);
            PurchaseOrder.RUN;
        END;

    end;

    procedure MensajeAceptar()
    var
    begin

    end;

    LOCAL PROCEDURE ModifyContrato(l_PurchOrderLine: Record 39; codContrato: Code[20]; LinContrato: Integer);
    VAR
        recLineasContrato: Record 50085;
        recCabeceraContrato: Record 50084;
    BEGIN
        IF recLineasContrato.GET(codContrato, LinContrato) THEN BEGIN
            recLineasContrato."Outstanding Quantity" := recLineasContrato."Outstanding Quantity" - l_PurchOrderLine.Quantity;
            IF recLineasContrato."Outstanding Quantity" <= 0 THEN
                recLineasContrato.Cerrado := TRUE;
            recLineasContrato.MODIFY;
        END;
    END;


}
