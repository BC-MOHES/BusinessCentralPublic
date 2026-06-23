/// <summary>
/// Page Muestreo 1 (ID 50118).
/// </summary>
page 50118 "Muestreo 1"
{

    ApplicationArea = All;
    Caption = 'Muestreo 1';
    PageType = List;
    SourceTable = "Inventory Overview";
    SourceTableView = WHERE(Muestra = FILTER(= false), "Status New" = filter(= '1'));
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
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
                field("Bin Code"; "Bin Code")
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
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Trading Unit No."; "Trading Unit No.")
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                // field(Quantity; Quantity)
                // {
                //     ApplicationArea = All;
                //     StyleExpr = LineStyle;
                // }
                // field("Quantity (Base)"; "Quantity (Base)")
                // {
                //     ApplicationArea = All;
                //     StyleExpr = LineStyle;
                // }
                field(Quantity; ItemQuantity)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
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
                }
                field("Expiration Date"; "Expiration Date")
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Aceptar)
            {
                ApplicationArea = All;
                Caption = 'Accept';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    InventoryOverviewRec2: Record "Inventory Overview";
                    InventoryOverviewRec3: Record "Inventory Overview";
                    Muestreo2: Page "Muestreo 2";
                    intMuestras: Integer;
                    rec6505: Record 6505;
                    Item: Record Item;
                    Salas: Record Salas;
                    ManufacturingSetup: Record "Manufacturing Setup";
                    TextOptions: Text;
                    MyInteger: Integer;
                    MyInteger2: Integer;
                    SalasCount: Integer;
                    Options: Text[500];
                    Selected: Integer;
                    Text002: Label 'Choose the Room to do the sampling:';
                    Text003: Label 'Room not available for sampling';
                    Text004: Label 'Room not selected';
                    SalaEncontrada: Boolean;
                    SalaSeleccionada: Record Salas;
                    VarInfoLote: Record "Lot No. Information";
                    ItemVendor: Record "Item Vendor Moehs";
                    MovProd: Record "Item Ledger Entry";
                    SamplingRules: Record "Sampling Rules";
                    PurchReceiptLine: record "Purch. Rcpt. Line";
                begin
                    // InventoryOverviewRec2.SETRANGE("Entry No.", GetLine);
                    // InventoryOverviewRec2.FindFirst();
                    Database.SelectLatestVersion();
                    CurrPage.SetSelectionFilter(InventoryOverviewRec2);
                    if InventoryOverviewRec2.FindFirst() then begin
                        //BASADO EN SI PRODUCTO ES NO MUESTREABLE PARA NO BLOQUEAR SALA
                        if Item.Get("Item No.") then begin
                            if not Item."NO Muestreable" then begin
                                //SELECCIÓN SALA MUESTREO
                                //NIVEL 0 MISMO COMPORTAMIENTO NO MUESTREABLE
                                MovProd.Reset();
                                MovProd.SetRange("Entry Type", MovProd."Entry Type"::Purchase);
                                MovProd.SetRange("Item No.", InventoryOverviewRec2."Item No.");
                                MovProd.SetRange("Lot No.", InventoryOverviewRec2."Lot No.");
                                MovProd.SetRange("Variant Code", InventoryOverviewRec2."Variant Code");
                                if MovProd.FindFirst() then begin
                                    PurchReceiptLine.Reset();
                                    if PurchReceiptLine.get(MovProd."Document No.", MovProd."Document Line No.") then begin
                                        ItemVendor.Reset();
                                        if ItemVendor.get(PurchReceiptLine."Buy-from Vendor No.", rec."Item No.", '', MovProd."Manufacturer Code") then begin
                                            ItemVendor.TestField("Sampling Rules");
                                            SamplingRules.Reset();
                                            if SamplingRules.Get(ItemVendor."Sampling Rules") then begin
                                                if SamplingRules.SamplingRule <> SamplingRules.SamplingRule::" " then begin
                                                    MyInteger2 := 1;
                                                    Salas.Reset();
                                                    if Salas.FindSet() then begin
                                                        SalasCount := Salas.Count;
                                                        repeat
                                                            if MyInteger2 = SalasCount then
                                                                TextOptions := TextOptions + Salas.Sala + ' - ' + Salas."Descripción"
                                                            else
                                                                TextOptions := TextOptions + Salas.Sala + ' - ' + Salas."Descripción" + ', ';
                                                            MyInteger2 += 1;
                                                        until Salas.Next() = 0;
                                                    end;

                                                    MyInteger := 1;
                                                    Options := TextOptions;
                                                    Selected := Dialog.StrMenu(Options, MyInteger, Text002);

                                                    if Selected <> 0 then begin
                                                        //COMPROBAR SI ESTÁ DISPONIBLE
                                                        Salas.Reset();
                                                        MyInteger2 := 1;
                                                        if Salas.FindSet() then begin
                                                            repeat
                                                                if Selected = MyInteger2 then begin
                                                                    SalaEncontrada := true;
                                                                    SalaSeleccionada := Salas;
                                                                    if Salas.Estado <> Salas.Estado::Available then begin

                                                                        if Salas."Último producto" <> InventoryOverviewRec2."Item No." then
                                                                            Error(Text003);
                                                                    end;
                                                                end;
                                                                MyInteger2 += 1;
                                                            until Salas.Next() = 0;
                                                        end;
                                                    end
                                                    else begin
                                                        Error(Text004);
                                                    end;
                                                end;
                                            end;

                                        end;
                                    end;
                                end;

                            end;
                        end;


                        Muestreo2.SetTableView(InventoryOverviewRec2);
                        VarInfoLote.Reset();
                        if VarInfoLote.Get(InventoryOverviewRec2."Item No.", InventoryOverviewRec2."Variant Code", InventoryOverviewRec2."Lot No.") then
                            Muestreo2.SetDatosLote(VarInfoLote);
                        Muestreo2.LOOKUPMODE := TRUE;
                        IF Muestreo2.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            intMuestras := Muestreo2.GetMuestras;
                            IF intMuestras <> 0 THEN BEGIN
                                InventoryOverviewRec3.GET(Muestreo2.GetRegistro);
                                rec6505.Reset();
                                rec6505.SETRANGE(rec6505."Item No.", InventoryOverviewRec3."Item No.");
                                rec6505.SETRANGE("Lot No.", InventoryOverviewRec3."Lot No.");
                                IF rec6505.FINDFIRST THEN BEGIN
                                    rec6505.Muestra := TRUE;
                                    rec6505.MODIFY;
                                    CurrPage.Close();
                                END;
                            END;


                            //BASADO EN SI PRODUCTO ES NO MUESTREABLE PARA NO BLOQUEAR SALA
                            if Item.Get("Item No.") then begin
                                if not Item."NO Muestreable" then begin
                                    MovProd.Reset();
                                    MovProd.SetRange("Entry Type", MovProd."Entry Type"::Purchase);
                                    MovProd.SetRange("Item No.", InventoryOverviewRec2."Item No.");
                                    MovProd.SetRange("Lot No.", InventoryOverviewRec2."Lot No.");
                                    MovProd.SetRange("Variant Code", InventoryOverviewRec2."Variant Code");
                                    if MovProd.FindFirst() then begin
                                        PurchReceiptLine.Reset();
                                        if PurchReceiptLine.get(MovProd."Document No.", MovProd."Document Line No.") then begin
                                            ItemVendor.Reset();
                                            if ItemVendor.get(PurchReceiptLine."Buy-from Vendor No.", rec."Item No.", '', MovProd."Manufacturer Code") then begin
                                                ItemVendor.TestField("Sampling Rules");
                                                SamplingRules.Reset();
                                                if SamplingRules.Get(ItemVendor."Sampling Rules") then begin
                                                    if SamplingRules.SamplingRule <> SamplingRules.SamplingRule::" " then begin
                                                        ManufacturingSetup.Get();
                                                        // Salas.GET(ManufacturingSetup."Sala materias primas", COMPANYNAME);
                                                        Salas.GET(SalaSeleccionada.Sala, CompanyName);
                                                        Salas."Último producto" := "Item No.";
                                                        Salas."Último Lote" := "Lot No.";
                                                        Salas."Último producto descripción" := "Item Description";
                                                        Salas."Fecha último muestreo" := Today;
                                                        Salas."Hora último muestreo" := Time;
                                                        Salas.Estado := Salas.Estado::"Not Available";
                                                        Salas.MODIFY;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;

                        end;
                    end;
                end;
            }
        }
    }

    var
        LineStyle: Text;
        AlreadyRefreshed: Boolean;

    trigger OnAfterGetRecord()
    begin
        UpdateLineColor();
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
        SessionSettings: SessionSettings;
    begin
        Database.SelectLatestVersion();

        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange("User ID", UserId);
        // if GroupMember.FindFirst() then
        //     BoolVisibility := true
        // else
        //     BoolVisibility := false;

        if GroupMember.FindFirst() then begin
            GroupMember.CalcFields(Departamento);
            case GroupMember.Departamento of
                ManufSetup."Almacen Group":
                    Rec.SetFilter("Item Classification", '%1|%2', Rec."Item Classification"::MP, Rec."Item Classification"::SUM);
                ManufSetup."Produccion Group":
                    Rec.SetRange("Item Classification", Rec."Item Classification"::PI);
            end;
        end;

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

    procedure GetLine(): Integer
    begin
        EXIT("Entry No.");
    end;

}