/// <summary>
/// PageExtension Ext.Lot No.Information Card (ID 50018) extends Record Lot No. Information Card.
/// </summary>
/// **********
/// XGG-110624 - Se añaden en el menú las opciones para ver las pesadas del lote y las etiquetas
///              de liberación PA pendientes de imprimir. 
/// **********
pageextension 50018 "Ext.Lot No.Information Card" extends "Lot No. Information Card"
{

    layout
    {
        modify(Description)
        {
            //Visible = false;
            ApplicationArea = all;
        }
        modify(Blocked)
        {
            Editable = false;
        }
        addafter(Description)
        {
            field("Item Description"; "Item Description")
            {
                ApplicationArea = All;
            }

            field(Finished; Finished)
            {
                ApplicationArea = All;
            }
            field(ExpirationDate; "Expiration Date")
            {
                ApplicationArea = All;
            }
            field("Manufacturer Code"; "Manufacturer Code")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    //>> P0021
                end;
            }
            field("Manufacturer Name"; "Manufacturer Name")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    //>> P0021
                end;
            }
            field(Muestra; Muestra)
            {
                ApplicationArea = All;
            }
            field("Nº Envases almacén"; "Nº Envases almacén")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    //>> P0024
                end;
            }
            field("Nº Envases muestra"; "Nº Envases muestra")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    //>> P0024
                end;
            }
            field("Net Weight Container"; "Net Weight Container")
            {
                ApplicationArea = All;
            }
            field("Gross Weight Container"; "Gross Weight Container")
            {
                ApplicationArea = All;
            }
            field("Net Weight Rest"; "Net Weight Rest")
            {
                ApplicationArea = All;
            }
            field("Gross Weight Rest"; "Gross Weight Rest")
            {
                ApplicationArea = All;
            }
            field(Observaciones; Observaciones)
            {
                MultiLine = true;
                ApplicationArea = All;
            }
            field(CoA; CoA)
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("Sobrepresión sala muestreo"; "Sobrepresión sala muestreo")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("Observaciones recepción"; "Observaciones recepción")
            {
                MultiLine = true;
                ApplicationArea = All;
            }
            group(LabComments)
            {
                Caption = 'Lab Comments';
                field("Lab Comments"; "Lab Comments")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
            field("Inspección envases"; "Inspección envases")
            {
                ApplicationArea = All;
            }
            field("Certificado limpieza"; "Certificado limpieza")
            {
                ApplicationArea = All;
            }
            field("Conforme especificaciones"; "Conforme especificaciones")
            {
                ApplicationArea = All;
            }
            field("En Homologación"; "En Homologación")
            {
                ApplicationArea = All;
            }
            field("Fecha de creación"; "Fecha de creación")
            {
                ApplicationArea = All;
            }
            field("Hora de creación"; "Hora de creación")
            {
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            group(Calidades)
            {
                part(Qualities; "Calidades por lote LIMS")
                {
                    SubPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  "Lot No." = FIELD("Lot No.");
                    ApplicationArea = All;
                }
            }
            // group(Almacenes)
            // {
            //     part(Locations; "Subpage Lot x Almacen")
            //     {
            //         SubPageLink = "Item No." = FIELD("Item No."),
            //                       "Variant Code" = FIELD("Variant Code"),
            //                       "Lot No." = FIELD("Lot No.");
            //         ApplicationArea = All;
            //         Caption = 'Lots per warehouse';
            //     }
            //}
        }

        addafter(Inventory)
        {
            group(Samples)
            {
                Caption = 'Samples';

                part(SamplesWhs; "Lista Muestreo lotes")
                {
                    SubPageLink = "No. producto" = FIELD("Item No."),
                                  Lote = FIELD("Lot No.");
                    ApplicationArea = All;
                }
                field(ContainersQC; ContainersQC)
                {
                    ApplicationArea = All;
                }
            }
            group(State)
            {
                Caption = 'Status';
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Status Description"; "Status Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Quarantine Date"; "Quarantine Date")
                {
                    ApplicationArea = All;
                }
                field("Retest Date"; "Retest Date")
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; "Expiration Date")
                {
                    ApplicationArea = All;
                }
                field("Warranty Date"; "Warranty Date")
                {
                    ApplicationArea = All;
                }
                field("Entry Date"; "Entry Date")
                {
                    ApplicationArea = All;
                }
                field("External Lot No."; "External Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Original Lot No."; "Original Lot No.")
                {
                    ApplicationArea = All;
                }
                field("No. of Units"; "No. of Units")
                {
                    ApplicationArea = All;
                }
                field("Test Quality2"; "Test Quality")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        addfirst(Processing)
        {
            action("Cambio estado muestra")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                // Visible = BoolVisibility;
                Caption = 'Change sampling status';

                trigger OnAction()
                begin

                    if Rec.Muestra = true then
                        Rec.Muestra := false
                    else
                        Rec.Muestra := true;

                    Rec.Modify();

                end;
            }

            action("Cambio Homologación")
            {
                ApplicationArea = All;
                Image = Change;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Homologation Change';

                trigger OnAction();
                var
                    RegistroMovimientoCalidadRec: record "Registro Movimientos Calidad";
                    PutComment: Page "Solicitación Motivo Cambio";
                    varInventoryOverview: Record "Inventory Overview";
                    cod50000: Codeunit 50000;
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    Text003: Label 'You must validate yourself as a user';
                begin
                    UsuarioServicio := false;
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    if UsuarioServicio = false then begin
                                        Error(Text003);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID);

                                        UsuarioServicio := true;
                                    end
                                    else
                                        Error(Text003);
                                end
                                else begin
                                    if UsuarioServicio = false then
                                        Error(Text003);
                                end;
                            end;
                        end;
                    end;

                    RegistroMovimientoCalidadRec.Init();

                    IF Rec."En Homologación" = true then BEGIN
                        RegistroMovimientoCalidadRec."Código Prod" := Rec."Item No.";
                        RegistroMovimientoCalidadRec."Descripción Lote" := Rec."Item Description";
                        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::"Homologación";
                        RegistroMovimientoCalidadRec."Valor Original" := 'No Homologado';
                        RegistroMovimientoCalidadRec."Valor Final" := 'Homologado';
                        if UsuarioServicio then
                            RegistroMovimientoCalidadRec.Usuario := UsuarioRFID."User Name"
                        else
                            RegistroMovimientoCalidadRec.Usuario := UserId;
                        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;
                        RegistroMovimientoCalidadRec."No. Lote" := Rec."Lot No.";
                        PutComment.SetItemInfo(Rec."Item No.", Rec."Variant Code", Rec."Lot No.", 'No Homologado', 'Homologado');
                        if PutComment.RunModal() = Action::OK then begin
                            Rec."En Homologación" := false;
                            RegistroMovimientoCalidadRec."Motivo del cambio" := PutComment.GetComment();
                            // //Inventory Overview
                            // varInventoryOverview.SetRange("Item No.", Rec."Item No.");
                            // varInventoryOverview.SetRange("Variant Code", Rec."Variant Code");
                            // varInventoryOverview.SetRange("Lot No.", Rec."Lot No.");
                            // varInventoryOverview.SetRange("Status New", Rec.Status);
                            // IF varInventoryOverview.FINDFIRST THEN BEGIN
                            //     varInventoryOverview."Homologación" := false;
                            //     varInventoryOverview.Modify();
                            // end;
                            RegistroMovimientoCalidadRec.Insert(true, true);
                            //LLAMADA A LA COD50000 PARA HACER EL CAMBIO DE LOS MOV. PRODUCTO QUE ESTÉN PENDIENTES

                        end;
                    END
                    ELSE BEGIN
                        RegistroMovimientoCalidadRec."Código Prod" := Rec."Item No.";
                        RegistroMovimientoCalidadRec."Descripción Lote" := Rec."Item Description";
                        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::"Homologación";
                        RegistroMovimientoCalidadRec."Valor Original" := 'Homologado';
                        RegistroMovimientoCalidadRec."Valor Final" := 'No Homologado';
                        RegistroMovimientoCalidadRec."No. Lote" := Rec."Lot No.";
                        RegistroMovimientoCalidadRec.Variante := Rec."Variant Code";
                        if UsuarioServicio then
                            RegistroMovimientoCalidadRec.Usuario := UsuarioRFID."User Name"
                        else
                            RegistroMovimientoCalidadRec.Usuario := UserId;
                        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;
                        PutComment.SetItemInfo(Rec."Item No.", Rec."Variant Code", Rec."Lot No.", 'Homologado', 'No Homologado');
                        if PutComment.RunModal() = Action::OK then begin
                            Rec."En Homologación" := true;
                            RegistroMovimientoCalidadRec."Motivo del cambio" := PutComment.GetComment();
                            // //Inventory Overview
                            // varInventoryOverview.SetRange("Item No.", Rec."Item No.");
                            // varInventoryOverview.SetRange("Variant Code", Rec."Variant Code");
                            // varInventoryOverview.SetRange("Lot No.", Rec."Lot No.");
                            // varInventoryOverview.SetRange("Status New", Rec.Status);
                            // // IF varInventoryOverview.FINDFIRST THEN BEGIN
                            // //     varInventoryOverview."Homologación" := true;
                            // //     varInventoryOverview.Modify();
                            // // end;
                            // if varInventoryOverview.FindSet() then begin
                            //     repeat
                            //         varInventoryOverview."Homologación" := true;
                            //         varInventoryOverview.Modify();
                            //     until varInventoryOverview.Next() = 0;
                            // end;
                            RegistroMovimientoCalidadRec.Insert(true, true);
                        end;
                    END;
                    cod50000.CambiarCamposMovimientoProducto(Rec);
                end;
            }

            action("Cambio Estado")
            {
                ApplicationArea = All;
                Image = ChangeStatus;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Change Status';

                trigger OnAction();
                var
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Recover from OP weighings';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose the state to change to:';
                    TextOptions: Text;
                    LotSerialStatus: Record "Lot-/ Serial No. Status";
                    AuxPesoNeto: Decimal;
                    aux: Integer;
                    cod50000: Codeunit 50000;
                    UserSetup: Record "User Setup";
                    UserGroup: Record "User Group MOEHS";
                    Item: Record Item;
                    LotInfo: Record "Lot No. Information";
                    MyInteger: Integer;
                    Aux1: Integer;
                    Text003: Label 'You cannot change the batch status because the product classification is %1 and you belong to the department of %2';

                    Options_RFID: Text[80];
                    Selected_RFID: Integer;
                    Text000_RFID: Label 'Scan with camera, RFID scanner';
                    Text001_RFID: Label 'You selected option %1.';
                    Text002_RFID: Label 'Choose one of the options:';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options_1: Text[80];
                    Selected_1: Integer;
                    Text000_1: Label 'Scan with camera, RFID scanner';
                    Text001_1: Label 'You selected option %1.';
                    Text002_1: Label 'Choose one of the options:';
                    Text004: Label 'You must validate yourself as a user';
                    Text005: Label 'You cannot change the status if you are not a technician.';
                begin
                    //solo se puede aprobar si perteneces a ese grupo de usuarios. QA --> PA, QC --> PI, MP, SUM
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000_1;
                            Selected := Dialog.StrMenu(Options, 1, Text002_1);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    UsuarioRFID := ScannerPage.GetUsuarioRFID();
                                    if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                        Error(Text005);
                                    if UsuarioServicio = false then begin
                                        Error(Text004);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID);

                                        UsuarioServicio := true;
                                        if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                            Error(Text005);
                                    end
                                    else
                                        Error(Text004);
                                end
                                else begin
                                    if UsuarioServicio = false then
                                        Error(Text004);
                                end;
                            end;

                            //FUNCIONALIDAD
                            UserSetup.CalcFields(Departamento);
                            if UserGroup.get(UserSetup.Departamento) then begin
                                if Item.get(Rec."Item No.") then begin
                                    if (Item."Clasificación" = Item."Clasificación"::PA) then begin
                                        if UserGroup.PA = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::MP) then begin
                                        if UserGroup.MP = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::PI) then begin
                                        if UserGroup.PI = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::SUM) then begin
                                        if UserGroup.SVM = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;
                                end;
                            end;


                        end
                        ELSE BEGIN
                            UserSetup.CalcFields(Departamento);
                            if UserGroup.get(UserSetup.Departamento) then begin
                                if Item.get(Rec."Item No.") then begin
                                    if (Item."Clasificación" = Item."Clasificación"::PA) then begin
                                        if UserGroup.PA = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::MP) then begin
                                        if UserGroup.MP = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::PI) then begin
                                        if UserGroup.PI = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;

                                    if (Item."Clasificación" = Item."Clasificación"::SUM) then begin
                                        if UserGroup.SVM = false then
                                            Error(Text003, Item."Clasificación", UserSetup.Departamento);
                                    end;
                                end;
                            end;
                        END;
                    end;


                    if LotSerialStatus.FindSet() then begin
                        repeat
                            if LotSerialStatus.Code = '5' then
                                TextOptions := TextOptions + LotSerialStatus.Description
                            else
                                TextOptions := TextOptions + LotSerialStatus.Description + ', ';
                        until LotSerialStatus.Next() = 0;
                    end;
                    if Rec.Status <> '' then
                        Evaluate(MyInteger, Rec.Status)
                    else
                        MyInteger := 1;
                    Options := TextOptions;
                    Selected := Dialog.StrMenu(Options, MyInteger, Text002);
                    if Selected = 1 then begin
                        CambiarEstado('1', UsuarioServicio, UsuarioRFID."User Name");
                        Rec."Entry Date" := WORKDATE;
                        Rec.Modify();
                    end;
                    if Selected = 2 then begin
                        CambiarEstado('2', UsuarioServicio, UsuarioRFID."User Name");
                        Rec."Entry Date" := WORKDATE;
                        Rec.Modify();
                    end;
                    if Selected = 3 then begin
                        CambiarEstado('3', UsuarioServicio, UsuarioRFID."User Name");
                        Rec."Entry Date" := WORKDATE;
                        Rec.Modify();
                    end;
                    if Selected = 4 then begin
                        CambiarEstado('4', UsuarioServicio, UsuarioRFID."User Name");
                        Rec."Entry Date" := WORKDATE;
                        Rec.Modify();
                    end;
                    if Selected = 5 then begin
                        CambiarEstado('5', UsuarioServicio, UsuarioRFID."User Name");
                        Rec."Entry Date" := WORKDATE;
                        Rec.Modify();

                    end;
                    cod50000.CambiarCamposMovimientoProducto(Rec);
                end;

            }

            action("Cambio Fecha Retest")
            {
                ApplicationArea = All;
                Image = ChangeDate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Change Retest Date';

                trigger OnAction();
                var
                    RegistroMovimientoCalidadRec: record "Registro Movimientos Calidad";
                    ChangeDateDialog: Page "Cambiar RetestDate";
                    FechaRetest: Date;
                    checkDisponible: Boolean;
                    PutComment: Page "Solicitación Motivo Cambio";
                    varInventoryOverview: Record "Inventory Overview";
                    cod50000: Codeunit 50000;
                    RecLote: Record "Lot No. Information";
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    GrupoUsuario: Code[30];
                    ManufacturingSetup: Record "Manufacturing Setup";
                    NombreUsuario: Text;
                    Text003: Label 'You must validate yourself as a user';
                    Text004: Label 'You do not belong to the QC or QA user group to perform this operation';
                    Text005: Label 'Retest date cannot be less than Creation date';
                    Text006: Label 'You cannot change the retest date if you are not a technician.';
                begin
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    NombreUsuario := ScannerPage.GetUsuario();
                                    UsuarioRFID := ScannerPage.GetUsuarioRFID();
                                    if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                        Error(Text006);
                                    if UsuarioServicio = false then begin
                                        Error(Text003);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID);

                                        UsuarioServicio := true;
                                        GrupoUsuario := UsuarioRFID."User Group";

                                        if UsuarioRFID."User Level" <> UsuarioRFID."User Level"::"1" then
                                            Error(Text006);
                                    end
                                    else
                                        Error(Text003);
                                end
                                else begin
                                    if UsuarioServicio = false then
                                        Error(Text003);
                                end;
                            end;
                        end;
                    end;

                    ManufacturingSetup.Get();
                    UserSetup.CalcFields(Departamento);
                    if UserSetup.Departamento <> ManufacturingSetup."Approving QA Group" then begin
                        if UserSetup.Departamento <> ManufacturingSetup."Approving QC Group" then
                            Error(Text004);
                    end;

                    RegistroMovimientoCalidadRec.Init();

                    RegistroMovimientoCalidadRec."Valor Original" := Format(Rec."Retest Date");

                    ChangeDateDialog.SetItemInfo(Rec."Item No.", Rec."Variant Code", Rec."Lot No.", Rec."Retest Date");

                    if ChangeDateDialog.RunModal() = Action::OK then begin
                        FechaRetest := ChangeDateDialog.ChangeDate();
                        if ("Fecha de creación" > FechaRetest) then
                            Error(Text005);
                        RegistroMovimientoCalidadRec."Motivo del cambio" := ChangeDateDialog.GetComment();
                        RegistroMovimientoCalidadRec."Valor Final" := Format(FechaRetest);
                        RegistroMovimientoCalidadRec."Código Prod" := Rec."Item No.";
                        RegistroMovimientoCalidadRec."Descripción Lote" := Rec."Item Description";
                        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::"Fecha Retest";
                        RegistroMovimientoCalidadRec."No. Lote" := Rec."Lot No.";
                        RegistroMovimientoCalidadRec.Variante := Rec."Variant Code";
                        if UsuarioServicio then begin
                            if NombreUsuario <> '' then
                                RegistroMovimientoCalidadRec.Usuario := NombreUsuario
                            else
                                RegistroMovimientoCalidadRec.Usuario := UsuarioRFID."User Name";
                        end

                        else
                            RegistroMovimientoCalidadRec.Usuario := UserId;
                        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;

                        RegistroMovimientoCalidadRec.Insert(true, true);
                        Rec."Retest Date" := FechaRetest;

                        //CAMBIAR TODOS LAS FECHAS DE RETEST DE LOS LOTES CON ITEM Y LOT NO. IGUAL
                        RecLote.Reset();
                        RecLote.SetRange("Lot No.", Rec."Lot No.");
                        RecLote.SetRange("Item No.", Rec."Item No.");
                        RecLote.SetFilter("Variant Code", '<>%1', Rec."Variant Code");
                        if RecLote.FindSet() then begin
                            repeat
                                RecLote."Retest Date" := FechaRetest;
                                RecLote.Modify();
                            until RecLote.Next() = 0;
                        end;

                        // //si no es un RT, buscar los RT y cambiar estado
                        if CopyStr(Rec."Lot No.", 1, 2) <> 'RT' then begin
                            RecLote.Reset();
                            RecLote.SetRange("Lot No.", 'RT' + Rec."Lot No.");
                            RecLote.SetRange("Item No.", Rec."Item No.");
                            if RecLote.FindSet() then begin
                                repeat
                                    RecLote."Retest Date" := FechaRetest;
                                    RecLote.Modify();
                                until RecLote.Next() = 0;
                            end;
                        end;
                    end;
                    cod50000.CambiarCamposMovimientoProducto(Rec);


                end;
            }
            action("Cambio Fecha Creación/Fabricación")
            {
                ApplicationArea = All;
                Image = ChangeDate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Change Creation/Manufacturing Date';

                trigger OnAction();
                var
                    RegistroMovimientoCalidadRec: record "Registro Movimientos Calidad";
                    ChangeDateDialog: Page "Cambiar RetestDate";
                    FechaCreacion: Date;
                    checkDisponible: Boolean;
                    PutComment: Page "Solicitación Motivo Cambio";
                    varInventoryOverview: Record "Inventory Overview";
                    cod50000: Codeunit 50000;
                    RecLote: Record "Lot No. Information";
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Escanear con cámara, Escáner RFID';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Escoge una de las opciones :';
                    GrupoUsuario: Code[30];
                    ManufacturingSetup: Record "Manufacturing Setup";
                    NombreUsuario: Text;
                    Text003: Label 'You must validate yourself as a user';
                    Text004: Label 'You do not belong to the QC or QA user group to perform this operation';
                begin
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    NombreUsuario := ScannerPage.GetUsuario();
                                    if UsuarioServicio = false then begin
                                        Error(Text003);
                                    end;
                                end;

                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID);

                                        UsuarioServicio := true;
                                        GrupoUsuario := UsuarioRFID."User Group";
                                    end
                                    else
                                        Error(Text003);
                                end
                                else begin
                                    if UsuarioServicio = false then
                                        Error(Text003);
                                end;
                            end;
                        end;
                    end;

                    ManufacturingSetup.Get();
                    UserSetup.CalcFields(Departamento);
                    if UserSetup.Departamento <> ManufacturingSetup."Approving QA Group" then begin
                        if UserSetup.Departamento <> ManufacturingSetup."Approving QC Group" then
                            Error(Text004);
                    end;

                    RegistroMovimientoCalidadRec.Init();

                    RegistroMovimientoCalidadRec."Valor Original" := Format(Rec."Fecha de creación");

                    ChangeDateDialog.SetItemInfo(Rec."Item No.", Rec."Variant Code", Rec."Lot No.", Rec."Fecha de creación");

                    if ChangeDateDialog.RunModal() = Action::OK then begin
                        FechaCreacion := ChangeDateDialog.ChangeDateCreacion();

                        RegistroMovimientoCalidadRec."Motivo del cambio" := ChangeDateDialog.GetComment();
                        RegistroMovimientoCalidadRec."Valor Final" := Format(FechaCreacion);
                        RegistroMovimientoCalidadRec."Código Prod" := Rec."Item No.";
                        RegistroMovimientoCalidadRec."Descripción Lote" := Rec."Item Description";
                        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::"Fecha Creación/Fabricación";
                        RegistroMovimientoCalidadRec."No. Lote" := Rec."Lot No.";
                        RegistroMovimientoCalidadRec.Variante := Rec."Variant Code";
                        if UsuarioServicio then begin
                            if NombreUsuario <> '' then
                                RegistroMovimientoCalidadRec.Usuario := NombreUsuario
                            else
                                RegistroMovimientoCalidadRec.Usuario := UsuarioRFID."User Name";
                        end

                        else
                            RegistroMovimientoCalidadRec.Usuario := UserId;
                        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;

                        RegistroMovimientoCalidadRec.Insert(true, true);
                        Rec."Fecha de creación" := FechaCreacion;

                        //CAMBIAR TODOS LAS FECHAS DE RETEST DE LOS LOTES CON ITEM Y LOT NO. IGUAL
                        RecLote.Reset();
                        RecLote.SetRange("Lot No.", Rec."Lot No.");
                        RecLote.SetRange("Item No.", Rec."Item No.");
                        RecLote.SetFilter("Variant Code", '<>%1', Rec."Variant Code");
                        if RecLote.FindSet() then begin
                            repeat
                                RecLote."Fecha de creación" := FechaCreacion;
                                RecLote.Modify();
                            until RecLote.Next() = 0;
                        end;

                        // //si no es un RT, buscar los RT y cambiar estado
                        if CopyStr(Rec."Lot No.", 1, 2) <> 'RT' then begin
                            RecLote.Reset();
                            RecLote.SetRange("Lot No.", 'RT' + Rec."Lot No.");
                            RecLote.SetRange("Item No.", Rec."Item No.");
                            if RecLote.FindSet() then begin
                                repeat
                                    RecLote."Fecha de creación" := FechaCreacion;
                                    RecLote.Modify();
                                until RecLote.Next() = 0;
                            end;
                        end;
                    end;
                    cod50000.CambiarCamposMovimientoProducto(Rec);


                end;
            }
            action("Etiqueta 0 Liberacion PA")
            {
                ApplicationArea = All;
                Image = ChangeDate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PagEti: Page 50041;
                    TabEti: Record 50030;
                begin
                    TabEti.Reset();
                    TabEti.SetRange(BATCHNO, Rec."Lot No.");
                    TabEti.SetRange(MATCODE, "Item No.");
                    TabEti.SetRange(TITLE, 'Liberacion Producto acabado');
                    TabEti.SetRange(RECORD_NUMBER, 0);
                    PagEti.SetPrint();
                    PagEti.SetTableView(TabEti);
                    PagEti.RunModal();
                end;
            }
            action("Etiqueta 0 Liberacion PA (Cliente Indios)")
            {
                ApplicationArea = All;
                Image = ChangeDate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PagEti: Page 50041;
                    TabEti: Record 50030;
                begin
                    TabEti.Reset();
                    TabEti.SetRange(BATCHNO, Rec."Lot No.");
                    TabEti.SetRange(MATCODE, "Item No.");
                    TabEti.SetRange(TITLE, 'Liberacion Producto acabado (Clientes indios)');
                    TabEti.SetRange(RECORD_NUMBER, 0);
                    PagEti.SetPrint();
                    PagEti.SetTableView(TabEti);
                    PagEti.RunModal();
                end;
            }
            action("Registro pesadas OP")
            {
                Caption = 'Production weight register';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = MachineCenterLoad;
                RunObject = Page "Registro Pesadas Producción";
                RunPageLink = Lote = field("Lot No."), Item = field("Item No.");
                RunPageMode = View;
            }
            action("LIMS Labels Pending")
            {
                Caption = 'LIMS Labels Pending';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = LedgerBook;
                RunObject = Page "External LIMS Labels";
                RunPageLink = BATCHNO = field("Lot No."), MATCODE = field("Item No."), TITLE = filter('Liberacion Producto acabado*'), PRINTED = filter('NO');
                RunPageMode = View;
            }
            Group("LIMS Labels")
            {

                action("PI Conforme/No Conforme")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Conforme/No-conforme Producto intermedio');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Cuarentena")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Cuarentena');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Envasados bolsas")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Envasados bolsas');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Interior tambor")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    // Promoted = true;
                    // PromotedOnly = true;
                    // PromotedCategory = Process;
                    // PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Interior tambor');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Exped.Lib.PA")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'LabelReleaseExpedicion.Expedicion_PA');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Exped.Lib.PA USA")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'LabelReleaseExpedicion.Expedicion_PA_USA');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Liberación MMPP")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Liberacion Materia prima');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Liberación PPAA")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Liberacion Producto acabado');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Liberación PPAA India")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Liberacion Producto acabado (Clientes indios)');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Muestras Internas")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Muestras_internas');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Muestras MOEHS")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Muestras_MOEHS');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
                action("Rechazado PPAA")
                {
                    ApplicationArea = All;
                    Image = "8ball";
                    trigger OnAction()
                    var
                        PagEti: Page 50041;
                        TabEti: Record 50030;
                    begin
                        TabEti.Reset();
                        TabEti.SetRange(BATCHNO, Rec."Lot No.");
                        TabEti.SetRange(MATCODE, "Item No.");
                        TabEti.SetRange(TITLE, 'Rechazado Producto Acabado');
                        TabEti.SetRange(PRINTED, 'PRINTED');
                        PagEti.SetReprint();
                        PagEti.SetTableView(TabEti);
                        PagEti.RunModal();
                    end;
                }
            }

        }
    }

    var
        BoolVisibility: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            BoolVisibility := true
        else
            BoolVisibility := false;


    end;
    /// <summary>
    /// CambiarEstado.
    /// </summary>
    /// <param name="codEstadoFinal">code[20].</param>
    LOCAL procedure CambiarEstado(codEstadoFinal: code[20]; UsuarioServicio: Boolean; UserName: Text)
    var
        RegistroMovimientoCalidadRec: record "Registro Movimientos Calidad";
        PutComment: Page "Solicitación Motivo Cambio";
        varInventoryOverview: Record "Inventory Overview";
        recStatus: Record "Lot-/ Serial No. Status";
        PagInventoryOverview: Page "Inventory Overview";
        VarText: Text;
        EstadoInicial: Code[20];
        ImpresionEtiquetas: Record "Impresion etiquetas";
        intcontador: Integer;
        intEnvasesEnteros: Integer;
        intEnvasesResto: Integer;
        DecPeso: Decimal;
        decPesoResto: Decimal;
        decPesoTotal: Decimal;
        Text50012: Label 'The Net Weight of Packaging and Net Weight of Remaining Items fields have not been reported. A label will be printed with the total weight.';
        recItem: Record Item;
        intBucle: Integer;
        intBucleInterno: Integer;
        RecLote: Record "Lot No. Information";
        BoolCantabria: Integer;
        CompanyInfo: Record "Company Information";
        intcontadorextra: Integer;
        intextra: Integer;
        EstadoInicialRT: Code[20];
        LabelFormat: Record "Label Format";
    begin
        Database.SelectLatestVersion();
        RegistroMovimientoCalidadRec.Init();
        RegistroMovimientoCalidadRec."Código Prod" := Rec."Item No.";
        RegistroMovimientoCalidadRec."Descripción Lote" := Rec."Item Description";
        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::Estado;
        EstadoInicial := Rec.Status;
        if rec.status <> '' then begin
            recStatus.GET(REC.Status);
            RegistroMovimientoCalidadRec."Valor Original" := recStatus.Description;
        end
        else
            RegistroMovimientoCalidadRec."Valor Original" := '';
        recStatus.get(codEstadoFinal);
        RegistroMovimientoCalidadRec."Valor Final" := recStatus.Description;
        RegistroMovimientoCalidadRec."No. Lote" := Rec."Lot No.";
        RegistroMovimientoCalidadRec.Variante := Rec."Variant Code";
        if UsuarioServicio then
            RegistroMovimientoCalidadRec.Usuario := UserName
        else
            RegistroMovimientoCalidadRec.Usuario := UserId;
        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;

        PutComment.SetItemInfo(Rec."Item No.", Rec."Variant Code", Rec."Lot No.", RegistroMovimientoCalidadRec."Valor Original", RegistroMovimientoCalidadRec."Valor Final");
        if PutComment.RunModal() = Action::OK then begin
            // varInventoryOverview.SetRange("Item No.", Rec."Item No.");
            // varInventoryOverview.SetRange("Variant Code", Rec."Variant Code");
            // varInventoryOverview.SetRange("Lot No.", Rec."Lot No.");
            // //varInventoryOverview.SetRange(Status, Rec.Status);
            // // IF varInventoryOverview.FINDFIRST THEN BEGIN
            // //     varInventoryOverview.Status := codEstadoFinal;
            // //     varInventoryOverview.Modify();
            // // end;
            // if varInventoryOverview.FindSet() then begin
            //     repeat
            //         varInventoryOverview.Status := codEstadoFinal;
            //         varInventoryOverview.Modify();
            //     until varInventoryOverview.Next() = 0;
            // end;
            Rec.Status := codEstadoFinal;
            Rec.Modify();
            RegistroMovimientoCalidadRec."Motivo del cambio" := PutComment.GetComment();
            RegistroMovimientoCalidadRec.Insert(true, true);

            //CAMBIAR TODOS LOS ESTADOS DE LOS LOTES CON ITEM Y LOT NO. IGUAL
            RecLote.Reset();
            RecLote.SetRange("Lot No.", Rec."Lot No.");
            RecLote.SetRange("Item No.", Rec."Item No.");
            RecLote.SetFilter("Variant Code", '<>%1', Rec."Variant Code");
            if RecLote.FindSet() then begin
                repeat
                    RecLote.Status := codEstadoFinal;
                    RecLote.Modify();
                until RecLote.Next() = 0;
            end;

            CompanyInfo.get();
            //si no es un RT, buscar los RT y cambiar estado
            if CopyStr(Rec."Lot No.", 1, 2) <> 'RT' then begin
                RecLote.Reset();
                RecLote.SetRange("Lot No.", 'RT' + Rec."Lot No.");
                RecLote.SetRange("Item No.", Rec."Item No.");
                if RecLote.FindSet() then begin
                    repeat
                        EstadoInicialRT := RecLote.Status;
                        RecLote.Status := codEstadoFinal;
                        RecLote.Modify();
                        //-->INTERNA009
                        //COMPROBAR QUE EL CAMBIO SEA DE CUARENTENA --> DISPONIBLE || CUARENTENA --> REPROCESO
                        if (EstadoInicialRT = '1') and (codEstadoFinal = '2') or (EstadoInicialRT = '1') and (codEstadoFinal = '5') then begin
                            ImpresionEtiquetas.Reset();
                            if ImpresionEtiquetas.FindLast() then
                                intcontador := ImpresionEtiquetas."No. impresion" + 1
                            else
                                intcontador := 1;

                            if RecLote."Net Weight Container" + RecLote."Net Weight Rest" <> 0 then begin
                                RecLote.CalcFields(Inventory);
                                intEnvasesEnteros := ROUND(RecLote.Inventory / RecLote."Net Weight Container", 1, '<');
                                if intEnvasesEnteros = 0 then
                                    intEnvasesEnteros := 1;
                                DecPeso := RecLote."Net Weight Container";
                                IF RecLote."Net Weight Rest" <> 0 THEN BEGIN
                                    intEnvasesResto := 1;
                                    decPesoResto := RecLote."Net Weight Rest";
                                END;
                            end
                            else begin
                                MESSAGE(Text50012);
                                intEnvasesEnteros := 1;
                                RecLote.CalcFields(Inventory);
                                DecPeso := RecLote.Inventory;
                            end;
                            //CONTROL PARA QUE EN CÁNTABRA SE IMRPIMA 2 POR ENVASE
                            if CompanyName = 'Moehs Cántabra, S.L.' then
                                BoolCantabria := 2
                            else
                                BoolCantabria := 1;

                            decPesoTotal := (DecPeso * intEnvasesEnteros) + decPesoResto;
                            //+307
                            //copia 0
                            ImpresionEtiquetas.INIT;
                            ImpresionEtiquetas."No. impresion" := intcontador;
                            ImpresionEtiquetas."No. producto" := RecLote."Item No.";
                            ImpresionEtiquetas.Fecha := RecLote."Fecha de creación";
                            ImpresionEtiquetas.Lote := RecLote."Lot No.";
                            ImpresionEtiquetas.Status := RecLote.Status;
                            ImpresionEtiquetas."No. etiqueta" := '0';
                            IF recItem.GET(RecLote."Item No.") THEN
                                ImpresionEtiquetas.Descripcion := recItem.Description;
                            ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                            //NUEVO FORMATO BARTENDER
                            CompanyInfo.Reset();
                            CompanyInfo.get();
                            if CompanyInfo."Nuevo Formato Bartender" then begin
                                LabelFormat.Reset();
                                if LabelFormat.Get('RECHACES') then begin
                                    Impresionetiquetas.Formato := 'RECHACES';
                                    Impresionetiquetas.Printer := LabelFormat.Printer;
                                end;
                            end
                            else begin
                                Impresionetiquetas.Formato := '6';
                            end;
                            ImpresionEtiquetas."User ID" := USERID;
                            ImpresionEtiquetas.TextEtiqueta := 'COPIA';
                            ImpresionEtiquetas.TextMuestra := 'M0';
                            ImpresionEtiquetas.Variante := RecLote."Variant Code";
                            ImpresionEtiquetas.Peso := decPesoTotal;
                            ImpresionEtiquetas."Mov Date" := RecLote."Entry Date";
                            ImpresionEtiquetas.INSERT;
                            intcontador += 1;


                            intcontadorextra := 1;
                            FOR intBucle := 1 TO intEnvasesEnteros DO BEGIN
                                for intBucleInterno := 1 to BoolCantabria do begin
                                    ImpresionEtiquetas.INIT;
                                    ImpresionEtiquetas."No. impresion" := intcontador;
                                    ImpresionEtiquetas."No. producto" := RecLote."Item No.";
                                    ImpresionEtiquetas.Fecha := RecLote."Fecha de creación";
                                    ImpresionEtiquetas.Lote := RecLote."Lot No.";
                                    ImpresionEtiquetas.Status := RecLote.Status;
                                    ImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
                                    IF recItem.GET(RecLote."Item No.") THEN
                                        ImpresionEtiquetas.Descripcion := recItem.Description;
                                    ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                                    //NUEVO FORMATO BARTENDER
                                    CompanyInfo.Reset();
                                    CompanyInfo.get();
                                    if CompanyInfo."Nuevo Formato Bartender" then begin
                                        LabelFormat.Reset();
                                        if LabelFormat.Get('RECHACES') then begin
                                            Impresionetiquetas.Formato := 'RECHACES';
                                            Impresionetiquetas.Printer := LabelFormat.Printer;
                                        end;
                                    end
                                    else begin
                                        Impresionetiquetas.Formato := '6';
                                    end;
                                    ImpresionEtiquetas."User ID" := USERID;
                                    ImpresionEtiquetas.TextEtiqueta := '';
                                    ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
                                    ImpresionEtiquetas.Variante := RecLote."Variant Code";
                                    ImpresionEtiquetas.Peso := DecPeso;
                                    ImpresionEtiquetas."Mov Date" := RecLote."Entry Date";
                                    ImpresionEtiquetas.INSERT;
                                    intcontador += 1;
                                    intcontadorextra += 1;
                                end;
                            END;

                            IF intEnvasesResto <> 0 THEN BEGIN

                                for intBucleInterno := 1 to BoolCantabria do begin
                                    ImpresionEtiquetas.INIT;
                                    ImpresionEtiquetas."No. impresion" := intcontador;
                                    ImpresionEtiquetas."No. producto" := RecLote."Item No.";
                                    ImpresionEtiquetas.Fecha := RecLote."Fecha de creación";
                                    ImpresionEtiquetas.Lote := RecLote."Lot No.";
                                    ImpresionEtiquetas.Status := RecLote.Status;
                                    ImpresionEtiquetas."No. etiqueta" := FORMAT(intEnvasesEnteros + intEnvasesResto);
                                    IF recItem.GET(RecLote."Item No.") THEN
                                        ImpresionEtiquetas.Descripcion := recItem.Description;
                                    ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                                    //NUEVO FORMATO BARTENDER
                                    CompanyInfo.Reset();
                                    CompanyInfo.get();
                                    if CompanyInfo."Nuevo Formato Bartender" then begin
                                        LabelFormat.Reset();
                                        if LabelFormat.Get('RECHACES') then begin
                                            Impresionetiquetas.Formato := 'RECHACES';
                                            Impresionetiquetas.Printer := LabelFormat.Printer;
                                        end;
                                    end
                                    else begin
                                        Impresionetiquetas.Formato := '6';
                                    end;
                                    ImpresionEtiquetas."User ID" := USERID;
                                    ImpresionEtiquetas.TextEtiqueta := '';
                                    ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intEnvasesEnteros + intEnvasesResto);
                                    ImpresionEtiquetas.Variante := RecLote."Variant Code";
                                    ImpresionEtiquetas.Peso := decPesoResto;
                                    ImpresionEtiquetas."Mov Date" := RecLote."Entry Date";
                                    ImpresionEtiquetas.INSERT;
                                    intcontador += 1;

                                end;
                            END;
                        end;
                    //<--INTERNA009
                    until RecLote.Next() = 0;
                end;
            end;

            //GENERACIÓN ETIQUETAS RECHACES
            //COMPROBAR QUE EL LOTE SEA DE RECHACE
            VarText := Rec."Lot No.";
            if VarText.StartsWith('RT') then begin
                //COMPROBAR QUE EL CAMBIO SEA DE CUARENTENA --> DISPONIBLE || CUARENTENA --> REPROCESO
                if (EstadoInicial = '1') and (codEstadoFinal = '2') or (EstadoInicial = '1') and (codEstadoFinal = '5') then begin
                    ImpresionEtiquetas.Reset();
                    if ImpresionEtiquetas.FindLast() then
                        intcontador := ImpresionEtiquetas."No. impresion" + 1
                    else
                        intcontador := 1;

                    if Rec."Net Weight Container" + Rec."Net Weight Rest" <> 0 then begin
                        Rec.CalcFields(Inventory);
                        intEnvasesEnteros := ROUND(Rec.Inventory / Rec."Net Weight Container", 1, '<');
                        if intEnvasesEnteros = 0 then
                            intEnvasesEnteros := 1;
                        DecPeso := Rec."Net Weight Container";
                        IF Rec."Net Weight Rest" <> 0 THEN BEGIN
                            intEnvasesResto := 1;
                            decPesoResto := Rec."Net Weight Rest";
                        END;
                    end
                    else begin
                        MESSAGE(Text50012);
                        intEnvasesEnteros := 1;
                        Rec.CalcFields(Inventory);
                        DecPeso := Rec.Inventory;
                    end;
                    //CONTROL PARA QUE EN CÁNTABRA SE IMRPIMA 2 POR ENVASE
                    if CompanyName = 'Moehs Cántabra, S.L.' then
                        BoolCantabria := 2
                    else
                        BoolCantabria := 1;

                    decPesoTotal := (DecPeso * intEnvasesEnteros) + decPesoResto;
                    //+307
                    //copia 0
                    ImpresionEtiquetas.INIT;
                    ImpresionEtiquetas."No. impresion" := intcontador;
                    ImpresionEtiquetas."No. producto" := Rec."Item No.";
                    ImpresionEtiquetas.Fecha := Rec."Fecha de creación";
                    ImpresionEtiquetas.Lote := Rec."Lot No.";
                    ImpresionEtiquetas.Status := Rec.Status;
                    ImpresionEtiquetas."No. etiqueta" := '0';
                    IF recItem.GET(Rec."Item No.") THEN
                        ImpresionEtiquetas.Descripcion := recItem.Description;
                    ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                    //NUEVO FORMATO BARTENDER
                    CompanyInfo.Reset();
                    CompanyInfo.get();
                    if CompanyInfo."Nuevo Formato Bartender" then begin
                        LabelFormat.Reset();
                        if LabelFormat.Get('RECHACES') then begin
                            Impresionetiquetas.Formato := 'RECHACES';
                            Impresionetiquetas.Printer := LabelFormat.Printer;
                        end;
                    end
                    else begin
                        Impresionetiquetas.Formato := '6';
                    end;
                    ImpresionEtiquetas."User ID" := USERID;
                    ImpresionEtiquetas.TextEtiqueta := 'COPIA';
                    ImpresionEtiquetas.TextMuestra := 'M0';
                    ImpresionEtiquetas.Variante := Rec."Variant Code";
                    ImpresionEtiquetas.Peso := decPesoTotal;
                    ImpresionEtiquetas."Mov Date" := Rec."Entry Date";
                    ImpresionEtiquetas.INSERT;
                    intcontador += 1;


                    intcontadorextra := 1;
                    FOR intBucle := 1 TO intEnvasesEnteros DO BEGIN
                        for intBucleInterno := 1 to BoolCantabria do begin
                            ImpresionEtiquetas.INIT;
                            ImpresionEtiquetas."No. impresion" := intcontador;
                            ImpresionEtiquetas."No. producto" := Rec."Item No.";
                            ImpresionEtiquetas.Fecha := Rec."Fecha de creación";
                            ImpresionEtiquetas.Lote := Rec."Lot No.";
                            ImpresionEtiquetas.Status := Rec.Status;
                            ImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
                            IF recItem.GET(Rec."Item No.") THEN
                                ImpresionEtiquetas.Descripcion := recItem.Description;
                            ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                            //NUEVO FORMATO BARTENDER
                            CompanyInfo.Reset();
                            CompanyInfo.get();
                            if CompanyInfo."Nuevo Formato Bartender" then begin
                                LabelFormat.Reset();
                                if LabelFormat.Get('RECHACES') then begin
                                    Impresionetiquetas.Formato := 'RECHACES';
                                    Impresionetiquetas.Printer := LabelFormat.Printer;
                                end;
                            end
                            else begin
                                Impresionetiquetas.Formato := '6';
                            end;
                            ImpresionEtiquetas."User ID" := USERID;
                            ImpresionEtiquetas.TextEtiqueta := '';
                            ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
                            ImpresionEtiquetas.Variante := Rec."Variant Code";
                            ImpresionEtiquetas.Peso := DecPeso;
                            ImpresionEtiquetas."Mov Date" := Rec."Entry Date";
                            ImpresionEtiquetas.INSERT;
                            intcontador += 1;
                            intcontadorextra += 1;
                        end;
                    END;

                    IF intEnvasesResto <> 0 THEN BEGIN

                        for intBucleInterno := 1 to BoolCantabria do begin
                            ImpresionEtiquetas.INIT;
                            ImpresionEtiquetas."No. impresion" := intcontador;
                            ImpresionEtiquetas."No. producto" := Rec."Item No.";
                            ImpresionEtiquetas.Fecha := Rec."Fecha de creación";
                            ImpresionEtiquetas.Lote := Rec."Lot No.";
                            ImpresionEtiquetas.Status := Rec.Status;
                            ImpresionEtiquetas."No. etiqueta" := FORMAT(intEnvasesEnteros + intEnvasesResto);
                            IF recItem.GET(Rec."Item No.") THEN
                                ImpresionEtiquetas.Descripcion := recItem.Description;
                            ImpresionEtiquetas."Total etiquetas" := (intEnvasesEnteros * BoolCantabria) + intEnvasesResto + 1;
                            //NUEVO FORMATO BARTENDER
                            CompanyInfo.Reset();
                            CompanyInfo.get();
                            if CompanyInfo."Nuevo Formato Bartender" then begin
                                LabelFormat.Reset();
                                if LabelFormat.Get('RECHACES') then begin
                                    Impresionetiquetas.Formato := 'RECHACES';
                                    Impresionetiquetas.Printer := LabelFormat.Printer;
                                end;
                            end
                            else begin
                                Impresionetiquetas.Formato := '6';
                            end;
                            ImpresionEtiquetas."User ID" := USERID;
                            ImpresionEtiquetas.TextEtiqueta := '';
                            ImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intEnvasesEnteros + intEnvasesResto);
                            ImpresionEtiquetas.Variante := Rec."Variant Code";
                            ImpresionEtiquetas.Peso := decPesoResto;
                            ImpresionEtiquetas."Mov Date" := Rec."Entry Date";
                            ImpresionEtiquetas.INSERT;
                            intcontador += 1;

                        end;
                    END;
                end;
            end;



        end;

    end;


}