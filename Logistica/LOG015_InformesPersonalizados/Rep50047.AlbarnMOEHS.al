report 50047 "Albarán MOEHS"
{
    // 211 02.10.20 VCC: Añadir registro mercantil para añadir en pie de diseño word.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/LOG015_InformesPersonalizados/AlbaránMOEHS.rdl';

    Caption = 'Delivery note MOEHS';


    dataset
    {
        dataitem("Cab. Packing List"; "Cab. Pre-Packing List")
        {
            RequestFilterFields = "Nº Pedido";
            column(P_Empresa; CompanyInfo.Name)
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
            column(P_DirEmp; CompanyInfo.Address)
            {
            }
            column(P_DirEmp2; CompanyInfo."Address 2")
            {
            }
            column(P_CitEmp; CompanyInfo.City)
            {
            }
            column(P_CPEmp; CompanyInfo."Post Code")
            {
            }
            column(P_ProvEmp; CompanyInfo.County)
            {
            }
            column(P_TelEmp; CompanyInfo."Phone No.")
            {
            }
            column(P_PesNet; "Cab. Packing List"."Total Peso Neto (Kg)")
            {
            }
            column(P_PesBru; "Cab. Packing List"."Total Peso Bruto (Kg)")
            {
            }
            column(P_Volu; "Cab. Packing List"."Total Vol. Ap. (m3)")
            {
            }
            column(P_Pack; "Cab. Packing List"."Total Cdad. Packages")
            {
            }
            column(P_Pallet; "Cab. Packing List"."Total Cdad. Pallets")
            {
            }
            column(P_NPed; "Cab. Packing List"."Nº Pedido")
            {
            }
            column(P_PDesc; "Cab. Packing List".Descripción)
            {
            }
            column(P_ADRDesc; ADRDesc)
            {
            }
            column(P_RegMerc; CompanyInfo."Registro mercantil")
            {
            }
            column(UOMLabel; UOMLabel)
            {

            }
            column(LblTitle; LblTitle)
            {

            }
            column(LblSubTitle; LblSubTitle)
            {

            }
            column(LblDate; LblDate)
            {

            }
            column(LblCarrier; LblCarrier)
            {

            }
            column(LblPlateNumber; LblPlateNumber)
            {

            }
            column(LblSignature; LblSignature)
            {

            }
            column(LblRef; LblRef)
            {

            }
            column(LblRef2; LblRef2)
            {

            }
            column(LblDestination; LblDestination)
            {

            }
            column(LblMarks; LblMarks)
            {

            }
            column(LblMerchandise; LblMerchandise)
            {

            }
            column(LblNetWeight; LblNetWeight)
            {

            }
            column(LblGrossWeight; LblGrossWeight)
            {

            }
            column(LblPackage; LblPackage)
            {

            }
            column(LblVolume; LblVolume)
            {

            }
            column(LblVolumeUOM; LblVolumeUOM)
            {

            }
            column(LblShipmentMode; LblShipmentMode)
            {

            }
            column(LblShipper; LblShipper)
            {

            }
            column(LblConsignee; LblConsignee)
            {

            }
            column(LblProductoQuimico; LblProductoQuimico)
            {

            }
            column(LblKeep; LblKeep)
            {

            }
            column(LblTotalPallets; LblTotalPallets)
            {

            }
            column(LblCont; LblCont)
            {

            }
            column(LblDrums; LblDrums)
            {

            }
            column(LblTransporte; LblTransporte)
            {

            }
            dataitem("Sales Header"; 36)
            {
                DataItemLink = "No." = FIELD("Nº Pedido");
                column(SH_NPed; "Sales Header"."No.")
                {
                }
                column(P_ShipDate; '')
                {
                }
                column(P_CliEnv; "Sales Header"."Ship-to Name")
                {
                }
                column(P_DirEnv; "Sales Header"."Ship-to Address")
                {
                }
                column(P_CitEnv; "Sales Header"."Ship-to City")
                {
                }
                column(P_CPEnv; "Sales Header"."Ship-to Post Code")
                {
                }
                column(P_ProEnv; "Sales Header"."Ship-to County")
                {
                }
                column(P_PaiEnv; "Sales Header"."Ship-to Country/Region Code")
                {
                }
                column(P_REFEnv; "Sales Header"."External Document No.")
                {
                }
                column(P_Pais; IPais)
                {
                }
                column(P_PobInco; PobIncoterm)
                {
                }
                column(P_Marcas; 'RTDAS')
                {
                }
                column(P_ReqLog; ReqLog)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF WPobIncoterm.GET("Sales Header"."Población Incoterm") THEN
                        PobIncoterm := "Sales Header"."Shipment Method Code" + ' - ' + "Sales Header"."Transport Method" + ' - ' + WPobIncoterm.Description;

                    IF WCliente.GET("Sales Header"."Bill-to Customer No.") THEN BEGIN
                        Marcas := WCliente.LogMark;
                        ReqLog := WCliente."Logistics Request";
                    END;

                    IF Wpais.GET("Sales Header"."Ship-to Country/Region Code") THEN
                        IPais := Wpais.Name;

                    EDate := FORMAT("Sales Header"."Shipment Date", 10, '<Day,2>/<Month,2>/<Year4>');



                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF WItem.GET("Cab. Packing List".Producto) THEN
                    ADRDesc := WItem."ADR Description";

                //CÁLCULO UOM SEGÚN
                if "Cab. Packing List"."Packing en GR" then
                    UOMLabel := 'Grs.'
                else
                    UOMLabel := 'Kgs.'
            end;
        }
    }

    requestpage
    {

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
        CompanyInfo.CalcFields(Picture);
        CompanyInfo.CalcFields(NewLogo);
    end;

    var
        CompanyInfo: Record 79;
        WCliente: Record 18;
        WLinPedido: Record 37;
        WCabPack: Record "Cab. Pre-Packing List";
        WLinPack: Record "Lineas Pre-Packing List";
        WCabAlb: Record 110;
        WItem: Record 27;
        WPobIncoterm: Record 50043;
        PobIncoterm: Code[50];
        DescProd: Text[50];
        PesNet: Decimal;
        PesBrut: Decimal;
        Volum: Decimal;
        Bulto: Decimal;
        Marcas: Text[120];
        ADRDesc: Text[120];
        ReqLog: Text[2048];
        CodProd: Code[20];
        EDate: Text[12];
        Wpais: Record 9;
        IPais: Text[30];
        UOMLabel: Text;

        //VARIABLES DE TEXTO FIJO
        LblTitle: Label 'DELIVERY NOTE';
        LblSubTitle: Label 'KEEP AT ROOM TEMPERATURE IN A WELL VENTILATED PLACE';
        LblDate: Label 'DATE';
        LblRef: Label 'O/REF.:';
        LblRef2: Label 'Y/REF.:';
        LblDestination: Label 'DESTINATION:';
        LblMarks: Label 'MARKS';
        LblMerchandise: Label 'MERCHANDISE';
        LblNetWeight: Label 'NET WEIGHT';
        LblGrossWeight: Label 'GROSS WEIGHT';
        LblPackage: Label 'PACKAGE';
        LblVolume: Label 'VOLUME';
        LblVolumeUOM: Label 'm<sup>3</sup>';
        LblShipmentMode: Label 'SHIPMENT MODE';
        LblShipper: Label 'SHIPPER';
        LblConsignee: Label 'CONSIGNEE';
        LblCarrier: Label 'CARRIER :';
        LblPlateNumber: Label 'PLATE NUMBER :';
        LblSignature: Label 'SIGNATURE :';

        LblProductoQuimico: Label 'CHEMICAL PRODUCT DENOMINATED:';
        LblKeep: Label 'KEEP AT ROOM TEMPERATURE IN A WELL VENTILATED PLACE';
        LblTotalPallets: Label 'Total Pallets:';
        LblCont: Label 'Cont.';
        LblDrums: Label 'Drums';
        LblTransporte: Label 'TRANSPORTE EN CAMIÓN BOX (Excepto recogidas en Polanco)';

}

