/// <summary>
/// Page Inventory Overview (ID 50004).
/// </summary>
page 50004 "Inventory Overview"
{
    // //MOEHS 210618 Se añade la impresión de etiquetas con el registro seleccionado.
    // 031 15.02.19 VCC Añadir acción para imresión Bartender.
    // 185 26.06.20 VCC Añadir columna calculada con el nombre de la variante.

    Caption = 'Inventory Overview';
    //Editable = false;
    PageType = List;
    SourceTable = "Inventory Overview";
    //SourceTableView = WHERE(Quantity = FILTER(<> 0));
    SourceTableView = WHERE(ItemQuantity = FILTER(<> 0));
    UsageCategory = Lists;
    Editable = False;

    layout
    {
        area(content)
        {
            repeater(content2)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;

                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Lot No. Trading Unit"; "Lot No. Trading Unit")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Finished; Finished)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Trading Unit No."; "Trading Unit No.")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                // field(Quantity; Quantity)
                // {
                //     ApplicationArea = All;
                //     StyleExpr = LineStyle;
                // }
                field(ItemQuantity; ItemQuantity)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field(MovAlmacenItemQuantity; MovAlmacenItemQuantity)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                // field("Quantity (Base)"; "Quantity (Base)")
                // {
                //     ApplicationArea = all;
                //     Visible = false;
                // }
                field("UM (Base)"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Qty Unit of Measure Code 2"; "Qty Unit of Measure Code 2")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("UM (Base) 2"; "Unit of Measure Code 2")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Status New"; "Status New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Status Description"; "Status Description")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Entry Date"; "Entry Date")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field("Fecha creacion lote New"; "Fecha creacion lote New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Fecha movimiento New"; "Fecha movimiento New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("External Lot No. New"; "External Lot No. New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Warranty Date"; "Warranty Date")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Fecha retest New"; "Fecha retest New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Quarantine Date"; "Quarantine Date")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Availability Date"; "Availability Date")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }

                field(Analizando; Analizando)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Manufacturer Code New"; "Manufacturer Code New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Manufacturer Name"; "Manufacturer Name")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("No. pedido compra"; "No. pedido compra")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Homologación New"; "Homologación New")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                //-->INC0000153
                field("Nº envases almacén"; "Nº envases almacén")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Nº envases muestra"; "Nº envases muestra")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                //<--INC0000153
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("E&ntry")
            {
                Caption = 'E&ntry';
                action("&Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Item Ledger Entries';
                    Image = ItemLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 38;
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  "Location Code" = FIELD("Location Code"),
                                  "Lot No." = FIELD(FILTER("Lot No.")),
                                  "Serial No." = FIELD(FILTER("Serial No."));
                    RunPageView = SORTING("Item No.", "Variant Code", Open, Positive, "Location Code", "Expiration Date", "Lot No.");
                    Visible = true;
                }
                action("&Warehouse Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Warehouse Entries';
                    Image = BinLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 7318;
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  "Location Code" = FIELD("Location Code"),
                                  //"Bin Code" = FIELD("Bin Code"),
                                  "Lot No." = FIELD(FILTER("Lot No.")),
                                  "Serial No." = FIELD(FILTER("Serial No."));
                    RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type");
                    Visible = true;
                }

                action("Contenido ubicaciones")
                {
                    ApplicationArea = All;
                    Caption = '&Bin Contents';
                    Image = BinContent;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    var
                        BinContentList: Page "Bin Contents List";
                        RecBinContent: Record "Bin Content";
                    begin
                        RecBinContent.reset;
                        RecBinContent.SETRANGE("Location Code", Rec."Location Code");
                        RecBinContent.SETRANGE("Item No.", Rec."Item No.");
                        RecBinContent.setrange("Variant Code", Rec."Variant Code");
                        RecBinContent.SetRange("Lot No. Filter", rec."Lot No.");
                        PAGE.RUN(PAGE::"Bin Contents List", RecBinContent);
                        //CurrPage.Update();
                    end;
                }

                action("Info No Lote")
                {
                    ApplicationArea = All;
                    Caption = 'Info No Lote';
                    Image = Bin;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    var
                        LotInfoCard: Page "Lot No. Information Card";
                        RecLot: Record "Lot No. Information";
                    begin
                        RecLot.SetRange("Item No.", Rec."Item No.");
                        RecLot.SetRange("Variant Code", Rec."Variant Code");
                        RecLot.SetRange(Status, Rec."Status New");
                        RecLot.SetRange("Lot No.", Rec."Lot No.");
                        PAGE.RUN(PAGE::"Lot No. Information Card", RecLot);
                        CurrPage.Update();
                    end;

                }
                //-->INC0000181
                action("Movimientos Calidad")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Movements';
                    Image = TaskQualityMeasure;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    var
                        LotInfoCard: Page "Lot No. Information Card";
                        RecLot: Record "Lot No. Information";
                        PageMovCalidad: Page "Registro Movimientos Calidad";
                        RecMovCalidad: Record "Registro Movimientos Calidad";
                    begin
                        RecMovCalidad.SetRange("No. Lote", Rec."Lot No.");
                        RecMovCalidad.SetRange("Código Prod", Rec."Item No.");
                        RecMovCalidad.SetRange(Variante, Rec."Variant Code");
                        PAGE.RUN(PAGE::"Registro Movimientos Calidad", RecMovCalidad);
                        CurrPage.Update();
                    end;
                }
                //<--INC0000181

                action("Informe Entrada Materias Primas")
                {
                    ApplicationArea = All;
                    Caption = 'Raw Materials Entry Report';
                    Image = Report;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = report "Entrada materias primas";
                    Visible = true;
                }
                action("Stock List By Batch")
                {
                    ApplicationArea = All;
                    Caption = 'Stock List By Batch';
                    Image = Report;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = report "Stock List by Batch";
                    Visible = true;
                }

                action("Unificar Cubas")
                {
                    ApplicationArea = All;
                    Caption = 'Unify Cubas';
                    Image = Report;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    var
                        LotInformationRec: record "Lot No. Information";
                        LotInformationRec_2: record "Lot No. Information";
                        InventoryOverviewRec: record "Inventory Overview";
                        InventoryOverviewRec_2: record "Inventory Overview";
                        auxItemNo: Code[20];
                        auxVariant: Code[10];
                        iterator: Integer;
                        iterator2: Integer;
                        checkEqualItem: Boolean;
                        checkBulkItem: Boolean;
                        checkDisponible: Boolean;
                        RecItem: Record Item;
                        auxDate: Date;
                        auxDate_2: Date;
                        rec: Integer;
                        Cod50000: Codeunit Events;
                        auxLote: Code[20];
                        auxQty: Decimal;
                        ManufSetup: Record "Manufacturing Setup";
                        InfoLoteAlmacenRec: Record InfoLoteAlmacen;
                        UserSetup4: Record "User Setup";
                        UsuarioServicio: Boolean;
                        FechaFabr: Date;
                        ScannerPage: Page "RFID Scanner";
                        Options: Text[80];
                        Selected: Integer;
                        Text000: Label 'Scan with camera, RFID scanner';
                        Text001: Label 'You selected option %1.';
                        Text002: Label 'Choose one of the options:';
                        UserSetup: Record "User Setup";
                        IntroducirRFID: Page "Introducir RFID";
                        UsuarioRFID: Record "Usuarios RFID";
                        Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                        Text003: Label 'It is not authorized to unify vats';
                        Text004: Label 'You must validate yourself as a user';
                        Text005: Label 'Do you want to unify vats?';
                        Text006: Label 'Lot not available';
                        Text007: Label 'Lots with different Product No. and Variant';
                        Text008: Label 'Product is not from Cuba';
                        Text009: Label 'Unified Cubas';
                        Text010: Label 'More than 1 lot must be selected';
                        Text011: Label 'You cannot unify cubas if you are not a technician.';
                        BinContent: Record "Bin Content";
                        Ubicacion: Code[20];
                    begin

                        UserSetup4.get(UserId);
                        UserSetup4.CalcFields(Departamento);
                        ManufSetup.Get();


                        if UserSetup4.Departamento <> ManufSetup."Approving QC Group" then
                            Error(Text003);

                        /// --> INC0000095


                        if UserSetup.GET(UserId) then begin
                            if UserSetup."Usuario de Servicio" then begin
                                //ENTRADA A TRAVÉS DE RFID
                                Options := Text000;
                                Selected := Dialog.StrMenu(Options, 1, Text002);
                                if Selected = 1 then begin

                                    if ScannerPage.RunModal() = Action::OK then begin
                                        g_codUsario := ScannerPage.GetUsuario();
                                        UsuarioRFID := ScannerPage.GetUsuarioRFID();
                                        if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                            Error(Text011);
                                        CurrPage.Close();

                                    end;
                                    if g_codUsario = '' then begin
                                        Error(Text004);
                                    end;

                                end
                                else begin
                                    if Selected = 2 then begin
                                        //ENTRADA A TRAVÉS DE RFID
                                        if IntroducirRFID.RunModal() = Action::OK then begin
                                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                                Error(Text003_RFID);

                                            g_codUsario := UsuarioRFID."User Name";
                                            if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                                Error(Text011);
                                        end
                                        else
                                            Error(Text004);
                                    end
                                    else begin

                                        Error(Text004);
                                    end;
                                end;
                            end;
                        end;
                        /// <-- INC0000095

                        CurrPage.SetSelectionFilter(InventoryOverviewRec);
                        CurrPage.SetSelectionFilter(InventoryOverviewRec_2);

                        if Confirm(Text005, true) then begin
                            if InventoryOverviewRec.Count > 1 then begin
                                if InventoryOverviewRec.FindSet() then
                                    iterator := 0;
                                repeat
                                    if iterator = 0 then begin
                                        auxItemNo := InventoryOverviewRec."Item No.";
                                        auxVariant := InventoryOverviewRec."Variant Code";
                                        InventoryOverviewRec.CalcFields("Status New");
                                        iterator += 1;
                                        if (InventoryOverviewRec."Status New" <> '2') then begin
                                            checkDisponible := false;
                                            Error(Text006);
                                            break
                                        end
                                        else
                                            checkDisponible := true;
                                    end
                                    else begin
                                        //SI TIENEN LOS MISMOS NÚMEROS DE PRODUCTO Y MISMA VARIANTE
                                        if (InventoryOverviewRec."Item No." = auxItemNo) and (InventoryOverviewRec."Variant Code" = auxVariant) then begin
                                            checkEqualItem := true;
                                            //MIRAR SI LOTE DISPONIBLE = 2
                                            InventoryOverviewRec.CalcFields("Status New");
                                            if (InventoryOverviewRec."Status New" <> '2') then begin
                                                checkDisponible := false;
                                                Error(Text006);
                                                break
                                            end
                                            else
                                                checkDisponible := true;
                                        end
                                        //NO TIENEN EL MISMO NÚMERO DE PRODUCTO O VARIANTE O ALGÚN LOTE NO ESTÁ DISPONIBLE
                                        else begin
                                            checkEqualItem := false;
                                            break
                                        end;
                                    end;
                                until InventoryOverviewRec.Next() = 0;

                                if checkDisponible = true then begin
                                    if checkEqualItem = false then
                                        Error(Text007)
                                    else begin
                                        if RecItem.Get(auxItemNo) then begin
                                            if RecItem.Bulk = false then begin
                                                checkBulkItem := false;
                                                Error(Text008);

                                            end
                                            else begin
                                                //BUSCAR LOTE MÁS RECIENTE PARA HACER EL AJUSTE POSITIVO
                                                iterator2 := 0;
                                                if InventoryOverviewRec.FindSet() then begin
                                                    repeat
                                                        InventoryOverviewRec.CalcFields("Fecha creacion lote New");
                                                        if iterator2 = 0 then begin
                                                            FechaFabr := InventoryOverviewRec."Fecha creacion lote New";
                                                            auxLote := InventoryOverviewRec."Lot No.";
                                                        end
                                                        else begin
                                                            if FechaFabr < InventoryOverviewRec."Fecha creacion lote New" then begin
                                                                FechaFabr := InventoryOverviewRec."Fecha creacion lote New";
                                                                auxLote := InventoryOverviewRec."Lot No.";
                                                            end;
                                                        end;
                                                        iterator2 += 1;
                                                    until InventoryOverviewRec.Next() = 0;
                                                end;
                                                // if InventoryOverviewRec.FindLast() then
                                                //     auxLote := InventoryOverviewRec."Lot No.";
                                                // Message(auxLote);
                                                //AJUSTES NEGATIVOS
                                                InventoryOverviewRec_2.SetFilter("Lot No.", '<>%1', auxLote);
                                                auxQty := 0;
                                                ManufSetup.Get('');
                                                if InventoryOverviewRec_2.FindSet() then begin
                                                    repeat
                                                        //COMPROBACIÓN DE QUE LA CANTIDAD QUE SACAMOS ES DEL ALMACÉN DE CON EL DE MANUFACTURING SETUP (COMPONENTES EN ALMACÉN)
                                                        //PRIMER PASO --> "Item No.", "Variant Code", "Lot No.", Location
                                                        //if InfoLoteAlmacenRec.Get(InventoryOverviewRec_2."Item No.", InventoryOverviewRec_2."Variant Code", InventoryOverviewRec_2."Lot No.", ManufSetup."Componentes en Almacén") then begin
                                                        InventoryOverviewRec_2.CalcFields(ItemQuantity);
                                                        auxQty := auxQty + InventoryOverviewRec_2.ItemQuantity;
                                                        //CÁLCULO DE UBICACION
                                                        BinContent.Reset();
                                                        BinContent.SetRange("Location Code", InventoryOverviewRec_2."Location Code");
                                                        BinContent.SetRange("Item No.", InventoryOverviewRec_2."Item No.");
                                                        BinContent.SetRange("Variant Code", InventoryOverviewRec_2."Variant Code");
                                                        BinContent.SetRange("Lot No. Filter", InventoryOverviewRec_2."Lot No.");
                                                        if BinContent.FindFirst() then begin
                                                            Ubicacion := BinContent."Bin Code";
                                                        end
                                                        else
                                                            Ubicacion := '';
                                                        Cod50000.RegistroDiarioProducto_2(InventoryOverviewRec_2."Item No.", InventoryOverviewRec_2."Variant Code", InventoryOverviewRec_2."Lot No.", InventoryOverviewRec_2.ItemQuantity, ManufSetup."Componentes en Almacén", false, g_codUsario, Ubicacion);

                                                    until InventoryOverviewRec_2.Next() = 0;
                                                end;

                                                //AJUSTE POSITIVO CON EL LOTE QUE TIENE LA FECHA MÁS RECIENTE
                                                InventoryOverviewRec_2.Reset();
                                                InventoryOverviewRec_2.SetFilter("Lot No.", '=%1', auxLote);
                                                InventoryOverviewRec_2.FindSet();
                                                BinContent.Reset();
                                                BinContent.SetRange("Location Code", InventoryOverviewRec_2."Location Code");
                                                BinContent.SetRange("Item No.", InventoryOverviewRec_2."Item No.");
                                                BinContent.SetRange("Variant Code", InventoryOverviewRec_2."Variant Code");
                                                BinContent.SetRange("Lot No. Filter", InventoryOverviewRec_2."Lot No.");
                                                if BinContent.FindFirst() then begin
                                                    Ubicacion := BinContent."Bin Code";
                                                end
                                                else
                                                    Ubicacion := '';
                                                Cod50000.RegistroDiarioProducto_2(InventoryOverviewRec_2."Item No.", InventoryOverviewRec_2."Variant Code", InventoryOverviewRec_2."Lot No.", auxQty, ManufSetup."Componentes en Almacén", true, g_codUsario, Ubicacion);
                                                Message(Text009);
                                                CurrPage.Update();


                                            end;
                                        end;
                                    end;
                                end;
                            end
                            else
                                Error(Text010);
                        end;
                    end;

                }
                action("Generación etiquetas CB Bartender")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    Caption = 'CB Bartender Label Generation';
                    trigger OnAction()
                    var
                        Wlote: Record "Inventory Overview";
                        RpEtiquet: Report "Impresión Bartender";
                        CompanyInfo: Record "Company Information";
                        LabelFormat: Record "Label Format";
                    begin
                        Database.SelectLatestVersion();
                        //-031
                        CLEAR(RpEtiquet);
                        Wlote.RESET;
                        Wlote.SETRANGE(Wlote."Item No.", "Item No.");
                        Wlote.SETRANGE(Wlote."Lot No.", "Lot No.");
                        Wlote.SetRange(Wlote."Location Code", "Location Code");
                        RpEtiquet.SETTABLEVIEW(Wlote);
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('WAREHOUSE') then begin
                                RpEtiquet.SetFormato('WAREHOUSE');
                                RpEtiquet.SetPrinter(LabelFormat.Printer);
                            end;
                        end
                        else begin
                            RpEtiquet.SetFormato('3');
                        end;
                        //-->INC0000178
                        Wlote.CalcFields("Fecha creacion lote New");
                        RpEtiquet.SetFechaRegistro(Wlote."Fecha creacion lote New");
                        //<--INC0000178
                        RpEtiquet.RUNMODAL;
                        //+031
                    end;
                }
                action("Etiquetas Partición Pallets")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    Caption = 'Labels Partition Pallets';
                    trigger OnAction()
                    var
                        Wlote: Record "Inventory Overview";
                        RpEtiquet: Report "Impresión Bartender";
                        CompanyInfo: Record "Company Information";
                        LabelFormat: Record "Label Format";
                    begin
                        //-031
                        CLEAR(RpEtiquet);
                        Wlote.RESET;
                        Wlote.SETRANGE(Wlote."Item No.", "Item No.");
                        Wlote.SETRANGE(Wlote."Lot No.", "Lot No.");
                        Wlote.SetRange(Wlote."Location Code", "Location Code");
                        RpEtiquet.SETTABLEVIEW(Wlote);
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('PARTICION') then begin
                                RpEtiquet.SetFormato('PARTICION');
                                RpEtiquet.SetPrinter(LabelFormat.Printer);
                            end;
                        end
                        else begin
                            RpEtiquet.SetFormato('ENV_ORIG_PROD');
                        end;

                        //-->INC0000178
                        Wlote.CalcFields("Fecha creacion lote New");
                        RpEtiquet.SetFechaRegistro(Wlote."Fecha creacion lote New");
                        //<--INC0000178
                        RpEtiquet.RUNMODAL;
                        //+031
                    end;
                }
                action("Generación etiquetas Cuarentena")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = CuarentenaVisible;
                    Caption = 'Quarantine Label Generation';
                    trigger OnAction()
                    var
                        Wlote: Record "Inventory Overview";
                        RpEtiquet: Report "Impresión Bartender";
                        CompanyInfo: Record "Company Information";
                        LabelFormat: Record "Label Format";
                    begin
                        //-031
                        CLEAR(RpEtiquet);
                        Wlote.RESET;
                        Wlote.SETRANGE(Wlote."Item No.", "Item No.");
                        Wlote.SETRANGE(Wlote."Lot No.", "Lot No.");
                        RpEtiquet.SETTABLEVIEW(Wlote);
                        CompanyInfo.Reset();
                        CompanyInfo.get();
                        if CompanyInfo."Nuevo Formato Bartender" then begin
                            LabelFormat.Reset();
                            if LabelFormat.Get('1') then begin
                                RpEtiquet.SetFormato('1');
                                RpEtiquet.SetPrinter(LabelFormat.Printer);
                            end;
                        end
                        else begin
                            RpEtiquet.SetFormato('1');
                        end;
                        RpEtiquet.RUNMODAL;
                        //+031
                    end;
                }
            }
        }
    }

    var
        StatusStyle: Text;
        RecStatus: Record "Lot-/ Serial No. Status";
        Aux4: Code[50];
        g_codUsario: code[50];
        CuarentenaVisible: Boolean;


    var
        LineStyle: Text;

    trigger OnAfterGetRecord()
    begin
        UpdateLineColor();
        // Rec.CalcFields(Quantity);
        // Rec.CalcFields("Quantity (Base)");
        Rec.CalcFields(ItemQuantity);
        Rec.CalcFields(MovAlmacenItemQuantity);
        Rec.CalcFields("Status New");
        Rec.CalcFields("Fecha movimiento New");
    end;

    trigger OnOpenPage()
    begin
        //CONDICIÓN PARA QUE SOLO SE MUESTRE OBOTÓN DE ETIQUETAS DE CUERENTENA SI LA EMPRESA ES BENECHIM
        if CompanyName = 'BENECHIM, S.R.L.' then
            CuarentenaVisible := true;
    end;

    procedure UpdateLineColor()
    var
        LotSerialNoStatus: Record "Lot-/ Serial No. Status";
        ColorCode: Record "Color Code";
    begin
        IF NOT LotSerialNoStatus.GET("Status New") THEN BEGIN
            CLEAR(LotSerialNoStatus);
        END;

        IF NOT ColorCode.GET(LotSerialNoStatus."Color Code") THEN BEGIN
            CLEAR(ColorCode);
        END;

        LineStyle := FindLineStyle(ColorCode);
    end;

    procedure FindLineStyle(ColorCode: Record "Color Code") Style: Text
    begin
        WITH ColorCode DO BEGIN
            CASE "Color Name" OF
                "Color Name"::black:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Strong';
                        END ELSE BEGIN
                            Style := 'Standard';
                        END;
                    END;
                "Color Name"::blue:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'StrongAccent';
                        END ELSE BEGIN
                            Style := 'StandardAccent';
                        END;
                    END;
                "Color Name"::red:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Unfavorable';
                        END ELSE BEGIN
                            Style := 'Attention';
                        END;
                    END;
                "Color Name"::green:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Favorable';
                        END ELSE BEGIN
                            Style := 'Favorable';
                        END;
                    END;
                "Color Name"::yellow:
                    BEGIN
                        IF Bold THEN BEGIN
                            Style := 'Ambiguous';
                        END ELSE BEGIN
                            Style := 'Ambiguous';
                        END;
                    END;
            END;
        END;
    end;

    local procedure CheckSameConditions(var InventoryRec: Record "Inventory Overview") ReturnValue: Boolean

    var
        blnNoItem: Boolean;
        blnNoVariant: Boolean;

    begin
        InventoryRec.SetFilter("Item No.", '<>%1', InventoryRec."Item No.");
        if not InventoryRec.IsEmpty then begin
            blnNoItem := false;
        end
        else begin
            blnNoItem := true;
        end;

        InventoryRec.SetFilter("Variant Code", '<>%1', InventoryRec."Variant Code");
        if not InventoryRec.IsEmpty then begin
            blnNoVariant := false;
        end
        else begin
            blnNoVariant := true;
        end;


        if blnNoItem AND blnNoVariant then
            ReturnValue := true
        else
            ReturnValue := false;


    end;

    local procedure CheckBulkProduct(var InventoryRec: Record "Inventory Overview") ReturnValue: Boolean

    var

        blnCuba: Boolean;
        recItem: record item;

    begin

        recItem.get(InventoryRec."Item No.");
        blnCuba := recItem.bulk;

        if blnCuba then
            ReturnValue := true
        else
            ReturnValue := false;


    end;

    local procedure CheckAvaliableStatus(var InventoryRec: Record "Inventory Overview") ReturnValue: Boolean

    var

        blnStatus: Boolean;
        aux1: Integer;

    begin
        aux1 := 0;
        repeat
            if InventoryRec."Status New" = '2' then
                aux1 := aux1 + 1
        until InventoryRec.Next() = 0;

        if aux1 = 2 then
            ReturnValue := true
        else
            ReturnValue := false;


    end;
}

