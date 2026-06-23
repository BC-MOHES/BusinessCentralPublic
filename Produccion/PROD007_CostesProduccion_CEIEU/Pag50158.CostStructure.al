page 50158 "Cost Structure"
{

    Caption = 'Cost Structure';
    PageType = Card;
    SourceTable = "Cost Structure Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field("Production Structure Type"; Rec."Production Structure Type")
                {
                    ToolTip = 'Specifies the value of the Production Structure Type field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;

                    trigger OnValidate()
                    var
                        RecCostStrucLine: Record "Cost Structure Line";
                        RecCostStrucHeader: Record "Cost Structure Header";
                        RecCostStrucLine2: Record "Cost Structure Line";
                    begin
                        //AÑADIR FUNCIONALIDAD DE QUE CUANDO SE PONGA, PONER AUTOMÁTICAMENTE LA VERSIÓN
                        // RecCostStrucHeader.Init();
                        // RecCostStrucHeader.TransferFields(Rec);
                        // Rec.Delete();
                        // RecCostStrucHeader.Version := format(RecCostStrucHeader."Production Structure Type") + format(1);
                        // RecCostStrucHeader.Insert();

                        RecCostStrucLine.Reset();
                        RecCostStrucLine.SetRange("Document No.", Rec."No.");
                        if RecCostStrucLine.FindSet() then begin
                            repeat
                                RecCostStrucLine2.Init();
                                RecCostStrucLine2.TransferFields(RecCostStrucLine);
                                RecCostStrucLine.Delete();
                                RecCostStrucLine2."Production Structure Version" := Rec.Version;
                                RecCostStrucLine2.Insert();
                            until RecCostStrucLine.Next() = 0;
                        end;

                        //CurrPage.Update();
                    end;
                }
                field(Version; Version)
                {
                    ApplicationArea = All;
                    Editable = LinesEditable;

                    trigger OnValidate()
                    var
                        RecCostStrucLine: Record "Cost Structure Line";
                        RecCostStrucLine2: Record "Cost Structure Line";
                        VersionAntigua: Code[10];
                    begin
                        VersionAntigua := xRec.Version;
                        RecCostStrucLine.Reset();
                        RecCostStrucLine.SetRange("Document No.", Rec."No.");
                        RecCostStrucLine.SetRange("Production Structure Version", VersionAntigua);
                        if RecCostStrucLine.FindSet() then begin
                            repeat
                                RecCostStrucLine2.Init();
                                RecCostStrucLine2.TransferFields(RecCostStrucLine);
                                RecCostStrucLine.Delete();
                                RecCostStrucLine2."Production Structure Version" := Rec.Version;
                                RecCostStrucLine2.Insert();
                            until RecCostStrucLine.Next() = 0;
                        end;
                        //CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lot Size"; Rec."Lot Size")
                {
                    ToolTip = 'Specifies the value of the Lot Size field.';
                    ApplicationArea = All;
                    Editable = LinesEditable;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ToolTip = 'Specifies the value of the Last Date Modified field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Observaciones; Observaciones)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    Editable = LinesEditable;
                }
            }
            group(Líneas)
            {
                part("Cost Structure Subform"; "Cost Structure Subform")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "Document No." = FIELD("No."), "Production Structure Version" = field(Version);
                    ApplicationArea = all;
                    Editable = LinesEditable;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Copiar estructura de producción")
            {
                image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Copy production structure';

                trigger OnAction()
                var
                    SelecEstrucProd: Page "Selec Estructura Producción";
                    StrProd: Record "Production Structure Header M";
                    StrProdLines: Record "Production Structure Line M";
                    StrCostLines: Record "Cost Structure Line";
                    LMHeader: Record "Production BOM Header";
                    LMLines: Record "Production BOM Line";
                begin
                    //SELECCIONAMOS LA ESTRUCTURA DE PRODUCCIÓN
                    SelecEstrucProd.LookupMode(true);
                    SelecEstrucProd.SetTableView(StrProd);
                    if SelecEstrucProd.RunModal() <> ACTION::LookupOK then
                        exit;
                    SelecEstrucProd.GetResult(StrProd);

                    if StrProd.FindSet() then begin

                        //COPIAMOS DATOS CABECERA
                        Rec."Item No." := StrProd."Item No.";
                        Rec.Description := StrProd.Description;
                        Rec."Unit of Measure Code" := StrProd."Unit of Measure Code";
                        Rec."Lot Size" := StrProd."Lot Size";
                        Rec.Modify();

                        //COPIAMOS DATOS DE LAS LÍNEAS
                        StrProdLines.Reset();
                        StrProdLines.SetRange("Document No.", StrProd."No.");
                        StrProdLines.SetFilter(Type, '%1|%2', StrProdLines.Type::Item, StrProdLines.Type::"Production BOM");
                        if StrProdLines.FindSet() then begin
                            repeat
                                if StrProdLines.Type = StrProdLines.Type::Item then begin
                                    StrCostLines.Init();
                                    StrCostLines."Document No." := Rec."No.";
                                    StrCostLines."Line No." := StrProdLines."Line No.";
                                    StrCostLines."Production Structure Version" := Rec.Version;
                                    StrCostLines."Item No." := StrProdLines."No.";
                                    StrCostLines.Description := StrProdLines.Description;
                                    StrCostLines.Quantity := StrProdLines."Quantity per";
                                    StrCostLines."Unit of Measure Code" := StrProdLines."Unit of Measure Code";
                                    StrCostLines.Insert();
                                end
                                else begin
                                    StrCostLines.Init();
                                    StrCostLines."Document No." := Rec."No.";

                                    LMLines.Reset();
                                    LMLines.SetRange("Production BOM No.", StrProdLines."No.");
                                    if LMLines.FindFirst() then begin
                                        StrCostLines."Item No." := LMLines."No.";
                                        StrCostLines.Description := LMLines.Description;
                                    end;
                                    StrCostLines.Quantity := StrProdLines."Quantity per";
                                    StrCostLines."Unit of Measure Code" := StrProdLines."Unit of Measure Code";
                                    StrCostLines."Line No." := StrProdLines."Line No.";
                                    StrCostLines."Production Structure Version" := Rec.Version;
                                    StrCostLines.Insert();

                                end;
                            until StrProdLines.Next() = 0;
                        end;
                    end;

                    CurrPage.Update();

                end;
            }

            action("Archivar versión")
            {
                image = Filed;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction();
                var
                    Text001: Label 'Can''t perform action if OP is in closed state';
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to consume';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text002: Label 'Choose one of the options:';
                    Text005_RFID: Label 'You are not authorized to perform this operation';
                    CostStructureHeaderNew: Record "Cost Structure Header";
                    CostStructureLineNew: Record "Cost Structure Line";
                    CostStructureLine: Record "Cost Structure Line";
                    Text003: Label 'Process cancelled';
                    Text004: Label 'You must validate yourself as a user';
                begin
                    //-->INTERNA007
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.StructureValidation() then
                                        Error(Text005_RFID);
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                end;
                                if UsuarioServicio = false then begin
                                    Error(Text003);
                                end;
                            end
                            else begin
                                if Selected = 2 then begin
                                    //ENTRADA A TRAVÉS DE RFID
                                    if IntroducirRFID.RunModal() = Action::OK then begin
                                        if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Apto/a Estructuras Producción" then
                                                Error(Text005_RFID);
                                            UsuarioServicio := ScannerPage.UsuarioServicio();
                                        end;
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
                    //<--INTERNA007

                    // if Rec.Status <> Rec.Status::Closed then
                    //     ProductionStructureMgt.ArchivarVersion(Rec)
                    // else
                    //     Error(Text001);

                    //FUNCIONALIDAD CREAR NUEVA ESTRUCTURA DE COSTE Y MARCAR COMO ARCHIVADA LA ACTUAL
                    CostStructureHeaderNew.Init();
                    CostStructureHeaderNew.TransferFields(Rec);
                    CostStructureHeaderNew.Version := IncStr(CostStructureHeaderNew.Version);
                    CostStructureHeaderNew.Insert();

                    Rec.Archivada := true;
                    Rec.Modify();

                    CostStructureLine.Reset();
                    CostStructureLine.SetRange("Document No.", Rec."No.");
                    CostStructureLine.SetRange("Production Structure Version", Rec.Version);
                    if CostStructureLine.FindSet() then begin
                        repeat
                            CostStructureLineNew.Init();
                            CostStructureLineNew.TransferFields(CostStructureLine);
                            CostStructureLineNew."Production Structure Version" := CostStructureHeaderNew.Version;
                            CostStructureLineNew.Insert();

                            CostStructureLine.Archivada := true;
                            CostStructureLine.Modify();
                        until CostStructureLine.Next() = 0;
                    end;

                    //ABRIR PÁGINA CON NUEVA VERSIÓN
                    // Commit();
                    // PAGE.RUNMODAL(PAGE::"Cost Structure", CostStructureHeaderNew);
                    CurrPage.Update();



                end;
            }
            action("Lista de versiones")
            {
                Image = Versions;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Version List';

                trigger OnAction();
                begin
                    ProductionStructureMgt.MostrarVersionesCoste(Rec);
                end;
            }
            action("Imprimir")
            {
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Print';

                trigger OnAction();
                begin
                    // Rec.SetRange("No.", "No.");
                    // REPORT.RunModal(REPORT::"Production Structure", true, true, Rec);
                end;
            }

        }
    }
    //variables globales
    var
        g_blnEditable: Boolean;
        ProductionStructureMgt: codeunit "Production Structure Mgt.";
        LinesEditable: Boolean;
        NoPropuesta: Code[20];

    //triggers
    trigger OnOpenPage();
    begin
        g_blnEditable := TRUE;
        LinesEditable := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        // if Status = Status::Certified then
        //     LinesEditable := False;
        // if Status = Status::"En aprobación" then
        //     LinesEditable := False;
    end;

    //funciones
    procedure SetNoPropuesta(NewNoPropuesta: Code[20])
    begin
        NoPropuesta := NewNoPropuesta;
    end;
}
