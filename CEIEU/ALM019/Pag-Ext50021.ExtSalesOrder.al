pageextension 50021 "ExtSalesOrder" extends "Sales Order"
{
    layout
    {
        addafter(Control1900316107)
        {
            part(ImagenCardPart; "Imagen Card Part")
            {
                ApplicationArea = All;
                SubPageLink = "No. pedido" = field("No.");
            }
        }

        //Q15939 -
        addlast(General)
        {
            field("Posting No."; "Posting No.")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the pre-assigned Invoice Posting No.';
                Editable = false;
            }
            //+Q15942 FR
            field("Shipping E-mail"; Rec."Shipping E-mail")
            {
                ApplicationArea = All;
            }
            //-Q15942 FR
            //+Q17181 FIN005
            field("Gastos Aduana Destino (Euros)"; "Gastos Aduana Destino (Euros)")
            {
                ApplicationArea = All;
            }
            field("Importe Seguro (Divisa) New"; "Importe Seguro (Divisa) New")
            {
                ApplicationArea = All;
            }
            field("Importe Flete"; "Importe Flete")
            {
                ApplicationArea = All;
            }
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
            field("Rev. Logistica"; "Rev. Logistica")
            {
                ApplicationArea = All;
            }
            field("Fecha salida almacén"; "Fecha salida almacén")
            {
                ApplicationArea = All;
            }
            field("Fecha/Hora Packing"; "Fecha/Hora Packing")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Status order"; "Status order")
            {
                ApplicationArea = All;
            }
            field(Muestra; Muestra)
            {
                ApplicationArea = All;
            }
            field("PRE-COA"; "PRE-COA")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if "PRE-COA" = true then
                        EditableFechaPreCoa := true
                    else begin
                        EditableFechaPreCoa := false;
                        "Fecha PRE-COA" := 0D;
                    end;
                end;
            }
            field("PRE-DOCS"; "PRE-DOCS")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if "PRE-DOCS" = true then
                        EditableFechaPreDocs := true
                    else begin
                        EditableFechaPreDocs := false;
                        "Fecha PRE-DOCS" := 0D;
                    end;
                end;
            }
            field("Fecha PRE-COA"; "Fecha PRE-COA")
            {
                ApplicationArea = All;
                Editable = EditableFechaPreCoa;
            }
            field("Fecha PRE-DOCS"; "Fecha PRE-DOCS")
            {
                ApplicationArea = All;
                Editable = EditableFechaPreDocs;
            }
            field("Pedido Recogido"; "Pedido Recogido")
            {
                ApplicationArea = All;
            }
            field("Receivable Bank"; "Receivable Bank")
            {
                ApplicationArea = All;
            }
            field("Producto ADR"; "Producto ADR")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("CRM QuoteId"; "CRM QuoteId")
            {
                ApplicationArea = All;
            }
            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
            }
            field("Extended Name"; "Extended Name")
            {
                ApplicationArea = All;
            }



        }
        //Q15939 +
        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        addlast("Shipping and Billing")
        {
            field("Logistics Request Inside"; "Logistics Request Inside")
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            group(ClientRemarks)
            {
                Caption = 'Client Remarks';
                field("Client Remarks"; "Client Remarks")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    MultiLine = true;
                    ShowCaption = false;
                    Editable = false;
                    Visible = true;


                }
            }

            //ALM019 -
            field("Logistic Request"; "Logistic Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            field("Location Request"; "Location Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            field("Laboratoy Request"; "Laboratoy Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            //ALM019 +
            field("Población Incoterm"; "Población Incoterm")
            {
                ApplicationArea = All;
            }
        }

        addfirst(factboxes)
        {
            part("Detalles logística Factbox"; "Detalles logística Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No.");
                Visible = true;
            }
            part("Requerimientos Factbox"; "Requerimientos Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No.");
                Visible = true;
            }
        }
        modify("Sell-to Customer No.")
        {

            trigger OnBeforeValidate()
            var
                Customer: Record Customer;
            begin
                //+Q17181 FIN005
                if Customer.Get(Rec."Sell-to Customer No.") then begin
                    Rec.Validate("Salesperson Code", Customer."Salesperson Code");
                    Rec.Validate("2nd Salesperson Code", Customer."2nd Salesperson Code");
                    Rec.Validate("3rt Salesperson Code", Customer."3rt Salesperson Code");
                end;
                //-Q17181 FIN005
            end;
        }
        modify("Sell-to County")
        {
            Visible = true;
            ApplicationArea = All;
        }
        modify(Control123)
        {
            Visible = true;
        }
        modify("Bill-to County")
        {
            Visible = true;
            ApplicationArea = All;


        }
        modify(Control130)
        {
            Visible = true;
        }
        modify(Control82)
        {
            Visible = true;
        }
        modify(Control297)
        {
            Visible = true;
        }
        modify("Shipment Method Code")
        {
            Visible = true;
            ApplicationArea = All;
        }
        modify("VAT Bus. Posting Group")
        {
            Visible = true;
            ApplicationArea = All;
        }
        movelast("Foreign Trade"; "EU 3-Party Trade")

        addlast("Shipping and Billing")
        {

        }

        modify("Transport Method")
        {
            ApplicationArea = All;
            Visible = true;
            trigger OnAfterValidate()
            var
                SalesLine: Record "Sales Line";
                Text001: Label 'You cannot change the transport method if any order line has already been shipped';
            begin
                SalesLine.SetRange("Document No.", Rec."No.");
                if SalesLine.FindSet() then begin
                    repeat
                        if SalesLine."Quantity Shipped" > 0 then
                            Error(Text001);
                    until SalesLine.next = 0;
                end;
            end;
        }
        movelast("Shipping and Billing"; "Transport Method")

    }
    actions
    {
        modify(Reopen)
        {
            ShortCutKey = 'Ctrl+F8';
        }
        addlast("P&osting")
        {
            action(CreatePrePacking2)
            {
                ApplicationArea = All;
                Caption = 'Create Pre-Packing List';
                Image = ShowList;

                trigger OnAction()
                var
                    // PackingList: Record "Cab. Packing List";
                    // PagPackingList: page "Cab Packing List";
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: page "Cab. Pre-Packing GR List Card";

                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'KG, GR';
                    Text002: Label 'Choose the unit of measurement in which to do the packing:';
                begin
                    // PackingList.Reset();
                    // PackingList.SetRange("Nº Pedido", Rec."No.");
                    // If PackingList.FindFirst() then;
                    // //PagPackingList.SetTableView(PackingList);
                    // Page.Run(Page::"Cab Packing List", PackingList);
                    TESTFIELD(Status, Status::Released);
                    CurrPage.UPDATE(TRUE);

                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin


                        IF CrearPackingList THEN BEGIN
                            //RELLENAR CAMPO FECHA/HORA DE PEDIDO VENTA
                            Rec."Fecha/Hora Packing" := CurrentDateTime;
                            Rec.Modify();
                            CLEAR(TPreCabPackListPAGE);
                            TPreCabPackList.SETRANGE("Tipo Registro", 0);
                            TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                            TPreCabPackList.FINDFIRST;
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(TRUE);
                            TPreCabPackListPAGE.RUN;
                        END;
                    end;

                    if Selected = 2 then begin


                        IF CrearPackingListGR THEN BEGIN
                            //RELLENAR CAMPO FECHA/HORA DE PEDIDO VENTA
                            Rec."Fecha/Hora Packing" := CurrentDateTime;
                            Rec.Modify();
                            CLEAR(TPreCabPackListPAGE);
                            TPreCabPackList.SETRANGE("Tipo Registro", 0);
                            TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                            TPreCabPackList.FINDFIRST;
                            //LLAMAR A PÁGINA DE PACKING EN GRAMOS
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(TRUE);
                            TPreCabPackGRListPAGE.RUN;
                        END;
                    end;
                end;
            }
            action(ShowPrePacking2)
            {
                ApplicationArea = All;
                Caption = 'Show Pre-Packing List';
                Image = PickLines;
                trigger OnAction()
                var
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                    MOEHS001: Label 'Packing List doesn´t exist';
                begin
                    TPreCabPackList.SETRANGE("Tipo Registro", 0);
                    TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                    IF NOT TPreCabPackList.FINDFIRST THEN
                        ERROR(MOEHS001)
                    ELSE BEGIN
                        CLEAR(TPreCabPackListPAGE);
                        TPreCabPackList.SETRANGE("Tipo Registro", 0);
                        TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                        TPreCabPackList.FINDFIRST;

                        if TPreCabPackList."Packing en GR" then begin
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(FALSE);
                            TPreCabPackGRListPAGE.RUN;
                        end
                        else begin
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(FALSE);
                            TPreCabPackListPAGE.RUN;
                        end;
                    END;
                end;
            }
            action(EditPackingList2)
            {
                ApplicationArea = All;
                Caption = 'Edit Pre-Packing List';
                Image = PickLines;

                trigger OnAction()
                var
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                    TPackingList: Record "Cab. Packing List";
                    MOEHS001: Label 'Pre-Packing List doesn´t exist.';
                    MOEHS006: Label 'Packing List already exist to shipment %1';
                    MOEHS007: Label 'You cannot edit a packing if the order invoice has been registered';
                    SalesInvoiceHeader: Record "Sales Invoice Header";
                begin
                    SalesInvoiceHeader.Reset();
                    SalesInvoiceHeader.SetRange("Order No.", "No.");
                    if SalesInvoiceHeader.FindFirst() then
                        Error(MOEHS007);
                    TESTFIELD(Status, Status::Open);
                    TPackingList.SETCURRENTKEY("Nº Pedido");
                    TPackingList.SETRANGE("Nº Pedido", "No.");
                    IF TPackingList.FINDFIRST THEN
                        ERROR(MOEHS006, TPackingList.Envío);
                    TPreCabPackList.SETRANGE("Tipo Registro", 0);
                    TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                    IF NOT TPreCabPackList.FINDFIRST THEN
                        ERROR(MOEHS001)
                    ELSE BEGIN
                        CLEAR(TPreCabPackListPAGE);
                        TPreCabPackList.SETRANGE("Tipo Registro", 0);
                        TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                        TPreCabPackList.FINDFIRST;

                        if TPreCabPackList."Packing en GR" then begin
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(TRUE);
                            //TPreCabPackListPAGE.EnviarMail(TRUE);
                            TPreCabPackGRListPAGE.RUN;
                        end
                        else begin
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(TRUE);
                            //TPreCabPackListPAGE.EnviarMail(TRUE);
                            TPreCabPackListPAGE.RUN;
                        end;
                    END;
                end;
            }
            action("Proformas")
            {
                ApplicationArea = All;
                Image = Invoice;
                RunObject = report "Proforma Invoice";
            }
        }
        addafter("&Print")
        {
            group("Impresión etiquetas")
            {
                action("Etiquetas Sobrepalet")
                {
                    ApplicationArea = All;
                    Image = Print;

                    trigger OnAction()
                    var
                        Cod50000: Codeunit 50000;
                    begin
                        Cod50000.ImpresionEtiquetasTambor(Rec);
                    end;
                }
                action(" Etiquetas ADR Tambor")
                {
                    ApplicationArea = All;
                    Image = Print;

                    trigger OnAction()
                    var
                        Cod50000: Codeunit 50000;
                    begin
                        Cod50000.ImpresionEtiquetasADRTambor(Rec);
                    end;
                }
                action("Etiquetas ADR Pallet")
                {
                    ApplicationArea = All;
                    Image = Print;

                    trigger OnAction()
                    var
                        Cod50000: Codeunit 50000;
                    begin
                        Cod50000.ImpresionEtiquetasADRPallet(Rec);
                    end;
                }
                action("Etiquetas OVERPACK")
                {
                    ApplicationArea = All;
                    Image = Print;

                    trigger OnAction()
                    var
                        Cod50000: Codeunit 50000;
                    begin
                        //Cod50000.ImpresionEtiquetasOverpackInforme(Rec);
                        Cod50000.ImpresionEtiquetasOverpackInformeNew(Rec);
                    end;
                }
                action("Etiquetas QR")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Visible = false;

                    trigger OnAction()
                    var
                        g_recImpresionEtiquetas: Record 50009;
                        Packing: Record "Lineas Pre-Packing List";
                        Packing2: Record "Lineas Pre-Packing List";
                        PackingCab: Record "Cab. Pre-Packing List";
                        TotalPackages: Integer;
                        Contador: Integer;
                        ContadorGeneral: Integer;
                        LinPed: Record "Sales Line";
                        NomProd: Text;
                        CountryRegionName: Record "Country/Region";
                        intMov: Integer;
                        RecItem: Record Item;
                        QRFinal: Text[2048];
                        TotalDrumsLote: Decimal;
                        ChemicalName: Text;
                        NCAS: Code[30];
                        DataConfirmation: Page "Datos QR";
                        InfoLote: Record "Lot No. Information";
                        InfoLote2: Record "Lot No. Information";
                        ItemLedgEntry: Record "Item Ledger Entry";
                        QtyMovProd: Decimal;
                        ManufacturingDateFinal: Date;
                        ExpiryDateFinal: Date;
                        BatchSizeFinal: Decimal;
                        StoConditions: Text[50];
                        CompanyInfo: Record "Company Information";
                        Text001: Label 'Are you sure you want to print the QR labels?';
                        Text002: Label 'Operation cancelled';
                        Text003: Label '%1 labels have been generated successfully';
                    begin


                        // g_recImpresionEtiquetas.INIT;
                        // g_recImpresionEtiquetas."No. impresion" := contador;
                        // g_recImpresionEtiquetas."No. producto" := "Inventory Overview"."Item No.";
                        // g_recImpresionEtiquetas.Fecha := WORKDATE;
                        // g_recImpresionEtiquetas.Lote := "Inventory Overview"."Lot No.";
                        // g_recImpresionEtiquetas.Status := "Inventory Overview"."Status New";
                        // g_recImpresionEtiquetas."No. etiqueta" := FORMAT(Number);
                        // IF WItem.GET("Inventory Overview"."Item No.") THEN
                        //     g_recImpresionEtiquetas.Descripcion := WItem.Description;
                        // g_recImpresionEtiquetas."Total etiquetas" := g_intEtiquetas;
                        // g_recImpresionEtiquetas.Formato := g_txtFormato;
                        // g_recImpresionEtiquetas."User ID" := USERID;
                        // g_recImpresionEtiquetas.Variante := "Inventory Overview"."Variant Code";
                        // "Inventory Overview".CalcFields("Fecha creacion lote New");
                        // g_recImpresionEtiquetas."Mov Date" := "Inventory Overview"."Fecha creacion lote New";
                        // g_recImpresionEtiquetas.INSERT;
                        // contador += 1;
                        //PRODUCTO
                        if Confirm(Text001, false) then begin
                            LinPed.Reset();
                            LinPed.SetRange("Document No.", Rec."No.");
                            if LinPed.FindFirst() then begin

                                RecItem.Reset();
                                RecItem.SetRange("No.", LinPed."No.");
                                if RecItem.FindFirst() then begin
                                    NomProd := RecItem.Tradename;
                                    ChemicalName := RecItem."Chemical Name";
                                    NCAS := RecItem."Nº CAS";
                                    StoConditions := RecItem."Storage Conditions";
                                end;
                            end;
                            ContadorGeneral := 1;
                            PackingCab.Reset();
                            PackingCab.SetRange("Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
                            PackingCab.SetRange("Nº Pedido", Rec."No.");
                            if PackingCab.FindFirst() then begin
                                PackingCab.CalcFields("Total Cdad. Packages");
                                TotalPackages := PackingCab."Total Cdad. Packages";
                            end;

                            Packing.Reset();
                            Packing.SetRange("Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
                            Packing.SetRange("Nº Pedido", Rec."No.");
                            if Packing.FindSet() then begin
                                repeat
                                    Contador := 0;
                                    CompanyInfo.get();
                                    if CompanyInfo."Control QR" then begin
                                        //-->INC0000179
                                        //INFO LOTE
                                        InfoLote.Reset();
                                        InfoLote.Get(Packing.Producto, LinPed."Variant Code", Packing."Nº lote");

                                        //BATCH SIZE
                                        //CAMPO BATCH SIZE
                                        QtyMovProd := 0;
                                        ItemLedgEntry.Reset();
                                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                                        ItemLedgEntry.SetRange("Lot No.", Packing."Nº lote");
                                        ItemLedgEntry.SetRange("Item No.", Packing.Producto);
                                        ItemLedgEntry.SetRange("Variant Code", LinPed."Variant Code");
                                        ItemLedgEntry.SetRange("Location Code", 'MOEHS');
                                        if ItemLedgEntry.FindSet() then begin
                                            repeat
                                                QtyMovProd += ItemLedgEntry.Quantity;
                                            until ItemLedgEntry.Next() = 0;
                                        end;

                                        if QtyMovProd = 0 then begin
                                            InfoLote2.Reset();
                                            InfoLote2.SetRange("Item No.", Packing.Producto);
                                            InfoLote2.SetRange("Variant Code", LinPed."Variant Code");
                                            InfoLote2.SetRange("Lot No.", Packing."Nº lote");
                                            if InfoLote2.FindFirst() then
                                                QtyMovProd := InfoLote2.Quantity;
                                        end;

                                        Clear(DataConfirmation);

                                        DataConfirmation.SetItemInfo(Packing.Producto, LinPed."Variant Code", Packing."Nº lote", InfoLote."Fecha de creación", InfoLote."Retest Date", QtyMovProd);
                                        Commit();
                                        if DataConfirmation.RunModal() = Action::OK then begin
                                            // FechaRetest := DataConfirmation.ChangeDate();
                                            ManufacturingDateFinal := DataConfirmation.GetManufactureDate();
                                            ExpiryDateFinal := DataConfirmation.GetExpiryDate();
                                            BatchSizeFinal := DataConfirmation.GetBatchSize();

                                        end
                                        else
                                            Error(Text002);

                                        //<--INC0000179
                                    end;
                                    repeat
                                        //RECORRIDO PREVIO PARA SACAR CUANTOS ENVASES HAY DE CADA UNO DE LOS LOTES
                                        TotalDrumsLote := 0;
                                        Packing2.Reset();
                                        Packing2.SetRange("Tipo Registro", Packing2."Tipo Registro"::"Cab. Packing List");
                                        Packing2.SetRange("Nº Pedido", Packing."Nº Pedido");
                                        Packing2.SetRange("Nº lote", Packing."Nº lote");
                                        if Packing2.FindSet() then begin
                                            repeat
                                                TotalDrumsLote += Packing2."Cdad. Packages";
                                            until Packing2.Next() = 0;

                                        end;
                                        g_recImpresionEtiquetas.Reset();
                                        IF g_recImpresionEtiquetas.FINDLAST THEN
                                            intMov := g_recImpresionEtiquetas."No. impresion" + 1
                                        ELSE
                                            intMov := 1;
                                        g_recImpresionEtiquetas.INIT;
                                        g_recImpresionEtiquetas."No. impresion" := intMov;
                                        g_recImpresionEtiquetas."No. etiqueta" := format(ContadorGeneral);
                                        g_recImpresionEtiquetas."No. producto" := LinPed."No.";
                                        g_recImpresionEtiquetas.Lote := Packing."Nº lote";
                                        g_recImpresionEtiquetas.Descripcion := NomProd;
                                        g_recImpresionEtiquetas.Fecha := WorkDate();
                                        g_recImpresionEtiquetas.Empresa := Rec."Ship-to Name";
                                        g_recImpresionEtiquetas."Dirección empresa" := Rec."Ship-to Address" + Rec."Ship-to Address 2";
                                        g_recImpresionEtiquetas.Destino := Rec."Ship-to Post Code" + ' - ' + Rec."Ship-to City";
                                        CountryRegionName.SetRange(Code, Rec."Ship-to Country/Region Code");
                                        if CountryRegionName.FindFirst() then begin
                                            g_recImpresionEtiquetas."Dirección envío" := Rec."Ship-to County" + '/' + CountryRegionName.Name;
                                        end;
                                        g_recImpresionEtiquetas."Total etiquetas" := TotalPackages;
                                        //LLAMADA A FUNCIÓN DE GENERACIÓN QR
                                        QRFinal := GenerateQR(Packing, NomProd, LinPed."No.", ChemicalName, NCAS, LinPed."Variant Code", TotalPackages, TotalDrumsLote, ContadorGeneral, RecItem."GTIN Code", LinPed."SSCC Code", ManufacturingDateFinal, ExpiryDateFinal, BatchSizeFinal);
                                        g_recImpresionEtiquetas."QR Code" := QRFinal;
                                        g_recImpresionEtiquetas.Formato := 'EXPEDICIONES_QR';
                                        g_recImpresionEtiquetas.INSERT;
                                        Contador += 1;
                                        ContadorGeneral += 1;
                                    until Contador = Packing."Cdad. Packages";
                                until Packing.Next() = 0;
                                Message(Text003, ContadorGeneral - 1);
                            end;
                        end;

                    end;
                }

                action("Etiquetas Expediciones QR")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'QR Expeditions Labels';

                    trigger OnAction()
                    var
                        g_recImpresionEtiquetas: Record "Etiquetas QR";
                        Packing: Record "Lineas Pre-Packing List";
                        Packing2: Record "Lineas Pre-Packing List";
                        Packing3: Record "Lineas Pre-Packing List";
                        PackingCab: Record "Cab. Pre-Packing List";
                        TotalPackages: Integer;
                        Contador: Integer;
                        ContadorGeneral: Integer;
                        LinPed: Record "Sales Line";
                        NomProd: Text;
                        CountryRegionName: Record "Country/Region";
                        intMov: Integer;
                        RecItem: Record Item;
                        QRFinal: Text[2048];
                        TotalDrumsLote: Decimal;
                        ChemicalName: Text;
                        NCAS: Code[30];
                        DataConfirmation: Page "Datos QR";
                        InfoLote: Record "Lot No. Information";
                        InfoLote2: Record "Lot No. Information";
                        ItemLedgEntry: Record "Item Ledger Entry";
                        QtyMovProd: Decimal;
                        ManufacturingDateFinal: Date;
                        ExpiryDateFinal: Date;
                        BatchSizeFinal: Decimal;
                        CompanyInfo: Record "Company Information";

                        g_recImpresionEtiquetasExtra: Record "Etiquetas QR";
                        NTambor: Integer;
                        ContadorNTambor: Integer;
                        StoConditions: Text[50];
                        Encontrado: Boolean;

                        QREncontradas: Record "Etiquetas QR";

                        Text001: Label 'Are you sure you want to print the QR labels?';
                        Text002: Label 'Operation cancelled';
                        Text003: Label '%1 labels have been generated successfully';
                        Text004: Label 'Lot %1 is not available';
                        Text005: Label 'There is no packing for the order';
                        Text006: Label 'There are already QR label records for this order. Are you sure you want to generate them again?';
                        Text007: Label 'Process cancelled';

                    begin
                        QREncontradas.Reset();
                        QREncontradas.SetRange(NPedido, rec."No.");
                        if QREncontradas.FindFirst() then begin
                            if not Confirm(Text006, false) then begin
                                Error(Text007);
                            end;
                        end;
                        if Confirm(Text001, false) then begin

                            LinPed.Reset();
                            LinPed.SetRange("Document No.", Rec."No.");
                            if LinPed.FindFirst() then begin

                                RecItem.Reset();
                                RecItem.SetRange("No.", LinPed."No.");
                                if RecItem.FindFirst() then begin
                                    NomProd := RecItem.Tradename;
                                    ChemicalName := RecItem."Chemical Name";
                                    NCAS := RecItem."Nº CAS";
                                    StoConditions := RecItem."Storage Conditions";
                                end;
                            end;
                            ContadorGeneral := 1;
                            PackingCab.Reset();
                            PackingCab.SetRange("Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
                            PackingCab.SetRange("Nº Pedido", Rec."No.");
                            if PackingCab.FindFirst() then begin
                                PackingCab.CalcFields("Total Cdad. Packages");
                                TotalPackages := PackingCab."Total Cdad. Packages";
                            end;

                            Packing.Reset();
                            Packing.SetRange("Tipo Registro", Packing."Tipo Registro"::"Cab. Packing List");
                            Packing.SetRange("Nº Pedido", Rec."No.");
                            if Packing.FindSet() then begin
                                repeat
                                    Contador := 0;
                                    CompanyInfo.get();
                                    if CompanyInfo."Control QR" then begin
                                        //-->INC0000179
                                        //INFO LOTE
                                        InfoLote.Reset();
                                        InfoLote.Get(Packing.Producto, LinPed."Variant Code", Packing."Nº lote");

                                        IF InfoLote.Status <> '1' then
                                            Error(Text004, InfoLote."Lot No.");
                                        //BATCH SIZE
                                        //CAMPO BATCH SIZE
                                        QtyMovProd := 0;
                                        ItemLedgEntry.Reset();
                                        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
                                        ItemLedgEntry.SetRange("Lot No.", Packing."Nº lote");
                                        ItemLedgEntry.SetRange("Item No.", Packing.Producto);
                                        ItemLedgEntry.SetRange("Variant Code", LinPed."Variant Code");
                                        ItemLedgEntry.SetRange("Location Code", 'MOEHS');
                                        if ItemLedgEntry.FindSet() then begin
                                            repeat
                                                QtyMovProd += ItemLedgEntry.Quantity;
                                            until ItemLedgEntry.Next() = 0;
                                        end;

                                        if QtyMovProd = 0 then begin
                                            InfoLote2.Reset();
                                            InfoLote2.SetRange("Item No.", Packing.Producto);
                                            InfoLote2.SetRange("Variant Code", LinPed."Variant Code");
                                            InfoLote2.SetRange("Lot No.", Packing."Nº lote");
                                            if InfoLote2.FindFirst() then
                                                QtyMovProd := InfoLote2.Quantity;
                                        end;

                                        Clear(DataConfirmation);

                                        DataConfirmation.SetItemInfo(Packing.Producto, LinPed."Variant Code", Packing."Nº lote", InfoLote."Fecha de creación", InfoLote."Retest Date", QtyMovProd);
                                        Commit();
                                        if DataConfirmation.RunModal() = Action::OK then begin
                                            // FechaRetest := DataConfirmation.ChangeDate();
                                            ManufacturingDateFinal := DataConfirmation.GetManufactureDate();
                                            ExpiryDateFinal := DataConfirmation.GetExpiryDate();
                                            BatchSizeFinal := DataConfirmation.GetBatchSize();

                                        end
                                        else
                                            Error(Text002);

                                        //<--INC0000179
                                    end;
                                    //CÁLCULO DEL NÚMERO DE TAMBOR
                                    NTambor := 0;
                                    ContadorNTambor := 1;
                                    Encontrado := false;
                                    Packing3.Reset();
                                    Packing3.SetRange("Tipo Registro", Packing3."Tipo Registro"::"Cab. Packing List");
                                    Packing3.SetRange("Nº Pedido", Packing."Nº Pedido");
                                    Packing3.SetRange("Nº lote", Packing."Nº lote");
                                    if Packing3.FindSet() then begin
                                        repeat
                                            if Packing3."Nº Linea Prepacking" <> Packing."Nº Linea Prepacking" then begin
                                                NTambor := NTambor + Packing3."Cdad. Packages";
                                            end
                                            else
                                                Encontrado := true;

                                        until (Packing3.Next() = 0) or (Encontrado);
                                    end;
                                    repeat
                                        //RECORRIDO PREVIO PARA SACAR CUANTOS ENVASES HAY DE CADA UNO DE LOS LOTES
                                        TotalDrumsLote := 0;
                                        Packing2.Reset();
                                        Packing2.SetRange("Tipo Registro", Packing2."Tipo Registro"::"Cab. Packing List");
                                        Packing2.SetRange("Nº Pedido", Packing."Nº Pedido");
                                        Packing2.SetRange("Nº lote", Packing."Nº lote");
                                        if Packing2.FindSet() then begin
                                            repeat
                                                TotalDrumsLote += Packing2."Cdad. Packages";
                                            until Packing2.Next() = 0;
                                        end;
                                        g_recImpresionEtiquetas.Reset();
                                        IF g_recImpresionEtiquetas.FINDLAST THEN
                                            intMov := g_recImpresionEtiquetas."No. impresion" + 1
                                        ELSE
                                            intMov := 1;
                                        g_recImpresionEtiquetas.INIT;
                                        g_recImpresionEtiquetas."No. impresion" := intMov;
                                        g_recImpresionEtiquetas."No. etiqueta" := format(ContadorGeneral);
                                        g_recImpresionEtiquetas."No. producto" := LinPed."No.";
                                        g_recImpresionEtiquetas.Lote := Packing."Nº lote" + ' (' + format(NTambor + ContadorNTambor) + ')';
                                        g_recImpresionEtiquetas.Descripcion := NomProd;
                                        g_recImpresionEtiquetas.Fecha := WorkDate();
                                        g_recImpresionEtiquetas.Empresa := Rec."Ship-to Name";
                                        g_recImpresionEtiquetas."Dirección empresa" := Rec."Ship-to Address" + ' ' + Rec."Ship-to Address 2";
                                        g_recImpresionEtiquetas.Destino := Rec."Ship-to Post Code" + ' - ' + Rec."Ship-to City";
                                        CountryRegionName.SetRange(Code, Rec."Ship-to Country/Region Code");
                                        if CountryRegionName.FindFirst() then begin
                                            g_recImpresionEtiquetas."Dirección envío" := Rec."Ship-to County" + '/' + CountryRegionName.Name;
                                        end;
                                        g_recImpresionEtiquetas."Total etiquetas" := TotalPackages;
                                        //LLAMADA A FUNCIÓN DE GENERACIÓN CAMPOS QR
                                        QRFinal := GenerateQRFields(Packing, NomProd, LinPed."No.", ChemicalName, NCAS, LinPed."Variant Code", TotalPackages, TotalDrumsLote, ContadorGeneral, RecItem."GTIN Code", LinPed."SSCC Code", g_recImpresionEtiquetas, ManufacturingDateFinal, ExpiryDateFinal, BatchSizeFinal);

                                        g_recImpresionEtiquetas.Formato := 'EXPEDICIONES_QR';
                                        //RELLENAR CAMPOS CLIENT REMARKS, LAB COMMENTS Y NPEDIDO
                                        g_recImpresionEtiquetas.NPedido := Rec."No.";
                                        g_recImpresionEtiquetas."Client Remarks" := Rec."Client Remarks";
                                        g_recImpresionEtiquetas."Lab Comments" := InfoLote2."Lab Comments";
                                        g_recImpresionEtiquetas."Storage Conditions" := StoConditions;
                                        g_recImpresionEtiquetas."Registration Number" := CompanyInfo."Registration Number";
                                        g_recImpresionEtiquetas.INSERT;
                                        Contador += 1;
                                        ContadorGeneral += 1;
                                        ContadorNTambor += 1;
                                    until Contador = Packing."Cdad. Packages";
                                until Packing.Next() = 0;

                                Message(Text003, ContadorGeneral - 1);




                            end
                            else begin
                                Error(Text005);
                            end;
                        end;

                    end;
                }
                action("Etiquetas LIMS liberación PA")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'LIMS PA Release Labels';


                    trigger OnAction()
                    var
                        Cod50000: Codeunit 50000;
                        EtiquetasLimsPendientes: Page 50037;
                        SalesLine: Record "Sales Line";
                        CompanyInfo: Record "Company Information";
                        Title: Text[100];
                        ReservaLote: Record 337;
                        ReservaLote2: Record 336;
                        TabEti: Record 50030;
                        LotesFinales: Code[2048];
                        ControlLote: Boolean;
                        AuxText: Text;
                        intaux: Integer;

                        Text001: Label 'No lot has been assigned to the order';
                        TitleGeneral: Text;
                        VarDate: Text;
                    begin
                        //Cod50000.ImpresionEtiquetasOverpackInforme(Rec);
                        //Cod50000.ImpresionEtiquetasOverpackInformeNew(Rec);
                        TitleGeneral := 'Liberacion Producto acabado';
                        CompanyInfo.get();
                        SalesLine.Reset();
                        if SalesLine.get(SalesLine."Document Type"::Order, Rec."No.", 10000) then begin
                            if Rec."Ship-to Country/Region Code" = 'IN' then
                                VarDate := 'Exp*'
                            else
                                VarDate := 'Re*';

                            //QUE LA CALIDAD SEA LA MISMA EN EL PEDIDO Y EN LAS ETIQUETAS
                            intaux := Text.StrLen(SalesLine."Item Type");
                            if intaux <> 0 then
                                intaux := intaux - 2;
                            AuxText := Text.DelStr(SalesLine."Item Type", 1, intaux);


                            //MIRAR TABLA 337 SI EL PEDIDO AÚN NO ESTÁ REGISTRADO - MIRAR TABLA 336 SI EL PEDIDO ESTÁ REGISTRADO
                            //LLAMAR A LA FUNCIÓN QUE ACTUALIZA LAS ETIQUETAS POR CADA UNO DE LOS LOTES QUE EXISTE

                            if SalesLine."Quantity Shipped" = 0 then begin
                                ControlLote := false;
                                ReservaLote.Reset();
                                ReservaLote.SetRange("Source ID", Rec."No.");
                                //ReservaLote.SetRange("Source Ref. No.", 10000);


                                if ReservaLote.FindSet() then begin
                                    repeat
                                        ActualizarEtiquetasLiberacion(SalesLine."No.", ReservaLote."Lot No.", CompanyInfo."Alias LIMS", TitleGeneral, AuxText);
                                        if not ControlLote then begin
                                            LotesFinales := ReservaLote."Lot No.";
                                            ControlLote := true;
                                        end
                                        else
                                            LotesFinales := LotesFinales + '|' + ReservaLote."Lot No.";
                                    until ReservaLote.Next() = 0;
                                end
                                else begin
                                    Error(Text001);
                                end;
                            end
                            else begin
                                ControlLote := false;
                                ReservaLote2.Reset();
                                ReservaLote2.SetRange("Source ID", Rec."No.");
                                //ReservaLote.SetRange("Source Ref. No.", 10000);


                                if ReservaLote2.FindSet() then begin
                                    repeat
                                        ActualizarEtiquetasLiberacion(SalesLine."No.", ReservaLote2."Lot No.", CompanyInfo."Alias LIMS", TitleGeneral, AuxText);
                                        if not ControlLote then begin
                                            LotesFinales := ReservaLote2."Lot No.";
                                            ControlLote := true;
                                        end
                                        else
                                            LotesFinales := LotesFinales + '|' + ReservaLote2."Lot No.";
                                    until ReservaLote2.Next() = 0;
                                end
                                else begin
                                    Error(Text001);
                                end;
                            end;
                            //ACTUALIZAR ETIQUETAS LIBERACIÓN LIMS
                            //ActualizarEtiquetasLiberacion(SalesLine."No.", LotesFinales, CompanyInfo."Alias LIMS", TitleGeneral, AuxText);
                            TabEti.Reset();
                            TabEti.SetRange(MATCODE, SalesLine."No.");
                            TabEti.SetFilter(BATCHNO, LotesFinales);
                            TabEti.SetFilter(DEPT, CompanyInfo."Alias LIMS" + '*');
                            TabEti.SetRange(PRINTED, 'NO');
                            // TabEti.SetRange(TITLE, Title);
                            TabEti.SetFilter(TITLE, '*' + TitleGeneral + '*');
                            TabEti.SetFilter(BSR_CONTAINERS, AuxText + '*');
                            TabEti.SetFilter(RETEST_OR_EXP_DATE_FIELD, VarDate);
                            EtiquetasLimsPendientes.SetTableView(TabEti);
                            EtiquetasLimsPendientes.setPedido(Rec."No.");
                            Commit();
                            EtiquetasLimsPendientes.RunModal();


                        end;

                    end;
                }
                action("Etiquetas Frases H y P")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'H and P Phrases Labels';
                    // Visible = false;


                    trigger OnAction()
                    var
                        LinPed: Record "Sales Line";
                        Text001: Label 'Would you like to print the H and P phrase labels?';
                    begin
                        //GENERAR ETIQUETAS DE FRASES H Y P DEPENDIENDO DEL PRODUCTO Y PAÍS DE ORIGEN - RELLENAR TABLA DE ETIQUETAS ECOLOGIA Y VER FUNCIONAMIENTO
                        //AQUI SOLO COGEMOS EL Nº DE PRODUCTO Y PAÍS DESTINO
                        if Confirm(Text001, false) then begin

                            LinPed.Reset();
                            LinPed.SetRange("Document No.", Rec."No.");
                            if LinPed.FindFirst() then begin
                                GenerarEtiquetasFrasesEcologia(LinPed."No.", Rec."Sell-to Country/Region Code");

                            end;
                        end;

                    end;
                }
            }
        }

        addlast(Processing)
        {

            action(HacerFoto)
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Take photo';
                Image = Camera;

                trigger OnAction()
                var
                    Camara: page CameraJS;
                begin
                    Camara.SetNoPedido(Rec."No.");
                    Camara.SetTipoPedido(0);
                    Commit();
                    Camara.RunModal();
                end;
            }
            // ----->
            // XGG250226 - Añadir botón para recualcular el campo "Envío Completado"

            action(RecalcCompleteShipped)
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Recalcular Estado Envío';
                Image = Recalculate;

                trigger OnAction()
                var
                    SalesLine: Record "Sales Line";
                begin
                    // Recalcula campo de cada linea
                    SalesLine.Reset();
                    SalesLine.SetRange("Document Type", Rec."Document Type");
                    SalesLine.SetRange("Document No.", Rec."No.");
                    If SalesLine.FindSet(true) then
                        repeat
                            if SalesLine."Quantity Shipped" < SalesLine.Quantity then
                                SalesLine."Completely Shipped" := false
                            else
                                SalesLine."Completely Shipped" := true;
                            SalesLine.Modify(true);
                        until SalesLine.Next() = 0;

                    //Recalcula Campo en la cabecera
                    rec.CalcFields("Completely Shipped");

                    Message('El estado de "Envío Compeltado" se recalculado ');
                end;
            }

            // XGG250226
            // <-------

            //ALM019 -
            action("Get Shipment Specific. Text")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Get Shipment Specific. Text';
                Image = GetActionMessages;

                trigger OnAction()
                var
                    ShipmentsSpecifications: Record "Shipments Specifications";
                    SalesLine: Record "Sales Line";
                    RequerimientosFactbox: Record "Editar factbox requerimientos";
                    Text001: Label 'The requirements texts could be replaced. Do you want to continue?';
                    Text002: Label 'The order must have at least one line with a product';
                begin
                    if Confirm(Text001) then begin
                        SalesLine.Reset();
                        SalesLine.SetRange("Document Type", Rec."Document Type");
                        SalesLine.SetRange("Document No.", Rec."No.");
                        if SalesLine.FindFirst() then begin
                            SalesLine.TestField(SalesLine."No.");
                        end else
                            Error(Text002);

                        ShipmentsSpecifications.Reset();
                        ShipmentsSpecifications.SetRange("Item No.", SalesLine."No.");
                        ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        if ShipmentsSpecifications.FindFirst() then begin
                            Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                            Rec."Location Request" := ShipmentsSpecifications."Location Request";
                            Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                            Rec."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                            Rec.Modify();
                            IF RequerimientosFactbox.GET("Document Type", "No.") THEN BEGIN
                                RequerimientosFactbox."Warehouse Req New" := ShipmentsSpecifications."Location Request";
                                RequerimientosFactbox."Logistics Req New" := ShipmentsSpecifications."Logistic Request";
                                RequerimientosFactbox."QC Req New" := ShipmentsSpecifications."Laboratory Request";
                                RequerimientosFactbox."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                                RequerimientosFactbox.Modify();
                            end;
                            exit;
                        end;

                        // ShipmentsSpecifications.Reset();
                        // ShipmentsSpecifications.SetRange("Item No.", SalesLine."No.");
                        // ShipmentsSpecifications.SetFilter("Customer No.", '<>%1', Rec."Sell-to Customer No.");
                        // if ShipmentsSpecifications.FindFirst() then begin
                        //     Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                        //     Rec."Location Request" := ShipmentsSpecifications."Location Request";
                        //     Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                        //     Rec.Modify();
                        //     exit;
                        // end;

                        ShipmentsSpecifications.Reset();
                        ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        //ShipmentsSpecifications.SetFilter("Item No.", '<>%1', SalesLine."No.");
                        ShipmentsSpecifications.SetRange("Item No.", '');
                        if ShipmentsSpecifications.FindFirst() then begin
                            Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                            Rec."Location Request" := ShipmentsSpecifications."Location Request";
                            Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                            Rec."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                            Rec.Modify();
                            IF RequerimientosFactbox.GET("Document Type", "No.") THEN BEGIN
                                RequerimientosFactbox."Warehouse Req New" := ShipmentsSpecifications."Location Request";
                                RequerimientosFactbox."Logistics Req New" := ShipmentsSpecifications."Logistic Request";
                                RequerimientosFactbox."QC Req New" := ShipmentsSpecifications."Laboratory Request";
                                RequerimientosFactbox."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                                RequerimientosFactbox.Modify();
                            end;
                            exit;
                        end;

                    end;
                end;
            }
            //ALM019 +
        }
        addlast(Reporting)
        {
            action("Instrucciones transitario")
            {
                ApplicationArea = All;
                Caption = 'Instrucciones Transitario';
                Image = Print;
                trigger OnAction()
                var
                    InstrTrans: Report "Transport Instructions MOEHS";
                    SalesOrder: record "Sales Header";
                    Packing: Record "Cab. Pre-Packing List";
                begin

                    Packing.Reset();
                    Packing.SetRange("Nº Pedido", "No.");
                    Commit();
                    REPORT.RunModal(REPORT::"Transport Instructions MOEHS", true, true, Packing);

                end;
            }
            action("Albarán Moehs")
            {
                ApplicationArea = All;
                Caption = 'Albarán Moehs';
                Image = Print;
                trigger OnAction()
                var
                    InstrTrans: Report "Albarán MOEHS";
                    SalesOrder: record "Sales Header";
                    Packing: Record "Cab. Pre-Packing List";
                begin
                    Packing.Reset();
                    Packing.SetRange("Nº Pedido", "No.");
                    Commit();
                    REPORT.RunModal(REPORT::"Albarán MOEHS", true, true, Packing);
                end;
            }
            action("Info Shippings")
            {
                ApplicationArea = All;
                Caption = 'Info Shippings';
                Image = Print;
                trigger OnAction()
                var
                    InstrTrans: Report "INFO SHIPPINGS MOEHS";
                    SalesOrder: record "Sales Header";
                    Packing: Record "Cab. Pre-Packing List";
                begin
                    Packing.Reset();
                    Packing.SetRange("Nº Pedido", "No.");
                    Commit();
                    REPORT.Run(REPORT::"INFO SHIPPINGS MOEHS", true, true, Packing);
                end;
            }

            action("Imprimir proforma")
            {
                Image = Print;
                ApplicationArea = All;
                Caption = 'Print Proforma';

                trigger OnAction();
                begin
                    Commit();
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Proforma Invoice Order", true, true, Rec);
                    Rec.Reset();
                end;

            }

        }
        addlast("&Print")
        {
            //Q15944 -
            action(PrintRelatedDoc)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Print Related Documents';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Print all related documents, such as; Sales Order, Packing list; Posted Sales Shipment, Posted Sales Invoice.';
                Promoted = true;
                PromotedCategory = Category11;

                trigger OnAction()
                var
                    MoehsMgt: Codeunit "Moehs Mgt.";

                begin
                    MoehsMgt.SalesPrintRelatedDocuments(Rec.RecordId);
                end;
            }
            //Q15944 +

        }
        addlast("F&unctions")
        {
            //+Q15942 FR
            action(SendShippingDocuments)
            {
                ApplicationArea = All;
                Caption = 'Send Shipping Documents';
                Image = SendEmailPDF;
                Promoted = true;

                trigger OnAction()
                var
                    MoehsMgt: Codeunit "Moehs Mgt.";
                begin
                    MoehsMgt.SendEmailToShippingContact(Rec);
                end;
            }
            //-Q15942 FR

            //Q17184 -
            // action(CreatePackingList)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Create Packing List';
            //     Image = ItemRegisters;

            //     trigger OnAction()
            //     var
            //         MoehsMgt: Codeunit "Moehs Mgt.";
            //     begin
            //         Rec.TestField(Status, Rec.Status::Released);
            //         MoehsMgt.CheckItemLotMandatory(Rec."Document Type".AsInteger(), Rec."No.");
            //         MoehsMgt.CreatePackingHdr(Rec."Document Type".AsInteger(), Rec."No.");
            //     end;
            // }
            action(CreatePrePacking)
            {
                ApplicationArea = All;
                Caption = 'Create Pre-Packing List';
                Image = ShowList;

                trigger OnAction()
                var
                    // PackingList: Record "Cab. Packing List";
                    // PagPackingList: page "Cab Packing List";
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: page "Cab. Pre-Packing List Card";

                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'KG, GR';
                    Text002: Label 'Escoge la unidad de medida en la que hacer el packing:';
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                begin
                    TESTFIELD(Status, Status::Released);
                    CurrPage.UPDATE(TRUE);

                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin


                        IF CrearPackingList THEN BEGIN
                            //RELLENAR CAMPO FECHA/HORA DE PEDIDO VENTA
                            Rec."Fecha/Hora Packing" := CurrentDateTime;
                            Rec.Modify();
                            CLEAR(TPreCabPackListPAGE);
                            TPreCabPackList.SETRANGE("Tipo Registro", 0);
                            TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                            TPreCabPackList.FINDFIRST;
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(TRUE);
                            TPreCabPackListPAGE.RUN;
                        END;
                    end;

                    if Selected = 2 then begin


                        IF CrearPackingListGR THEN BEGIN
                            //RELLENAR CAMPO FECHA/HORA DE PEDIDO VENTA
                            Rec."Fecha/Hora Packing" := CurrentDateTime;
                            Rec.Modify();
                            CLEAR(TPreCabPackListPAGE);
                            TPreCabPackList.SETRANGE("Tipo Registro", 0);
                            TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                            TPreCabPackList.FINDFIRST;
                            //LLAMAR A PÁGINA DE PACKING EN GRAMOS
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(TRUE);
                            TPreCabPackGRListPAGE.RUN;
                        END;
                    end;
                end;
            }
            action(ShowPrePacking)
            {
                ApplicationArea = All;
                Caption = 'Show Pre-Packing List';
                Image = PickLines;
                trigger OnAction()
                var
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                    MOEHS001: Label 'Packing List doesn´t exist';
                begin
                    TPreCabPackList.SETRANGE("Tipo Registro", 0);
                    TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                    IF NOT TPreCabPackList.FINDFIRST THEN
                        ERROR(MOEHS001)
                    ELSE BEGIN
                        CLEAR(TPreCabPackListPAGE);
                        TPreCabPackList.SETRANGE("Tipo Registro", 0);
                        TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                        TPreCabPackList.FINDFIRST;

                        if TPreCabPackList."Packing en GR" then begin
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(FALSE);
                            TPreCabPackGRListPAGE.RUN;
                        end
                        else begin
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(FALSE);
                            TPreCabPackListPAGE.RUN;
                        end;
                    END;
                end;
            }
            action(EditPackingList)
            {
                ApplicationArea = All;
                Caption = 'Edit Pre-Packing List';
                Image = PickLines;

                trigger OnAction()
                var
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                    TPackingList: Record "Cab. Packing List";
                    MOEHS001: Label 'Pre-Packing List doesn´t exist.';
                    MOEHS006: Label 'Packing List already exist to shipment %1';
                    MOEHS007: Label 'You cannot edit a packing if the order invoice has been registered';
                    SalesInvoiceHeader: Record "Sales Invoice Header";
                begin
                    SalesInvoiceHeader.Reset();
                    SalesInvoiceHeader.SetRange("Order No.", "No.");
                    if SalesInvoiceHeader.FindFirst() then
                        Error(MOEHS007);
                    TESTFIELD(Status, Status::Open);
                    TPackingList.SETCURRENTKEY("Nº Pedido");
                    TPackingList.SETRANGE("Nº Pedido", "No.");
                    IF TPackingList.FINDFIRST THEN
                        ERROR(MOEHS006, TPackingList.Envío);
                    TPreCabPackList.SETRANGE("Tipo Registro", 0);
                    TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                    IF NOT TPreCabPackList.FINDFIRST THEN
                        ERROR(MOEHS001)
                    ELSE BEGIN
                        CLEAR(TPreCabPackListPAGE);
                        TPreCabPackList.SETRANGE("Tipo Registro", 0);
                        TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                        TPreCabPackList.FINDFIRST;

                        if TPreCabPackList."Packing en GR" then begin
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(TRUE);
                            //TPreCabPackListPAGE.EnviarMail(TRUE);
                            TPreCabPackGRListPAGE.RUN;
                        end
                        else begin
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(TRUE);
                            //TPreCabPackListPAGE.EnviarMail(TRUE);
                            TPreCabPackListPAGE.RUN;
                        end;
                    END;
                end;
            }
            //Q17184 +

        }

        addlast(processing)
        {
            action("Editar requerimientos factbox")
            {
                ApplicationArea = All;
                Caption = 'Edit factbox requirements';
                Image = Edit;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Editarfactboxrequerimientos: Record 50090;
                    SalesLine: Record 37;
                    DeliverySpecipications: Record 50023;
                begin
                    //-284
                    IF NOT Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
                        Editarfactboxrequerimientos.INIT;
                        Editarfactboxrequerimientos."Document Type" := "Document Type";
                        Editarfactboxrequerimientos."No." := "No.";
                        Editarfactboxrequerimientos.INSERT;

                        SalesLine.RESET;
                        SalesLine.SETRANGE("Document Type", "Document Type");
                        SalesLine.SETRANGE("Document No.", "No.");
                        SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                        IF SalesLine.FINDFIRST THEN BEGIN
                            DeliverySpecipications.RESET;
                            DeliverySpecipications.SETRANGE("Customer No.", "Sell-to Customer No.");
                            DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                            IF DeliverySpecipications.FINDLAST THEN BEGIN
                                // DeliverySpecipications.CALCFIELDS("Warehouse Req", "Logistics Req", "QC Req");
                                Editarfactboxrequerimientos."Warehouse Req New" := DeliverySpecipications."Location Request";
                                Editarfactboxrequerimientos."Logistics Req New" := DeliverySpecipications."Logistic Request";
                                Editarfactboxrequerimientos."QC Req New" := DeliverySpecipications."Laboratory Request";
                                Editarfactboxrequerimientos."Client Remarks" := DeliverySpecipications."Client Remarks";
                                Editarfactboxrequerimientos.MODIFY;
                            END;
                        END;
                    END;

                    COMMIT;

                    PAGE.RUNMODAL(PAGE::"Editar requerimientos factbox", Editarfactboxrequerimientos);
                    //+284
                end;
            }
            action("Logística")
            {
                ApplicationArea = All;
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Logística";
                RunPageLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
            }
            action("Registro Etiquetas QR")
            {
                ApplicationArea = All;
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Etiquetas QR";
                RunPageLink = NPedido = field("No.");
                RunPageMode = View;
                Caption = 'QR Labels History';
            }
            //-->INC0000202
            action("Act. DATOS CLIENTE GENERAL")
            {
                ApplicationArea = All;
                Caption = 'Update GENERAL CUSTOMER DATA';
                Image = Refresh;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Cliente: Record Customer;
                    SalesLine: Record "Sales Line";
                    CommissionsItemCustomer: Record "Commissions Item/Customer";
                    SalespersonPurchaser: Record "Salesperson/Purchaser";
                    Text001: Label 'Are you sure you want to update the general customer data?';
                begin
                    if Confirm(Text001, false) then begin
                        Cliente.Reset();
                        if Cliente.get(Rec."Sell-to Customer No.") then begin
                            Rec."Sell-to Customer Name" := Cliente.Name;
                            Rec."Extended Name" := Cliente."Extended Name";
                            Rec."Sell-to Address" := Cliente.Address;
                            Rec."Sell-to Address 2" := Cliente."Address 2";
                            Rec."Sell-to City" := Cliente.City;
                            Rec."Sell-to County" := Cliente.County;
                            Rec."Sell-to Post Code" := Cliente."Post Code";
                            Rec."Sell-to Country/Region Code" := Cliente."Country/Region Code";
                            Rec."Salesperson Code" := Cliente."Salesperson Code";
                            // Rec.Validate("Salesperson Code", Cliente."Salesperson Code");
                        end;
                        SalesLine.Reset();
                        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                        SalesLine.SetRange("Document No.", Rec."No.");
                        if SalesLine.FindFirst() then begin
                            SalesLine."Salesperson Code" := Cliente."Salesperson Code";
                            if Rec."Salesperson Code" <> '' then begin
                                CommissionsItemCustomer.Reset();
                                CommissionsItemCustomer.SetRange("Salesperson Code", Rec."Salesperson Code");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                CommissionsItemCustomer.SetRange("Customer No.", Rec."Sell-to Customer No.");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                CommissionsItemCustomer.SetRange("Item No.", Rec."No.");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                if SalesLine."% Commission Salesperson" = 0 then begin
                                    if SalespersonPurchaser.Get(Rec."Salesperson Code") then
                                        SalesLine."% Commission Salesperson" := SalespersonPurchaser."Commission %";
                                end;
                                SalesLine.Modify();
                            end;
                        end;


                    end;
                end;
            }
            action("Act. DATOS CLIENTE FACTURACION")
            {
                ApplicationArea = All;
                Caption = 'Update CUSTOMER BILLING DATA';
                Image = Refresh;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Cliente: Record Customer;
                    Text001: Label 'Are you sure you want to update the billing customer details?';
                begin
                    if Confirm(Text001, false) then begin
                        Cliente.Reset();
                        if Cliente.get(Rec."Bill-to Customer No.") then begin
                            Rec."Bill-to Name" := Cliente.Name;
                            Rec."Bill-to Address" := Cliente.Address;
                            Rec."Bill-to Address 2" := Cliente."Address 2";
                            Rec."Bill-to City" := Cliente.City;
                            Rec."Bill-to County" := Cliente.County;
                            Rec."Bill-to Post Code" := Cliente."Post Code";
                            Rec."Bill-to Country/Region Code" := Cliente."Country/Region Code";
                        end;
                    end;
                end;
            }
            //<--INC0000202
        }

        modify(Release)
        {
            trigger OnBeforeAction()
            var
                Item: Record Item;
                PurchLine: Record "Purchase Line";
                SalesLine: Record "Sales Line";
                Text001: Label 'Pallet Code must be informed if the line is of type Item';
            begin
                SalesLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", Rec."No.");
                if SalesLine.FindFirst() then begin
                    if SalesLine.Type = SalesLine.Type::Item then begin
                        if SalesLine."Pallet Code" = '' then
                            Error(Text001);
                    end;
                end;
            end;
        }
    }

    trigger OnAfterGetRecord()
    var
        ItemList: Record "Sales Line";
        Item: Record Item;
    begin
        if ItemList.get("Document Type"::Order, "No.", 10000) then begin
            Item.SetRange("No.", ItemList."No.");
            if Item.FindSet() then begin
                if Item.ADR <> Item.ADR::" " then begin
                    Rec."Producto ADR" := true;
                    Rec.Modify();
                end;
            end;
        end;
    end;

    var
        EditableFechaPreCoa: Boolean;
        EditableFechaPreDocs: Boolean;

    procedure CrearPackingList(): Boolean
    var
        PreCabPackingList: Record "Cab. Pre-Packing List";
        LinPackingList: Record "Lineas Pre-Packing List";
        LinVenta: Record "Sales Line";
        TTraducciones: Record "Item Translation";
        TItem: Record Item;
        MOEHS002: Label 'Pre-Packing List already exists for this sales order.';
        MOEHS005: Label 'There can only be one Item Line in the order.';
    begin
        PreCabPackingList.RESET;
        PreCabPackingList.SETRANGE(PreCabPackingList."Nº Pedido", "No.");
        IF NOT PreCabPackingList.FINDFIRST THEN BEGIN
            ControlarLotesNecesarios;
            LinVenta.RESET;
            LinVenta.SETRANGE("Document Type", LinVenta."Document Type"::Order);
            LinVenta.SETRANGE("Document No.", "No.");
            LinVenta.SETRANGE(Type, LinVenta.Type::Item);
            IF LinVenta.COUNT > 1 THEN
                ERROR(MOEHS005);
            IF LinVenta.FINDFIRST THEN;

            PreCabPackingList.INIT;
            PreCabPackingList."Tipo Registro" := 0;
            PreCabPackingList."Nº Pedido" := LinVenta."Document No.";
            PreCabPackingList."Nº Prepacking" := '';
            PreCabPackingList.INSERT(TRUE);

            PreCabPackingList.Producto := LinVenta."No.";
            PreCabPackingList."Documento origen" := PreCabPackingList."Documento origen"::"Sales Order";

            TTraducciones.SetRange("Item No.", PreCabPackingList.Producto);
            TTraducciones.SetRange("Language Code", 'ENU');
            IF TTraducciones.FindFirst() THEN
                PreCabPackingList.Descripción := TTraducciones.Description
            ELSE begin
                IF TItem.GET(PreCabPackingList.Producto) THEN
                    PreCabPackingList.Descripción := TItem.Description;
            end;

            PreCabPackingList."Fecha Preparación" := TODAY;
            PreCabPackingList.MODIFY;
        END
        ELSE
            ERROR(MOEHS002);

        EXIT(TRUE);
    end;

    procedure CrearPackingListGR(): Boolean
    var
        PreCabPackingList: Record "Cab. Pre-Packing List";
        LinPackingList: Record "Lineas Pre-Packing List";
        LinVenta: Record "Sales Line";
        TTraducciones: Record "Item Translation";
        TItem: Record Item;
        MOEHS002: Label 'Pre-Packing List already exists for this sales order.';
        MOEHS005: Label 'There can only be one Item Line in the order.';
    begin
        PreCabPackingList.RESET;
        PreCabPackingList.SETRANGE(PreCabPackingList."Nº Pedido", "No.");
        IF NOT PreCabPackingList.FINDFIRST THEN BEGIN
            ControlarLotesNecesarios;
            LinVenta.RESET;
            LinVenta.SETRANGE("Document Type", LinVenta."Document Type"::Order);
            LinVenta.SETRANGE("Document No.", "No.");
            LinVenta.SETRANGE(Type, LinVenta.Type::Item);
            IF LinVenta.COUNT > 1 THEN
                ERROR(MOEHS005);
            IF LinVenta.FINDFIRST THEN;

            PreCabPackingList.INIT;
            PreCabPackingList."Tipo Registro" := 0;
            PreCabPackingList."Nº Pedido" := LinVenta."Document No.";
            PreCabPackingList."Nº Prepacking" := '';
            PreCabPackingList."Packing en GR" := true;
            PreCabPackingList.INSERT(TRUE);

            PreCabPackingList.Producto := LinVenta."No.";
            PreCabPackingList."Documento origen" := PreCabPackingList."Documento origen"::"Sales Order";

            TTraducciones.SetRange("Item No.", PreCabPackingList.Producto);
            TTraducciones.SetRange("Language Code", 'ENU');
            IF TTraducciones.FindFirst() THEN
                PreCabPackingList.Descripción := TTraducciones.Description
            ELSE begin
                IF TItem.GET(PreCabPackingList.Producto) THEN
                    PreCabPackingList.Descripción := TItem.Description;
            end;

            PreCabPackingList."Fecha Preparación" := TODAY;
            PreCabPackingList.MODIFY;
        END
        ELSE
            ERROR(MOEHS002);

        EXIT(TRUE);
    end;

    procedure ControlarLotesNecesarios()
    var
        LinVenta: Record "Sales Line";
        TItem: Record Item;
        T337: Record "Reservation Entry";
        T336: Record "Tracking Specification";
        MOEHS003: Label 'Lot Number is required for item %1 line %2';
        MOEHS004: Label 'No quantity to send';
    begin
        LinVenta.RESET;
        LinVenta.SETRANGE("Document Type", LinVenta."Document Type"::Order);
        LinVenta.SETRANGE("Document No.", "No.");
        LinVenta.SETRANGE(Type, LinVenta.Type::Item);
        IF LinVenta.FINDFIRST THEN
            REPEAT
                IF TItem.GET(LinVenta."No.") THEN
                    IF TItem."Item Tracking Code" <> '' THEN BEGIN
                        T337.RESET;
                        T337.SETCURRENTKEY("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
                        T337.SETRANGE("Source Type", 37);
                        T337.SETRANGE("Source Subtype", 1);
                        T337.SETRANGE("Source ID", LinVenta."Document No.");
                        T337.SETRANGE("Source Batch Name", '');
                        T337.SETRANGE("Source Prod. Order Line", 0);
                        T337.SETRANGE("Source Ref. No.", LinVenta."Line No.");
                        IF T337.ISEMPTY THEN BEGIN
                            T336.RESET;
                            T336.SETCURRENTKEY("Source ID", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
                            T336.SETRANGE("Source Type", 37);
                            T336.SETRANGE("Source Subtype", 1);
                            T336.SETRANGE("Source ID", LinVenta."Document No.");
                            T336.SETRANGE("Source Batch Name", '');
                            T336.SETRANGE("Source Prod. Order Line", 0);
                            T336.SETRANGE("Source Ref. No.", LinVenta."Line No.");
                            IF T336.ISEMPTY THEN
                                ERROR(MOEHS003, LinVenta."No.", LinVenta."Line No.");
                        END;
                    END;
            UNTIL LinVenta.NEXT = 0
        ELSE
            ERROR(MOEHS004);
    end;

    procedure GenerateQR(LinPrePacking: Record "Lineas Pre-Packing List"; NameProducto: Text[100]; NoProducto: Code[20]; ChemicalNameProd: Text[500]; NCASProd: Code[30]; VariantCode: Code[10]; TotalDrums: Integer; TotalDrumsLote: Decimal; RecContadorGeneral: Integer; RecGTIN: Code[20]; RecSSCC: Code[20]; RecManufactureDate: Date; RecExpiryDate: Date; RecBatchSize: Decimal): Text[2048]
    var
        InfoCompany: Record "Company Information";
        Company: Text[2048];
        CountryRegion: Record "Country/Region";
        RecNoProducto: Text[100];
        BatchQR: Text[200];
        BatchSize: Text[200];
        ItemLedgEntry: Record "Item Ledger Entry";
        QtyMovProd: Decimal;
        InfoLote: Record "Lot No. Information";
        ManufDate: Text[200];
        ExpiryDate: Text[200];
        NDrums: Text[200];
        TotalDrum: Text[200];
        Weight: Text[200];
        IDDrum: Text[200];
        GTIN: Code[30];
        SSCC: Code[30];
        VarSSCC: Code[20];
        QRFinal: Text[2048];
        InfoLote2: Record "Lot No. Information";
        TextAno1: Text;
        TextFecha1: Text;
        TextAno2: Text;
        TextFecha2: Text;
        RecChemicalName: Text[500];
        RecNCAS: Code[50];
    begin
        //CAMPO COMPANY
        InfoCompany.get();
        CountryRegion.SetRange(Code, InfoCompany."Country/Region Code");
        if CountryRegion.FindFirst() then
            Company := InfoCompany.Name + '|' + InfoCompany.Address + ' - ' + InfoCompany."Post Code" + ' ' + InfoCompany.City + ', ' + CountryRegion.Name;

        //CAMPO NAME
        RecNoProducto := NameProducto;

        //-->INC0000162
        //CAMPO IUPAC
        RecChemicalName := 'IUPAC # ' + ChemicalNameProd;

        //CAMPO Nº CAS
        RecNCAS := 'CAS # ' + NCASProd;
        //<--INC0000162

        //CAMPO BATCH QR
        BatchQR := 'BATCH: ' + LinPrePacking."Nº lote";

        //CAMPO BATCH SIZE
        QtyMovProd := 0;
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Lot No.", LinPrePacking."Nº lote");
        ItemLedgEntry.SetRange("Item No.", NoProducto);
        ItemLedgEntry.SetRange("Variant Code", VariantCode);
        ItemLedgEntry.SetRange("Location Code", 'MOEHS');
        if ItemLedgEntry.FindSet() then begin
            repeat
                QtyMovProd += ItemLedgEntry.Quantity;
            until ItemLedgEntry.Next() = 0;
        end;

        //LOTES MIGRADOS DE NAV
        if QtyMovProd = 0 then begin
            InfoLote2.Reset();
            InfoLote2.SetRange("Item No.", NoProducto);
            InfoLote2.SetRange("Variant Code", VariantCode);
            InfoLote2.SetRange("Lot No.", LinPrePacking."Nº lote");
            if InfoLote2.FindFirst() then
                QtyMovProd := InfoLote2.Quantity;
        end;

        if RecBatchSize <> 0 then
            QtyMovProd := RecBatchSize;

        BatchSize := 'BATCH SIZE: ' + format(QtyMovProd) + ' KGS';

        //CAMPO MANUF DATE Y EXP DATE
        InfoLote.Reset();
        InfoLote.SetRange("Item No.", NoProducto);
        InfoLote.SetRange("Variant Code", VariantCode);
        InfoLote.SetRange("Lot No.", LinPrePacking."Nº lote");
        if InfoLote.FindFirst() then begin
            //AÑADIR MANUALMENTE EL 20 DELANTE DE LA FECHA YA QUE NO SE GUARDA
            if InfoLote."Fecha de creación" <> 0D then begin
                TextAno1 := CopyStr(format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>'), 7);
                TextAno1 := '20' + TextAno1;
                TextFecha1 := CopyStr(format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                TextFecha1 := TextFecha1 + TextAno1;

                if RecManufactureDate <> 0D then begin
                    TextAno1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno1 := '20' + TextAno1;
                    TextFecha1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha1 := TextFecha1 + TextAno1;
                end;

                ManufDate := 'MANUFACTURING DATE: ' + TextFecha1;
            end
            else begin
                if RecManufactureDate <> 0D then begin
                    TextAno1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno1 := '20' + TextAno1;
                    TextFecha1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha1 := TextFecha1 + TextAno1;
                end;
                ManufDate := 'MANUFACTURING DATE: ' + TextFecha1;
            end;
            if InfoLote."Retest Date" <> 0D then begin
                TextAno2 := CopyStr(format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>'), 7);
                TextAno2 := '20' + TextAno2;
                TextFecha2 := CopyStr(format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                TextFecha2 := TextFecha2 + TextAno2;

                if RecExpiryDate <> 0D then begin
                    TextAno2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno2 := '20' + TextAno2;
                    TextFecha2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha2 := TextFecha2 + TextAno2;
                end;
                ExpiryDate := 'EXPIRY DATE: ' + TextFecha2;
            end
            else begin
                if RecExpiryDate <> 0D then begin
                    TextAno2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno2 := '20' + TextAno2;
                    TextFecha2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha2 := TextFecha2 + TextAno2;
                end;
                ExpiryDate := 'EXPIRY DATE: ' + TextFecha2;
            end;


            // ManufDate := 'MANUFACTURING DATE: ' + format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>');
            // ExpiryDate := 'EXPIRY DATE: ' + format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>');
        end;

        //CAMPO N DRUMS
        NDrums := 'N. of DRUMS: ' + format(TotalDrums);

        //CAMPO TOTAL DRUM
        TotalDrum := format(TotalDrumsLote) + ' drums batch ' + format(LinPrePacking."Nº lote");

        //CAMPO WEIGHT
        Weight := 'Gross weigth ' + format(LinPrePacking."Peso Bruto/Package") + ' kgs / net weight ' + format(LinPrePacking."Peso Neto/Package") + ' kgs';

        //CAMPO ID DRUM
        IDDrum := 'DRUM n. ' + format(RecContadorGeneral) + ' of ' + format(TotalDrums);

        //CAMPO GTIN
        GTIN := 'GTIN # ' + RecGTIN;

        //CAMPO SSCC
        VarSSCC := CalculateSSCC(RecGTIN, RecSSCC);
        SSCC := 'SSCC # ' + VarSSCC;

        //QR FINAL
        QRFinal := Company + '|' + RecNoProducto + '|' + RecChemicalName + '|' + RecNCAS + '|' + BatchQR + '|' + BatchSize + '|' + ManufDate + '|' + ExpiryDate + '|' + NDrums + '|' + TotalDrum + '|' + Weight + '|' + IDDrum + '|' + GTIN + '|' + SSCC;
        exit(QRFinal);
    end;

    procedure GenerateQRFields(LinPrePacking: Record "Lineas Pre-Packing List"; NameProducto: Text[100]; NoProducto: Code[20]; ChemicalNameProd: Text[500]; NCASProd: Code[30]; VariantCode: Code[10]; TotalDrums: Integer; TotalDrumsLote: Decimal; RecContadorGeneral: Integer; RecGTIN: Code[20]; RecSSCC: Code[20]; var EtiquetasQR: Record "Etiquetas QR"; RecManufactureDate: Date; RecExpiryDate: Date; RecBatchSize: Decimal): Text[2048]
    var
        InfoCompany: Record "Company Information";
        Company: Text[2048];
        CountryRegion: Record "Country/Region";
        RecNoProducto: Text[100];
        BatchQR: Text[200];
        BatchSize: Text[200];
        ItemLedgEntry: Record "Item Ledger Entry";
        QtyMovProd: Decimal;
        InfoLote: Record "Lot No. Information";
        ManufDate: Text[200];
        ExpiryDate: Text[200];
        NDrums: Text[200];
        TotalDrum: Text[200];
        Weight: Text[200];
        IDDrum: Text[200];
        GTIN: Code[30];
        SSCC: Code[30];
        VarSSCC: Code[20];
        QRFinal: Text[2048];
        InfoLote2: Record "Lot No. Information";
        TextAno1: Text;
        TextFecha1: Text;
        TextAno2: Text;
        TextFecha2: Text;
        RecChemicalName: Text[500];
        RecNCAS: Code[30];
    begin
        //CAMPO COMPANY
        InfoCompany.get();
        CountryRegion.SetRange(Code, InfoCompany."Country/Region Code");
        if CountryRegion.FindFirst() then
            Company := InfoCompany.Name + '|' + InfoCompany.Address + ' - ' + InfoCompany."Post Code" + ' ' + InfoCompany.City + ', ' + CountryRegion.Name;

        EtiquetasQR.Direccion_QR := Company;

        //CAMPO NAME
        RecNoProducto := NameProducto;
        EtiquetasQR.Producto_QR := RecNoProducto;

        //-->INC0000162
        //CAMPO IUPAC
        EtiquetasQR.ChemicalName_QR := ChemicalNameProd;

        //CAMPO Nº CAS
        EtiquetasQR.NCAS_QR := NCASProd;
        //<--INC0000162


        //CAMPO BATCH QR
        BatchQR := LinPrePacking."Nº lote";
        EtiquetasQR.Batch_QR := BatchQR;

        //CAMPO BATCH SIZE
        QtyMovProd := 0;
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Lot No.", LinPrePacking."Nº lote");
        ItemLedgEntry.SetRange("Item No.", NoProducto);
        ItemLedgEntry.SetRange("Variant Code", VariantCode);
        ItemLedgEntry.SetRange("Location Code", 'MOEHS');
        if ItemLedgEntry.FindSet() then begin
            repeat
                QtyMovProd += ItemLedgEntry.Quantity;
            until ItemLedgEntry.Next() = 0;
        end;


        //LOTES MIGRADOS DE NAV
        if QtyMovProd = 0 then begin
            InfoLote2.Reset();
            InfoLote2.SetRange("Item No.", NoProducto);
            InfoLote2.SetRange("Variant Code", VariantCode);
            InfoLote2.SetRange("Lot No.", LinPrePacking."Nº lote");
            if InfoLote2.FindFirst() then
                QtyMovProd := InfoLote2.Quantity;
        end;

        if RecBatchSize <> 0 then
            QtyMovProd := RecBatchSize;

        BatchSize := format(QtyMovProd) + ' KGS';
        EtiquetasQR.BatchSize_QR := BatchSize;

        //CAMPO MANUF DATE Y EXP DATE
        InfoLote.Reset();
        InfoLote.SetRange("Item No.", NoProducto);
        InfoLote.SetRange("Variant Code", VariantCode);
        InfoLote.SetRange("Lot No.", LinPrePacking."Nº lote");
        if InfoLote.FindFirst() then begin
            //AÑADIR MANUALMENTE EL 20 DELANTE DE LA FECHA YA QUE NO SE GUARDA
            if InfoLote."Fecha de creación" <> 0D then begin
                TextAno1 := CopyStr(format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>'), 7);
                TextAno1 := '20' + TextAno1;
                TextFecha1 := CopyStr(format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                TextFecha1 := TextFecha1 + TextAno1;
                if RecManufactureDate <> 0D then begin
                    TextAno1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno1 := '20' + TextAno1;
                    TextFecha1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha1 := TextFecha1 + TextAno1;
                end;
                ManufDate := TextFecha1;
            end
            else begin
                if RecManufactureDate <> 0D then begin
                    TextAno1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno1 := '20' + TextAno1;
                    TextFecha1 := CopyStr(format(RecManufactureDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha1 := TextFecha1 + TextAno1;
                end;
                ManufDate := TextFecha1;
            end;
            if InfoLote."Retest Date" <> 0D then begin
                TextAno2 := CopyStr(format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>'), 7);
                TextAno2 := '20' + TextAno2;
                TextFecha2 := CopyStr(format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                TextFecha2 := TextFecha2 + TextAno2;
                if RecExpiryDate <> 0D then begin
                    TextAno2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno2 := '20' + TextAno2;
                    TextFecha2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha2 := TextFecha2 + TextAno2;
                end;
                ExpiryDate := TextFecha2;
            end
            else begin
                if RecExpiryDate <> 0D then begin
                    TextAno2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 7);
                    TextAno2 := '20' + TextAno2;
                    TextFecha2 := CopyStr(format(RecExpiryDate, 0, '<Day,2>/<Month,2>/<Year>'), 1, 6);
                    TextFecha2 := TextFecha2 + TextAno2;
                end;
                ExpiryDate := TextFecha2;
            end;
            EtiquetasQR.ManufDate_QR := ManufDate;
            EtiquetasQR.ExpDate_QR := ExpiryDate;


            // ManufDate := 'MANUFACTURING DATE: ' + format(InfoLote."Fecha de creación", 0, '<Day,2>/<Month,2>/<Year>');
            // ExpiryDate := 'EXPIRY DATE: ' + format(InfoLote."Retest Date", 0, '<Day,2>/<Month,2>/<Year>');
        end;

        //CAMPO N DRUMS
        NDrums := format(TotalDrums);
        EtiquetasQR.NDrums_QR := NDrums;

        //CAMPO TOTAL DRUM
        TotalDrum := format(TotalDrumsLote) + ' drums batch ' + format(LinPrePacking."Nº lote");
        EtiquetasQR.TotalDrums_QR := TotalDrum;

        //CAMPO WEIGHT
        Weight := 'Gross weigth ' + format(LinPrePacking."Peso Bruto/Package") + ' kgs / net weight ' + format(LinPrePacking."Peso Neto/Package") + ' kgs';
        EtiquetasQR.Pesos_QR := Weight;

        //CAMPO ID DRUM
        IDDrum := format(RecContadorGeneral) + ' of ' + format(TotalDrums);
        EtiquetasQR.DrumNumber_QR := IDDrum;

        //CAMPO GTIN
        GTIN := RecGTIN;
        EtiquetasQR.GTIN_QR := GTIN;

        //CAMPO SSCC
        VarSSCC := CalculateSSCC(RecGTIN, RecSSCC);
        SSCC := VarSSCC;
        EtiquetasQR.SSCC_QR := SSCC;

        EtiquetasQR.QR := Company + '|' + RecNoProducto + '|' + RecChemicalName + '|' + RecNCAS + '|' + BatchQR + '|' + BatchSize + '|' + ManufDate + '|' + ExpiryDate + '|' + NDrums + '|' + TotalDrum + '|' + Weight + '|' + IDDrum + '|' + GTIN + '|' + SSCC;


    end;

    procedure CalculateSSCC(RecGTIN: Code[20]; RecSSCC: Code[20]): Code[20]
    var
        i: Integer;
        CheckDigit: Integer;
        SSCCFinal: Code[20];
        Suma: Code[20];
        VarInteger: Integer;
        IntMult: Integer;
        Interm: Integer;
    begin
        // Calcular el dígito de control
        // Calcular el dígito de control
        CheckDigit := 0;
        for i := 1 to StrLen('0' + RecGTIN + RecSSCC) do begin
            Suma := CopyStr('0' + RecGTIN + RecSSCC, i, 1);
            Evaluate(VarInteger, Suma);
            //CUANDO ES PAR
            if i mod 2 = 0 then
                IntMult := 1
            else
                IntMult := 3;
            CheckDigit := CheckDigit + (IntMult * VarInteger);
        end;
        Interm := CheckDigit mod 10;
        if Interm = 0 then
            CheckDigit := 0
        else
            CheckDigit := (10 - (Interm));

        // Calcular el código SSCC
        SSCCFinal := '0' + RecGTIN + RecSSCC + Format(CheckDigit);
        exit(SSCCFinal);
    end;

    procedure CreateImpresionEtiquetas()
    var
        EtiquetasQR: Record "Etiquetas QR";
        ImpresionEtiquetas: Record "Impresion etiquetas";
        intMov: Integer;
    begin
        EtiquetasQR.Reset();
        EtiquetasQR.SetRange(Impresa, false);
        if EtiquetasQR.FindSet() then begin
            repeat
                ImpresionEtiquetas.Reset();
                ImpresionEtiquetas.Init();
                IF ImpresionEtiquetas.FINDLAST THEN
                    intMov := ImpresionEtiquetas."No. impresion" + 1
                ELSE
                    intMov := 1;

                ImpresionEtiquetas."No. impresion" := intMov;
                ImpresionEtiquetas."No. etiqueta" := EtiquetasQR."No. etiqueta";
                ImpresionEtiquetas."No. producto" := EtiquetasQR."No. producto";
                ImpresionEtiquetas.Lote := EtiquetasQR.Lote;
                ImpresionEtiquetas.Descripcion := EtiquetasQR.Descripcion;
                ImpresionEtiquetas.Fecha := WorkDate();
                ImpresionEtiquetas.Empresa := EtiquetasQR.Empresa;
                ImpresionEtiquetas."Dirección empresa" := EtiquetasQR."Dirección empresa";
                ImpresionEtiquetas.Destino := EtiquetasQR.Destino;
                ImpresionEtiquetas."Dirección envío" := EtiquetasQR."Dirección envío";
                ImpresionEtiquetas."Total etiquetas" := EtiquetasQR."Total etiquetas";
                ImpresionEtiquetas."QR Code" := EtiquetasQR.QR;
                ImpresionEtiquetas.Formato := 'EXPEDICIONES_QR';
                ImpresionEtiquetas.Insert();
                EtiquetasQR.Impresa := true;
                EtiquetasQR.Modify();

            until EtiquetasQR.Next() = 0;
        end;
    end;

    procedure ActualizarEtiquetasLiberacion(MatCode: Code[20]; BatchNo: Text; Dept: Code[100]; Title: Text; Calidad: Text)
    var
        EtiquetasLIMS: Record BARTENDER_REQUESTS_ITEMS;
        EtiquetasLIMS2: Record BARTENDER_REQUESTS_ITEMS;
        EtiquetasLIMS3: Record BARTENDER_REQUESTS_ITEMS;
        EtiquetasLIMS4: Record BARTENDER_REQUESTS_ITEMS;
        EtiquetasLIMSTemp: Record BARTENDER_REQUESTS_ITEMS temporary;
        PrimeraID: Integer;
        SegundaID: Integer;
        DiferentesID: array[20] of Integer;
        BoolPrimera: Boolean;
        Iterator: Integer;
    begin

        //ARRAY PARA CONSEGUIR TODAS LAS ID DE LAS ETIQUETAS
        // EtiquetasLIMS.Reset();
        // EtiquetasLIMS.SetRange(MATCODE, MatCode);
        // EtiquetasLIMS.SetRange(BATCHNO, BatchNo);
        // EtiquetasLIMS.SetRange(DEPT, Dept);
        // EtiquetasLIMS.SetRange(TITLE, Title);

        // Iterator := 1;
        // if EtiquetasLIMS.FindSet() then begin
        //     repeat
        //         if not BoolPrimera then begin
        //             DiferentesID[Iterator] := EtiquetasLIMS.ID;
        //             BoolPrimera := true;
        //             Iterator := Iterator + 1;
        //         end
        //         else begin
        //             if EtiquetasLIMS.ID <> DiferentesID[Iterator - 1] then begin
        //                 DiferentesID[Iterator] := EtiquetasLIMS.ID;
        //                 Iterator := Iterator + 1;
        //             end;
        //         end;
        //     until EtiquetasLIMS.Next() = 0;
        // end;

        //PRIMERA Y ÚLTIMA ID DETECTADA DEL LOTE Y PRODUCTO
        EtiquetasLIMS.Reset();
        EtiquetasLIMS.SetRange(MATCODE, MatCode);
        EtiquetasLIMS.SetRange(BATCHNO, BatchNo);
        EtiquetasLIMS.SetRange(DEPT, Dept);
        EtiquetasLIMS.SetFilter(TITLE, '*' + Title + '*');
        EtiquetasLIMS.SetRange(PRINTED, 'NO');
        // EtiquetasLIMS.SetFilter(BSR_CONTAINERS, '*' + Calidad + '*');

        if EtiquetasLIMS.FindFirst() then
            PrimeraID := EtiquetasLIMS.ID;
        if EtiquetasLIMS.FindLast() then
            SegundaID := EtiquetasLIMS.ID;

        if PrimeraID <> SegundaID THEN BEGIN
            //RECORRIDO PARA ACTUALIZAR REGISTROS
            //1) DETECTAR QUE REGISTROS ESTABAN IMPRESOS DE ANTES Y NO DEJAR IMPRIMIR LUEGO --> METER REGISTROS EN UNA TABLA TEMPORAL E IMPRIMIRLOS
            EtiquetasLIMS2.Reset();
            EtiquetasLIMS2.SetRange(MATCODE, MatCode);
            EtiquetasLIMS2.SetRange(BATCHNO, BatchNo);
            EtiquetasLIMS2.SetRange(DEPT, Dept);
            EtiquetasLIMS2.SetFilter(PRINTED, '%1|%2', 'PRINTED', 'OBSOLETE');
            EtiquetasLIMS2.SetFilter(TITLE, '*' + Title + '*');
            EtiquetasLIMS2.SetRange(ID, PrimeraID);

            if EtiquetasLIMS2.FindSet() then begin
                repeat
                    EtiquetasLIMSTemp.Init();
                    EtiquetasLIMSTemp.TransferFields(EtiquetasLIMS2);
                    EtiquetasLIMSTemp.Insert();
                until EtiquetasLIMS2.Next() = 0;
            end;

            IF EtiquetasLIMSTemp.FindSet() THEN BEGIN
                repeat
                    EtiquetasLIMS3.Reset();
                    EtiquetasLIMS3.SetRange(MATCODE, EtiquetasLIMSTemp.MATCODE);
                    EtiquetasLIMS3.SetRange(BATCHNO, EtiquetasLIMSTemp.BATCHNO);
                    EtiquetasLIMS3.SetRange(DEPT, EtiquetasLIMSTemp.DEPT);
                    EtiquetasLIMS3.SetRange(PRINTED, 'NO');
                    EtiquetasLIMS3.SetFilter(TITLE, '*' + Title + '*');
                    EtiquetasLIMS3.SetRange(RECORD_NUMBER, EtiquetasLIMSTemp.RECORD_NUMBER);
                    EtiquetasLIMS3.SetRange(ID, SegundaID);
                    if EtiquetasLIMS3.FindFirst() then begin
                        EtiquetasLIMS3.PRINTED := 'OBSOLETE';
                        EtiquetasLIMS3.Modify();
                    end;
                until EtiquetasLIMSTemp.Next() = 0;
            END;

            //3) DETECTAR REGISTROS QUE NO SE HAN IMPRESO ANTES --> ACTUALIZARLOS A PRINTED PERO CON LA ID CORRECTA
            EtiquetasLIMS4.Reset();
            EtiquetasLIMS4.SetRange(MATCODE, MatCode);
            EtiquetasLIMS4.SetRange(BATCHNO, BatchNo);
            EtiquetasLIMS4.SetRange(DEPT, Dept);
            EtiquetasLIMS4.SetRange(PRINTED, 'NO');
            EtiquetasLIMS4.SetFilter(TITLE, '*' + Title + '*');
            EtiquetasLIMS4.SetRange(ID, PrimeraID);
            if EtiquetasLIMS4.FindSet() then begin
                repeat
                    EtiquetasLIMS4.PRINTED := 'OBSOLETE';
                    EtiquetasLIMS4.Modify();
                until EtiquetasLIMS4.Next() = 0;
            end

        end;
    end;

    procedure GenerarEtiquetasFrasesEcologia(VarNoProducto: Code[20]; VarSellToCountryCode: Code[10])
    var
        RecItem: Record Item;
        DescItem: Text[100];
        NCAS: Code[30];
        ONU: Text[100];

        PictogramaItem: Record "Item Pictograms";
        PictoCode: Code[10];
        FrasesEcologiaProducto: Record FrasesEcologiaProducto;
        FrasesEcologia: Record FrasesEcologia;

        EtiquetasFrasesEcologia: Record "Etiquetas Frases Ecologia";

        CabPacking: Record "Cab. Pre-Packing List";
        Contador: Integer;
        intMov: Integer;

        InfoCompany: Record "Company Information";
        CountryRegion: Record "Country/Region";
        Company: Text[2048];
        NTelFax: Text[2048];

        Cab1: Text[500];
        Cab2: Text[500];
        Cab3: Text[500];
        Text1: Text[2048];
        Text2: Text[2048];
        Text3: Text[2048];

        BoolCabecera1: Boolean;
        BoolCabecera2: Boolean;
        BoolCabecera3: Boolean;

        Text001: Label 'There is no pictogram associated with the product.';
        Text002: Label 'There is no phrase for this product.';
    begin
        //CALCULAR CAMPOS DE EMPRESA
        InfoCompany.get();
        CountryRegion.SetRange(Code, InfoCompany."Country/Region Code");
        if CountryRegion.FindFirst() then
            Company := InfoCompany.Name + '|' + InfoCompany.Address + ' - ' + InfoCompany."Post Code" + ' ' + InfoCompany.City + ', ' + CountryRegion.Name;

        NTelFax := 'T. ' + InfoCompany."Phone No." + ' / F. ' + InfoCompany."Fax No.";
        //CALCULAR CAMPOS DEL PRODUCTO
        RecItem.Reset();
        RecItem.SetRange("No.", VarNoProducto);
        if RecItem.FindFirst() then begin
            DescItem := RecItem.Tradename;
            NCAS := RecItem."Nº CAS";
            ONU := RecItem."Nº ONU";

            //COGER PICTOGRAMA ASOCIADO AL PRODUCTO
            PictogramaItem.Reset();
            PictogramaItem.SetRange(Item, VarNoProducto);
            if PictogramaItem.FindFirst() then begin
                PictoCode := PictogramaItem."Pictogram Code";
            end
            else
                Error(Text001);

            //TEXTOS - LA CABECERA SE BASARÁ EN SI ALGUNO DE LOS CÓDIGOS CONTIENE DANGER O WARNING
            //RECORRER TODAS LAS FRASES QUE TIENE EL PRODUCTO ASOCIADAS E INSERTAR POR CADA UNO DE LOS 3 IDIOMAS
            BoolCabecera1 := false;
            BoolCabecera2 := false;
            BoolCabecera3 := false;
            FrasesEcologiaProducto.Reset();
            FrasesEcologiaProducto.SetRange(ItemNo, VarNoProducto);
            if FrasesEcologiaProducto.FindSet() then begin
                repeat
                    //1) INGLÉS
                    FrasesEcologia.Reset();
                    if FrasesEcologia.Get(FrasesEcologiaProducto.Code, 'GB') then begin
                        Text1 += FrasesEcologia.Phrase + ' ';
                        if FrasesEcologia.Head = FrasesEcologia.Head::Danger then begin
                            Cab1 := FrasesEcologia."Head Phrase";
                            BoolCabecera1 := true;
                        end;
                        if (FrasesEcologia.Head = FrasesEcologia.Head::Warning) and (not BoolCabecera1) then begin
                            Cab1 := FrasesEcologia."Head Phrase";
                        end;
                    end;

                    //2) ESPAÑOL
                    FrasesEcologia.Reset();
                    if FrasesEcologia.Get(FrasesEcologiaProducto.Code, 'ES') then begin
                        Text2 += FrasesEcologia.Phrase + ' ';
                        if FrasesEcologia.Head = FrasesEcologia.Head::Danger then begin
                            Cab2 := FrasesEcologia."Head Phrase";
                            BoolCabecera2 := true;
                        end;
                        if (FrasesEcologia.Head = FrasesEcologia.Head::Warning) and (not BoolCabecera2) then begin
                            Cab2 := FrasesEcologia."Head Phrase";
                        end;
                    end;

                    //3) IDIOMA DESTINO
                    FrasesEcologia.Reset();
                    if FrasesEcologia.Get(FrasesEcologiaProducto.Code, VarSellToCountryCode) then begin
                        Text3 += FrasesEcologia.Phrase + ' ';
                        if FrasesEcologia.Head = FrasesEcologia.Head::Danger then begin
                            Cab3 := FrasesEcologia."Head Phrase";
                            BoolCabecera3 := true;
                        end;
                        if (FrasesEcologia.Head = FrasesEcologia.Head::Warning) and (not BoolCabecera3) then begin
                            Cab3 := FrasesEcologia."Head Phrase";
                        end;
                    end
                    else begin
                        //SI NO EXISTE LA FRASE EN EL IDIOMA DESTINO --> FR
                        if FrasesEcologia.Get(FrasesEcologiaProducto.Code, 'FR') then begin
                            Text3 += FrasesEcologia.Phrase + ' ';
                            if FrasesEcologia.Head = FrasesEcologia.Head::Danger then begin
                                Cab3 := FrasesEcologia."Head Phrase";
                                BoolCabecera3 := true;
                            end;
                            if (FrasesEcologia.Head = FrasesEcologia.Head::Warning) and (not BoolCabecera3) then begin
                                Cab3 := FrasesEcologia."Head Phrase";
                            end;
                        end

                    end;
                until FrasesEcologiaProducto.Next() = 0;
            end
            else
                Error(Text002);

            //INSERCIÓN DE ETIQUETAS
            Contador := 0;
            CabPacking.Reset();
            CabPacking.SetRange("Nº Pedido", Rec."No.");
            if CabPacking.FindFirst() then begin
                CabPacking.CalcFields("Total Cdad. Packages");
                repeat
                    EtiquetasFrasesEcologia.Reset();
                    IF EtiquetasFrasesEcologia.FINDLAST THEN
                        intMov := EtiquetasFrasesEcologia."No. impresion" + 1
                    ELSE
                        intMov := 1;
                    EtiquetasFrasesEcologia.INIT;
                    EtiquetasFrasesEcologia."No. impresion" := intMov;
                    EtiquetasFrasesEcologia.Direccion := Company;
                    EtiquetasFrasesEcologia."NTelefono/NFax" := NTelFax;
                    EtiquetasFrasesEcologia."No. producto" := VarNoProducto;
                    EtiquetasFrasesEcologia.Producto := DescItem;
                    EtiquetasFrasesEcologia.NCAS := NCAS;
                    EtiquetasFrasesEcologia."Nº ONU" := ONU;
                    EtiquetasFrasesEcologia.Picto := PictoCode;
                    EtiquetasFrasesEcologia.Cabecera1 := Cab1;
                    EtiquetasFrasesEcologia.Texto1 := Text1;
                    EtiquetasFrasesEcologia.Cabecera2 := Cab2;
                    EtiquetasFrasesEcologia.Texto2 := Text2;
                    EtiquetasFrasesEcologia.Cabecera3 := Cab3;
                    EtiquetasFrasesEcologia.Texto3 := Text3;
                    EtiquetasFrasesEcologia.Fecha := Today;
                    EtiquetasFrasesEcologia."No. etiqueta" := Contador + 1;
                    EtiquetasFrasesEcologia."Total etiquetas" := CabPacking."Total Cdad. Packages";
                    EtiquetasFrasesEcologia.Formato := 'FRASES_HP';
                    EtiquetasFrasesEcologia.INSERT;
                    Contador += 1;
                until Contador = CabPacking."Total Cdad. Packages";
            end;
        end;
    end;
}