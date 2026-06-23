page 50281 "Validar Preparación Partidas"
{
    PageType = List;
    SourceTable = "Production Order";
    SourceTableView = WHERE(Status = CONST(Released), "Verificado por" = const(''), "Order Structure Type" = filter('Manufacturing Structure'));
    UsageCategory = Lists;
    DeleteAllowed = false;
    Editable = false;
    // SourceTableTemporary = true;
    Caption = 'Picking Verify';

    //-->INC0000159
    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Lookup = false;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the production order.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Verificado por"; "Verificado por")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Validar Partida")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Caption = 'Verify Picking';

                trigger OnAction()
                var
                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text005_RFID: Label 'You are not authorized to perform this operation (You cannot validate)';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    g_codUsario: Text;
                    ProductionOrder: Record "Production Order";
                    Text003: Label 'It has already been validated';
                    Text004: Label 'Process cancelled';
                    Text005: Label 'You must validate yourself as a user';
                begin
                    CurrPage.SETSELECTIONFILTER(ProductionOrder);
                    if ProductionOrder.FindFirst() then begin
                        if ProductionOrder."Verificado por" <> '' then
                            Error(Text003);
                    end;
                    if UserSetup.GET(UserId) then begin
                        if UserSetup."Usuario de Servicio" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002);
                            if Selected = 1 then begin
                                ScannerPage.SetConsumo(true);
                                if ScannerPage.RunModal() = Action::OK then begin
                                    if not ScannerPage.ProductionValidation() then
                                        Error(Text005_RFID);
                                    g_codUsario := ScannerPage.GetUsuario();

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
                                            Error(Text003_RFID)
                                        else begin
                                            if not UsuarioRFID."Production Validation" then
                                                Error(Text005_RFID);
                                            g_codUsario := UsuarioRFID."User Name";
                                        end;
                                    end
                                    else
                                        Error(Text005);
                                end
                                else begin
                                    if g_codUsario = '' then
                                        Error(Text005);
                                end;
                            end;
                        end
                        else begin
                            g_codUsario := UserId;
                        end;
                    end;

                    //VALIDAR OP

                    if ProductionOrder.FindFirst() then begin
                        ProductionOrder."Verificado por" := g_codUsario;
                        ProductionOrder.Modify();
                    end;

                end;


            }
            action("Ver componentes")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Components;
                Caption = 'See Components';

                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                    ConsumosDisponibles: Page 50199;
                begin
                    CurrPage.SETSELECTIONFILTER(ProductionOrder);
                    if ProductionOrder.FindFirst() then begin
                        ConsumosDisponibles.setOP(ProductionOrder."No.");
                        ConsumosDisponibles.Run;
                    end;
                end;
            }
        }
    }

    //<--INC0000159


    // trigger OnOpenPage()
    // var
    //     ItemLedgEntry: Record "Item Ledger Entry";
    //     ProductionOrder: Record "Production Order";
    //     VarTempProdOrder: Record "Production Order" temporary;
    // begin
    //     ProductionOrder.Reset();
    //     ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
    //     ProductionOrder.SetRange("Verificado por", '');
    //     ProductionOrder.SetRange("Order Structure Type", ProductionOrder."Order Structure Type"::"Manufacturing Structure");

    //     if ProductionOrder.FindSet() then begin
    //         repeat
    //             //FILTROS SI NO TIENE CONSUMOS HECHOS
    //             ItemLedgEntry.Reset();
    //             ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
    //             ItemLedgEntry.SetRange("Document No.", ProductionOrder."No.");
    //             if ItemLedgEntry.IsEmpty then begin
    //                 VarTempProdOrder.Reset();
    //                 VarTempProdOrder.Init();
    //                 VarTempProdOrder."No." := ProductionOrder."No.";
    //                 VarTempProdOrder.Description := ProductionOrder.Description;
    //                 VarTempProdOrder."Source No." := ProductionOrder."Source No.";
    //                 VarTempProdOrder.Quantity := ProductionOrder.Quantity;
    //                 VarTempProdOrder."Lot No." := ProductionOrder."Lot No.";
    //                 VarTempProdOrder."Verificado por" := ProductionOrder."Verificado por";
    //                 VarTempProdOrder.Insert();
    //             end;
    //         until ProductionOrder.Next() = 0;
    //     end;

    //     VarTempProdOrder.Reset();
    //     if VarTempProdOrder.FindSet() then begin
    //         repeat
    //             Rec.TransferFields(VarTempProdOrder);
    //             Rec.Insert();
    //         until VarTempProdOrder.Next() = 0;
    //     end;


    // end;
}