report 50038 "Pre-Packing List"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Almacen/ALM016_PackingList/Pre-PackingListNew.rdl';

    Caption = 'PackingList';

    dataset
    {
        dataitem("Cab. Pre-Packing List"; 50036)
        {
            RequestFilterFields = "Nº Prepacking";
            CalcFields = "Total Cdad. Pallets", "Total Cdad. Packages", "Total Peso Neto (Kg)", "Total Peso Bruto (Kg)", "Total Vol. Real (m3)", "Total Vol. Ap. (m3)", "Albarán venta";
            DataItemTableView = SORTING("Tipo Registro", "Nº Prepacking", "Nº Pedido");
            column(ShipmentMethodDescription; ShipmentMethod.Description)
            {
            }
            column(Logo; CompanyInfo.Picture)
            {
            }
            column(LogoNew; CompanyInfo.NewLogo)
            {
            }
            column(LogoVisibility; CompanyInfo.ActivarNewLogo)
            {

            }
            column(DocType_SalesHeader; "Cab. Pre-Packing List"."Tipo Registro")
            {
            }
            column(No_SalesHeader; "Cab. Pre-Packing List"."Nº Prepacking")
            {
            }
            column(TituloReportLb; TituloReport)
            {
            }
            column(ShipmentByLb; ShipmentBy)
            {
            }
            column(CustomerCaption; CustomerLb)
            {
            }
            column(NotaEntregaLb; NotaEntrega)
            {
            }
            column(IncotermLb; Incoterm)
            {
            }
            column(OrderNoCaptionLbl; OrderNoCaption)
            {
            }
            column(DosierCaption; DosierLb)
            {
            }
            column(FPcaption; FP)
            {
            }
            column(FDcaption; FD)
            {
            }
            column(ShiptoAddressCaption; ShiptoAddressCaptionLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(Observaciones; "Cab. Pre-Packing List".Commets)
            {
            }
            dataitem(CopyLoop; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; 2000000026)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CustAddr1; CustAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CompanyCP; CompanyInfo."Post Code")
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(BilltoCustNo_SalesHeader; SalesHeader."Bill-to Customer No.")
                    {
                    }
                    column(ReferenceTextLb; ReferenceText)
                    {
                    }
                    column(YourRef_SalesHeader; SalesHeader."External Document No.")
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(CompanyAddr7; CompanyAddr[7])
                    {
                    }
                    column(SalesHeaderNo1; "Cab. Pre-Packing List".Envío)
                    {
                    }
                    column(NombreClienteValue; txtNombreLargoCliente)
                    {
                    }
                    column(FechaPreValue; FechaPrometida)
                    {
                    }
                    column(FechaDispValue; "Cab. Pre-Packing List"."Fecha Disponibilidad")
                    {
                    }
                    column(IncotermValue; ShipmentMethod.Code)
                    {
                    }
                    column(ShipmentByValue; TMetodoEnvio.Description)
                    {
                    }
                    column(NumDosierValue; NumDosier)
                    {
                    }
                    column(NumOrden; "Cab. Pre-Packing List"."Nº Pedido")
                    {
                    }
                    column(ConEnvio; SalesHeader."Shipment Method Code")
                    {
                    }
                    column(PobIncoterm; SalesHeader."Población Incoterm")
                    {
                    }
                    column(MeTransp; WTransMet)
                    {
                    }
                    dataitem("Lineas Pre-Packing List"; 50037)
                    {
                        DataItemLink = "Tipo Registro" = FIELD("Tipo Registro"),
                                       "Nº Prepacking" = FIELD("Nº Prepacking");
                        DataItemLinkReference = "Cab. Pre-Packing List";
                        DataItemTableView = SORTING("Tipo Registro", "Envío", "Nº Linea envío");
                        column(TotalPaletsCab; "Cab. Pre-Packing List"."Total Cdad. Pallets")
                        {
                        }
                        column(TotalPackagesCab; "Cab. Pre-Packing List"."Total Cdad. Packages")
                        {
                        }
                        column(TotalNetoCab; "Cab. Pre-Packing List"."Total Peso Neto (Kg)")
                        {
                        }
                        column(TotalBrutoCab; round("Cab. Pre-Packing List"."Total Peso Bruto (Kg)", 0.01, '='))
                        {
                        }
                        column(TotalVolRealCab; "Cab. Pre-Packing List"."Total Vol. Real (m3)")
                        {
                        }
                        column(TotalVolApaCab; "Cab. Pre-Packing List"."Total Vol. Ap. (m3)")
                        {
                        }
                        column(ProductoNombre; TraduccionItem)
                        {
                        }
                        column(PesoNetoPackage; "Lineas Pre-Packing List"."Peso Neto/Package")
                        {
                        }
                        column(PesoBrutoPackage; "Lineas Pre-Packing List"."Peso Bruto/Package")
                        {
                        }
                        column(TotalNeto; "Lineas Pre-Packing List"."Total Peso Neto")
                        {
                        }
                        column(TotalBruto; "Lineas Pre-Packing List"."Total Peso Bruto")
                        {
                        }
                        column(Pallets; "Lineas Pre-Packing List"."Cdad.Cód.Env. (Pallet)")
                        {
                        }
                        column(Packs; "Lineas Pre-Packing List"."Cdad.Cód.Env. (Pack.)")
                        {
                        }
                        column(Packages; "Lineas Pre-Packing List"."Cdad. Packages")
                        {
                        }
                        column(LabelXcaption; LabelX)
                        {
                        }
                        column(Lote; "Lineas Pre-Packing List"."Nº lote")
                        {
                        }
                        column(PackageNoEtiqLb; PackageNoEtiq)
                        {
                        }
                        column(PalletsEtiqLb; PalletsEtiq)
                        {
                        }
                        column(ProductoEtiqLb; ProductoEtiq)
                        {
                        }
                        column(PNetoEtiqLb; PNetoTxt)
                        {
                        }
                        column(PBrutoEtiqLb; PBrutoTxt)
                        {
                        }
                        column(TNetoEtiqLb; TNetoTxt)
                        {
                        }
                        column(TBrutoEtiqLb; TBrutoTxt)
                        {
                        }
                        column(PalletEtiqLb; PalletEtiq)
                        {
                        }
                        column(CdadPackEtiqLb; CdadPackEtiq)
                        {
                        }
                        column(LoteEtiqLb; LoteEtiq)
                        {
                        }
                        column(PackageEtiqLb; PackageEtiq)
                        {
                        }
                        column(VolRealEtiqLb; VolRealEtiq)
                        {
                        }
                        column(VolApaEtiqLb; VolApaEtiq)
                        {
                        }
                        column(NombreEnvase; TEnvase.Nombre)
                        {
                        }
                        column(NombreEnvase2; TEnvase2.Nombre)
                        {
                        }
                        column(ChemicalName; ChemicalName)
                        {

                        }
                        column(NumCAS; NumCAS)
                        {

                        }
                        column(TMHeader_Number; '')
                        {
                        }
                        column(TMHeader_Text; '')
                        {
                        }
                        column(TMHeader_Italic; '')
                        {
                        }
                        column(TMHeader_Bold; '')
                        {
                        }
                        column(TMHeader_Underline; '')
                        {
                        }
                        column(TMHeader_Color; '')
                        {
                        }
                        column(TMFooter_Number; '')
                        {
                        }
                        column(TMFooter_Text; '')
                        {
                        }
                        column(TMFooter_Italic; '')
                        {
                        }
                        column(TMFooter_Bold; '')
                        {
                        }
                        column(TMFooter_Underline; '')
                        {
                        }
                        column(TMFooter_Color; '')
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            ItemTranslation: Record "Item Translation";
                        begin
                            CLEAR(TEnvase);
                            CLEAR(TEnvase2);
                            TItem.GET("Lineas Pre-Packing List".Producto);
                            IF "Lineas Pre-Packing List"."Cód. Env. (Pack.)" <> '' THEN BEGIN
                                TEnvase.GET(1, "Lineas Pre-Packing List"."Cód. Env. (Pack.)");
                                //  TEnvase.TranslateDescription(TEnvase,SalesHeader."Language Code");
                            END;
                            IF "Lineas Pre-Packing List"."Cód. Env. (Pallets)" <> '' THEN BEGIN
                                TEnvase2.GET(0, "Lineas Pre-Packing List"."Cód. Env. (Pallets)");
                                //  TEnvase2.TranslateDescription(TEnvase2,SalesHeader."Language Code");
                            END;

                            //TRADUCCIÓN DEL NOMBRE DEL PRODUCTO
                            ItemTranslation.SetRange("Item No.", "Lineas Pre-Packing List".Producto);
                            ItemTranslation.SetRange("Language Code", 'ENU');
                            if ItemTranslation.FindFirst() then
                                TraduccionItem := ItemTranslation.Description
                            else
                                TraduccionItem := "Cab. Pre-Packing List"."Descripción";


                        end;
                    }
                    // dataitem(TMHeader; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMHeader_Number; TMHeader.Number)
                    //     {
                    //     }
                    // column(TMHeader_Text;TempTMLine.Text)
                    // {
                    // }
                    // column(TMHeader_Italic;TempTMLine.Italic)
                    // {
                    // }
                    // column(TMHeader_Bold;TempTMLine.Bold)
                    // {
                    // }
                    // column(TMHeader_Underline;TempTMLine.Underline)
                    // {
                    // }
                    // column(TMHeader_Color;TempTMLine.Color)
                    // {
                    // }

                    // trigger OnAfterGetRecord()
                    // begin
                    //     //-166
                    //     IF Number = 1 THEN
                    //       TempTMLine.FINDFIRST
                    //     ELSE
                    //       TempTMLine.NEXT;
                    //     //+166
                    // end;

                    // trigger OnPreDataItem()
                    // begin
                    //     //-166
                    //     // TMEngine.GetTextSetForReport(TempTMLine,SalesHeader."Text Set ID Header",CurrReport.OBJECTID(FALSE));
                    //     SETRANGE(Number, 1, TempTMLine.COUNT);
                    //     //+166
                    // end;
                    // }
                    // dataitem(TMFooter; 2000000026)
                    // {
                    //     DataItemTableView = SORTING(Number);
                    //     column(TMFooter_Number; TMFooter.Number)
                    //     {
                    //     }
                    // column(TMFooter_Text;TempTMLine.Text)
                    // {
                    // }
                    // column(TMFooter_Italic;TempTMLine.Italic)
                    // {
                    // }
                    // column(TMFooter_Bold;TempTMLine.Bold)
                    // {
                    // }
                    // column(TMFooter_Underline;TempTMLine.Underline)
                    // {
                    // }
                    // column(TMFooter_Color;TempTMLine.Color)
                    // {
                    // }

                    // trigger OnAfterGetRecord()
                    // begin
                    //     //-166
                    //     IF Number = 1 THEN
                    //       TempTMLine.FINDFIRST
                    //     ELSE
                    //       TempTMLine.NEXT;
                    //     //+166
                    // end;

                    // trigger OnPreDataItem()
                    // begin
                    //     //-166
                    //     // TMEngine.GetTextSetForReport(TempTMLine,SalesHeader."Text Set ID Footer",CurrReport.OBJECTID(FALSE));
                    //     SETRANGE(Number, 1, TempTMLine.COUNT);
                    //     //+166
                    // end;
                    // }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtSalesLine: Record 37 temporary;
                    SalesPost: Codeunit 80;
                    TempSalesLine: Record 37 temporary;
                    TempSalesLineDisc: Record 37 temporary;
                begin
                    IF Number > 1 THEN BEGIN
                        OutputNo += 1;
                    END;
                    CurrReport.PAGENO := 1;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := ABS(NoOfCopies) + 1;
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;

                    //-->INC0000166
                    TItem.reset();
                    TItem.GET("Cab. Pre-Packing List".Producto);
                    IF TItem."Chemical Name" <> '' THEN
                        ChemicalName := ChemNameLbl + FORMAT(TItem."Chemical Name")
                    ELSE
                        ChemicalName := '';

                    TItem.reset();
                    TItem.GET("Cab. Pre-Packing List".Producto);
                    IF TItem."Nº CAS" <> '' THEN
                        NumCas := 'CAS: ' + FORMAT(TItem."Nº CAS")
                    ELSE
                        NumCas := '';
                    //<--INC0000166
                end;
            }

            trigger OnAfterGetRecord()
            var
                recCustomer: Record 18;
                SalesInvoice: Record "Sales Header";
            begin
                SalesHeader.GET("Cab. Pre-Packing List"."Documento origen", "Cab. Pre-Packing List"."Nº Pedido");
                CurrReport.Language := Languagev.GetLanguageIdOrDefault(format('ENU'));

                if TransMet.GET(SalesHeader."Transport Method") then
                    WTransMet := TransMet.Description;

                //GRAMOS O KG

                if "Cab. Pre-Packing List"."Packing en GR" then begin
                    PNetoTxt := PNetoEtiqGR;
                    PBrutoTxt := PBrutoEtiqGR;
                    TNetoTxt := TNetoEtiqGR;
                    TBrutoTxt := TBrutoEtiqGR;
                end
                else begin
                    PNetoTxt := PNetoEtiq;
                    PBrutoTxt := PBrutoEtiq;
                    TNetoTxt := TNetoEtiq;
                    TBrutoTxt := TBrutoEtiq;
                end;



                IF "Cab. Pre-Packing List"."Tipo Registro" = 0 THEN BEGIN
                    SalesHeader.GET("Cab. Pre-Packing List"."Documento origen", "Cab. Pre-Packing List"."Nº Pedido");
                    //FormatAddr.Company(CompanyAddr,CompanyInfo);
                    CompanyAddr[1] := CompanyInfo.Name;
                    CompanyAddr[2] := CompanyInfo.Address;
                    CompanyAddr[3] := CompanyInfo."Address 2";
                    CompanyAddr[4] := CompanyInfo.City;
                    CompanyAddr[5] := CompanyInfo.County;
                    CompanyAddr[6] := 'Tel. ' + FORMAT(CompanyInfo."Phone No.") + ' - ';
                    CompanyAddr[7] := CompanyInfo."Phone No. 2";

                    IF SalesHeader."Shipment Method Code" = '' THEN
                        //ShipmentMethod.INIT
                        CLEAR(ShipmentMethod)
                    ELSE BEGIN
                        ShipmentMethod.GET(SalesHeader."Shipment Method Code");
                    END;
                    //ExternalDoc:=SalesHeader."External Document No.";
                    ExternalDoc := SalesHeader."External Document No.";
                    NombreCliente := SalesHeader."Bill-to Name";
                    //-128
                    txtNombreLargoCliente := NombreCliente;
                    IF recCustomer.GET(SalesHeader."Bill-to Customer No.") THEN BEGIN
                        IF recCustomer."Extended Name" <> '' THEN
                            txtNombreLargoCliente := recCustomer."Extended Name";
                    END;
                    //+128
                    FormatAddr.SalesHeaderShipTo(CustAddr, CustAddr, SalesHeader);
                    FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, SalesHeader);
                    FechaPrometida := SalesHeader."Shipment Date";
                    IF SalesHeader."Transport Method" = '' THEN
                        TMetodoEnvio.INIT
                    ELSE
                        TMetodoEnvio.GET(SalesHeader."Transport Method");
                END
                ELSE BEGIN
                    SalesShipHeader.GET("Cab. Pre-Packing List"."Albarán venta");
                    //FormatAddr.Company(CompanyAddr,CompanyInfo);
                    CompanyAddr[1] := CompanyInfo.Name;
                    CompanyAddr[2] := CompanyInfo.Address;
                    CompanyAddr[3] := CompanyInfo."Address 2";
                    CompanyAddr[4] := CompanyInfo.City;
                    CompanyAddr[5] := CompanyInfo.County;
                    CompanyAddr[6] := 'Tel. ' + FORMAT(CompanyInfo."Phone No.") + ' - ';
                    CompanyAddr[7] := CompanyInfo."Phone No. 2";

                    IF SalesShipHeader."Shipment Method Code" = '' THEN
                        //ShipmentMethod.INIT
                        CLEAR(ShipmentMethod)
                    ELSE BEGIN
                        ShipmentMethod.GET(SalesShipHeader."Shipment Method Code");
                    END;
                    //ExternalDoc:=SalesShipHeader."External Document No.";
                    ExternalDoc := SalesShipHeader."Sell-to Contact";
                    NombreCliente := SalesShipHeader."Bill-to Name";
                    //-128
                    txtNombreLargoCliente := NombreCliente;
                    IF recCustomer.GET(SalesShipHeader."Bill-to Customer No.") THEN BEGIN
                        IF recCustomer."Extended Name" <> '' THEN
                            txtNombreLargoCliente := recCustomer."Extended Name";
                    END;
                    //+128

                    FormatAddr.SalesShptShipTo(CustAddr, SalesShipHeader);
                    IF SalesShipHeader."Transport Method" = '' THEN
                        TMetodoEnvio.INIT
                    ELSE
                        TMetodoEnvio.GET(SalesShipHeader."Transport Method");
                    IF SalesHeader.GET(1, SalesShipHeader."Order No.") THEN
                        FechaPrometida := SalesHeader."Shipment Date"
                END;

                NumDosier := '';
                // LineasVenta.RESET;
                // LineasVenta.SETCURRENTKEY(LineasVenta."Packing List No.");
                // LineasVenta.SETRANGE("Packing List No.", "Cab. Pre-Packing List"."Nº Prepacking");
                // IF LineasVenta.FINDFIRST THEN BEGIN
                //     SalesHeader2.GET(LineasVenta."Document Type", LineasVenta."Document No.");
                //     NumDosier := SalesHeader2."Posting No."
                // END
                // ELSE BEGIN
                //     HistLineasVenta.RESET;
                //     HistLineasVenta.SETCURRENTKEY(HistLineasVenta."Packing List No.");
                //     HistLineasVenta.SETRANGE("Packing List No.", "Cab. Pre-Packing List"."Nº Prepacking");
                //     IF HistLineasVenta.FINDFIRST THEN
                //         NumDosier := HistLineasVenta."Document No.";
                // END;
                SalesInvoice.Reset();
                SalesInvoice.SetRange("Document Type", SalesInvoice."Document Type"::Invoice);
                SalesInvoice.SetRange("Nº pedido", "Cab. Pre-Packing List"."Nº Pedido");
                if SalesInvoice.FindFirst() then begin
                    NumDosier := SalesInvoice."Posting No.";
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {

        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
        CompanyInfo.CalcFields(NewLogo);
    end;

    var
        ShipmentMethod: Record 10;
        CompanyInfo: Record 79;
        CompanyInfo1: Record 79;
        CompanyInfo2: Record 79;
        CompanyInfo3: Record 79;
        TransMet: Record 259;
        FormatAddr: Codeunit 365;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        OutputNo: Integer;
        "//NUEVO": Integer;
        SalesHeader: Record 36;
        LineasPacking: Record 50037;
        TituloReport: Label 'PACKING LIST / DELIVERY NOTE';
        ShipmentBy: Label 'SENT BY: ';
        CustomerLb: Label 'Customer: ';
        NotaEntrega: Label 'Delivery Note No.: ';
        TraduccionItem: Text;
        Incoterm: Label 'Incoterm: ';
        OrderNoCaption: Label 'Order No.: ';
        DosierLb: Label 'Dossier No.: ';
        FP: Label 'P.D.: ';
        FD: Label 'F.D.: ';
        ShiptoAddressCaptionLbl: Label 'Destination: ';
        TMetodoEnvio: Record 259;
        ReferenceText: Label 'External Doc.: ';
        TItem: Record 27;
        LabelX: Label 'x';
        PackageNoEtiq: Label 'No. Packages';
        ProductoEtiq: Label 'Item';

        //
        PNetoEtiq: Label 'Net Weight Unitary Kgs.';
        PBrutoEtiq: Label 'Gross Weight Unitary Kgs.';
        TNetoEtiq: Label 'Total Net Weight Kg';
        TBrutoEtiq: Label 'Total Gross Weight Kg';

        PNetoEtiqGR: Label 'Net Weight Unitary grs.';
        PBrutoEtiqGR: Label 'Gross Weight Unitary grs.';
        TNetoEtiqGR: Label 'Total Net Weight gr';
        TBrutoEtiqGR: Label 'Total Gross Weight gr';

        PNetoTxt: Text;
        PBrutoTxt: Text;
        TNetoTxt: Text;
        TBrutoTxt: Text;

        //
        PalletEtiq: Label 'Pallet';
        CdadPackEtiq: Label 'Qty. Package';
        LoteEtiq: Label 'Batch No.';
        PackageEtiq: Label 'Package: ';
        VolRealEtiq: Label 'Volume (m3): ';
        VolApaEtiq: Label 'A.V. (m3): ';
        TEnvase: Record 50008;
        SalesShipHeader: Record 110;
        ExternalDoc: Text[50];
        NombreCliente: Text[100];
        CurrReportPageNoCaptionLbl: Label 'Page';
        NumDosier: Code[20];
        LineasVenta: Record 37;
        HistLineasVenta: Record 113;
        SalesHeader2: Record 36;
        FechaPrometida: Date;
        PalletsEtiq: Label 'Pallet: ';
        TEnvase2: Record 50008;
        Languagev: Codeunit Language;
        WTransMet: Text[50];
        txtNombreLargoCliente: Text[250];
        ChemicalName: Text[500];
        ChemNameLbl: Label 'Chemical Name: ';
        NumCAS: Text[50];
        Idioma: Option ESP,ENU;
    // TMEngine: Codeunit 5060604;
    // TempTMLine: Record 5060613 temporary;
}

