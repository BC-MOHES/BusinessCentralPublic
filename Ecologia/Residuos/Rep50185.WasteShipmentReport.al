report 50185 "Waste Shipment Report"
{
    // // [01] P0016 20/02/18: CCES:ASB:# Generación del Pre-Packing List
    // //   <NEW> Nuevo Report
    // // 128 VCC 19.09.19: Nombre largo si está informado.
    // // 166 VCC 12.05.20: Módulo texto.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ecologia/Residuos/WasteShipmentReport.rdl';

    Caption = 'Waste Shipment';

    dataset
    {
        dataitem("Waste Shipment Header"; "Waste Shipment Header")
        {
            RequestFilterFields = "No.";
            // CalcFields = "Total Cdad. Pallets", "Total Cdad. Packages", "Total Peso Neto (Kg)", "Total Peso Bruto (Kg)", "Total Vol. Real (m3)", "Total Vol. Ap. (m3)", "Albarán venta";
            // DataItemTableView = SORTING("Tipo Registro", "Nº Prepacking", "Nº Pedido");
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
            column(WasteNDoc; "Waste Shipment Header"."No.")
            {

            }
            column(FechaDoc; "Waste Shipment Header"."Document Date")
            {

            }
            column(FechaEnv; "Waste Shipment Header"."Send Date")
            {

            }
            column(WasteVendor; "Waste Shipment Header"."Vendor Description New")
            {

            }
            column(WasteShipmentAddress; WasteShipmentAddress)
            {

            }
            column(VendorCity; VendorCity)
            {

            }
            column(DeliverTo; "Deliver to")
            {

            }
            column(DeliverToDescription; DeliverToDescription)
            {

            }
            column(Text001; Text001)
            {

            }
            column(Text002; Text002)
            {

            }
            column(Text003; Text003)
            {

            }
            column(Text004; Text004)
            {

            }
            column(Text005; Text005)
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

                    column(NombreClienteValue; txtNombreLargoCliente)
                    {
                    }
                    column(FechaPreValue; FechaPrometida)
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

                    column(ConEnvio; SalesHeader."Shipment Method Code")
                    {
                    }
                    column(PobIncoterm; SalesHeader."Población Incoterm")
                    {
                    }
                    column(MeTransp; WTransMet)
                    {

                    }
                    dataitem("Waste Shipment Line New"; "Waste Shipment Line New")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Waste Shipment Header";

                        column(Envases; "Waste Shipment Line New".Quantity)
                        {

                        }
                        column(WasteLineItem; "Waste Shipment Line New"."Item Description")
                        {

                        }
                        column(WasteLineNItem; "Waste Shipment Line New".Item)
                        {

                        }
                        column(WasteLineVariant; "Waste Shipment Line New"."Variant Code")
                        {

                        }



                        trigger OnAfterGetRecord()
                        var
                            ItemTranslation: Record "Item Translation";
                        begin



                        end;
                    }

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


                end;
            }

            trigger OnAfterGetRecord()
            var
                recCustomer: Record 18;
                SalesInvoice: Record "Sales Header";
                VendorRec: Record Vendor;
            begin
                // CurrReport.LANGUAGE := Language.GetLanguageID(SalesHeader."Language Code");

                //GRAMOS O KG
                CompanyAddr[1] := CompanyInfo.Name;
                CompanyAddr[2] := CompanyInfo.Address;
                CompanyAddr[3] := CompanyInfo."Address 2";
                CompanyAddr[4] := CompanyInfo.City;
                CompanyAddr[5] := CompanyInfo.County;
                CompanyAddr[6] := 'Tel. ' + FORMAT(CompanyInfo."Phone No.") + ' - ';
                CompanyAddr[7] := CompanyInfo."Phone No. 2";

                //DIRECCIÓN DE ENVÍO SEGÚN SI EXISTE O NO (ESTÁNDAR)
                if "Waste Shipment Header"."Shipping Adress Code" <> '' then begin
                    "Waste Shipment Header".CalcFields("Shipping Adress");
                    "Waste Shipment Header".CalcFields(City);
                    "Waste Shipment Header".CalcFields("Shipping Adress Name");
                    WasteShipmentAddress := "Waste Shipment Header"."Shipping Adress";
                    VendorCity := "Waste Shipment Header".City;
                    DeliverToDescription := "Waste Shipment Header"."Shipping Adress Name";
                end
                else begin
                    "Waste Shipment Header".CalcFields("Adress New");
                    WasteShipmentAddress := "Waste Shipment Header"."Adress New";
                    VendorRec.Reset();
                    if VendorRec.get("Waste Shipment Header".Vendor) then begin
                        VendorCity := VendorRec.City;
                    end;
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
        WTransMet: Text[50];
        txtNombreLargoCliente: Text[250];
        ChemicalName: Text[500];
        ChemNameLbl: Label 'Chemical Name: ';
        NumCAS: Text[50];

        Text001: Label 'DELIVER TO:';
        Text002: Label 'ADDRESS:';
        Text003: Label 'CITY:';
        VendorCity: Text[500];
        Text004: Label 'DELIVERY NOTE';
        Text005: Label 'INVOICED TO:';
        WasteShipmentAddress: Text[100];
        DeliverToDescription: Text[100];



}

