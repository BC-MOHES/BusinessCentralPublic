/// <summary>
/// PageExtension "ExtPurchaseOrder" (ID 50019) extends Record purchase order.
/// </summary>
pageextension 50019 ExtPurchaseOrder extends "purchase order"
{
    layout
    {
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(38), "Source Subtype Filter" = field("Document Type"), "Source No. Filter" = field("No.");
            }
        }
        addlast(General)
        {
            field("Nº propuesta compra"; "Nº propuesta compra")
            {

                ApplicationArea = all;

            }
            field("Pedido en homologación"; "Pedido en homologación")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(Completado; Completado)
            {
                ApplicationArea = All;
                Editable = false;
            }

            usercontrol(pdf; PDF)
            {
                ApplicationArea = all;

                trigger DownloadPDF(pdfToNav: text)
                var
                    TempBlob: Codeunit "Temp Blob";
                    Convert64: Codeunit "Base64 Convert";
                    Ins: InStream;
                    Outs: OutStream;
                    Filename: Text;
                begin
                    if pdfToNav <> '' then begin
                        Filename := Rec."No." + '.pdf';
                        TempBlob.CreateInStream(Ins);
                        TempBlob.CreateOutStream(Outs);
                        Convert64.FromBase64(pdfToNav, Outs);
                        DownloadFromStream(Ins, 'Download', '', '', Filename);
                    end;
                end;
            }
        }
        addafter(PurchLines)
        {
            part(CargosProducto; "Cargos producto")
            {
                ApplicationArea = all;
                SubPageLink = "Nº pedido" = field("No.");
            }
        }
        addafter(Control1900383207)
        {
            part(ImagenCardPart; "Imagen Card Part")
            {
                ApplicationArea = All;
                SubPageLink = "No. pedido" = field("No.");
            }
        }

        modify("Shipment Method Code")
        {
            ApplicationArea = All;
        }

    }
    actions
    {
        addlast(Processing)
        {

            action(HacerFoto)
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Take Photo';
                Image = Camera;

                trigger OnAction()
                var
                    Camara: page CameraJS;
                begin
                    Camara.SetNoPedido(Rec."No.");
                    Camara.SetTipoPedido(1);
                    Camara.RunModal();
                end;
            }
        }
        addlast(Print)
        {
            //Q15964
            action(PrintPDF)
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Print Order';
                Image = PrintVoucher;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                    MergePDF: Codeunit MergePDF;
                    Recref1: RecordRef;
                    PurchaseLine: Record "Purchase Line";
                    CDCDoc: Record "CDC Document";
                    PurchasesPayabalesSetup: Record "Purchases & Payables Setup";
                    TempFile: Record "CDC Temp File" temporary;
                begin
                    //MoehsMgt.PrintPDF(Rec);
                    PurchasesPayabalesSetup.Get();

                    //Informe pedido
                    PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
                    PurchaseHeader.FindFirst();
                    PurchaseHeader.SetRange("No.", Rec."No.");
                    Recref1.GetTable(PurchaseHeader);
                    AddReportToMerge(Report::"Pedido compra BC", Recref1);

                    //PDF del producto
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                    PurchaseLine.SetRange("Document No.", Rec."No.");
                    PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                    if PurchaseLine.FindFirst() then begin
                        CDCDoc.Reset();
                        CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Shipping Document Category");
                        CDCDoc.SetRange("Source Record No.", PurchaseLine."No.");
                        if CDCDoc.FindFirst() then begin
                            IF NOT CDCDoc.GetMiscFile(TempFile) THEN
                                EXIT;
                            AddBase64pdf(TempFile.GetDataAsBase64EncodedText());
                        end;
                    end;

                    //PDF Requerimientos
                    Clear(TempFile);
                    CDCDoc.Reset();
                    if (Rec."Language Code" = '') OR (Rec."Language Code" = 'ESP') then
                        CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Delivery Req. Spanish")
                    else
                        CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Delivery Req. English");
                    CDCDoc.SetRange("Source Record No.", '');
                    if CDCDoc.FindFirst() then begin
                        IF NOT CDCDoc.GetMiscFile(TempFile) THEN
                            EXIT;
                        AddBase64pdf(TempFile.GetDataAsBase64EncodedText());
                    end;

                    CurrPage.pdf.MergePDF(format(GetJArray()));
                end;
            }
        }

        modify(Release)
        {
            trigger OnBeforeAction()
            var
                UserSetup: Record "User Setup";
                IntroducirRFID: Page "Introducir RFID";
                UsuarioRFID: Record "Usuarios RFID";
                Text003_RFID: Label 'You are not authorized to receive';
                UsuarioServicio: Boolean;
                Item: Record Item;
                PurchLine: Record "Purchase Line";
                Text001: Label 'It can only be launched if the manufacturer is informed in the order line';
            begin
                PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                PurchLine.SetRange("Document No.", Rec."No.");
                if PurchLine.FindFirst() then begin
                    if Item.get(PurchLine."No.") then begin
                        if (Item."Use Only Approved Manufact") and (PurchLine."Manufacturer Code" = '') then
                            Error(Text001);
                    end;
                end;



            end;
        }
        modify(Post)
        {
            trigger OnBeforeAction()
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
                                Rec."Usuario RFID" := ScannerPage.GetUsuario();
                                Rec.Modify();
                            end;
                            if Rec."Usuario RFID" = '' then begin
                                Error(Text003);
                            end;
                        end
                        else begin
                            if Selected = 2 then begin
                                //ENTRADA A TRAVÉS DE RFID
                                if IntroducirRFID.RunModal() = Action::OK then begin
                                    if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                        Error(Text003_RFID);
                                    Rec."Usuario RFID" := UsuarioRFID."User Name";
                                    Rec.Modify();
                                end
                                else
                                    Error(Text004);
                            end
                            else begin
                                if Rec."Usuario RFID" = '' then
                                    Error(Text004);
                            end;
                        end;
                    end;
                end;
            end;
        }
        modify("&Print")
        {
            trigger OnAfterAction()
            begin
                //PrintItemReq();
                //PrintSpecReq();
            end;
        }
    }

    // trigger OnDeleteRecord(): Boolean
    // var
    //     PurchLine: Record "Purchase Line";
    //     VarCodeContratoCompra: Code[20];
    //     VarQty: Decimal;
    //     VarContratoCompra: Record "Líneas contrato";
    // begin
    //     PurchLine.SetFilter("Document Type", '=%1', Rec."Document Type"::Order);
    //     PurchLine.SetFilter("Document No.", '=%1', Rec."No.");
    //     if PurchLine.FindSet() then
    //         repeat
    //             if PurchLine."Nº contrato compra" <> '' then begin
    //                 VarCodeContratoCompra := PurchLine."Nº contrato compra";
    //                 VarQty := PurchLine.Quantity;
    //                 if VarContratoCompra.Get(VarCodeContratoCompra, 10000) then begin
    //                     VarContratoCompra."Outstanding Quantity" := VarContratoCompra."Outstanding Quantity" + VarQty;
    //                     VarContratoCompra.Modify();
    //                 end;
    //             end;
    //         until PurchLine.Next() = 0
    // end;

    local procedure PrintItemReq()
    var
        CDCDoc: Record "CDC Document";
        PurchasesPayabalesSetup: Record "Purchases & Payables Setup";
        PurchaseLine: Record "Purchase Line";

        Text001: Label 'There is no manual for the selected product';
    begin
        PurchasesPayabalesSetup.Get();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", Rec."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindFirst() then begin
            CDCDoc.Reset();
            CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Shipping Document Category");
            CDCDoc.SetRange("Source Record No.", PurchaseLine."No.");
            if CDCDoc.FindFirst() then
                CDCDoc.OpenPdfFile()
            else
                Error(Text001);
        end;
    end;

    local procedure PrintSpecReq()
    var
        CDCDoc: Record "CDC Document";
        PurchasesPayabalesSetup: Record "Purchases & Payables Setup";
        Text001: Label 'There is no requirement';
    begin
        PurchasesPayabalesSetup.Get();

        CDCDoc.Reset();
        if (Rec."Language Code" = '') OR (Rec."Language Code" = 'ESP') then
            CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Delivery Req. Spanish")
        else
            CDCDoc.SetRange("Document Category Code", PurchasesPayabalesSetup."Delivery Req. English");
        CDCDoc.SetRange("Source Record No.", '');
        if CDCDoc.FindFirst() then
            CDCDoc.OpenPdfFile()
        else
            Error(Text001);
    end;

    procedure AddReportToMerge(ReportID: Integer; RecRef: RecordRef)
    var
        Tempblob: Codeunit "Temp Blob";
        Ins: InStream;
        Outs: OutStream;
        Parameters: Text;
        Convert: Codeunit "Base64 Convert";
    begin
        Tempblob.CreateInStream(Ins);
        Tempblob.CreateOutStream(Outs);
        Parameters := '';
        Report.SaveAs(ReportID, Parameters, ReportFormat::Pdf, Outs, RecRef);
        Clear(JObjectPDFToMerge);
        JObjectPDFToMerge.Add('pdf', Convert.ToBase64(Ins));
        JArrayPDFToMerge.Add(JObjectPDFToMerge);
    end;

    procedure AddBase64pdf(base64pdf: text)
    begin
        Clear(JObjectPDFToMerge);
        JObjectPDFToMerge.Add('pdf', base64pdf);
        JArrayPDFToMerge.Add(JObjectPDFToMerge);
    end;

    procedure ClearPDF()
    begin
        Clear(JArrayPDFToMerge);
    end;

    procedure GetJArray() JArrayPDF: JsonArray;
    begin
        JArrayPDF := JArrayPDFToMerge;
    end;

    var
        JObjectPDFToMerge: JsonObject;
        JArrayPDFToMerge: JsonArray;
        JObjectPDF: JsonObject;
        g_codUsario: Code[50];
}
