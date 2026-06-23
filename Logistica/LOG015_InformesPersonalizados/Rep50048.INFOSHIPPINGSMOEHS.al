report 50048 "INFO SHIPPINGS MOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/LOG015_InformesPersonalizados/INFOSHIPPINGS.rdl';

    Caption = 'INFO SHIPPINGS MOEHS';

    dataset
    {
        dataitem("Cab. Packing List"; 50036)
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
            column(P_Volu; "Cab. Packing List"."Total Vol. Real (m3)")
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
            column(UOMLabel; UOMLabel)
            {

            }
            column(LblYOrder; LblYOrder)
            {

            }
            column(LblOInv; LblOInv)
            {

            }
            column(LblOrderNo; LblOrderNo)
            {

            }
            column(LblFor; LblFor)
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
            column(LblManufacturer; LblManufacturer)
            {

            }
            column(LblDestination; LblDestination)
            {

            }
            column(LblDate; LblDate)
            {

            }
            column(LblCompany; LblCompany)
            {

            }
            column(LblDetails; LblDetails)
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
                column(P_CliPrinc; "Sales Header"."Sell-to Customer Name")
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
                column(P_DocExt; "Sales Header"."External Document No.")
                {
                }
                column(P_FacNam; "Sales Header"."Bill-to Name")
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

                    EDate := FORMAT("Sales Header"."Shipment Date", 10, '<Day,2>/<Month,2>/<Year4>');
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF WItem.GET("Cab. Packing List".Producto) THEN
                    ADRDesc := WItem."ADR Description";

                //CÁLCULO UOM SEGÚN
                if "Cab. Packing List"."Packing en GR" then
                    UOMLabel := 'GRS.'
                else
                    UOMLabel := 'KGS.'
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
        ReqLog: Text[250];
        CodProd: Code[20];
        EDate: Text[12];
        UOMLabel: Text;

        //VARIABLES TEXTO FIJO
        LblYOrder: Label 'Y/ORDER:';
        LblOInv: Label 'O/INV. No.:';
        LblOrderNo: Label 'Order N.:';
        LblFor: Label 'FOR';
        Text001: Label 'Please kindly take note that your above-mentioned order has been dispatched from';
        Text002: Label 'as follows:';
        LblManufacturer: Label 'SUPPLIER AND MANUFACTURER:';
        LblDestination: Label 'DESTINATION:';
        LblDate: Label 'DATE OF DISPATCH:';
        LblCompany: Label 'COMPANY:';
        LblDetails: Label 'DETAILS OF EXPEDITION:';
        Text003: Label 'We enclose herewith shipping documents.';
        Text004: Label 'Documents send in PDF format only by E-mail, if you need the originals please confirm.';
        Text005: Label 'Thanks and best regards,';
}

