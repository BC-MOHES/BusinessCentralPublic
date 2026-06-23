codeunit 50002 "Moehs Mgt."
{
    //Q15944 -
    procedure SalesPrintRelatedDocuments(SourceRecID: RecordID)
    var
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        DocumentPrint: Codeunit "Document-Print";
        Usage: Option "Order Confirmation","Work Order","Pick Instruction";
        SalesOrderFound: Boolean;
        SalesShipFound: Boolean;
        SalesInvFound: Boolean;
        DocNo: Code[20];
    begin
        case true of
            SourceRecID.TableNo = Database::"Sales Header":
                begin
                    if SalesHeader.get(SourceRecID) then
                        DocNo := SalesHeader."No.";

                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                    SalesHeader.Setrange("No.", DocNo);
                    if SalesHeader.FindFirst() then begin
                        SalesOrderFound := true;
                        SalesShipmentHeader.setrange("Order No.", SalesHeader."No.");
                        if SalesShipmentHeader.FindFirst() then
                            SalesShipFound := true;
                        SalesInvoiceHeader.setrange("Order No.", SalesHeader."No.");
                        if SalesInvoiceHeader.FindFirst() then
                            SalesInvFound := true;
                    end;
                end;
            SourceRecID.TableNo = Database::"Sales Shipment Header":
                begin
                    if SalesShipmentHeader.get(SourceRecID) then
                        DocNo := SalesShipmentHeader."No.";
                    SalesShipmentHeader.SetRange("No.", DocNo);
                    if SalesShipmentHeader.FindFirst() then begin
                        SalesShipFound := true;
                        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                        SalesHeader.Setrange("No.", SalesShipmentHeader."Order No.");
                        if SalesHeader.FindFirst() then
                            SalesOrderFound := true;
                        SalesInvoiceHeader.setrange("Order No.", SalesShipmentHeader."Order No.");
                        if SalesInvoiceHeader.FindFirst() then
                            SalesInvFound := true;
                    end
                end;
            SourceRecID.TableNo = Database::"Sales Invoice Header":
                begin
                    if SalesInvoiceHeader.get(SourceRecID) then
                        DocNo := SalesInvoiceHeader."No.";
                    SalesInvoiceHeader.SetRange("No.", DocNo);
                    if SalesInvoiceHeader.FindFirst() then begin
                        SalesInvFound := true;
                        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                        SalesHeader.Setrange("No.", SalesInvoiceHeader."Order No.");
                        if SalesHeader.FindFirst() then
                            SalesOrderFound := true;
                        SalesShipmentHeader.setrange("Order No.", SalesInvoiceHeader."Order No.");
                        if SalesShipmentHeader.FindFirst() then
                            SalesShipFound := true;
                    end;
                end;
        end;
        if SalesOrderFound then begin
            DocumentPrint.PrintProformaSalesInvoice(SalesHeader);
            DocumentPrint.PrintSalesOrder(SalesHeader, Usage::"Pick Instruction");
        end;
        if SalesShipFound then
            SalesShipmentHeader.PrintRecords(true);
        if SalesInvFound then
            SalesInvoiceHeader.PrintRecords(true);
    end;
    //Q15944 +

    //+Q15942 FR
    procedure SendEmailToShippingContact(SalesHeader: Record "Sales Header")
    var
        User: Record User;
        CDCDocument: Record "CDC Document";
        CDCTempFile: Record "CDC Temp File" temporary;
        SalesSetup: Record "Sales & Receivables Setup";
        EmailMessage: Codeunit "Email message";
        Email: Codeunit "Email";
        Body: Text;//Body
        FileContent: InStream;
    begin
        Clear(EmailMessage);
        Clear(Email);
        Clear(Body);

        //Document Capture
        SalesSetup.Get();
        CDCDocument.Reset();
        CDCDocument.SetRange("Document Category Code", SalesSetup."Shipping Document Category");
        CDCDocument.SetRange("Created Doc. Table No.", Database::"Sales Header");
        CDCDocument.SetRange("Created Doc. Subtype", SalesHeader."Document Type");
        CDCDocument.SetRange("Created Doc. No.", SalesHeader."No.");
        if CDCDocument.FindSet() then begin
            EmailMessage.Create(SalesHeader."Shipping E-mail", '', Body);
            repeat
                Clear(FileContent);
                CDCDocument.CalcFields("Misc. File");
                if CDCDocument."Misc. File".HasValue then begin
                    CDCDocument."Misc. File".CreateInStream(FileContent);
                    EmailMessage.AddAttachment(CDCDocument.Description + '.' + CDCDocument."File Extension", CDCDocument."File Extension", FileContent);
                end;
            until CDCDocument.Next() = 0;
            Email.OpenInEditor(EmailMessage);
        end;
    end;
    //-Q15942 FR

    //Q15964-
    procedure PrintPDF(PurchHeader: Record "Purchase Header")
    var
        User: Record User;
        CDCDocument: Record "CDC Document";
        PurchSetup: Record "Purchases & Payables Setup";
        FileContent: InStream;
        OutStr: OutStream;
        PrintExternalDoc: Codeunit DotNetWrapper;
        lvFile: Record File;
        FileMgt: Codeunit "File Management";
        //TempBlob: Codeunit "Temp Blob";
        PurchLine: Record "Purchase Line";
        NoRep: Code[20];
        Item: Record Item;
        MyPath: Text[250];
        CDCSetup: Record "CDC Document Capture Setup";
        CDCFile: Record "CDC Temp File";
        //Instr: InStream;

        //
        PurchaseHeader: Record "Purchase Header";
        MergePDF: Codeunit MergePDF;
        Recref1: RecordRef;
        PurchaseLine: Record "Purchase Line";
        CDCDoc: Record "CDC Document";
        PurchasesPayabalesSetup: Record "Purchases & Payables Setup";
        Instr: InStream;
        TempBlob: Codeunit "Temp Blob";
        Convert: Codeunit "Base64 Convert";
    begin

        PurchasesPayabalesSetup.Get();

        //Informe Pedido de compra
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.FindFirst();
        PurchaseHeader.SetRange("No.", PurchHeader."No.");
        Recref1.GetTable(PurchaseHeader);
        MergePDF.AddReportToMerge(Report::"Pedido compra BC", Recref1);

        //Pdf Producto

        // PurchaseLine.Reset();
        // PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        // PurchaseLine.SetRange("Document No.", PurchHeader."No.");
        // PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        // if PurchaseLine.FindFirst() then begin
        //     CDCDoc.Reset();
        //     CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Shipping Document Category");
        //     CDCDoc.SetRange("Source Record No.", PurchaseLine."No.");
        //     if CDCDoc.FindFirst() then begin
        //         CDCDoc.CalcFields("PDF File");
        //         if CDCDoc."PDF File".HasValue then begin
        //             CDCDoc."PDF File".CreateInStream(Instr);
        //             MergePDF.AddBase64pdf(Convert.ToBase64(Instr));
        //         end;
        //     end else
        //         Error('No hay manual del producto seleccionado');
        // end;



        //Message(DocumentAdded, SalesHeader."No.");

        // PurchSetup.Get();
        // CDCSetup.Get();
        // if PurchSetup."Delivery requirements Path" <> '' then begin
        //     CLEAR(lvFile);
        //     lvFile.setRange(Path, PurchSetup."Delivery requirements Path");
        //     lvFile.SetRange("Is a file", true);
        //     if lvFile.FINDSET then begin
        //         repeat
        //             PrintExternalDoc.PrintExternalDocument(lvFile.Path + lvFile.Name);
        //         until lvFile.Next() = 0;
        //         lvFile.DeleteAll();
        //     end;
        // end;
        // //Document Capture
        // if PurchSetup."Temporary Folder for Printing" <> '' then begin
        //     PurchLine.SetCurrentKey("No.");
        //     PurchLine.Reset();
        //     PurchLine.SetRange("Document Type", PurchHeader."Document Type");
        //     PurchLine.SetRange("Document No.", PurchHeader."No.");
        //     if PurchLine.FindSet() then begin
        //         NoRep := '';
        //         repeat
        //             If PurchLine."No." <> NoRep then begin
        //                 NoRep := PurchLine."No.";
        //                 Item.Get(PurchLine."No.");
        //                 CDCDocument.Reset();
        //                 CDCDocument.SetRange("Document Category Code", PurchSetup."Shipping Document Category");
        //                 //CDCDocument.SetRange("Created Doc. Table No.", Database::Item);
        //                 CDCDocument.SetRange("Source Record Table ID", Database::Item);
        //                 //CDCDocument.SetRange("Created Doc. Subtype", PurchHeader."Document Type");
        //                 //CDCDocument.SetRange("Created Doc. No.", Item."No.");
        //                 CDCDocument.SetRange("Source Record No.", Item."No.");
        //                 if CDCDocument.FindSet() then begin
        //                     repeat

        //                         //Prueba Files -
        //                         //MyPath := CDCSetup."Archive File Path" + CDCDocument."Document Category Code" + '\' + CDCDocument."No." + '.' + CDCDocument."File Extension";
        //                         MyPath := 'C:\DC\Archivo\MANUALES_P\impresion_picking.pdf';
        //                         // CLEAR(CDCFile);
        //                         // CDCFile.setRange(Path, MyPath);
        //                         // CDCFile.SetRange("Is a file", true);
        //                         // if lvFile.FINDSET then begin
        //                         //     repeat
        //                         //         PrintExternalDoc.PrintExternalDocument(CDCFile.Path + CDCFile.Name);
        //                         //     until CDCFile.Next() = 0;
        //                         //     CDCFile.DeleteAll();
        //                         // end;
        //                         PrintExternalDoc.PrintExternalDocument(MyPath);
        //                         //Prueba Files +

        //                         CDCDocument.CalcFields("Misc. File");
        //                         if CDCDocument."Misc. File".HasValue then begin
        //                             CDCDocument."Misc. File".CreateInStream(FileContent);
        //                             //TempBlob.CreateInStream(FileContent);
        //                             TempBlob.CreateOutStream(OutStr);
        //                             CopyStream(OutStr, FileContent);
        //                             FileMgt.BLOBExportToServerFile(TempBlob, PurchSetup."Temporary Folder for Printing" + CDCDocument.Description + '.' + CDCDocument."File Extension");
        //                         end;
        //                     until CDCDocument.Next() = 0;
        //                 end;
        //             end;
        //         until PurchLine.Next() = 0;
        //     end;

        //     CLEAR(lvFile);
        //     lvFile.setRange(Path, PurchSetup."Temporary Folder for Printing");
        //     lvFile.SetRange("Is a file", true);
        //     if lvFile.FINDSET then begin
        //         repeat
        //             PrintExternalDoc.PrintExternalDocument(lvFile.Path + lvFile.Name);
        //         until lvFile.Next() = 0;
        //         lvFile.DeleteAll();
        //     end;
        // end;
    end;
    //Q15964+
    //Q17184 -
    // procedure CreatePackingHdr(SourceDocType: Integer; SourceDocNo: Code[20])
    // var
    //     CabPacking: Record "Cab. Packing List" temporary;
    //     SalesHeader: Record "Sales Header";
    //     SalesLine: Record "Sales Line";
    //     ItemTranslation: Record "Item Translation";
    //     Item: Record Item;
    //     ExistingPackingErr: Label 'Pre-Packing List already exists for this sales order. The existing one must be deleted to allow a new one to be created.';
    // begin
    //     CabPacking.SetRange("Tipo Registro", CabPacking."Tipo Registro"::"Cab. Packing List");
    //     case true of
    //         SourceDocType = 1:
    //             CabPacking.SetRange("Documento origen", CabPacking."Documento origen"::"Sales Order");
    //         SourceDocType = 5:
    //             CabPacking.SetRange("Documento origen", CabPacking."Documento origen"::"Sales Return Order");
    //     end;
    //     CabPacking.SetRange("Nº Pedido", SourceDocNo);
    //     if Cabpacking.FindFirst() then
    //         Error(ExistingPackingErr);
    //     CheckItemLotMandatory(SourceDocType, SourceDocNo);

    //     CabPacking.Init;
    //     CabPacking."Tipo Registro" := CabPacking."Tipo Registro"::"Cab. Packing List";
    //     case true of
    //         SourceDocType = 1:
    //             CabPacking."Documento origen" := CabPacking."Documento origen"::"Sales Order";
    //         SourceDocType = 5:
    //             CabPacking."Documento origen" := CabPacking."Documento origen"::"Sales Return Order";
    //     end;
    //     CabPacking."Nº Pedido" := SourceDocNo;
    //     CabPacking.Insert();

    //     SalesHeader.GET(SourceDocType, SourceDocNo);
    //     SalesLine.SetRange("Document Type", SourceDocType);
    //     SalesLine.SetRange("Document No.", SourceDocNo);
    //     SalesLine.SetRange(Type, SalesLine.Type::Item);
    //     SalesLine.SetFilter(Quantity, '<>0');
    //     SalesLine.FindFirst();
    //     Item.get(SalesLine."No.");
    //     CabPacking.Producto := Item."No.";
    //     CabPacking."Descripción" := Item.Description;
    //     if SalesHeader."Language Code" <> '' then
    //         if ItemTranslation.get(salesline."No.", '', SalesHeader."Language Code") then
    //             CabPacking."Descripción" := ItemTranslation.Description;
    //     CabPacking."Fecha Preparación" := Today;
    //     CabPacking.Modify();
    //     CreatePackingLotDetail(CabPacking, SalesLine);
    // end;
    //Q17184 +
    //Q17184 -
    procedure CheckItemLotMandatory(SalesDocType: Integer; SalesDocNo: Code[20])
    var
        SalesLine: Record "Sales Line";
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        TrackingSpecification: Record "Tracking Specification";
        ReservationEntry: Record "Reservation Entry";
        NoTrackingErr: Label 'Lot Number is required for Item %1 line %2.';
        NoQuantityErr: Label 'No Quantity to send';
        MultiLineErr: Label 'There can only be one Item Line in the order.';
    begin
        SalesLine.SetRange("Document Type", SalesDocType);
        SalesLine.SetRange("Document No.", SalesDocNo);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.COUNT > 1 then
            Error(MultiLineErr);
        SalesLine.SetFilter(Quantity, '<>0');
        if SalesLine.FindFirst() then
            if SalesLine."Quantity Shipped" < Salesline.Quantity then begin
                Item.get(SalesLine."No.");
                if Item."Item Tracking Code" <> '' then
                    if ItemTrackingCode.get(item."Item Tracking Code") then
                        if ItemTrackingCode."Lot Specific Tracking" then begin
                            ReservationEntry.SetRange("Source Type", DATABASE::"Sales Line");
                            ReservationEntry.SetRange("Source Subtype", 1);
                            ReservationEntry.SetRange("Source ID", SalesDocNo);
                            ReservationEntry.SetRange("Source Batch Name", '');
                            ReservationEntry.SetRange("Source Prod. Order Line", 0);
                            ReservationEntry.SetRange("Source Ref. No.", SalesLine."Line No.");
                            if ReservationEntry.IsEmpty then begin
                                TrackingSpecification.SetRange("Source Type", DATABASE::"Sales Line");
                                TrackingSpecification.SetRange("Source Subtype", 1);
                                TrackingSpecification.SetRange("Source ID", SalesDocNo);
                                TrackingSpecification.SetRange("Source Batch Name", '');
                                TrackingSpecification.SetRange("Source Prod. Order Line", 0);
                                TrackingSpecification.SetRange("Source Ref. No.", SalesLine."Line No.");
                                if TrackingSpecification.IsEmpty then
                                    Error(NoTrackingErr, SalesLine."No.", SalesLine."Line No.");
                            end;
                        end
            end else
                Error(NoQuantityErr);
    end;
    //Q17184 +
    //Q17184 -
    procedure CreatePackingLotDetail(CabPacking: Record "Cab. Pre-Packing List"; SalesLine: Record "Sales Line")
    var
        ReservationEntry: Record "Reservation Entry";
        LineasPrepacking: Record "Lineas Pre-Packing List";
    begin
        LineasPrepacking.Reset();
        LineasPrepacking.SetRange("Tipo Registro", CabPacking."Tipo Registro");
        LineasPrepacking.SetRange("Nº Pedido", SalesLine."Document No.");
        LineasPrepacking.SetRange("Nº Prepacking", CabPacking."Nº Prepacking");
        if LineasPrepacking.FindSet() then
            repeat
                LineasPrepacking.Delete();
            until LineasPrepacking.Next() = 0;

        ReservationEntry.SetRange("Source Type", DATABASE::"Sales Line");
        ReservationEntry.SetRange("Source Subtype", 1);
        ReservationEntry.SetRange("Source ID", SalesLine."Document No.");
        ReservationEntry.SetRange("Source Batch Name", '');
        ReservationEntry.SetRange("Source Prod. Order Line", 0);
        ReservationEntry.SetRange("Source Ref. No.", SalesLine."Line No.");
        if ReservationEntry.FindSet() then
            repeat
                CreatePackingBufferLine(ReservationEntry, CabPacking, SalesLine)
            until ReservationEntry.next() = 0;
    end;
    //Q17184 +
    //Q17184 -
    procedure CreatePackingBufferLine(VAR ReservationEntry: Record "Reservation Entry"; CabPacking: Record "Cab. Pre-Packing List"; SalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        ItemVariant: Record "Item Variant";
        PalletsPerShipment: Record "Pallets per shipment";
        PackingBuffer: Record "Packing Buffer" temporary;
        ToCalculateQty: Decimal;
        LineasPrepacking: Record "Lineas Pre-Packing List";
    begin
        SalesHeader.GET(Salesline."Document Type", SalesLine."Document No.");
        ItemVariant.GET(SalesLine."No.", SalesLine."Variant Code");
        PalletsPerShipment.Reset();
        PalletsPerShipment.SetRange("Pallet Code", SalesLine."Pallet Code");
        if PalletsPerShipment.FindFirst() then;

        PackingBuffer.DeleteAll();

        PackingBuffer.Init();
        PackingBuffer."Shipment No." := CabPacking."Nº Pedido";
        PackingBuffer."Lot No." := ReservationEntry."Lot No.";
        PackingBuffer."Container by Pallet" := PalletsPerShipment."Max. Num. of Packages";
        PackingBuffer."Qty. by Container" := ItemVariant."Cdad. por envase";
        PackingBuffer."Qty. by Lot" := ReservationEntry.Quantity;
        //if salesheader.'CAMPO CÓDIGO PALLET' then
        //    PackingBuffer."Pallet Code" := salesheader.'CAMPO CÓDIGO PALLET';
        //else begin
        // PalletsPerShipment.Reset();
        // PalletsPerShipment.SetRange("Transport Method", SalesHeader."Shipment Method Code");
        // PalletsPerShipment.SetFilter("Min. Num. of Packages", '>=%1', ItemVariant."Num. Env Pallet");
        // PalletsPerShipment.SetFilter("Max. Num. of Packages", '>=%1', ItemVariant."Num. Env Pallet");
        // if PalletsPerShipment.FindFirst() then

        // PackingBuffer."Pallet Code" := PalletsPerShipment."Pallet Code";
        PackingBuffer."Pallet Code" := SalesLine."Pallet Code";
        //end;
        ToCalculateQty := Round(PackingBuffer."Qty. by Lot" / PackingBuffer."Qty. by Container", 1, '<');
        PackingBuffer."Qty. Filled Container" := ToCalculateQty;
        ToCalculateQty := PackingBuffer."Qty. by Lot" - (PackingBuffer."Qty. by Container" * PackingBuffer."Qty. Filled Container");
        // PackingBuffer."Qty. Empty Container" := ToCalculateQty;
        // if PackingBuffer."Qty. Empty Container" > 0 then
        //     PackingBuffer."Cointainer Total" := PackingBuffer."Qty. Filled Container" + 1
        // else
        //     PackingBuffer."Cointainer Total" := PackingBuffer."Qty. Filled Container";
        PackingBuffer."Pallet Total" := Round(PackingBuffer."Cointainer Total" / PackingBuffer."Container by Pallet", 1, '>');
        if PackingBuffer.Insert() then begin
            CreatePackingBufferLineDetail(PackingBuffer, CabPacking, ItemVariant);
        end;
    end;
    //Q17184 +
    //Q17184 -
    procedure CreatePackingBufferLineDetail(PackingBuffer: Record "Packing Buffer"; CabPacking: Record "Cab. Pre-Packing List"; ItemVariant: Record "Item Variant")
    var
        PackingBufferDetail: Record "Packing Buffer Detail";
        TotalKg: Decimal;
        TotalPallet: Integer;
        ContPallets: Integer;
        TotalPack: Integer;
        FullPalletKg: Decimal;
        AdditionalPallet: Decimal;
        LineasPrepacking: Record "Lineas Pre-Packing List";
        LineNo: Integer;
        MaxEnvasesInicial: Integer;
        MaxEnvases: Integer;
        MinEnvaseInicial: Integer;
        MinEnvaseFinal: Integer;
        Sobrante: Decimal;
        TotalEnvases: Integer;
        EnvasesLlenos: Integer;
        EnvasesSobrantes: Integer;
        NPalletsMenor: Integer;
        PrimeraVuelta: Boolean;
        NVueltas: Integer;
        NPalletsMax: Integer;
    begin
        //LineNo := 0;
        TotalKg := ABS(PackingBuffer."Qty. by Lot");
        MaxEnvasesInicial := PackingBuffer."Container by Pallet";
        TotalPallet := Round((TotalKg / PackingBuffer."Qty. by Container") / PackingBuffer."Container by Pallet", 1, '>');
        TotalPack := Round(TotalKg / PackingBuffer."Qty. by Container", 1, '<');
        FullPalletKg := TotalKg - Sobrante;
        AdditionalPallet := TotalKg - TotalPallet;
        MinEnvaseInicial := 0;
        MinEnvaseFinal := 0;
        PrimeraVuelta := true;
        NPalletsMenor := 0;

        //calculos
        EnvasesLlenos := Round(TotalKg / PackingBuffer."Qty. by Container", 1, '<');
        Sobrante := TotalKg - (PackingBuffer."Qty. by Container" * TotalPack);
        if Sobrante > 0 then
            EnvasesSobrantes := 1
        else
            EnvasesSobrantes := 0;
        TotalEnvases := EnvasesLlenos + EnvasesSobrantes;
        ContPallets := TotalPallet;
        repeat

            if FullPalletKg > (PackingBuffer."Qty. by Container" * PackingBuffer."Container by Pallet") then begin
                FullPalletKg -= (PackingBuffer."Qty. by Container" * PackingBuffer."Container by Pallet");
            end else begin
                MinEnvaseInicial := Round(FullPalletKg / PackingBuffer."Qty. by Container", 1, '<');
                FullPalletKg -= FullPalletKg;
            end;
            if PrimeraVuelta AND (ContPallets = 1) then begin
                MinEnvaseFinal := MinEnvaseInicial;
                MaxEnvases := MaxEnvasesInicial;
                NPalletsMenor += 1;
            end;
            ContPallets -= 1;
            if TotalPallet > 2 then begin
                if (MaxEnvases - MinEnvaseFinal > 1) AND (ContPallets = 0) then begin
                    ContPallets := TotalPallet;
                    PrimeraVuelta := false;
                    NVueltas += 1;
                    if TotalPallet - NVueltas = 1 then begin
                        MaxEnvases -= 1;
                        MinEnvaseFinal += 1;
                        NPalletsMenor += 1;
                    end else begin
                        MinEnvaseFinal += 1;
                        NPalletsMenor += 1;
                    end;
                end;
            end else begin
                if TotalPallet = 1 then begin
                    MaxEnvases := MinEnvaseInicial;
                    MinEnvaseFinal := MinEnvaseInicial;
                    //ContPallets := TotalPallet;
                    PrimeraVuelta := false
                end else begin
                    if (MaxEnvases - MinEnvaseFinal > 1) AND (ContPallets = 0) then begin
                        ContPallets := TotalPallet;
                        PrimeraVuelta := false;
                        MaxEnvases -= 1;
                        MinEnvaseFinal += 1;
                        // NPalletsMenor += 1;
                    end;
                end;
            end;
        until ContPallets = 0;

        //NPalletsMenor := Round(EnvasesLlenos / MinEnvaseFinal, 1, '>');
        TotalPallet := Round((TotalKg / PackingBuffer."Qty. by Container") / PackingBuffer."Container by Pallet", 1, '>');

        NPalletsMax := Round(EnvasesLlenos / MaxEnvases, 1, '<');

        if MaxEnvases = MinEnvaseFinal then
            NPalletsMenor := TotalPallet;

        LineasPrepacking.Reset();
        LineasPrepacking.SetRange("Tipo Registro", CabPacking."Tipo Registro");
        LineasPrepacking.SetRange("Nº Pedido", PackingBuffer."Shipment No.");
        LineasPrepacking.SetRange("Nº Prepacking", CabPacking."Nº Prepacking");
        if LineasPrepacking.FindLast() then
            LineNo := LineasPrepacking."Nº Linea Prepacking";

        if TotalEnvases = EnvasesSobrantes then begin
            LineNo += 10000;
            LineasPrepacking.Init();
            LineasPrepacking.Validate("Tipo Registro", CabPacking."Tipo Registro");
            LineasPrepacking.Validate("Nº Pedido", PackingBuffer."Shipment No.");
            LineasPrepacking.Validate("Nº Prepacking", CabPacking."Nº Prepacking");
            LineasPrepacking.Validate("Nº Linea Prepacking", LineNo);
            LineasPrepacking.Insert(true);

            LineasPrepacking.Validate("Nº lote", PackingBuffer."Lot No.");
            LineasPrepacking.Validate("Peso Neto/Package", Sobrante);
            LineasPrepacking.Validate("Cód. Env. (Pallets)", PackingBuffer."Pallet Code");
            LineasPrepacking.Validate("Cód. Env. (Pack.)", ItemVariant."Cod. Envase Pack");
            LineasPrepacking.Validate("Cdad.Cód.Env. (Pallet)", 0);
            LineasPrepacking.Validate("Cdad.Cód.Env. (Pack.)", 1);
            LineasPrepacking.Modify();
        end else begin

            LineNo += 10000;
            LineasPrepacking.Init();
            LineasPrepacking.Validate("Tipo Registro", CabPacking."Tipo Registro");
            LineasPrepacking.Validate("Nº Pedido", PackingBuffer."Shipment No.");
            LineasPrepacking.Validate("Nº Prepacking", CabPacking."Nº Prepacking");
            LineasPrepacking.Validate("Nº Linea Prepacking", LineNo);
            LineasPrepacking.Insert(true);

            LineasPrepacking.Validate("Nº lote", PackingBuffer."Lot No.");
            LineasPrepacking.Validate("Peso Neto/Package", PackingBuffer."Qty. by Container");
            LineasPrepacking.Validate("Cód. Env. (Pallets)", PackingBuffer."Pallet Code");
            LineasPrepacking.Validate("Cód. Env. (Pack.)", ItemVariant."Cod. Envase Pack");
            LineasPrepacking.Validate("Cdad.Cód.Env. (Pallet)", NPalletsMenor);
            LineasPrepacking.Validate("Cdad.Cód.Env. (Pack.)", MinEnvaseFinal);
            LineasPrepacking.Modify();

            if NPalletsMenor < TotalPallet then begin
                LineNo += 10000;
                LineasPrepacking.Init();
                LineasPrepacking.Validate("Tipo Registro", CabPacking."Tipo Registro");
                LineasPrepacking.Validate("Nº Pedido", PackingBuffer."Shipment No.");
                LineasPrepacking.Validate("Nº Prepacking", CabPacking."Nº Prepacking");
                LineasPrepacking.Validate("Nº Linea Prepacking", LineNo);
                LineasPrepacking.Insert(true);

                LineasPrepacking.Validate("Nº lote", PackingBuffer."Lot No.");
                LineasPrepacking.Validate("Peso Neto/Package", PackingBuffer."Qty. by Container");
                LineasPrepacking.Validate("Cód. Env. (Pallets)", PackingBuffer."Pallet Code");
                LineasPrepacking.Validate("Cód. Env. (Pack.)", ItemVariant."Cod. Envase Pack");
                LineasPrepacking.Validate("Cdad.Cód.Env. (Pallet)", TotalPallet - NPalletsMenor);
                LineasPrepacking.Validate("Cdad.Cód.Env. (Pack.)", MaxEnvases);
                LineasPrepacking.Modify();

            end;

            if EnvasesSobrantes = 1 then begin
                LineNo += 10000;
                LineasPrepacking.Init();
                LineasPrepacking.Validate("Tipo Registro", CabPacking."Tipo Registro");
                LineasPrepacking.Validate("Nº Pedido", PackingBuffer."Shipment No.");
                LineasPrepacking.Validate("Nº Prepacking", CabPacking."Nº Prepacking");
                LineasPrepacking.Validate("Nº Linea Prepacking", LineNo);
                LineasPrepacking.Insert(true);

                LineasPrepacking.Validate("Nº lote", PackingBuffer."Lot No.");
                LineasPrepacking.Validate("Peso Neto/Package", Sobrante);
                LineasPrepacking.Validate("Cód. Env. (Pallets)", PackingBuffer."Pallet Code");
                LineasPrepacking.Validate("Cód. Env. (Pack.)", ItemVariant."Cod. Envase Pack");
                LineasPrepacking.Validate("Cdad.Cód.Env. (Pallet)", 0);
                LineasPrepacking.Validate("Cdad.Cód.Env. (Pack.)", 1);
                LineasPrepacking.Modify();
            end;
        end;
    end;
    //Q17184 +
}