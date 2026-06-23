report 50045 "Protocolo Descarga Cisternas"
{
    DefaultLayout = Word;
    WordLayout = './MIGRACION NAV-BC/Almacen/ALM017_ChecklistDescargaCubas/ProtocoloDescargaCisternas.docx';
    Caption = 'Protocolo Descarga Cisternas';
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
            column(CodDoc; "Descarga de Cuba"."No Documento")
            {
                IncludeCaption = true;
            }
            column(LotNo; "Descarga de Cuba".Lot)
            {
                IncludeCaption = true;
            }
            column(Prov; "Descarga de Cuba".Proveedor)
            {
                IncludeCaption = true;
            }
            column(Trans; "Descarga de Cuba".Transportista)
            {
                IncludeCaption = true;
            }
            column(NombreChofer; "Descarga de Cuba"."Nombre del chófer")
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
            // column(Fecha; "Descarga de Cuba"."Fecha y hora de salida")
            // {
            //     IncludeCaption = true;
            // }
            column(FirmaAlm; "Descarga de Cuba"."Firma almacén")
            {
                IncludeCaption = true;
            }
            column(FirmaChof; "Descarga de Cuba"."Firma chófer")
            {
                IncludeCaption = true;
            }
            column(FechaComprobaciones; "Descarga de Cuba"."Fecha y hora comprobaciones")
            {

            }
            column(FirmaAlmModDescarga; "Descarga de Cuba"."Firma almacen mod descarga")
            {

            }
            column(FirmaChofModDescarga; "Descarga de Cuba"."Firma chofer mod descarga")
            {

            }
            column(FechaModDescarga; "Descarga de Cuba"."Fecha y hora mod. descarga")
            {

            }
            column(FirmaAlmFin; "Descarga de Cuba"."Firma almacen finalizacion")
            {

            }
            column(FirmaChofFin; "Descarga de Cuba"."Firma chofer finalizacion")
            {

            }
            column(FechaFinalizacion; "Descarga de Cuba"."Fecha y hora finalizacion")
            {

            }
            column(CertificadoLimpiezaSI; CertificadoLimpiezaSI)
            {

            }
            column(CertificadoLimpiezaNO; CertificadoLimpiezaNO)
            {

            }
            column(CertificadoLimpiezaNA; CertificadoLimpiezaNA)
            {

            }
            column(EpiSI; EpiSI)
            {

            }
            column(EpiNO; EpiNO)
            {

            }
            column(EpiNA; EpiNA)
            {

            }
            column(MontajeSI; MontajeSI)
            {

            }
            column(MontajeNO; MontajeNO)
            {

            }
            column(MontajeNA; MontajeNA)
            {

            }
            column(ConexionSI; ConexionSI)
            {

            }
            column(ConexionNO; ConexionNO)
            {

            }
            column(ConexionNA; ConexionNA)
            {

            }
            column(BarandillaSI; BarandillaSI)
            {

            }
            column(BarandillaNO; BarandillaNO)
            {

            }
            column(BarandillaNA; BarandillaNA)
            {

            }
            column(CapacidadSI; CapacidadSI)
            {

            }
            column(CapacidadNO; CapacidadNO)
            {

            }
            column(CapacidadNA; CapacidadNA)
            {

            }
            column(AperturaSI; AperturaSI)
            {

            }
            column(AperturaNO; AperturaNO)
            {

            }
            column(AperturaNA; AperturaNA)
            {

            }
            column(MangueraCamionSI; MangueraCamionSI)
            {

            }
            column(MangueraCamionNO; MangueraCamionNO)
            {

            }
            column(MangueraCamionNA; MangueraCamionNA)
            {

            }
            column(MangueraCubaSI; MangueraCubaSI)
            {

            }
            column(MangueraCubaNO; MangueraCubaNO)
            {

            }
            column(MangueraCubaNA; MangueraCubaNA)
            {

            }
            column(InstalacionSI; InstalacionSI)
            {

            }
            column(InstalacionNO; InstalacionNO)
            {

            }
            column(InstalacionNA; InstalacionNA)
            {

            }
            column(AbrirAguaSI; AbrirAguaSI)
            {

            }
            column(AbrirAguaNO; AbrirAguaNO)
            {

            }
            column(AbrirAguaNA; AbrirAguaNA)
            {

            }
            column(CerrarAguaSI; CerrarAguaSI)
            {

            }
            column(CerrarAguaNO; CerrarAguaNO)
            {

            }
            column(CerrarAguaNA; CerrarAguaNA)
            {

            }
            column(DesconexionSI; DesconexionSI)
            {

            }
            column(DesconexionNO; DesconexionNO)
            {

            }
            column(DesconexionNA; DesconexionNA)
            {

            }
            column(CierreSI; CierreSI)
            {

            }
            column(CierreNO; CierreNO)
            {

            }
            column(CierreNA; CierreNA)
            {

            }

            column(RepartidorSI; RepartidorSI)
            {

            }
            column(RepartidorNO; RepartidorNO)
            {

            }
            column(RepartidorNA; RepartidorNA)
            {

            }
            column(ModDescargaGravedad; ModDescargaGravedad)
            {

            }
            column(ModDescargaBomba; ModDescargaBomba)
            {

            }
            column(ModDescargaPresion; ModDescargaPresion)
            {

            }
            column(DescargaPresionNitrogeno; DescargaPresionNitrogeno)
            {

            }
            column(DescargaPresionAire; DescargaPresionAire)
            {

            }
            column(DescargaPresionNA; DescargaPresionNA)
            {

            }
            column(ComprobarPresionSI; ComprobarPresionSI)
            {

            }
            column(ComprobarPresionNO; ComprobarPresionNO)
            {

            }
            column(ComprobarPresionNA; ComprobarPresionNA)
            {

            }
            column(RetiradaSI; RetiradaSI)
            {

            }
            column(RetiradaNO; RetiradaNO)
            {

            }
            column(RetiradaNA; RetiradaNA)
            {

            }
            column(SOPSI; SOPSI)
            {

            }
            column(SOPNO; SOPNO)
            {

            }
            column(SOPNA; SOPNA)
            {

            }

        }
    }

    var
        CertificadoLimpiezaSI: Text;
        CertificadoLimpiezaNO: Text;
        CertificadoLimpiezaNA: Text;

        EpiSI: Text;
        EpiNO: Text;
        EpiNA: Text;

        MontajeSI: Text;
        MontajeNO: Text;
        MontajeNA: Text;

        ConexionSI: Text;
        ConexionNO: Text;
        ConexionNA: Text;

        BarandillaSI: Text;
        BarandillaNO: Text;
        BarandillaNA: Text;

        CapacidadSI: Text;
        CapacidadNO: Text;
        CapacidadNA: Text;

        AperturaSI: Text;
        AperturaNO: Text;
        AperturaNA: Text;

        MangueraCamionSI: Text;
        MangueraCamionNO: Text;
        MangueraCamionNA: Text;

        MangueraCubaSI: Text;
        MangueraCubaNO: Text;
        MangueraCubaNA: Text;

        InstalacionSI: Text;
        InstalacionNO: Text;
        InstalacionNA: Text;

        AbrirAguaSI: Text;
        AbrirAguaNO: Text;
        AbrirAguaNA: Text;

        CerrarAguaSI: Text;
        CerrarAguaNO: Text;
        CerrarAguaNA: Text;

        DesconexionSI: Text;
        DesconexionNO: Text;
        DesconexionNA: Text;

        CierreSI: Text;
        CierreNO: Text;
        CierreNA: Text;

        RepartidorSI: Text;
        RepartidorNO: Text;
        RepartidorNA: Text;

        ModDescargaGravedad: Text;
        ModDescargaBomba: Text;
        ModDescargaPresion: Text;

        DescargaPresionNitrogeno: Text;
        DescargaPresionAire: Text;
        DescargaPresionNA: Text;

        ComprobarPresionSI: Text;
        ComprobarPresionNO: Text;
        ComprobarPresionNA: Text;

        RetiradaSI: Text;
        RetiradaNO: Text;
        RetiradaNA: Text;

        SOPSI: Text;
        SOPNO: Text;
        SOPNA: Text;

    procedure SetValores(VarCertificadoLimpieza: Option "SI","NO","N/A")
    begin
        if VarCertificadoLimpieza = VarCertificadoLimpieza::SI then
            CertificadoLimpiezaSI := 'X';
        if VarCertificadoLimpieza = VarCertificadoLimpieza::NO then
            CertificadoLimpiezaNO := 'X';
        if VarCertificadoLimpieza = VarCertificadoLimpieza::"N/A" then
            CertificadoLimpiezaNA := 'X';
    end;

    procedure SetValoresEPI(VarEpi: Option "SI","NO","N/A")
    begin
        if VarEpi = VarEpi::SI then
            EpiSI := 'X';
        if VarEpi = VarEpi::NO then
            EpiNO := 'X';
        if VarEpi = VarEpi::"N/A" then
            EpiNA := 'X';
    end;

    procedure SetValoresMontaje(VarMontaje: Option "SI","NO","N/A")
    begin
        if VarMontaje = VarMontaje::SI then
            MontajeSI := 'X';
        if VarMontaje = VarMontaje::NO then
            MontajeNO := 'X';
        if VarMontaje = VarMontaje::"N/A" then
            MontajeNA := 'X';
    end;

    procedure SetValoresConexion(VarConexion: Option "SI","NO","N/A")
    begin
        if VarConexion = VarConexion::SI then
            ConexionSI := 'X';
        if VarConexion = VarConexion::NO then
            ConexionNO := 'X';
        if VarConexion = VarConexion::"N/A" then
            ConexionNA := 'X';
    end;

    procedure SetValoresBarandilla(VarBarandilla: Option "SI","NO","N/A")
    begin
        if VarBarandilla = VarBarandilla::SI then
            BarandillaSI := 'X';
        if VarBarandilla = VarBarandilla::NO then
            BarandillaNO := 'X';
        if VarBarandilla = VarBarandilla::"N/A" then
            BarandillaNA := 'X';
    end;

    procedure SetValoresCapacidad(VarCapacidad: Option "SI","NO","N/A")
    begin
        if VarCapacidad = VarCapacidad::SI then
            CapacidadSI := 'X';
        if VarCapacidad = VarCapacidad::NO then
            CapacidadNO := 'X';
        if VarCapacidad = VarCapacidad::"N/A" then
            CapacidadNA := 'X';
    end;

    procedure SetValoresApertura(VarApertura: Option "SI","NO","N/A")
    begin
        if VarApertura = VarApertura::SI then
            AperturaSI := 'X';
        if VarApertura = VarApertura::NO then
            AperturaNO := 'X';
        if VarApertura = VarApertura::"N/A" then
            AperturaNA := 'X';
    end;

    procedure SetValoresMangueraCamion(VarMangueraCamion: Option "SI","NO","N/A")
    begin
        if VarMangueraCamion = VarMangueraCamion::SI then
            MangueraCamionSI := 'X';
        if VarMangueraCamion = VarMangueraCamion::NO then
            MangueraCamionNO := 'X';
        if VarMangueraCamion = VarMangueraCamion::"N/A" then
            MangueraCamionNA := 'X';
    end;

    procedure SetValoresMangueraCuba(VarMangueraCuba: Option "SI","NO","N/A")
    begin
        if VarMangueraCuba = VarMangueraCuba::SI then
            MangueraCubaSI := 'X';
        if VarMangueraCuba = VarMangueraCuba::NO then
            MangueraCubaNO := 'X';
        if VarMangueraCuba = VarMangueraCuba::"N/A" then
            MangueraCubaNA := 'X';
    end;

    procedure SetValoresInstalacion(VarInstalacion: Option "SI","NO","N/A")
    begin
        if VarInstalacion = VarInstalacion::SI then
            InstalacionSI := 'X';
        if VarInstalacion = VarInstalacion::NO then
            InstalacionNO := 'X';
        if VarInstalacion = VarInstalacion::"N/A" then
            InstalacionNA := 'X';
    end;

    procedure SetValoresAbrirAgua(VarAbrirAgua: Option "SI","NO","N/A")
    begin
        if VarAbrirAgua = VarAbrirAgua::SI then
            AbrirAguaSI := 'X';
        if VarAbrirAgua = VarAbrirAgua::NO then
            AbrirAguaNO := 'X';
        if VarAbrirAgua = VarAbrirAgua::"N/A" then
            AbrirAguaNA := 'X';
    end;

    procedure SetValoresCerrarAgua(VarCerrarAgua: Option "SI","NO","N/A")
    begin
        if VarCerrarAgua = VarCerrarAgua::SI then
            CerrarAguaSI := 'X';
        if VarCerrarAgua = VarCerrarAgua::NO then
            CerrarAguaNO := 'X';
        if VarCerrarAgua = VarCerrarAgua::"N/A" then
            CerrarAguaNA := 'X';
    end;

    procedure SetValoresDesconexion(VarDesconexion: Option "SI","NO","N/A")
    begin
        if VarDesconexion = VarDesconexion::SI then
            DesconexionSI := 'X';
        if VarDesconexion = VarDesconexion::NO then
            DesconexionNO := 'X';
        if VarDesconexion = VarDesconexion::"N/A" then
            DesconexionNA := 'X';
    end;

    procedure SetValoresCierre(VarCierre: Option "SI","NO","N/A")
    begin
        if VarCierre = VarCierre::SI then
            CierreSI := 'X';
        if VarCierre = VarCierre::NO then
            CierreNO := 'X';
        if VarCierre = VarCierre::"N/A" then
            CierreNA := 'X';
    end;

    procedure SetValoresRepartidor(VarRepartidor: Option "SI","NO","N/A")
    begin
        if VarRepartidor = VarRepartidor::SI then
            RepartidorSI := 'X';
        if VarRepartidor = VarRepartidor::NO then
            RepartidorNO := 'X';
        if VarRepartidor = VarRepartidor::"N/A" then
            RepartidorNA := 'X';
    end;

    procedure SetValoresModDescarga(VarModDescarga: Option "Gravedad","Bomba","Presion")
    begin
        if VarModDescarga = VarModDescarga::Gravedad then
            ModDescargaGravedad := 'X';
        if VarModDescarga = VarModDescarga::Bomba then
            ModDescargaBomba := 'X';
        if VarModDescarga = VarModDescarga::Presion then
            ModDescargaPresion := 'X';
    end;

    procedure SetValoresDescargaPresion(VarDescargaPresion: Option "Nitrogeno","Aire","N/A")
    begin
        if VarDescargaPresion = VarDescargaPresion::Nitrogeno then
            DescargaPresionNitrogeno := 'X';
        if VarDescargaPresion = VarDescargaPresion::Aire then
            DescargaPresionAire := 'X';
        if VarDescargaPresion = VarDescargaPresion::"N/A" then
            DescargaPresionNA := 'X';
    end;

    procedure SetValoresComprobarPresion(VarComprobarPresion: Option "SI","NO","N/A")
    begin
        if VarComprobarPresion = VarComprobarPresion::SI then
            ComprobarPresionSI := 'X';
        if VarComprobarPresion = VarComprobarPresion::NO then
            ComprobarPresionNO := 'X';
        if VarComprobarPresion = VarComprobarPresion::"N/A" then
            ComprobarPresionNA := 'X';
    end;

    procedure SetValoresRetirada(VarRetirada: Option "SI","NO","N/A")
    begin
        if VarRetirada = VarRetirada::SI then
            RetiradaSI := 'X';
        if VarRetirada = VarRetirada::NO then
            RetiradaNO := 'X';
        if VarRetirada = VarRetirada::"N/A" then
            RetiradaNA := 'X';
    end;

    procedure SetValoresSOP(VarSOP: Option "SI","NO","N/A")
    begin
        if VarSOP = VarSOP::SI then
            SOPSI := 'X';
        if VarSOP = VarSOP::NO then
            SOPNO := 'X';
        if VarSOP = VarSOP::"N/A" then
            SOPNA := 'X';
    end;
}