/// <summary>
/// Report Carta de Porte (ID 50044).
/// </summary>
report 50044 "Carta de Porte"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Almacen/ALM017_ChecklistDescargaCubas/CartaDePorte.rdl';
    Caption = 'Carta de Porte';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem("Descarga de Cuba"; "Descarga de Cuba")
        {
            RequestFilterFields = "No Producto", "No Documento";
            column(CodProd; "Descarga de Cuba"."No Producto")
            {
                IncludeCaption = true;
            }
            column(Title; Title)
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
            column(CodDoc; "Descarga de Cuba"."No Documento")
            {
                IncludeCaption = true;
            }
            column(MatVeh; "Descarga de Cuba"."Matrícula vehículo")
            {
                IncludeCaption = true;
            }
            column(MatCis; "Descarga de Cuba"."Matrícula cisterna")
            {
                IncludeCaption = true;
            }
            column(Fecha; "Descarga de Cuba"."Fecha y hora de salida")
            {
                IncludeCaption = true;
            }
            column(NombreChofer; "Descarga de Cuba"."Nombre del chófer")
            {
                IncludeCaption = true;
            }
            column(DNI; "Descarga de Cuba".DNI)
            {
                IncludeCaption = true;
            }
            column(Destinatario; Destinatario)
            {

            }
            column(Transportista; Transportista)
            {
                IncludeCaption = true;
            }
            column("Firma_chófer"; "Firma chófer")
            {

            }
            column(NombreEmpresa; NombreEmpresa)
            {

            }
            column(Direccion; Direccion)
            {

            }
            column(Telefono; Telefono)
            {

            }
            column(Fax; Fax)
            {

            }
            column(RegistroMercantil; RegistroMercantil)
            {

            }
            column(DescripcionProducto; DescripcionProducto)
            {

            }
            column(UN; UN)
            {

            }
            column(LblCertifica; LblCertifica)
            {

            }
            column(Text001; Text001)
            {

            }
            column(Text002; Text002)
            {

            }
            column(ProdLbl; ProdLbl)
            {

            }
            column(OrdLbl; OrdLbl)
            {

            }
            column(Lbl001; Lbl001)
            {

            }
            column(Lbl002; Lbl002)
            {

            }
            column(Lbl003; Lbl003)
            {

            }
            column(Lbl004; Lbl004)
            {

            }
            column(Lbl005; Lbl005)
            {

            }
            column(LblA; LblA)
            {

            }
            column(LblB; LblB)
            {

            }
            column(LblC; LblC)
            {

            }
            column(Lbl006; Lbl006)
            {

            }
            column(LblMatriculaVehiculo; LblMatriculaVehiculo)
            {

            }
            column(LblFecha; LblFecha)
            {

            }
            column(LblCompania; LblCompania)
            {

            }
            column(LblDestinatario; LblDestinatario)
            {

            }
            column(LblFirma; LblFirma)
            {

            }
            column(LblMatriculaCisterna; LblMatriculaCisterna)
            {

            }
            column(LblNombreChofer; LblNombreChofer)
            {

            }
            column(LblDNI; LblDNI)
            {

            }


            trigger OnAfterGetRecord()
            var
                InfoEmpresa: Record "Company Information";
                VarItem: Record Item;
            begin
                //AÑADIR CAMPOS DE DIRECCIÓN EMPRESA, REGISTRO MERCANTIL, DESCRIPCIÓN PRODUCTO + UN.
                InfoEmpresa.get();
                NombreEmpresa := InfoEmpresa.Name;
                Direccion := InfoEmpresa.Address;
                Telefono := InfoEmpresa."Phone No.";
                Fax := InfoEmpresa."Fax No.";
                RegistroMercantil := InfoEmpresa."Registro mercantil";
                if VarItem.get("Descarga de Cuba"."No Producto") then begin
                    DescripcionProducto := VarItem.Description;
                    UN := VarItem."Nº ONU";
                end;
            end;
        }
    }

    var
        NombreEmpresa: Text;
        Direccion: Text;
        Telefono: Text;
        Fax: Text;
        RegistroMercantil: Text;
        DescripcionProducto: Text;
        UN: Text;
        CompanyInfo: Record "Company Information";
        Title: Label 'CARTA DE PORTE DE VACÍO';
        LblCertifica: Label 'CERTIFICA:';
        Text001: Label 'Que esta materia se admite al transporte por carretera, de acuerdo con las disposiciones del Acuerdo Europeo sobre el Transporte Internacional de Mercancías Peligrosas por Carretera (ADR).';
        ProdLbl: Label 'Nº PRODUCTO';
        OrdLbl: Label 'Nº PEDIDO';
        Text002: Label 'El abajo firmante declara:';
        Lbl001: Label '1-      Que el vehículo descargado cumple las condiciones que establece el Reglamento Nacional de Transporte de Mercancías Peligrosas por Carretera (ADR)';
        Lbl002: Label '2-      Que el cargador ha efectuado las comprobaciones oportunas, de acuerdo con las obligaciones en el ADR';
        Lbl003: Label '3-      Haberse efectuado correctamente la descarga de la mercancía, de acuerdo al ADR y con R.D.97/2014';
        Lbl004: Label '4-      Que el vehículo lleva correctamente los paneles de color naranja con numeración adecuada y las etiquetas de peligro necesarias.';
        Lbl005: Label '5-      Disponer, por haber sido entregadas por el consignatario/cargador en el momento de la carga de las instrucciones escritas respecto a:';
        LblA: Label 'a.       Naturaleza del peligro de la mercancía transportada';
        LblB: Label 'b.       Medidas de seguridad y primeros auxilios a tomar en caso de accidente';
        LblC: Label 'c.       Las cuales he leído y conozco';
        Lbl006: Label '6-      Conocer las disposiciones generales y especiales sobre vehículos, carga y descarga y manipulación de la mercancía, circulación y otras que establece para este transporte el ADR';
        LblMatriculaVehiculo: Label 'Matrícula vechículo:';
        LblFecha: Label 'Fecha y hora de salida:';
        LblCompania: Label 'Compañía de transporte:';
        LblDestinatario: Label 'Destinatario:';
        LblFirma: Label 'Firma:';
        LblMatriculaCisterna: Label 'Matrícula cisterna:';
        LblNombreChofer: Label 'Nombre del chófer:';
        LblDNI: Label 'DNI:';

    trigger OnInitReport()
    begin
        CompanyInfo.get();
        CompanyInfo.CalcFields(Picture);
        CompanyInfo.CalcFields(NewLogo);
    end;

}