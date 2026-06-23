page 50190 "Fecha Retest"
{

    PageType = StandardDialog;
    Caption = 'Filtros';
    layout
    {
        area(content)
        {
            field(FechaRetest; FechaRetest)
            {
                ApplicationArea = All;
                Caption = 'Retest Date';
                Editable = true;
                Visible = BoolFechaRetest;
            }
            field(FiltroFecha; FiltroFecha)
            {
                ApplicationArea = All;
                Caption = 'Date Filter';
                Editable = true;
                Visible = BoolFiltroFecha;
            }
            field(Producto; Producto)
            {
                ApplicationArea = All;
                Caption = 'Item Filter';
                Editable = true;
                Visible = BoolFiltroProducto;
                TableRelation = Item."No.";
            }
            field(Lote; Lote)
            {
                ApplicationArea = All;
                Caption = 'Lot Filter';
                Editable = true;
                Visible = BoolFiltroLote;
                // TableRelation = "Production Order"."Lot No.";

                trigger OnLookup(var Text: Text): Boolean
                var
                    PageProductionOrder: Page "Production Order List";
                    RecProductionOrder: Record "Production Order";
                begin

                    PageProductionOrder.LookupMode(true);
                    if PageProductionOrder.RunModal() = action::LookupOK then begin
                        PageProductionOrder.GetRecord(RecProductionOrder);
                        Lote := RecProductionOrder."Lot No.";
                    end;
                end;
            }

            field("Fecha inicial:"; FechaConfUsuariosInicial)
            {
                ApplicationArea = All;
                Caption = 'Initial Date Filter: ';
                Editable = true;
                Visible = BoolFiltroFechaConfUsuarios;
            }
            field("Fecha final:"; FechaConfUsuariosFinal)
            {
                ApplicationArea = All;
                Caption = 'Final Date Filter: ';
                Editable = true;
                Visible = BoolFiltroFechaConfUsuarios;
            }
            field("Frecuencia limpieza suelo:"; FrecuenciaSuelo)
            {
                ApplicationArea = All;
                Caption = 'Floor cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza suelo:"; FechaSuelo)
            {
                ApplicationArea = All;
                Caption = 'Last date for floor cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza superficies:"; FrecuenciaSuperficies)
            {
                ApplicationArea = All;
                Caption = 'Surface cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza superficies:"; FechaSuperficies)
            {
                ApplicationArea = All;
                Caption = 'Last date for surface cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza 1er tubo de extracción del codo:"; FrecuenciaTubo)
            {
                ApplicationArea = All;
                Caption = '1st elbow extraction tube cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza 1er tubo de extracción del codo:"; FechaTubo)
            {
                ApplicationArea = All;
                Caption = 'Last date for 1st elbow extraction tube cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza filtro extracción:"; FrecuenciaFiltro)
            {
                ApplicationArea = All;
                Caption = 'Extraction filter cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza filtro extracción:"; FechaFiltro)
            {
                ApplicationArea = All;
                Caption = 'Last date for extraction filter cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza paredes y techos:"; FrecuenciaParedes)
            {
                ApplicationArea = All;
                Caption = 'Walls and ceilings cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza paredes y techos:"; FechaParedes)
            {
                ApplicationArea = All;
                Caption = 'Last date for walls and ceilings cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza cristales:"; FrecuenciaCristales)
            {
                ApplicationArea = All;
                Caption = 'Crystals cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza cristales:"; FechaCristales)
            {
                ApplicationArea = All;
                Caption = 'Last date for crystals cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza zona pesaje:"; FrecuenciaPesaje)
            {
                ApplicationArea = All;
                Caption = 'Weighing area cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza zona pesaje:"; FechaPesaje)
            {
                ApplicationArea = All;
                Caption = 'Last date for weighing area cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza mesa de utensilios:"; FrecuenciaMesa)
            {
                ApplicationArea = All;
                Caption = 'Utensil table area cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Última fecha limpieza mesa de utensilios:"; FechaMesa)
            {
                ApplicationArea = All;
                Caption = 'Last date for utensil table area cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalas;
            }
            field("Frecuencia limpieza:"; FrecuenciaLimpieza)
            {
                ApplicationArea = All;
                Caption = 'Cleaning frequency: ';
                Editable = true;
                Visible = BoolFiltroSalasUno;
            }
            field("Última fecha limpieza:"; FechaLimpieza)
            {
                ApplicationArea = All;
                Caption = 'Last date cleaning: ';
                Editable = true;
                Visible = BoolFiltroSalasUno;
            }
            field("Valoracion:"; ValuationFilt)
            {
                ApplicationArea = All;
                Caption = 'Valoración: ';
                Editable = true;
                Visible = BoolFiltroValoracion;
            }
            field("Clasificacion producto: "; ItemType)
            {
                ApplicationArea = All;
                Caption = 'Clasificacion producto: ';
                Editable = true;
                Visible = BoolFiltroClasif;
            }
            field("Mes:"; MonthFilt)
            {
                ApplicationArea = All;
                Caption = 'Month: ';
                Editable = true;
                Visible = BoolFiltroResumenCosteMes;
            }
            field("Año:"; YearFilt)
            {
                ApplicationArea = All;
                Caption = 'Year: ';
                Editable = true;
                Visible = BoolFiltroResumenCosteMes;
            }

            field("RFID"; SelecUsuarioCode)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolSelecUsuario;
                TableRelation = Resource."No.";
            }
            // field("Usuario seleccionado:"; SelecUsuario)
            // {
            //     ApplicationArea = All;
            //     Editable = false;
            //     Visible = BoolSelecUsuario;
            // }

            field("Version Origen: "; VersionOrigen)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolEstructuraCostes;
            }
            field("Tipo Origen: "; TipoOrigen)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolEstructuraCostes;
            }
            field("Version Destino: "; VersionDestino)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolEstructuraCostes;
            }
            field("Tipo Destino: "; TipoDestino)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolEstructuraCostes;
            }

            field("Filtro Interco"; IntercoFilt)
            {
                ApplicationArea = All;
                Editable = true;
                Visible = BoolFiltroInterco;
            }

            field("Cantidad devuelta por producción (Unidad medida base): "; QtyFabr)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = BoolDevol;
            }
            field("Cantidad devuelta por producción (KG): "; QtyFabrKG)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = BoolDevol;
            }
            field("Cantidad real a devolver (KG): "; QtyAlm)
            {
                ApplicationArea = All;
                Visible = BoolDevol;
            }

        }
    }

    var
        Comentario: Text;
        ItemNo: Code[20];
        VariantNo: Code[10];
        LotNo: Code[50];
        ValOriginal: Code[20];
        ValFinal: Code[20];
        FechaRetest: Date;
        BoolFechaRetest: Boolean;
        FiltroFecha: Date;
        BoolFiltroFecha: Boolean;
        BoolFiltroProducto: Boolean;
        BoolFiltroLote: Boolean;
        Producto: Code[20];
        Lote: Code[20];

        FechaConfUsuariosInicial: Date;
        FechaConfUsuariosFinal: Date;
        BoolFiltroFechaConfUsuarios: Boolean;

        FrecuenciaSuelo: Integer;
        FechaSuelo: Date;
        FrecuenciaSuperficies: Integer;
        FechaSuperficies: Date;
        FrecuenciaTubo: Integer;
        FechaTubo: Date;
        FrecuenciaFiltro: Integer;
        FechaFiltro: Date;
        FrecuenciaParedes: Integer;
        FechaParedes: Date;
        FrecuenciaCristales: Integer;
        FechaCristales: Date;
        FrecuenciaPesaje: Integer;
        FechaPesaje: Date;
        FrecuenciaMesa: Integer;
        FechaMesa: Date;
        BoolFiltroSalas: Boolean;
        BoolFiltroSalasUno: Boolean;
        FrecuenciaLimpieza: Integer;
        FechaLimpieza: Date;
        BoolFiltroResumenCosteMes: Boolean;
        BoolFiltroValoracion: Boolean;
        BoolFiltroClasif: Boolean;
        ValuationFilt: Option "PMIS","PMP","Last purchase price";
        ItemType: Option " ","MP","PA/PI";
        MonthFilt: Enum "Recurrence - Month";
        YearFilt: Integer;
        BoolSelecUsuario: Boolean;
        SelecUsuario: Text[100];
        SelecUsuarioCode: Code[50];
        IntercoFilt: Option "Todas","Interco","No Interco";
        BoolFiltroInterco: Boolean;

        //FILTROS PARA ESTRUCTURA DE COSTES
        VersionOrigen: Code[10];
        TipoOrigen: Option "Cost","Estimated","Budget";
        VersionDestino: Code[10];
        TipoDestino: Option "Cost","Estimated","Budget";
        BoolEstructuraCostes: Boolean;

        //CAMPOS PARA DEVOLUCIONES FÁBRICA
        QtyFabr: Decimal;
        QtyFabrKG: Decimal;
        QtyAlm: Decimal;
        BoolDevol: Boolean;



    trigger OnQueryClosePage(CloseAction: Action): Boolean;

    var

    begin

        // if CloseAction = Action::OK then begin
        //     if Comentario = '' then
        //         Error('Debe poner motivo del cambio')
        //     else
        //         exit(true);
        // end;
    end;

    procedure SetVisibility()
    begin
        BoolFechaRetest := true;
        BoolFiltroFecha := false;
    end;

    procedure SetVisibility2()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := true;
        BoolFiltroProducto := false;
        BoolFiltroLote := false;
        BoolFiltroSalas := false;
        BoolFiltroSalasUno := false;
    end;

    procedure SetVisibilityProducto()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := false;
        BoolFiltroProducto := true;
        BoolFiltroLote := false;
        BoolFiltroSalas := false;
        BoolFiltroSalasUno := false;
    end;

    procedure SetVisibilityLote()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := false;
        BoolFiltroProducto := false;
        BoolFiltroLote := true;
        BoolFiltroSalas := false;
        BoolFiltroSalasUno := false;
    end;

    procedure SetVisibilitySalas()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := false;
        BoolFiltroProducto := false;
        BoolFiltroLote := false;
        BoolFiltroSalas := true;
        BoolFiltroSalasUno := false;
    end;

    procedure SetVisibilitySalasUno()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := false;
        BoolFiltroProducto := false;
        BoolFiltroLote := false;
        BoolFiltroSalas := false;
        BoolFiltroSalasUno := true;
    end;

    procedure SetVisibilityEstructuraCostes()
    begin
        BoolFechaRetest := false;
        BoolFiltroFecha := false;
        BoolFiltroProducto := false;
        BoolFiltroLote := false;
        BoolFiltroSalas := false;
        BoolFiltroSalasUno := false;
        BoolEstructuraCostes := true;
    end;

    procedure SetVisibilityFechaConfUsuario()
    begin
        BoolFiltroFechaConfUsuarios := true;
    end;

    procedure SetVisibilityResumenCostesMes()
    begin
        BoolFiltroResumenCosteMes := true;
        YearFilt := Date2DMY(WorkDate(), 3);
        MonthFilt := MonthFilt::January;
        SetVisibilityValoracion;
    end;

    procedure SetVisibilityValoracion()
    begin
        BoolFiltroValoracion := true;
    end;

    procedure SetVisibilityOnlyProducto()
    begin
        BoolFiltroProducto := true;
    end;



    procedure SetVisibilityClasif()
    begin
        BoolFiltroClasif := true;
    end;


    procedure SetVisibilityInterco()
    begin
        BoolFiltroInterco := true;
    end;

    procedure SetVisibilitySelecUsuario()
    begin
        BoolSelecUsuario := true;
    end;

    procedure SetVisibilityDevol()
    begin
        BoolDevol := true;
    end;

    procedure GetDate(): Date
    begin
        exit(FechaRetest);
    end;

    procedure GetDate2(): Date
    begin
        exit(FiltroFecha);
    end;

    procedure GetItem(): Code[20]
    begin
        exit(Producto);
    end;

    procedure GetLote(): Code[20]
    begin
        exit(Lote);
    end;

    procedure GetFechaInicioConfUsuario(): Date
    begin
        exit(FechaConfUsuariosInicial);
    end;

    procedure GetFechaFinalConfUsuario(): Date
    begin
        exit(FechaConfUsuariosFinal);
    end;

    procedure GetQtyDevol(): Decimal
    begin
        exit(QtyAlm);
    end;

    procedure SetQtyFabr(VarQtyFabr: Decimal)
    begin
        QtyFabr := VarQtyFabr;
    end;

    procedure SetQtyFabrKG(VarQtyFabrKG: Decimal)
    begin
        QtyFabrKG := VarQtyFabrKG;
    end;

    procedure SetSuelo(VarFrecSuelo: Integer; VarFechaSuelo: Date)
    begin
        FrecuenciaSuelo := VarFrecSuelo;
        FechaSuelo := VarFechaSuelo;
    end;

    procedure SetSuperficies(VarFrecSuperficies: Integer; VarFechaSuperficies: Date)
    begin
        FrecuenciaSuperficies := VarFrecSuperficies;
        FechaSuperficies := VarFechaSuperficies;
    end;

    procedure SetTubo(VarFrecTubo: Integer; VarFechaTubo: Date)
    begin
        FrecuenciaTubo := VarFrecTubo;
        FechaTubo := VarFechaTubo;
    end;

    procedure SetFiltro(VarFrecFiltro: Integer; VarFechaFiltro: Date)
    begin
        FrecuenciaFiltro := VarFrecFiltro;
        FechaFiltro := VarFechaFiltro;
    end;

    procedure SetParedes(VarFrecParedes: Integer; VarFechaParedes: Date)
    begin
        FrecuenciaParedes := VarFrecParedes;
        FechaParedes := VarFechaParedes;
    end;

    procedure SetCristales(VarFrecCristales: Integer; VarFechaCristales: Date)
    begin
        FrecuenciaCristales := VarFrecCristales;
        FechaCristales := VarFechaCristales;
    end;

    procedure SetPesaje(VarFrecPesaje: Integer; VarFechaPesaje: Date)
    begin
        FrecuenciaPesaje := VarFrecPesaje;
        FechaPesaje := VarFechaPesaje;
    end;

    procedure SetMesa(VarFrecMesa: Integer; VarFechaMesa: Date)
    begin
        FrecuenciaMesa := VarFrecMesa;
        FechaMesa := VarFechaMesa;
    end;


    procedure GetFrecSuelo(): Integer
    begin
        exit(FrecuenciaSuelo);
    end;

    procedure GetFechaSuelo(): Date
    begin
        exit(FechaSuelo);
    end;

    procedure GetFrecSuperficies(): Integer
    begin
        exit(FrecuenciaSuperficies);
    end;

    procedure GetFechasuperficies(): Date
    begin
        exit(FechaSuperficies);
    end;

    procedure GetFrecTubo(): Integer
    begin
        exit(FrecuenciaTubo);
    end;

    procedure GetFechaTubo(): Date
    begin
        exit(FechaTubo);
    end;

    procedure GetFrecFiltro(): Integer
    begin
        exit(FrecuenciaFiltro);
    end;

    procedure GetFechaFiltro(): Date
    begin
        exit(FechaFiltro);
    end;

    procedure GetFrecParedes(): Integer
    begin
        exit(FrecuenciaParedes);
    end;

    procedure GetFechaParedes(): Date
    begin
        exit(FechaParedes);
    end;

    procedure GetFrecCristales(): Integer
    begin
        exit(FrecuenciaCristales);
    end;

    procedure GetFechaCristales(): Date
    begin
        exit(FechaCristales);
    end;

    procedure GetFrecPesaje(): Integer
    begin
        exit(FrecuenciaPesaje);
    end;

    procedure GetFechaPesaje(): Date
    begin
        exit(FechaPesaje);
    end;

    procedure GetFrecMesa(): Integer
    begin
        exit(FrecuenciaMesa);
    end;

    procedure GetFechaMesa(): Date
    begin
        exit(FechaMesa);
    end;

    procedure GetFrecLimpieza(): Integer
    begin
        exit(FrecuenciaLimpieza);
    end;

    procedure GetFechaLimpieza(): Date
    begin
        exit(FechaLimpieza);
    end;

    procedure GetYear(): Integer
    begin
        exit(YearFilt);
    end;

    procedure GetMonth(): Enum "Recurrence - Month"
    begin
        exit(MonthFilt);
    end;

    procedure GetValoracion(): Option
    begin
        exit(ValuationFilt);
    end;

    procedure GetInterco(): Option
    begin
        exit(IntercoFilt);
    end;

    procedure GetItemType(): Option
    begin
        exit(ItemType);
    end;

    procedure GetSelecUsuario(): Text
    begin
        exit(SelecUsuario);
    end;

    procedure GetSelecUsuarioCode(): Code[50]
    begin
        exit(SelecUsuarioCode);
    end;

    procedure GetVersionOrigen(): Code[10]
    begin
        exit(VersionOrigen);
    end;

    procedure GetTipoOrigen(): Option
    begin
        exit(TipoOrigen);
    end;

    procedure GetVersionDestino(): Code[10]
    begin
        exit(VersionDestino);
    end;

    procedure GetTipoDestino(): Option
    begin
        exit(TipoDestino);
    end;

}