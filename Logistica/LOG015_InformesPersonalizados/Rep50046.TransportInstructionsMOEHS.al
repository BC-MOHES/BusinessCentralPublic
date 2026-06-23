report 50046 "Transport Instructions MOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/LOG015_InformesPersonalizados/TransportInstructionsMOEHS.rdl';

    Caption = 'Transport Instructions MOEHS';

    dataset
    {
        dataitem("Cab. Pre-Packing List"; 50036)
        {
            RequestFilterFields = "Nº Pedido";
            CalcFields = "Total Cdad. Pallets", "Total Cdad. Packages", "Total Peso Neto (Kg)", "Total Peso Bruto (Kg)", "Total Vol. Real (m3)", "Total Vol. Ap. (m3)", "Albarán venta";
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
            column(P_FisAdr; CompanyInfo."Com. Address")
            {
            }
            column(P_FisCP; CompanyInfo."Com. Post Code")
            {
            }
            column(P_FisCit; CompanyInfo."Com.City")
            {
            }
            column(P_FisProv; CompanyInfo."Com. County")
            {
            }
            column(P_PesNet; "Cab. Pre-Packing List"."Total Peso Neto (Kg)")
            {
            }
            column(P_PesBru; round("Cab. Pre-Packing List"."Total Peso Bruto (Kg)", 1, '='))
            {
            }
            column(P_Volu; "Cab. Pre-Packing List"."Total Vol. Ap. (m3)")
            {
            }
            column(P_Pack; "Cab. Pre-Packing List"."Total Cdad. Packages")
            {
            }
            column(P_Pallet; "Cab. Pre-Packing List"."Total Cdad. Pallets")
            {
            }
            column(P_NPed; "Cab. Pre-Packing List"."Nº Pedido")
            {
            }
            column(P_PDesc; "Cab. Pre-Packing List".Descripción)
            {
            }
            column(P_ADRDesc; ADRDesc)
            {
            }
            column(UOMLabel; UOMLabel)
            {

            }
            column(LblRef; LblRef)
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
            column(LblNotify; LblNotify)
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
            column(LblRotuladas; LblRotuladas)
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
            column(LblTransporte2; LblTransporte2)
            {

            }
            dataitem("Sales Header"; 36)
            {
                DataItemLink = "No." = FIELD("Nº Pedido");
                column(SH_NPed; "Sales Header"."No.")
                {
                }
                column(P_ShipDate; EDate)
                {
                }
                column(P_CliEnv; "Sales Header"."Ship-to Name")
                {
                }
                column(P_DirEnv; "Sales Header"."Ship-to Address")
                {
                }
                column(P_DirEnv2; "Sales Header"."Ship-to Address 2")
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
                column(P_BillNam; "Sales Header"."Bill-to Name")
                {
                }
                column(P_BillAdr; "Sales Header"."Bill-to Address")
                {
                }
                column(P_BillAdr2; "Sales Header"."Bill-to Address 2")
                {
                }
                column(P_BillCit; "Sales Header"."Bill-to City")
                {
                }
                column(P_BillPais; IPais)
                {
                }
                column(P_EnvPais; EPais)
                {
                }
                column(P_PobInco; PobIncoterm)
                {
                }
                column(P_Marcas; Marcas)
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

                    IF Wpais.GET("Sales Header"."Bill-to Country/Region Code") THEN
                        IPais := Wpais.Name;

                    IF Wpais.GET("Sales Header"."Ship-to Country/Region Code") THEN
                        EPais := Wpais.Name;

                    EDate := FORMAT("Sales Header"."Shipment Date", 10, '<Day,2>/<Month,2>/<Year4>');



                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF WItem.GET("Cab. Pre-Packing List".Producto) THEN
                    ADRDesc := WItem."ADR Description";

                //CÁLCULO UOM SEGÚN
                if "Cab. Pre-Packing List"."Packing en GR" then
                    UOMLabel := 'Grs.'
                else
                    UOMLabel := 'Kgs.';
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
        WCabPack: Record 50038;
        WLinPack: Record 50039;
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
        EPais: Text[30];
        UOMLabel: Text;

        //VARIABLES DE TEXTO FIJO
        LblRotuladas: Label 'ROTULADAS';
        LblProductoQuimico: Label 'PRODUCTO QUIMICO FARMACEUTICO DENOMINADO:';
        LblKeep: Label 'KEEP AT ROOM TEMPERATURE IN A WELL VENTILATED PLACE';
        LblTotalPallets: Label 'Total Pallets:';
        LblCont: Label 'Cont.';
        LblDrums: Label 'Drums';
        LblTransporte: Label 'TRANSPORTE EN CAMIÓN BOX (Excepto recogidas en Polanco)';
        LblTransporte2: Label 'REMONTAR MÁXIMO A DOS PISOS';
        LblRef: Label 'O/REF.:';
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
        LblNotify: Label 'NOTIFY';
        Text001: Label 'WE CONFIRM COLLECTION DATE IN OUR WAREHOUSE:';
        Text002: Label 'FROM MON – THURS 8:00 TO 13:30 // FRID 8:00 TO 13:00 HOURS. ';
        Text003: Label 'PLEASE NOTE THAT IT IS ESSENTIAL TO INDICATE OUR REFERENCE NUMBER ON YOUR COLLECTION DOCUMENTS';
        Text004: Label 'PLEASE SEND US PROOF OF DELIVERY FOR EACH SHIPMENT.';
}

