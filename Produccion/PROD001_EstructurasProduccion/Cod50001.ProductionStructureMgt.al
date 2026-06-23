codeunit 50001 "Production Structure Mgt."
{
    procedure CreateProductionOrder(lProductionStructureHeader: Record "Production Structure Header M"; lShowProdOrder: Boolean; lShowValidationDialog: Boolean)
    var
        lProdOrder: Record 5405;
        lProdOrderLine: Record 5406;
        lProdOrderLine2: Record 5406;
        lProdOrderRtngLine: Record 5409;
        lProdOrderComp: Record 5407;
        lItemUnitOfMeasure: Record 5404;
        lProdOrderStatusMgt: Codeunit 5407;
        lCreateProdOrderLines: Codeunit 99000787;
        lCalcProdOrder: Codeunit 99000773;
        lintProdOrderStatus: Integer;
        lSelection: Integer;
        lText000: Label 'Pla&nned,Firm &Planned,&Released';
        lText001: Label 'Production order %1 %2 has been created.';
        NextLineNo: Integer;
        lText002: Label 'You cannot create a production order if the structure type is "Manufacturing Structure", "Development Structure", "External Work Structure" or "Re-Bottling Structure"';
    begin
        //PODER CREAR ORDEN DE PRODUCCIÓN SI ES MANUFACTURING STRUCTURE, DEVELOPMENT STRUCTURE, EXTERNAL WORK O RE-BOTTLING STRUCTURE
        if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Manufacturing Structure") then begin
            if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Development Structure") then begin
                if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"External Work Structure") then begin
                    if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") then
                        Error(lText002);
                end;
            end;
        end;
        //lProductionStructureHeader.TESTFIELD("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Manufacturing Structure");
        lProductionStructureHeader.TESTFIELD(Status, lProductionStructureHeader.Status::Certified);
        lProductionStructureHeader.TESTFIELD("Item No.");
        IF lProductionStructureHeader."Lot Size" = 0 THEN BEGIN
            lProductionStructureHeader."Lot Size" := 1;
        END;

        lSelection := STRMENU(lText000, 2);
        IF lSelection = 0 THEN BEGIN
            EXIT;
        END ELSE BEGIN
            CASE lSelection OF
                1:
                    lintProdOrderStatus := 1;
                2:
                    lintProdOrderStatus := 2;
                3:
                    lintProdOrderStatus := 3;
            END;
        END;

        //lintProdOrderStatus := 3;

        lProdOrder.INIT;
        IF lintProdOrderStatus = 1 THEN
            lProdOrder.Status := lProdOrder.Status::Planned;
        IF lintProdOrderStatus = 2 THEN
            lProdOrder.Status := lProdOrder.Status::"Firm Planned";
        IF lintProdOrderStatus = 3 THEN
            lProdOrder.Status := lProdOrder.Status::Released;
        lProdOrder."No." := '';
        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder.INSERT(TRUE);

        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder."Starting Date" := WORKDATE;
        lProdOrder."Creation Date" := WORKDATE;
        lProdOrder."Low-Level Code" := 1;
        lProdOrder."Due Date" := WORKDATE;
        lProdOrder."Source Type" := lProdOrder."Source Type"::Item;
        lProdOrder."Location Code" := lProductionStructureHeader."Location Code";
        lProdOrder."Bin Code" := lProductionStructureHeader."Bin Code";
        lProdOrder.VALIDATE("Source No.", lProductionStructureHeader."Item No.");
        lProdOrder.VALIDATE(Description, lProductionStructureHeader.Description);
        lProdOrder.VALIDATE("Description 2", lProductionStructureHeader."Description 2");
        lProdOrder.Quantity := lProductionStructureHeader."Lot Size";
        lProdOrder.MODIFY;

        lProdOrder.SETRANGE("No.", lProdOrder."No.");
        lCreateProdOrderLines.Copy(lProdOrder, 1, lProductionStructureHeader."Variant Code", TRUE);

        lProdOrderLine.RESET;
        lProdOrderLine.SETRANGE(Status, lProdOrder.Status);
        lProdOrderLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
        IF lProdOrderLine.FINDFIRST THEN BEGIN

            IF lProductionStructureHeader."Production BOM No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Production BOM No.", lProductionStructureHeader."Production BOM No.");
                lProdOrderLine.VALIDATE("Production BOM Version Code", lProductionStructureHeader."Production BOM Version Code");
            END;

            IF lProductionStructureHeader."Routing No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Routing No.", lProductionStructureHeader."Routing No.");
                lProdOrderLine.VALIDATE("Routing Version Code", lProductionStructureHeader."Routing Version Code");
            END;

            lProdOrderLine.VALIDATE("Unit of Measure Code", lProductionStructureHeader."Unit of Measure Code");

            //lProdOrderLine."Sequence Planning" := FALSE;
            //lProdOrderLine."Seq. attached to Operation No." := '';
            //lProdOrderLine."Sequence Work Center No." := '';
            //lProdOrderLine."Tool No." := '';
            //lProdOrderLine."Tool a. to Work. Operation No." := '';
            //lProdOrderLine."Insert No." := '';
            //lProdOrderLine."Insert a. to Work. Operat. No." := '';

            lProdOrderLine.MODIFY;

            lProdOrderRtngLine.SETRANGE(Status, lProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", lProdOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", lProdOrderLine."Routing No.");
            lProdOrderRtngLine.DELETEALL(TRUE);

            lProdOrderComp.SETRANGE(Status, lProdOrder.Status);
            lProdOrderComp.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderComp.SETRANGE("Prod. Order Line No.", lProdOrderLine."Line No.");
            lProdOrderComp.DELETEALL(TRUE);

            lCalcProdOrder.Calculate(lProdOrderLine, 0, TRUE, TRUE, FALSE, TRUE);

            //lProdOrderLine2.RESET;
            //lProdOrderLine2.SETRANGE(Status, lProdOrderLine.Status);
            //lProdOrderLine2.SETRANGE("Prod. Order No.", lProdOrderLine."Prod. Order No.");
            //lProdOrderLine2.SETFILTER("Additional Line Type", '<>%1', lProdOrderLine2."Additional Line Type"::" ");
            //lProdOrderLine2.SETRANGE("Add. Line attached to Line No.", lProdOrderLine."Line No.");
            //IF lProdOrderLine2.FINDSET(TRUE, FALSE) THEN BEGIN
            //    lProdOrderLine2.DELETEALL;
            //END;

            NextLineNo := lProdOrderLine."Line No." + 10000;
            //CheckByProdReclaimedItem.TestByProduction(lProdOrder, lProdOrderLine, NextLineNo);
            //CheckByProdReclaimedItem.TestRegeneration(lProdOrder, lProdOrderLine, NextLineNo);

        END;

        IF lProdOrder.Status = lProdOrder.Status::Released THEN BEGIN
            lProdOrderStatusMgt.FlushProdOrder(lProdOrder, lProdOrder.Status, WORKDATE);
        END;


        //QMStdIntegrations.Cu5407OnChangeStatusOnProdOrd(lProdOrder);


        COMMIT;

        IF lShowProdOrder THEN BEGIN

            lProdOrder.RESET;
            lProdOrder.SETRANGE(Status, lProdOrder.Status);
            lProdOrder.SETRANGE("No.", lProdOrder."No.");

            CASE lProdOrder.Status OF
                lProdOrder.Status::Planned:
                    PAGE.RUNMODAL(PAGE::"Planned Production Order", lProdOrder);
                lProdOrder.Status::"Firm Planned":
                    PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", lProdOrder);
                lProdOrder.Status::Released:
                    PAGE.RUNMODAL(PAGE::"Released Production Order", lProdOrder);
            END;

        END ELSE BEGIN

            IF lShowValidationDialog THEN BEGIN
                MESSAGE(lText001, lProdOrder.Status, lProdOrder."No.");
            END;

        END;


    end;

    procedure CreateProductionOrderArchive(lProductionStructureHeader: Record "Archive Prod. Structure Header"; lShowProdOrder: Boolean; lShowValidationDialog: Boolean; Email_Usuario: Code[20])
    var
        lProdOrder: Record 5405;
        lProdOrderLine: Record 5406;
        lProdOrderLine2: Record 5406;
        lProdOrderRtngLine: Record 5409;
        lProdOrderComp: Record 5407;
        lItemUnitOfMeasure: Record 5404;
        lProdOrderStatusMgt: Codeunit 5407;
        lCreateProdOrderLines: Codeunit 99000787;
        lCalcProdOrder: Codeunit 99000773;
        lintProdOrderStatus: Integer;
        lSelection: Integer;
        lText000: Label 'Pla&nned,Firm &Planned,&Released';
        lText001: Label 'Production order %1 %2 has been created.';
        NextLineNo: Integer;
        URLText: text;
        RecordURL: record "Production Order";
        Recipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        lText002: Label 'You cannot create a production order if the structure type is "Manufacturing Structure", "Development Structure", "External Work Structure" or "Re-Bottling Structure"';
        Body: Text;

        Text001: Label 'Click to Open OP';
        Text002: Label 'Your versioned production structure request has become the OP';
        Text003: Label 'requires your approval';
        Text004: Label 'Production order created';
    begin
        //PODER CREAR ORDEN DE PRODUCCIÓN SI ES MANUFACTURING STRUCTURE, DEVELOPMENT STRUCTURE, EXTERNAL WORK O RE-BOTTLING STRUCTURE
        if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Manufacturing Structure") then begin
            if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Development Structure") then begin
                if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"External Work Structure") then begin
                    if (lProductionStructureHeader."Production Structure Type" <> lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") then
                        Error(lText002);
                end;
            end;
        end;


        //lProductionStructureHeader.TESTFIELD("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Manufacturing Structure");
        lProductionStructureHeader.TESTFIELD(Status, lProductionStructureHeader.Status::Certified);
        lProductionStructureHeader.TESTFIELD("Item No.");
        IF lProductionStructureHeader."Lot Size" = 0 THEN BEGIN
            lProductionStructureHeader."Lot Size" := 1;
        END;

        // lSelection := STRMENU(lText000, 2);
        // IF lSelection = 0 THEN BEGIN
        //     EXIT;
        // END ELSE BEGIN
        //     CASE lSelection OF
        //         1:
        //             lintProdOrderStatus := 1;
        //         2:
        //             lintProdOrderStatus := 2;
        //         3:
        //             lintProdOrderStatus := 3;
        //     END;
        // END;

        lintProdOrderStatus := 3;

        lProdOrder.INIT;
        IF lintProdOrderStatus = 1 THEN
            lProdOrder.Status := lProdOrder.Status::Planned;
        IF lintProdOrderStatus = 2 THEN
            lProdOrder.Status := lProdOrder.Status::"Firm Planned";
        IF lintProdOrderStatus = 3 THEN
            lProdOrder.Status := lProdOrder.Status::Released;
        lProdOrder."No." := '';
        lProdOrder.INSERT(TRUE);

        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder."Starting Date" := WORKDATE;
        lProdOrder."Creation Date" := WORKDATE;
        lProdOrder."Low-Level Code" := 1;
        lProdOrder."Due Date" := WORKDATE;
        lProdOrder."Source Type" := lProdOrder."Source Type"::Item;
        lProdOrder."Location Code" := lProductionStructureHeader."Location Code";
        // lProdOrder."Bin Code" := lProductionStructureHeader."Bin Code";
        lProdOrder."Order Structure Version" := lProductionStructureHeader."Version No.";
        lProdOrder.VALIDATE("Source No.", lProductionStructureHeader."Item No.");
        lProdOrder.VALIDATE(Description, lProductionStructureHeader.Description);
        lProdOrder.VALIDATE("Description 2", lProductionStructureHeader."Description 2");
        lProdOrder.Quantity := lProductionStructureHeader."Lot Size";
        lProdOrder.MODIFY;

        lProdOrder.SETRANGE("No.", lProdOrder."No.");
        lCreateProdOrderLines.Copy(lProdOrder, 1, lProductionStructureHeader."Variant Code", TRUE);

        lProdOrderLine.RESET;
        lProdOrderLine.SETRANGE(Status, lProdOrder.Status);
        lProdOrderLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
        IF lProdOrderLine.FINDFIRST THEN BEGIN

            IF lProductionStructureHeader."Production BOM No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Production BOM No.", lProductionStructureHeader."Production BOM No.");
                lProdOrderLine.VALIDATE("Production BOM Version Code", lProductionStructureHeader."Production BOM Version Code");
            END;

            IF lProductionStructureHeader."Routing No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Routing No.", lProductionStructureHeader."Routing No.");
                lProdOrderLine.VALIDATE("Routing Version Code", lProductionStructureHeader."Routing Version Code");
            END;

            lProdOrderLine.VALIDATE("Unit of Measure Code", lProductionStructureHeader."Unit of Measure Code");

            //lProdOrderLine."Sequence Planning" := FALSE;
            //lProdOrderLine."Seq. attached to Operation No." := '';
            //lProdOrderLine."Sequence Work Center No." := '';
            //lProdOrderLine."Tool No." := '';
            //lProdOrderLine."Tool a. to Work. Operation No." := '';
            //lProdOrderLine."Insert No." := '';
            //lProdOrderLine."Insert a. to Work. Operat. No." := '';

            lProdOrderLine.MODIFY;

            lProdOrderRtngLine.SETRANGE(Status, lProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", lProdOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", lProdOrderLine."Routing No.");
            lProdOrderRtngLine.DELETEALL(TRUE);

            lProdOrderComp.SETRANGE(Status, lProdOrder.Status);
            lProdOrderComp.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderComp.SETRANGE("Prod. Order Line No.", lProdOrderLine."Line No.");
            lProdOrderComp.DELETEALL(TRUE);

            lCalcProdOrder.Calculate(lProdOrderLine, 0, TRUE, TRUE, FALSE, TRUE);

            //lProdOrderLine2.RESET;
            //lProdOrderLine2.SETRANGE(Status, lProdOrderLine.Status);
            //lProdOrderLine2.SETRANGE("Prod. Order No.", lProdOrderLine."Prod. Order No.");
            //lProdOrderLine2.SETFILTER("Additional Line Type", '<>%1', lProdOrderLine2."Additional Line Type"::" ");
            //lProdOrderLine2.SETRANGE("Add. Line attached to Line No.", lProdOrderLine."Line No.");
            //IF lProdOrderLine2.FINDSET(TRUE, FALSE) THEN BEGIN
            //    lProdOrderLine2.DELETEALL;
            //END;

            NextLineNo := lProdOrderLine."Line No." + 10000;
            //CheckByProdReclaimedItem.TestByProduction(lProdOrder, lProdOrderLine, NextLineNo);
            //CheckByProdReclaimedItem.TestRegeneration(lProdOrder, lProdOrderLine, NextLineNo);

        END;

        IF lProdOrder.Status = lProdOrder.Status::Released THEN BEGIN
            lProdOrderStatusMgt.FlushProdOrder(lProdOrder, lProdOrder.Status, WORKDATE);
        END;


        //QMStdIntegrations.Cu5407OnChangeStatusOnProdOrd(lProdOrder);


        COMMIT;

        IF lShowProdOrder THEN BEGIN

            lProdOrder.RESET;
            lProdOrder.SETRANGE(Status, lProdOrder.Status);
            lProdOrder.SETRANGE("No.", lProdOrder."No.");

            CASE lProdOrder.Status OF
                lProdOrder.Status::Planned:
                    PAGE.RUNMODAL(PAGE::"Planned Production Order", lProdOrder);
                lProdOrder.Status::"Firm Planned":
                    PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", lProdOrder);
                lProdOrder.Status::Released:
                    PAGE.RUNMODAL(PAGE::"Released Production Order", lProdOrder);
            END;

        END ELSE BEGIN

            IF lShowValidationDialog THEN BEGIN
                MESSAGE(lText001, lProdOrder.Status, lProdOrder."No.");
            END;

        END;

        //ENVÍA MAIL A QUIEN HAYA SOLICITADO CREAR ESTRUCTURA DE PRODUCCIÓN --> EN ESTE CASO ARCHIVADA
        RecordURL.SETRANGE(Status, lProdOrder.Status);
        RecordURL.SETRANGE("No.", lProdOrder."No.");
        if RecordURL.FindFirst() then begin
            //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 99000831, RecordURL) + '">' + 'Pulsar para Abrir OP</a>';
            URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 99000831, RecordURL) + '">' + Text001 + '</a>';
            Recipients.Add(Email_Usuario);

            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + lProdOrder."No." + '</span> ' + Text003 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            ;
            EmailMessage.Create(Recipients, Text004, Body, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
        end;


    end;



    procedure ShowProductionOrder(lProductionStructureHeader: Record "Production Structure Header M")
    var
        lProdOrder: Record "Production Order";
        Text012: Label 'There are no production orders for production structure %1.';
    begin
        lProdOrder.RESET;
        lProdOrder.FILTERGROUP(2);
        lProdOrder.SETRANGE("Production Structure No.", lProductionStructureHeader."No.");
        lProdOrder.FILTERGROUP(0);
        IF lProdOrder.FINDSET THEN BEGIN
            IF lProdOrder.COUNT = 1 THEN BEGIN
                CASE lProdOrder.Status OF
                    lProdOrder.Status::Planned:
                        PAGE.RUNMODAL(PAGE::"Planned Production Order", lProdOrder);
                    lProdOrder.Status::"Firm Planned":
                        PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", lProdOrder);
                    lProdOrder.Status::Released:
                        PAGE.RUNMODAL(PAGE::"Released Production Order", lProdOrder);
                END;
            END ELSE BEGIN
                PAGE.RUNMODAL(PAGE::"Production Order List", lProdOrder);
            END;
        END ELSE BEGIN
            ERROR(Text012, lProductionStructureHeader."No.");
        END;
    end;

    procedure SolicitarCertificarEstructura(lProductionStructureHeader: Record "Production Structure Header M")
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
    begin
        //-->INTERNA005
        //controles
        if (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure") or
           (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") or
           (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"External Work Structure") then
            lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code")
        else
            lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code", '');
        //<--INTERNA005

        lProductionStructureHeader.TestField(lProductionStructureHeader."Location Code");
        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        CabSol.Init();
        CabSol.No := '';
        CabSol.Insert(true);


        LinSol.Init();
        LinSol.No := CabSol.No;
        LinSol."Type Line" := LinSol."Type Line"::"Production Structure";
        LinSol."Production Structure" := lProductionStructureHeader."No.";
        LinSol.Description := lProductionStructureHeader.Description;
        LinSol.Insert(true);

        Cod50000.LanzarPropuestaQA(CabSol);






    end;

    procedure SolicitarEliminarOP(lProductionStructureHeader: Record "Production Order")
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
    begin
        //controles
        // if (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure") or
        //    (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") then
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code")
        // else
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code", '');

        // lProductionStructureHeader.TestField(lProductionStructureHeader."Location Code");

        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        CabSol.Init();
        CabSol.No := '';
        CabSol.Insert(true);


        LinSol.Init();
        LinSol.No := CabSol.No;
        LinSol."Type Line" := LinSol."Type Line"::"Delete OP";
        LinSol.OP := lProductionStructureHeader."No.";
        LinSol."OP Lot" := lProductionStructureHeader."Lot No.";
        LinSol.Description := lProductionStructureHeader.Description;
        LinSol."Motivo de eliminación" := lProductionStructureHeader."Deletion Reason";
        LinSol.Insert(true);

        Cod50000.LanzarPropuestaQA(CabSol);



    end;

    procedure SolicitarReimpresionLIMS(RecReprintLims: Record BARTENDER_REQUESTS_ITEMS)
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
    begin

        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        CabSol.Init();
        CabSol.No := '';
        CabSol.Insert(true);


        LinSol.Init();
        LinSol.No := CabSol.No;
        LinSol."Type Line" := LinSol."Type Line"::"Reprint LIMS";
        // LinSol.OP := lProductionStructureHeader."No.";
        // LinSol.Description := lProductionStructureHeader.Description;
        // LinSol."Motivo de eliminación" := lProductionStructureHeader."Deletion Reason";
        LinSol.ORIGREC := RecReprintLims.ORIGREC;
        LinSol.Insert(true);

        Cod50000.LanzarPropuestaQA(CabSol);



    end;


    procedure SolicitarAprobarOrdenDestruccion(lDestroyOrder: Record "Maintenance Order")
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        LinDestroy: Record "Maintenance Order Line";
    begin
        //controles
        // if (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure") or
        //    (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") then
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code")
        // else
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code", '');

        // lProductionStructureHeader.TestField(lProductionStructureHeader."Location Code");
        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        CabSol.Init();
        CabSol.No := '';
        // CabSol.Status := CabSol.status::Lanzado;
        CabSol.Insert(true);


        LinSol.Init();
        LinSol.No := CabSol.No;
        LinSol."Type Line" := LinSol."Type Line"::"Destroy Order";
        LinSol."Destroy Order No." := lDestroyOrder."Document No.";
        LinSol.Description := lDestroyOrder."Order Description";
        LinDestroy.SetRange("Document No.", lDestroyOrder."Document No.");
        if LinDestroy.FindFirst() then
            LinSol.Quantity := LinDestroy.Quantity;
        LinSol.Insert(true);

        Cod50000.LanzarPropuestaQA(CabSol);
    end;

    procedure SolicitarReAprobarOrdenDestruccion(lDestroyOrder: Record "Maintenance Order")
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        LinDestroy: Record "Maintenance Order Line";
    begin
        LinSol.Reset();
        LinSol.SetRange("Destroy Order No.", lDestroyOrder."Document No.");
        if LinSol.FindFirst() then begin
            CabSol.Reset();
            CabSol.SetRange(No, LinSol.No);
            if CabSol.FindFirst() then begin
                Cod50000.ReLanzarPropuestaQA(CabSol);
            end;
        end;


    end;

    procedure SolicitarCrearOP(lProductionStructureHeader: Record "Archive Prod. Structure Header")
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
    begin
        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        CabSol.Init();
        CabSol.No := '';
        CabSol.Insert(true);


        LinSol.Init();
        LinSol.No := CabSol.No;
        LinSol."Type Line" := LinSol."Type Line"::"OP From Version";
        LinSol.Version := lProductionStructureHeader."Version No.";
        LinSol."Production Structure" := lProductionStructureHeader."No.";
        LinSol.Description := lProductionStructureHeader.Description;
        LinSol.Insert(true);

        Cod50000.LanzarPropuestaQA(CabSol);

    end;

    procedure AprobarCertificarEstructura(var lProductionStructureHeader: Record "Production Structure Header M"; NoPropuesta: Code[20])
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        RecItem: Record Item;
        Text001: Label 'Not authorized to approve production structures';
        Text002: Label 'Production structure request %1 has been moved to accepted requests';
        Text003: Label 'Click to Open Request';
        Text004: Label 'Your request for production structure';
        Text005: Label 'It has been approved';
        Text006: Label 'Request approved';
    begin
        //controles
        if (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure") or
           (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") or
           (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"External Work Structure") then
            lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code")
        else
            lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code", '');

        lProductionStructureHeader.TestField(lProductionStructureHeader."Location Code");

        //ELIMINAR LM Y Nº RUTA DEL PRODUCTO DE LA ESTRUCTURA
        RecItem.Reset();
        if RecItem.Get(lProductionStructureHeader."Item No.") then begin
            RecItem."Production BOM No." := '';
            RecItem."Routing No." := '';
            RecItem.Modify();
        end;

        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
        UserSetup4.get(UserId);
        UserSetup4.CalcFields(Departamento);
        ManufSetup.Get();
        if UserSetup4.Departamento <> ManufSetup."Approving QA Group" then
            Error(Text001);

        LinSol.Reset();
        if NoPropuesta <> '' then
            LinSol.SetRange(No, NoPropuesta);
        LinSol.SetRange("Production Structure", lProductionStructureHeader."No.");
        if LinSol.FindLast() then begin
            CabSol.SetRange(No, LinSol.No);
            if CabSol.FindFirst() then begin
                //CAMBIAR ESTADO DE LA ESTRUCTURA DE PRODUCCIÓN ANTES DE CAMBIAR DE ESTADO LA SOLICITUD DE QA
                lProductionStructureHeader.Validate(Status, lProductionStructureHeader.Status::Certified);
                //Envia mail
                CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                CabSol.Status := CabSol.Status::Aprobado;
                CabSol."Approval Date" := WORKDATE;
                CabSol."Athorized by" := USERID;
                CabSol.MODIFY;
                MESSAGE(Text002, CabSol.No);

                //comprobar que es el aprobador
                UserSetup.GET(CabSol."User ID");
                ManufSetup.Get();

                //enviar correo al usuario
                Recipients.Add(UserSetup."E-Mail");
                RecordURL.GET(CabSol.No);
                //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text003 + '</a>';
                ManufSetup.Get();
                UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                if UserSetup2.FindSet() then begin
                    repeat
                        Recipients.Add(UserSetup2."E-Mail");
                    until UserSetup2.next = 0;
                end;
                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text004 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text005 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                ;
                EmailMessage.Create(Recipients, Text006, Body, true);
                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);


            end;
        end;


    end;

    procedure AprobarOrdenDestruccion(var lProductionStructureHeader: Record "Maintenance Order"; NoPropuesta: Code[20])
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        Text001: Label 'Destruction order request %1 has been moved to accepted requests';
        Text002: Label 'Click to Open Request';
        Text003: Label 'Your request for destruction';
        Text004: Label 'it has been approved';
        Text005: Label 'Request approved';
    begin
        //controles
        // if (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Bottling Structure") or
        //    (lProductionStructureHeader."Production Structure Type" = lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure") then
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code")
        // else
        //     lProductionStructureHeader.TestField(lProductionStructureHeader."Variant Code", '');

        // lProductionStructureHeader.TestField(lProductionStructureHeader."Location Code");

        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN

        LinSol.Reset();
        LinSol.SetRange(No, NoPropuesta);
        LinSol.SetRange("Destroy Order No.", lProductionStructureHeader."Document No.");
        if LinSol.FindFirst() then begin
            CabSol.SetRange(No, LinSol.No);
            if CabSol.FindFirst() then begin
                //Envia mail
                CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                CabSol.Status := CabSol.Status::Aprobado;
                CabSol."Approval Date" := WORKDATE;
                CabSol."Athorized by" := USERID;
                CabSol.MODIFY;
                MESSAGE(Text001, CabSol.No);

                lProductionStructureHeader."Approved-by" := UserId;
                lProductionStructureHeader.Modify();

                //comprobar que es el aprobador
                UserSetup.GET(CabSol."User ID");
                ManufSetup.Get();

                //enviar correo al usuario
                Recipients.Add(UserSetup."E-Mail");
                RecordURL.GET(CabSol.No);
                //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text002 + '</a>';
                ManufSetup.Get();
                UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                if UserSetup2.FindSet() then begin
                    repeat
                        Recipients.Add(UserSetup2."E-Mail");
                    until UserSetup2.next = 0;
                end;

                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text003 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text004 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                ;
                EmailMessage.Create(Recipients, Text005, Body, true);
                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);


            end;
        end;

        lProductionStructureHeader.Validate(Status, lProductionStructureHeader.Status::Approved);
    end;

    procedure RechazarCertificarEstructura(var lProductionStructureHeader: Record "Production Structure Header M"; NoPropuesta: Code[20])
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        MotivRechazo: Page MotivoRechazoEstrProd;
        aux: Text;
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        Text001: Label 'You are not authorized to reject production structures';
        Text002: Label 'Production structure request %1 with version %2 has been moved to rejected requests';
        Text003: Label 'Click to Open Request';
        Text004: Label 'Su solicitud de producción';
        Text005: Label 'with version';
        Text006: Label 'has been rejected';
        Text007: Label 'Rejected request';
    begin
        UserSetup4.get(UserId);
        UserSetup4.CalcFields(Departamento);
        ManufSetup.Get();
        if UserSetup4.Departamento <> ManufSetup."Approving QA Group" then
            Error(Text001);
        MotivRechazo.SetItemInfo(lProductionStructureHeader."No.");
        if MotivRechazo.RunModal() = Action::OK then begin
            LinSol.Reset();
            LinSol.SetRange(No, NoPropuesta);
            LinSol.SetRange("Production Structure", lProductionStructureHeader."No.");
            if LinSol.FindFirst() then begin
                CabSol.SetRange(No, LinSol.No);
                if CabSol.FindFirst() then begin
                    CabSol."Motivo rechazo" := MotivRechazo.GetComment();
                    //ENVIA MAIL
                    CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                    CabSol.Status := CabSol.Status::Rechazado;
                    CabSol."Approval Date" := WORKDATE;
                    CabSol."Athorized by" := USERID;
                    CabSol.MODIFY;
                    MESSAGE(Text002, CabSol.No, LinSol.Version);

                    //comprobar que es el aprobador
                    UserSetup.GET(CabSol."User ID");
                    ManufSetup.Get();

                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");
                    RecordURL.GET(CabSol.No);
                    //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                    URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text003 + '</a>';
                    ManufSetup.Get();
                    UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                    if UserSetup2.FindSet() then begin
                        repeat
                            Recipients.Add(UserSetup2."E-Mail");
                        until UserSetup2.next = 0;
                    end;

                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text004 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text005 + ' <span style="color:#04D939">' + format(CabSol.Version) + Text006 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    ;
                    EmailMessage.Create(Recipients, Text007, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);



                end;
            end;
            lProductionStructureHeader.Status := lProductionStructureHeader.Status::"Under Development";
        end;
    end;

    procedure RechazarOrdenDestruccion(var lProductionStructureHeader: Record "Maintenance Order"; NoPropuesta: Code[20])
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        MotivRechazo: Page MotivoRechazoEstrProd;
        aux: Text;
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        Text001: Label 'Destruction order request %1 has been moved to rejected requests';
        Text002: Label 'Click to Open Request';
        Text003: Label 'Your request for a destruction order';
        Text004: Label 'has been rejected';
        Text005: Label 'Rejected request';
    begin
        MotivRechazo.SetItemInfo(lProductionStructureHeader."Document No.");
        if MotivRechazo.RunModal() = Action::OK then begin
            LinSol.Reset();
            LinSol.SetRange(No, NoPropuesta);
            LinSol.SetRange("Destroy Order No.", lProductionStructureHeader."Document No.");
            if LinSol.FindFirst() then begin
                CabSol.SetRange(No, LinSol.No);
                if CabSol.FindFirst() then begin
                    CabSol."Motivo rechazo" := MotivRechazo.GetComment();
                    //ENVIA MAIL
                    CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                    CabSol.Status := CabSol.Status::Rechazado;
                    CabSol."Approval Date" := WORKDATE;
                    CabSol."Athorized by" := USERID;
                    CabSol.MODIFY;
                    MESSAGE(Text001, CabSol.No);

                    //comprobar que es el aprobador
                    UserSetup.GET(CabSol."User ID");
                    ManufSetup.Get();

                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");
                    RecordURL.GET(CabSol.No);
                    // URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                    URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text002 + '</a>';
                    ManufSetup.Get();
                    UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                    if UserSetup2.FindSet() then begin
                        repeat
                            Recipients.Add(UserSetup2."E-Mail");
                        until UserSetup2.next = 0;
                    end;
                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text003 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text004 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    ;
                    EmailMessage.Create(Recipients, Text005, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);



                end;
            end;
            lProductionStructureHeader.Status := lProductionStructureHeader.Status::Rejected;
        end;
    end;


    procedure AprobarCertificarEstructuraArchivada(lProductionStructureHeader: Record "Archive Prod. Structure Header"; NoPropuesta: Code[20]): Text[100]
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        Text001: Label 'Not authorized to approve production structures';
        Text002: Label 'Production structure request %1 with version %2 has been moved to accepted requests';
        Text003: Label 'Click to Open Request';
        Text004: Label 'Your request for production structure';
        Text005: Label 'with version';
        Text006: Label 'has been approved';
        Text007: Label 'Application approved';
    begin
        UserSetup4.get(UserId);
        UserSetup4.CalcFields(Departamento);
        ManufSetup.Get();
        if UserSetup4.Departamento <> ManufSetup."Approving QA Group" then
            Error(Text001);
        LinSol.Reset();
        LinSol.SetRange(No, NoPropuesta);
        LinSol.SetRange("Production Structure", lProductionStructureHeader."No.");
        LinSol.SetRange(Version, lProductionStructureHeader."Version No.");
        if LinSol.FindFirst() then begin
            CabSol.SetRange(No, LinSol.No);
            if CabSol.FindFirst() then begin
                //Envia mail
                CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                CabSol.Status := CabSol.Status::Aprobado;
                CabSol."Approval Date" := WORKDATE;
                CabSol."Athorized by" := USERID;
                CabSol.MODIFY;
                MESSAGE(Text002, CabSol.No, LinSol.Version);

                //comprobar que es el aprobador
                UserSetup.GET(CabSol."User ID");
                ManufSetup.Get();

                //enviar correo al usuario
                Recipients.Add(UserSetup."E-Mail");
                RecordURL.GET(CabSol.No);
                //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text003 + '</a>';
                ManufSetup.Get();
                UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                if UserSetup2.FindSet() then begin
                    repeat
                        Recipients.Add(UserSetup2."E-Mail");
                    until UserSetup2.next = 0;
                end;
                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text004 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text005 + ' <span style="color:#04D939">' + Format(LinSol.Version) + '</span> ' + Text006 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                ;
                EmailMessage.Create(Recipients, Text007, Body, true);
                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);

                exit(UserSetup."E-Mail");


            end;
        end;
    end;

    procedure RechazarCertificarEstructuraArchivada(lProductionStructureHeader: Record "Archive Prod. Structure Header"; NoPropuesta: Code[20])
    var
        CabSol: Record "Cab. solicitud aprobación QA";
        LinSol: Record "Lin. solicitud aprobación QA";
        Cod50000: Codeunit 50000;
        ManufSetup: Record "Manufacturing Setup";
        MotivRechazo: Page MotivoRechazoEstrProd;
        aux: Text;
        UserSetup: record "User Setup";
        UserSetup2: record "User Setup";
        UserSetup4: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients: List of [Text];
        Body: Text;

        Text001: Label 'You are not authorized to reject production structures';
        Text002: Label 'Production structure request %1 with version %2 has been moved to rejected requests';
        Text003: Label 'Click to Open Request';
        Text004: Label 'Your request for production structure';
        Text005: Label 'with version';
        Text006: Label 'has been rejected';
        Text007: Label 'Rejected request';
    begin
        UserSetup4.get(UserId);
        UserSetup4.CalcFields(Departamento);
        ManufSetup.Get();
        if UserSetup4.Departamento <> ManufSetup."Approving QA Group" then
            Error(Text001);
        MotivRechazo.SetItemInfo(lProductionStructureHeader."No.");
        MotivRechazo.SetVersion(LinSol.Version);
        if MotivRechazo.RunModal() = Action::OK then begin
            LinSol.Reset();
            LinSol.SetRange(No, NoPropuesta);
            LinSol.SetRange("Production Structure", lProductionStructureHeader."No.");
            LinSol.SetRange(Version, lProductionStructureHeader."Version No.");
            if LinSol.FindFirst() then begin
                CabSol.SetRange(No, LinSol.No);
                if CabSol.FindFirst() then begin
                    CabSol."Motivo rechazo" := MotivRechazo.GetComment();
                    //ENVIA MAIL
                    CabSol.TESTFIELD(CabSol.Status, CabSol.Status::Lanzado);

                    CabSol.Status := CabSol.Status::Rechazado;
                    CabSol."Approval Date" := WORKDATE;
                    CabSol."Athorized by" := USERID;
                    CabSol.MODIFY;
                    MESSAGE(Text002, CabSol.No, LinSol.Version);

                    //comprobar que es el aprobador
                    UserSetup.GET(CabSol."User ID");
                    ManufSetup.Get();

                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");
                    RecordURL.GET(CabSol.No);
                    //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + 'Pulsar para Abrir Solicitud</a>';
                    URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text003 + '</a>';
                    ManufSetup.Get();
                    UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                    if UserSetup2.FindSet() then begin
                        repeat
                            Recipients.Add(UserSetup2."E-Mail");
                        until UserSetup2.next = 0;
                    end;
                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text004 + ' </strong><span style="color:#04D939">' + CabSol.No + '</span> ' + Text005 + ' <span style="color:#04D939">' + Format(LinSol.Version) + '</span> ' + Text006 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    ;
                    EmailMessage.Create(Recipients, Text007, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);



                end;
            end;
        end;
    end;

    procedure ArchivarVersion(lProductionStructureHeader: Record "Production Structure Header M")
    var
        recCabArchivo: record 50013;
        recLinArchivo: record 50014;
        intNewVersion: integer;
        recProdStrucLine: record 50012;
        Text001: Label 'A structure cannot be archived if the status is not Certified';
        Text002: Label 'Production structure version %1 has been archived.';
    begin
        if lProductionStructureHeader.Status <> lProductionStructureHeader.Status::Certified then
            Error(Text001);
        recCabArchivo.Reset;
        recCabArchivo.setrange("No.", lProductionStructureHeader."No.");
        if not recCabArchivo.FindLast() then
            intNewVersion := 1
        else
            intNewVersion := recCabArchivo."Version No." + 1;

        recCabArchivo.Init();
        recCabArchivo.TransferFields(lProductionStructureHeader);
        recCabArchivo."Version No." := intNewVersion;
        recCabArchivo.insert;

        recProdStrucLine.RESET;
        recProdStrucLine.SetRange("Document No.", lProductionStructureHeader."No.");
        IF recProdStrucLine.FindSet() THEN begin
            repeat
                recLinArchivo.INIT;
                recLinArchivo.TransferFields(recProdStrucLine);
                recLinArchivo."Version No." := intNewVersion;
                recLinArchivo.INSERT;
            UNTIL recProdStrucLine.Next = 0;
        end;

        MESSAGE(Text002, intNewVersion);

    end;

    procedure MostrarVersiones(lProductionStructureHeader: Record "Production Structure Header M")
    var
        recCabArchivo: Record 50013;
        Text012: Label 'There are no archived versions for production structure %1.';
    begin
        recCabArchivo.RESET;
        recCabArchivo.FILTERGROUP(2);
        recCabArchivo.SETRANGE("No.", lProductionStructureHeader."No.");
        recCabArchivo.FILTERGROUP(0);
        PAGE.RUNMODAL(PAGE::"Archive Prod. Structure List", recCabArchivo);
    end;

    procedure MostrarVersionesCoste(lCostStructureHeader: Record "Cost Structure Header")
    var
        recCabArchivo: Record "Cost Structure Header";
        Text012: Label 'There are no archived versions for cost structure %1.';
    begin
        recCabArchivo.RESET;
        recCabArchivo.FILTERGROUP(2);
        recCabArchivo.SETRANGE("No.", lCostStructureHeader."No.");
        recCabArchivo.SetRange(Archivada, true);
        recCabArchivo.FILTERGROUP(0);
        PAGE.RUNMODAL(PAGE::"Archived Cost Structure List", recCabArchivo);
    end;

    procedure MostrarListaEnvasados(lProductionOrder: Record "Production Order")
    var
        recOPEnvasado: Record "Production Order";
        Text001: Label 'There are no bottling orders for OP %1.';
    begin
        recOPEnvasado.RESET;
        recOPEnvasado.FILTERGROUP(2);
        recOPEnvasado.SETRANGE("Origin Production Order", lProductionOrder."No.");
        recOPEnvasado.FILTERGROUP(0);
        PAGE.RUNMODAL(PAGE::"Released Production Orders", recOPEnvasado);
    end;

    procedure CreateBottlingProductionOrder(lProductionStructureHeader: Record "Production Structure Header M"; lcodOriginOP: code[20]; lShowProdOrder: Boolean; lShowValidationDialog: Boolean; VarQuantity: Decimal)
    var
        lProdOrder: Record 5405;
        lProdOrderLine: Record 5406;
        lProdOrderLine2: Record 5406;
        lProdOrderRtngLine: Record 5409;
        lProdOrderComp: Record 5407;
        lItemUnitOfMeasure: Record 5404;
        lProdOrderStatusMgt: Codeunit 5407;
        lCreateProdOrderLines: Codeunit 99000787;
        lCalcProdOrder: Codeunit 99000773;
        lText001: Label '%1 Prod. Order %2 has been created.';
        NextLineNo: Integer;
        lProdOrderFab: record 5405;
    begin


        lProductionStructureHeader.TESTFIELD("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Bottling Structure");
        lProductionStructureHeader.TESTFIELD(Status, lProductionStructureHeader.Status::Certified);
        lProductionStructureHeader.TESTFIELD("Item No.");
        IF lProductionStructureHeader."Lot Size" = 0 THEN BEGIN
            lProductionStructureHeader."Lot Size" := 1;
        END;

        lProdOrder.INIT;
        lProdOrder.Status := lProdOrder.Status::Released;
        lProdOrder."No." := '';
        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder.INSERT(TRUE);

        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder."Origin Production Order" := lcodOriginOP;
        lProdOrder."Starting Date" := WORKDATE;
        lProdOrder."Creation Date" := WORKDATE;
        lProdOrder."Low-Level Code" := 1;
        lProdOrder."Due Date" := WORKDATE;
        lProdOrder."Source Type" := lProdOrder."Source Type"::Item;
        lProdOrder."Location Code" := lProductionStructureHeader."Location Code";
        lProdOrder."Bin Code" := lProductionStructureHeader."Bin Code";
        lProdOrder.VALIDATE("Source No.", lProductionStructureHeader."Item No.");
        lProdOrder.VALIDATE(Description, lProductionStructureHeader.Description);
        lProdOrder.VALIDATE("Description 2", lProductionStructureHeader."Description 2");
        lProdOrder.Quantity := VarQuantity;
        lProdOrder."Variant Code" := lProductionStructureHeader."Variant Code";
        lProdOrder.CalcFields("Lot No. Recap");
        IF lProductionStructureHeader."Routing No." <> '' THEN BEGIN
            lProdOrder.VALIDATE("Routing No.", lProductionStructureHeader."Routing No.");
        END;

        //buscar OP fabricación y traspasar campo En Homologación
        IF lProdOrderFab.GET(lProdOrderFab.Status::Released, lcodOriginOP) then
            lProdOrder."Homologación" := lProdOrderFab."Homologación";

        lProdOrder.MODIFY;

        lProdOrder.SETRANGE("No.", lProdOrder."No.");
        lCreateProdOrderLines.Copy(lProdOrder, 1, lProductionStructureHeader."Variant Code", TRUE);

        lProdOrderLine.RESET;
        lProdOrderLine.SETRANGE(Status, lProdOrder.Status);
        lProdOrderLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
        IF lProdOrderLine.FINDFIRST THEN BEGIN

            IF lProductionStructureHeader."Production BOM No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Production BOM No.", lProductionStructureHeader."Production BOM No.");
                lProdOrderLine.VALIDATE("Production BOM Version Code", lProductionStructureHeader."Production BOM Version Code");
            END;

            IF lProductionStructureHeader."Routing No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Routing No.", lProductionStructureHeader."Routing No.");
                lProdOrderLine.VALIDATE("Routing Version Code", lProductionStructureHeader."Routing Version Code");
            END;

            lProdOrderLine.VALIDATE("Unit of Measure Code", lProductionStructureHeader."Unit of Measure Code");

            lProdOrderLine.MODIFY;

            lProdOrderRtngLine.SETRANGE(Status, lProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", lProdOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", lProdOrderLine."Routing No.");
            lProdOrderRtngLine.DELETEALL(TRUE);

            lProdOrderComp.SETRANGE(Status, lProdOrder.Status);
            lProdOrderComp.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderComp.SETRANGE("Prod. Order Line No.", lProdOrderLine."Line No.");
            lProdOrderComp.DELETEALL(TRUE);

            lCalcProdOrder.Calculate(lProdOrderLine, 0, TRUE, TRUE, FALSE, TRUE);


            NextLineNo := lProdOrderLine."Line No." + 10000;

        END;

        IF lProdOrder.Status = lProdOrder.Status::Released THEN BEGIN
            lProdOrderStatusMgt.FlushProdOrder(lProdOrder, lProdOrder.Status, WORKDATE);
        END;


        COMMIT;

        IF lShowProdOrder THEN BEGIN

            lProdOrder.RESET;
            lProdOrder.SETRANGE(Status, lProdOrder.Status);
            lProdOrder.SETRANGE("No.", lProdOrder."No.");

            CASE lProdOrder.Status OF
                lProdOrder.Status::Planned:
                    PAGE.RUNMODAL(PAGE::"Planned Production Order", lProdOrder);
                lProdOrder.Status::"Firm Planned":
                    PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", lProdOrder);
                lProdOrder.Status::Released:
                    PAGE.RUNMODAL(PAGE::"Released Production Order", lProdOrder);
            END;

        END ELSE BEGIN

            IF lShowValidationDialog THEN BEGIN
                MESSAGE(lText001, lProdOrder.Status, lProdOrder."No.");
            END;

        END;


    end;

    procedure MostrarListaReEnvasados(lProductionOrder: Record "Production Order")
    var
        recOPReEnvasado: Record "Production Order";
        Text001: Label 'There are no rebottling orders for OP %1.';
    begin
        recOPReEnvasado.RESET;
        recOPReEnvasado.FILTERGROUP(2);
        recOPReEnvasado.SETRANGE("Origin Production Order", lProductionOrder."No.");
        recOPReEnvasado.SETRANGE("Order Structure Type", lProductionOrder."Order Structure Type"::"Re-Bottling Structure");
        recOPReEnvasado.FILTERGROUP(0);
        PAGE.RUNMODAL(PAGE::"Released Production Orders", recOPReEnvasado);
    end;

    procedure CreateReBottlingProductionOrder(lProductionStructureHeader: Record "Production Structure Header M"; lcodOriginOP: code[20]; lShowProdOrder: Boolean; lShowValidationDialog: Boolean)
    var
        lProdOrder: Record 5405;
        lProdOrderLine: Record 5406;
        lProdOrderLine2: Record 5406;
        lProdOrderRtngLine: Record 5409;
        lProdOrderComp: Record 5407;
        lItemUnitOfMeasure: Record 5404;
        lProdOrderStatusMgt: Codeunit 5407;
        lCreateProdOrderLines: Codeunit 99000787;
        lCalcProdOrder: Codeunit 99000773;
        lText001: Label '%1 Prod. Order %2 has been created.';
        NextLineNo: Integer;
    begin

        lProductionStructureHeader.TESTFIELD("Production Structure Type", lProductionStructureHeader."Production Structure Type"::"Re-Bottling Structure");
        lProductionStructureHeader.TESTFIELD(Status, lProductionStructureHeader.Status::Certified);
        lProductionStructureHeader.TESTFIELD("Item No.");
        IF lProductionStructureHeader."Lot Size" = 0 THEN BEGIN
            lProductionStructureHeader."Lot Size" := 1;
        END;

        lProdOrder.INIT;
        lProdOrder.Status := lProdOrder.Status::Released;
        lProdOrder."No." := '';
        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder.INSERT(TRUE);

        lProdOrder."Production Structure No." := lProductionStructureHeader."No.";
        lProdOrder."Origin Production Order" := lcodOriginOP;
        lProdOrder."Starting Date" := WORKDATE;
        lProdOrder."Creation Date" := WORKDATE;
        lProdOrder."Low-Level Code" := 1;
        lProdOrder."Due Date" := WORKDATE;
        lProdOrder."Source Type" := lProdOrder."Source Type"::Item;
        lProdOrder."Location Code" := lProductionStructureHeader."Location Code";
        lProdOrder."Bin Code" := lProductionStructureHeader."Bin Code";
        lProdOrder.VALIDATE("Source No.", lProductionStructureHeader."Item No.");
        lProdOrder.VALIDATE(Description, lProductionStructureHeader.Description);
        lProdOrder.VALIDATE("Description 2", lProductionStructureHeader."Description 2");
        lProdOrder.Quantity := lProductionStructureHeader."Lot Size";
        lProdOrder."Variant Code" := lProductionStructureHeader."Variant Code";
        lProdOrder.MODIFY;

        lProdOrder.SETRANGE("No.", lProdOrder."No.");
        lCreateProdOrderLines.Copy(lProdOrder, 1, lProductionStructureHeader."Variant Code", TRUE);

        lProdOrderLine.RESET;
        lProdOrderLine.SETRANGE(Status, lProdOrder.Status);
        lProdOrderLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
        IF lProdOrderLine.FINDFIRST THEN BEGIN

            IF lProductionStructureHeader."Production BOM No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Production BOM No.", lProductionStructureHeader."Production BOM No.");
                lProdOrderLine.VALIDATE("Production BOM Version Code", lProductionStructureHeader."Production BOM Version Code");
            END;

            IF lProductionStructureHeader."Routing No." <> '' THEN BEGIN
                lProdOrderLine.VALIDATE("Routing No.", lProductionStructureHeader."Routing No.");
                lProdOrderLine.VALIDATE("Routing Version Code", lProductionStructureHeader."Routing Version Code");
            END;

            lProdOrderLine.VALIDATE("Unit of Measure Code", lProductionStructureHeader."Unit of Measure Code");

            lProdOrderLine.MODIFY;

            lProdOrderRtngLine.SETRANGE(Status, lProdOrder.Status);
            lProdOrderRtngLine.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderRtngLine.SETRANGE("Routing Reference No.", lProdOrderLine."Routing Reference No.");
            lProdOrderRtngLine.SETRANGE("Routing No.", lProdOrderLine."Routing No.");
            lProdOrderRtngLine.DELETEALL(TRUE);

            lProdOrderComp.SETRANGE(Status, lProdOrder.Status);
            lProdOrderComp.SETRANGE("Prod. Order No.", lProdOrder."No.");
            lProdOrderComp.SETRANGE("Prod. Order Line No.", lProdOrderLine."Line No.");
            lProdOrderComp.DELETEALL(TRUE);

            lCalcProdOrder.Calculate(lProdOrderLine, 0, TRUE, TRUE, FALSE, TRUE);


            NextLineNo := lProdOrderLine."Line No." + 10000;

        END;

        IF lProdOrder.Status = lProdOrder.Status::Released THEN BEGIN
            lProdOrderStatusMgt.FlushProdOrder(lProdOrder, lProdOrder.Status, WORKDATE);
        END;


        COMMIT;

        IF lShowProdOrder THEN BEGIN

            lProdOrder.RESET;
            lProdOrder.SETRANGE(Status, lProdOrder.Status);
            lProdOrder.SETRANGE("No.", lProdOrder."No.");

            CASE lProdOrder.Status OF
                lProdOrder.Status::Planned:
                    PAGE.RUNMODAL(PAGE::"Planned Production Order", lProdOrder);
                lProdOrder.Status::"Firm Planned":
                    PAGE.RUNMODAL(PAGE::"Firm Planned Prod. Order", lProdOrder);
                lProdOrder.Status::Released:
                    PAGE.RUNMODAL(PAGE::"Released Production Order", lProdOrder);
            END;

        END ELSE BEGIN

            IF lShowValidationDialog THEN BEGIN
                MESSAGE(lText001, lProdOrder.Status, lProdOrder."No.");
            END;

        END;


    end;

    [EventSubscriber(ObjectType::Report, Report::"Refresh Production Order", 'OnAfterGetRoutingNo', '', false, false)]
    local procedure Report99001025_OnAfterGetRoutingNo(var ProductionOrder: Record "Production Order"; var RoutingNo: Code[20])
    var
        ProdStruct: record "Production Structure Header M";
    begin
        if ProdStruct.GET(ProductionOrder."Production Structure No.") THEN begin
            RoutingNo := ProdStruct."Routing No.";
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::"Refresh Production Order", 'OnBeforeCalcProdOrderLine', '', false, false)]
    local procedure Report99001025_OnBeforeCalcProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; Direction: Option Forward,Backward; CalcLines: Boolean; CalcRoutings: Boolean; CalcComponents: Boolean; var IsHandled: Boolean; var ErrorOccured: Boolean)
    var
        ProdHeader: record "Production Order";
        ProductStructure: record "Production Structure Header M";
    begin
        ProdHeader.GET(ProdOrderLine.Status, ProdOrderLine."Prod. Order No.");
        IF ProdHeader."Production Structure No." <> '' THEN begin
            ProductStructure.GET(ProdHeader."Production Structure No.");
            //IF (ProductStructure."Production BOM No." <> '') AND (ProductStructure."Production BOM No." <> ProdOrderLine."Production BOM No.") THEN BEGIN
            ProdOrderLine.VALIDATE("Production BOM No.", ProductStructure."Production BOM No.");
            ProdOrderLine.VALIDATE("Production BOM Version Code", ProductStructure."Production BOM Version Code");
            //END;

            //IF (ProductStructure."Routing No." <> '') AND (ProductStructure."Routing No." <> ProdOrderLine."Routing No.") THEN BEGIN
            ProdOrderLine.VALIDATE("Routing No.", ProductStructure."Routing No.");
            ProdOrderLine.VALIDATE("Routing Version Code", ProductStructure."Routing Version Code");
            //END;

            IF ProductStructure."Unit of Measure Code" <> ProdOrderLine."Unit of Measure Code" THEN
                ProdOrderLine.VALIDATE("Unit of Measure Code", ProductStructure."Unit of Measure Code");

            ProdOrderLine.MODIFY;

            if CalcComponents then begin
                CheckProductionBOMStatus(ProdOrderLine."Production BOM No.", ProdOrderLine."Production BOM Version Code");

            end;

            if CalcRoutings then begin
                CheckRoutingStatus(ProdOrderLine."Routing No.", ProdOrderLine."Routing Version Code");
            end;
        end
    end;

    local procedure CheckProductionBOMStatus(ProdBOMNo: Code[20]; ProdBOMVersionNo: Code[20])
    var
        ProductionBOMHeader: Record "Production BOM Header";
        ProductionBOMVersion: Record "Production BOM Version";
    begin
        if ProdBOMNo = '' then
            exit;

        if ProdBOMVersionNo = '' then begin
            ProductionBOMHeader.Get(ProdBOMNo);
            ProductionBOMHeader.TestField(Status, ProductionBOMHeader.Status::Certified);
        end else begin
            ProductionBOMVersion.Get(ProdBOMNo, ProdBOMVersionNo);
            ProductionBOMVersion.TestField(Status, ProductionBOMVersion.Status::Certified);
        end;
    end;

    local procedure CheckRoutingStatus(RoutingNo: Code[20]; RoutingVersionNo: Code[20])
    var
        RoutingHeader: Record "Routing Header";
        RoutingVersion: Record "Routing Version";
    begin
        if RoutingNo = '' then
            exit;

        if RoutingVersionNo = '' then begin
            RoutingHeader.Get(RoutingNo);
            RoutingHeader.TestField(Status, RoutingHeader.Status::Certified);
        end else begin
            RoutingVersion.Get(RoutingNo, RoutingVersionNo);
            RoutingVersion.TestField(Status, RoutingVersion.Status::Certified);
        end;
    end;

    procedure AddPOLine(lProductionOrder: Record "Production Order"; Almacen: Boolean; OPPesada: Boolean; PesoTotalNeto: Decimal): Boolean
    var
        SalidaMuestra: Page "Añadir Cantidad Salida";
        OrderLine: Record "Prod. Order Line";
        OrderLineAux: Record "Prod. Order Line";
        ManufacturerSetup: Record "Manufacturing Setup";
        Text001: Label 'Operation cancelled';
    begin
        OrderLine.init();
        OrderLine.Validate(Status, lProductionOrder.Status);
        OrderLine.Validate("Prod. Order No.", lProductionOrder."No.");
        OrderLine.Validate("Item No.", lProductionOrder."Source No.");
        OrderLine.Validate("Starting Date", lProductionOrder."Starting Date");
        OrderLine.Validate("Starting Time", lProductionOrder."Starting Time");
        OrderLine.Validate("Starting Date-Time", lProductionOrder."Starting Date-Time");
        OrderLine.Validate("Ending Date", lProductionOrder."Ending Date");
        OrderLine.Validate("Ending Time", lProductionOrder."Ending Time");
        OrderLine.Validate("Ending Date-Time", lProductionOrder."Ending Date-Time");
        OrderLine.Validate("Variant Code", lProductionOrder."Variant Code");

        if ManufacturerSetup.Get() then
            if Almacen = true then
                OrderLine.Validate("Location Code", ManufacturerSetup."Almacén Muestras")
            else
                OrderLine.Validate("Location Code", ManufacturerSetup."Almacén Rechaces");

        //BSUCAR DE TODAS LAS LINEAS DE ORDEN DE PRODUCCION QUE TENGAN EL MISMO NÚMERO DE ORDEN
        OrderLineAux.SETRANGE("Prod. Order No.", lProductionOrder."No.");
        OrderLineAux.SETRANGE(Status, lProductionOrder.Status);
        if OrderLineAux.FindLast() then
            OrderLine.Validate("Line No.", OrderLineAux."Line No." + 10000);


        Commit();
        SalidaMuestra.SetVisibility();
        if OPPesada <> true then begin
            if PesoTotalNeto <> 0 then
                SalidaMuestra.setCantidad(PesoTotalNeto);
            if SalidaMuestra.RunModal() = Action::OK then begin
                OrderLine.VALIDATE(Quantity, SalidaMuestra.GetCantidad());
                OrderLine.Validate("Net Weight Container", SalidaMuestra.GetPesoNetoEnvase());
                OrderLine.Validate("Gross Weight Container", SalidaMuestra.GetPesoBrutoEnvase());
                OrderLine.Validate("Net Weight Rest", SalidaMuestra.GetPesoNetoResto());
                OrderLine.Validate("Gross Weight Rest", SalidaMuestra.GetPesoBrutoResto());
                OrderLine.Validate("Cost Amount", OrderLine.Quantity * OrderLine."Unit Cost");
                OrderLine.Insert(true, false);
            end
            else
                Error(Text001);
        end
        else begin
            OrderLine.VALIDATE(Quantity, PesoTotalNeto);
            OrderLine.Validate("Cost Amount", OrderLine.Quantity * OrderLine."Unit Cost");
            OrderLine.Insert(true, false);
        end;

    end;

    procedure AddDisolventPOLine(lProductionOrder: Record "Production Order"; Var VarDate: Date): Code[20]
    var
        SalidaMuestra: Page "Añadir Cantidad Salida";
        OrderLine: Record "Prod. Order Line";
        OrderLineAux: Record "Prod. Order Line";
        ManufacturerSetup: Record "Manufacturing Setup";
        Text001: Label 'Operation cancelled';
    begin
        OrderLine.init();
        OrderLine.Validate(Status, lProductionOrder.Status);
        OrderLine.Validate("Prod. Order No.", lProductionOrder."No.");



        //BSUCAR DE TODAS LAS LINEAS DE ORDEN DE PRODUCCION QUE TENGAN EL MISMO NÚMERO DE ORDEN
        OrderLineAux.SETRANGE("Prod. Order No.", lProductionOrder."No.");
        OrderLineAux.SETRANGE(Status, lProductionOrder.Status);
        if OrderLineAux.FindLast() then
            OrderLine.Validate("Line No.", OrderLineAux."Line No." + 10000);

        SalidaMuestra.setDisolvent();
        if SalidaMuestra.RunModal() = Action::OK then begin
            VarDate := SalidaMuestra.GetCreationDate();
            OrderLine.Validate("Item No.", SalidaMuestra.GetItem());
            OrderLine.VALIDATE(Quantity, SalidaMuestra.GetCantidad());
            OrderLine.Validate("Starting Date", SalidaMuestra.GetCreationDate());
            OrderLine.Validate("Starting Time", lProductionOrder."Starting Time");
            OrderLine.Validate("Starting Date-Time", lProductionOrder."Starting Date-Time");
            OrderLine.Validate("Ending Date", SalidaMuestra.GetCreationDate());
            OrderLine.Validate("Ending Time", lProductionOrder."Ending Time");
            OrderLine.Validate("Ending Date-Time", lProductionOrder."Ending Date-Time");
            OrderLine.Validate("Variant Code", SalidaMuestra.GetVariant());
            OrderLine.Insert(true, false);
            exit(SalidaMuestra.GetLotNo());
        end;
    end;

    procedure AddPOOutput(lItemJournalLine: Record "Item Journal Line"; OPPesada: Boolean; PesoTotalNeto: Decimal)
    var
        SalidaMuestra: Page "Añadir Cantidad Salida";
        OrderLine: Record "Prod. Order Line";
        OrderLineAux: Record "Prod. Order Line";
        ManufacturerSetup: Record "Manufacturing Setup";
    begin
        if OPPesada <> true then begin
            if SalidaMuestra.RunModal() = Action::OK then begin
                if lItemJournalLine.FindLast() then begin
                    lItemJournalLine.Validate("Output Quantity", SalidaMuestra.GetCantidad);
                    lItemJournalLine.Modify();
                end;
            end;
        end
        else begin
            if lItemJournalLine.FindLast() then begin
                lItemJournalLine.Validate("Output Quantity", PesoTotalNeto);
                lItemJournalLine.Modify();
            end;
        end;
    end;

    procedure AddPOOutput2(NOP: Code[20]; Diario: Code[10]; Seccion: Code[10]; LineNo: Integer; OPPesada: Boolean; PesoTotalNeto: Decimal)
    var
        SalidaMuestra: Page "Añadir Cantidad Salida";
        OrderLine: Record "Prod. Order Line";
        OrderLineAux: Record "Prod. Order Line";
        ManufacturerSetup: Record "Manufacturing Setup";
        lItemJournalLine: Record "Item Journal Line";
        Cod50000: Codeunit 50000;
        MovReserva: Record "Reservation Entry";
        NumMov: Integer;
        ProdOrder: Record "Production Order";
    begin
        lItemJournalLine.SetRange("Document No.", NOP);
        lItemJournalLine.SetRange("Line No.", LineNo);
        lItemJournalLine.SetRange("Journal Template Name", Diario);
        lItemJournalLine.SetRange("Journal Batch Name", Seccion);
        if OPPesada <> true then begin
            if SalidaMuestra.RunModal() = Action::OK then begin
                if lItemJournalLine.FindFirst() then begin
                    lItemJournalLine.Validate("Output Quantity", SalidaMuestra.GetCantidad);
                    lItemJournalLine.Modify();

                    // MovReserva.SetRange("Item No.", lItemJournalLine."Item No.");
                    // MovReserva.SetRange("Variant Code", lItemJournalLine."Variant Code");
                    // MovReserva.SetRange("Location Code", lItemJournalLine."Location Code");
                    // MovReserva.SetRange("Lot No.", ProdOrder."Lot No.");

                    // if MovReserva.FindFirst() then begin
                    //     MovReserva.VALIDATE("Quantity (Base)", (ROUND(SalidaMuestra.GetCantidad * lItemJournalLine."Qty. per Unit of Measure", 0.00001)));
                    //     MovReserva.Modify();
                    // end;

                    //ACTUALIZAR SEGUIMIENTO
                    //1) BORRAR LO QUE YA HAY
                    // Cod50000.BorrarSeguimientoOPLine(NOP, LineNo);
                    // Commit();

                    // //2) INSERTAR NUEVO SEGUIMIENTO
                    // ProdOrder.SetRange("No.", NOP);
                    // if ProdOrder.FindFirst() then begin
                    //     MovReserva.LOCKTABLE;
                    //     MovReserva.RESET;
                    //     IF MovReserva.FINDLAST THEN
                    //         NumMov := MovReserva."Entry No." + 1;

                    //     MovReserva.INIT;
                    //     MovReserva."Entry No." := NumMov;
                    //     MovReserva.Positive := TRUE;
                    //     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
                    //     MovReserva.VALIDATE("Source Type", 5406);
                    //     MovReserva.VALIDATE("Source Subtype", 3);
                    //     MovReserva.VALIDATE("Source ID", NOP);
                    //     MovReserva.VALIDATE("Source Prod. Order Line", LineNo);
                    //     MovReserva.VALIDATE("Item No.", lItemJournalLine."Item No.");
                    //     MovReserva.VALIDATE("Variant Code", lItemJournalLine."Variant Code");
                    //     MovReserva.VALIDATE("Location Code", lItemJournalLine."Location Code");
                    //     MovReserva.VALIDATE("Quantity (Base)", (ROUND(SalidaMuestra.GetCantidad * lItemJournalLine."Qty. per Unit of Measure", 0.00001)));
                    //     MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
                    //     MovReserva."Creation Date" := WORKDATE;
                    //     MovReserva."Expected Receipt Date" := WORKDATE;
                    //     MovReserva."Created By" := USERID;
                    //     MovReserva.INSERT;
                    // end;

                end;
            end;
        end
        else begin
            if lItemJournalLine.FindFirst() then begin
                lItemJournalLine.Validate("Output Quantity", PesoTotalNeto);
                lItemJournalLine.Modify();

                // //ACTUALIZAR SEGUIMIENTO
                // //1) BORRAR LO QUE YA HAY
                // Cod50000.BorrarSeguimientoOPLine(NOP, LineNo);
                // Commit();

                // //2) INSERTAR NUEVO SEGUIMIENTO
                // ProdOrder.SetRange("No.", NOP);
                // if ProdOrder.FindFirst() then begin
                //     MovReserva.LOCKTABLE;
                //     MovReserva.RESET;
                //     IF MovReserva.FINDLAST THEN
                //         NumMov := MovReserva."Entry No." + 1;

                //     MovReserva.INIT;
                //     MovReserva."Entry No." := NumMov;
                //     MovReserva.Positive := TRUE;
                //     MovReserva."Reservation Status" := MovReserva."Reservation Status"::Surplus;
                //     MovReserva.VALIDATE("Source Type", 5406);
                //     MovReserva.VALIDATE("Source Subtype", 3);
                //     MovReserva.VALIDATE("Source ID", NOP);
                //     MovReserva.VALIDATE("Source Prod. Order Line", LineNo);
                //     MovReserva.VALIDATE("Item No.", lItemJournalLine."Item No.");
                //     MovReserva.VALIDATE("Variant Code", lItemJournalLine."Variant Code");
                //     MovReserva.VALIDATE("Location Code", lItemJournalLine."Location Code");
                //     MovReserva.VALIDATE("Quantity (Base)", (ROUND(SalidaMuestra.GetCantidad * lItemJournalLine."Qty. per Unit of Measure", 0.00001)));
                //     MovReserva.VALIDATE("Lot No.", ProdOrder."Lot No.");
                //     MovReserva."Creation Date" := WORKDATE;
                //     MovReserva."Expected Receipt Date" := WORKDATE;
                //     MovReserva."Created By" := USERID;
                //     MovReserva.INSERT;
                // end;
            end;
        end;
    end;

    procedure TransferProdStruc(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucHeader2: Record "Production Structure Header M";
        lModify: Boolean;
    BEGIN
        lProdStrucHeader2.COPY(lProdStrucHeader);

        CheckProdStruc(lProdStrucHeader2);

        lModify := lProdStrucHeader2."Production Structure Type" = lProdStrucHeader2."Production Structure Type"::"Manufacturing Structure";
        IF lModify THEN
            lModify := CheckExistingProdStructur(lProdStrucHeader2);

        IF lProdStrucHeader2."Routing No." <> '' THEN
            TransferProdStrucRouting(lProdStrucHeader2);

        IF lProdStrucHeader2."Production BOM No." <> '' THEN
            TransferProdStrucBOM(lProdStrucHeader2);

        CertifyRouting(lProdStrucHeader2);
        CertifyBOM(lProdStrucHeader2);

        RewriteDataProdStruc(lProdStrucHeader2);


        IF lModify THEN
            ModifyItem(lProdStrucHeader2);

        lProdStrucHeader := lProdStrucHeader2;
    END;

    PROCEDURE CheckProdStruc(VAR ptProdStrucHeader: Record "Production Structure Header M")
    VAR
        lProdStrucLine: Record "Production Structure Line M";
        lProdStrucLine2: Record "Production Structure Line M";
        lPrevWorkCenterProdStrucLine: Record "Production Structure Line M";
        lLastLinkCode: Code[10];
        lLastOperationNo: Code[20];
        lLastLineNo: Integer;
        lIntOperationNo: Integer;
        lOperationNoLength: Integer;
        Text032: Label '%1 must have value in %2: Document No.=%3. Cannot be zero or non-empty.';
    BEGIN

        IF ptProdStrucHeader."Unit of Measure Code" = '' THEN
            ERROR(Text032, ptProdStrucHeader.FIELDCAPTION("Unit of Measure Code"), ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");

        //ptProdStrucHeader."BOM Type" := ptProdStrucHeader."BOM Type"::Standard;

        lProdStrucLine2.RESET;
        lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");
        IF lProdStrucLine2.FINDFIRST THEN BEGIN
            IF (lProdStrucLine2.Type = lProdStrucLine2.Type::" ") THEN
                lProdStrucLine2.FIELDERROR(Type);
        END;

        lProdStrucLine.RESET;
        lProdStrucLine.SETRANGE("Document No.", ptProdStrucHeader."No.");

        lProdStrucLine2.RESET;
        lProdStrucLine2.SETCURRENTKEY("Document No.", Type);
        lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");

        lLastLinkCode := '';
        lLastLineNo := 0;
        lIntOperationNo := 0;
        WorkCenterWithTool := FALSE;
        ParallelRoutings := FALSE;
        CLEAR(lPrevWorkCenterProdStrucLine);

        ParallelInsertBufferWorkCenter(ptProdStrucHeader);
        InsertBufferWorkCenter(ptProdStrucHeader);


        IF lProdStrucLine2.FINDFIRST THEN BEGIN
            ptProdStrucHeader."Production BOM No." := ptProdStrucHeader."Manuf. BOM No.";
            ptProdStrucHeader."Production BOM Version Code" := ptProdStrucHeader."Manuf. BOM Version Code";
            ptProdStrucHeader."Production BOM Series No." := ptProdStrucHeader."Manuf. BOM Series No.";
        END;


        lProdStrucLine2.SETFILTER(Type, '%1|%2', lProdStrucLine2.Type::Item, lProdStrucLine2.Type::"Production BOM");
        IF lProdStrucLine2.FINDFIRST THEN BEGIN

            IF (ptProdStrucHeader."Production BOM No." = '') AND (NOT ptProdStrucHeader."New Production BOM") THEN BEGIN
                ptProdStrucHeader."New Production BOM" := TRUE;
            END;

        END ELSE BEGIN

            IF ptProdStrucHeader."New Production BOM" THEN BEGIN
                ptProdStrucHeader."New Production BOM" := FALSE;
            END;


            ptProdStrucHeader."Production BOM No." := '';
            ptProdStrucHeader."Manuf. BOM No." := '';
            ptProdStrucHeader."Production BOM Version Code" := '';
            ptProdStrucHeader."Manuf. BOM Version Code" := '';
        END;

        IF ptProdStrucHeader."New Production BOM" THEN BEGIN
            GetNewBOMNo(ptProdStrucHeader);
            ptProdStrucHeader."Manuf. BOM No." := ptProdStrucHeader."Production BOM No.";
            ptProdStrucHeader."Manuf. BOM Version Code" := ptProdStrucHeader."Production BOM Version Code";
            ptProdStrucHeader."Manuf. BOM Series No." := ptProdStrucHeader."Production BOM Series No.";
            ptProdStrucHeader."Manuf. BOM Vers.Series No." := ptProdStrucHeader."Production BOM Vers.Series No.";

        END;

        lProdStrucLine2.SETRANGE(Type, lProdStrucLine2.Type::"Work Center", lProdStrucLine2.Type::"Machine Center");
        IF lProdStrucLine2.FINDFIRST THEN BEGIN
            IF (ptProdStrucHeader."Routing No." = '') AND (NOT ptProdStrucHeader."New Routing") THEN BEGIN
                ptProdStrucHeader."New Routing" := TRUE;
            END;
        END ELSE BEGIN
            IF ptProdStrucHeader."New Routing" THEN BEGIN
                ptProdStrucHeader."New Routing" := FALSE;
            END;
            ptProdStrucHeader."Routing No." := '';
            ptProdStrucHeader."Routing Version Code" := '';
        END;

        IF ptProdStrucHeader."New Routing" THEN BEGIN
            GetNewRtngNo(ptProdStrucHeader);
        END;

        //CheckProdStructureLines(ptProdStrucHeader."No.", 2);
        lOperationNoLength := GetOperationNoLength(ptProdStrucHeader."No.");

        WITH lProdStrucLine DO BEGIN
            IF FINDSET THEN BEGIN
                REPEAT

                    CASE Type OF
                        // Type::" ":
                        //     BEGIN
                        //         IF lLastLineNo <> 0 THEN BEGIN
                        //             "Attached to Line No." := lLastLineNo;
                        //         END ELSE BEGIN
                        //             IF "Attached to Line No." <> 0 THEN BEGIN
                        //                 "Attached to Line No." := 0;
                        //             END;
                        //         END;
                        //     END;
                        Type::"Work Center":
                            BEGIN
                                IF "No." = '' THEN BEGIN
                                    ERROR(Text029, FIELDCAPTION("No."), TABLECAPTION, lProdStrucLine."Document No.", lProdStrucLine."Line No.");
                                END;
                                SetLinkCode(lProdStrucLine);
                                lLastLineNo := "Line No.";
                                "Routing Operation No." := GetNextOperationNo(lIntOperationNo, lOperationNoLength);
                                lPrevWorkCenterProdStrucLine := lProdStrucLine;
                                lLastOperationNo := "Routing Operation No.";
                            END;

                        Type::"Machine Center":
                            BEGIN
                                IF "No." = '' THEN BEGIN
                                    ERROR(Text029, FIELDCAPTION("No."), TABLECAPTION, lProdStrucLine."Document No.", lProdStrucLine."Line No.");
                                END;
                                SetLinkCode(lProdStrucLine);
                                lLastLineNo := "Line No.";
                                "Routing Operation No." := GetNextOperationNo(lIntOperationNo, lOperationNoLength);
                                lPrevWorkCenterProdStrucLine := lProdStrucLine;
                                lLastOperationNo := '';
                            END;

                        Type::Item:
                            BEGIN
                                IF "No." = '' THEN BEGIN
                                    ERROR(Text029, FIELDCAPTION("No."), TABLECAPTION, lProdStrucLine."Document No.", lProdStrucLine."Line No.");
                                END;
                                IF ("No." = ptProdStrucHeader."Item No.") AND ("Variant Code" = ptProdStrucHeader."Variant Code") THEN BEGIN
                                    lProdStrucLine.FIELDERROR("No.");
                                END;
                                lLastLineNo := "Line No.";
                                "Routing Link Code" := '';
                            END;

                        Type::"Production BOM":
                            BEGIN
                                IF "No." = '' THEN BEGIN
                                    ERROR(Text029, FIELDCAPTION("No."), TABLECAPTION, lProdStrucLine."Document No.", lProdStrucLine."Line No.");
                                END;
                                lLastLineNo := "Line No.";
                            END;



                    END;

                    "Production BOM No." := ptProdStrucHeader."Production BOM No.";
                    "Production BOM Version Code" := ptProdStrucHeader."Production BOM Version Code";
                    "Routing No." := ptProdStrucHeader."Routing No.";
                    "Routing Version Code" := ptProdStrucHeader."Routing Version Code";
                    "BOM_Production BOM No." := ptProdStrucHeader."Production BOM No.";
                    "BOM_Version Code" := ptProdStrucHeader."Production BOM Version Code";
                    "BOM_Com_Production BOM No." := ptProdStrucHeader."Production BOM No.";
                    "BOM_Com_Version Code" := ptProdStrucHeader."Production BOM Version Code";
                    "Rtng_Routing No." := ptProdStrucHeader."Routing No.";
                    "Rtng_Version Code" := ptProdStrucHeader."Routing Version Code";
                    "Rtng_Com_Routing No." := ptProdStrucHeader."Routing No.";
                    "Rtng_Com_Version Code" := ptProdStrucHeader."Routing Version Code";

                    TransferData(lProdStrucLine);

                    MODIFY;
                UNTIL NEXT = 0;

            END;

        END;

        //CreateWorkCenterAllocations(ptProdStrucHeader);

        //IF WorkCenterWithTool OR ParallelRoutings THEN
        //    SetOperationSequence(ptProdStrucHeader);


    END;

    procedure CheckExistingProdStructur(ltProdStrucHeader: Record "Production Structure Header M"): Boolean
    var
        lProductionStructureHeader: record "Production Structure Header M";
        lItem: record Item;
    begin

        IF NOT ltProdStrucHeader."Production Variant" THEN BEGIN
            lProductionStructureHeader.RESET;
            lProductionStructureHeader.SETCURRENTKEY("Item No.", Status);
            lProductionStructureHeader.SETRANGE("Item No.", ltProdStrucHeader."Item No.");
            lProductionStructureHeader.SETRANGE(Status, lProductionStructureHeader.Status::Certified);
            lProductionStructureHeader.SETRANGE("Production Variant", FALSE);
            lProductionStructureHeader.SETFILTER("No.", '<>%1', ltProdStrucHeader."No.");
            IF lProductionStructureHeader.FINDFIRST THEN BEGIN
                lItem.GET(ltProdStrucHeader."Item No.");
                IF lItem."Production Structure No." <> ltProdStrucHeader."No." THEN BEGIN
                    EXIT(CONFIRM(Text005, TRUE, ltProdStrucHeader."Item No."));
                END;
            END;
        END ELSE BEGIN
            lProductionStructureHeader.RESET;
            lProductionStructureHeader.SETCURRENTKEY("Item No.", Status);
            lProductionStructureHeader.SETRANGE("Item No.", ltProdStrucHeader."Item No.");
            lProductionStructureHeader.SETRANGE(Status, lProductionStructureHeader.Status::Certified);
            lProductionStructureHeader.SETRANGE("Production Variant", TRUE);
            lProductionStructureHeader.SETRANGE("Variant Code", ltProdStrucHeader."Variant Code");
            lProductionStructureHeader.SETRANGE("Location Code", ltProdStrucHeader."Location Code");
            lProductionStructureHeader.SETFILTER("No.", '<>%1', ltProdStrucHeader."No.");
            IF lProductionStructureHeader.FINDFIRST THEN BEGIN
                EXIT(CONFIRM(Text006, TRUE, ltProdStrucHeader."Item No.", ltProdStrucHeader."Variant Code",
                                            ltProdStrucHeader."Location Code"));
            END;
        END;
        EXIT(TRUE);
    end;

    procedure TransferProdStrucRouting(lProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucLine: record "Production Structure Line M";
        lProdStrucLine2: record "Production Structure Line M";
        lNewLineNoCom: integer;
        lNewLineNoTool: integer;
        lNewLineNoPers: integer;
        lNewLineNoQual: integer;
        lNewLineNoInsert: integer;
    begin
        TransferProdStrucRtngHeader(lProdStrucHeader);

        lNewLineNoCom := 0;
        lNewLineNoTool := 0;
        lNewLineNoPers := 0;
        lNewLineNoQual := 0;
        lNewLineNoInsert := 0;

        lProdStrucLine.RESET;
        lProdStrucLine.SETRANGE("Document No.", lProdStrucHeader."No.");
        lProdStrucLine.SETRANGE(Type, lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");
        IF lProdStrucLine.FINDSET THEN BEGIN
            REPEAT
                TransferProdStrucLineRtngLine(lProdStrucLine, lProdStrucHeader);
                lProdStrucLine."Rtng_Operation No." := lProdStrucLine."Routing Operation No.";
                lProdStrucLine."Rtng_Routing Link Code" := lProdStrucLine."Routing Link Code";
                lProdStrucLine.MODIFY;

            UNTIL lProdStrucLine.NEXT = 0;
        END;
        CheckProdStrucRouting(lProdStrucHeader);
    end;

    procedure TransferProdStrucRtngHeader(lProdStrucHeader: Record "Production Structure Header M")
    BEGIN
        IF lProdStrucHeader."Routing Version Code" = '' THEN BEGIN
            WITH RtngHeader DO BEGIN
                IF NOT GET(lProdStrucHeader."Routing No.") THEN BEGIN
                    INIT;
                    "No." := lProdStrucHeader."Routing No.";
                    VALIDATE(Description, lProdStrucHeader.Description);
                    "Description 2" := lProdStrucHeader."Description 2";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    IF WorkCenterWithTool OR ParallelRoutings THEN BEGIN
                        Type := Type::Parallel;
                    END ELSE BEGIN
                        Type := Type::Serial;
                    END;
                    "Version Nos." := lProdStrucHeader."Routing Vers. Series No.";
                    "No. Series" := lProdStrucHeader."Routing Series No.";
                    INSERT;
                END ELSE BEGIN
                    DeleteOldRoutLines(lProdStrucHeader);
                    VALIDATE(Description, lProdStrucHeader.Description);
                    "Description 2" := lProdStrucHeader."Description 2";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    IF WorkCenterWithTool OR ParallelRoutings THEN BEGIN
                        Type := Type::Parallel;
                    END ELSE BEGIN
                        Type := Type::Serial;
                    END;
                    "Version Nos." := lProdStrucHeader."Routing Vers. Series No.";
                    "No. Series" := lProdStrucHeader."Routing Series No.";
                    MODIFY;
                END;
            END;
        END ELSE BEGIN
            WITH RtngVersion DO BEGIN
                IF NOT GET(lProdStrucHeader."Routing No.", lProdStrucHeader."Routing Version Code") THEN BEGIN
                    INIT;
                    "Routing No." := lProdStrucHeader."Routing No.";
                    "Version Code" := lProdStrucHeader."Routing Version Code";
                    Description := lProdStrucHeader.Description;
                    "Starting Date" := WORKDATE;
                    Status := Status::New;
                    IF WorkCenterWithTool OR ParallelRoutings THEN BEGIN
                        Type := Type::Parallel;
                    END ELSE BEGIN
                        Type := Type::Serial;
                    END;
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    "No. Series" := lProdStrucHeader."Routing Vers. Series No.";
                    INSERT;
                END ELSE BEGIN
                    DeleteOldRoutLines(lProdStrucHeader);
                    Description := lProdStrucHeader.Description;
                    Status := Status::New;
                    IF WorkCenterWithTool OR ParallelRoutings THEN BEGIN
                        Type := Type::Parallel;
                    END ELSE BEGIN
                        Type := Type::Serial;
                    END;
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    "No. Series" := lProdStrucHeader."Routing Vers. Series No.";
                    MODIFY;
                END;
            END;
        END;
    end;

    PROCEDURE TransferProdStrucBOM(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucLine: record "Production Structure Line M";
        lProdStrucLine2: record "Production Structure Line M";
        lNewLineNo: integer;
        lNewLineNoCom: integer;
    begin
        lNewLineNo := 0;
        lNewLineNoCom := 0;

        lProdStrucLine.RESET;
        lProdStrucLine.SETRANGE("Document No.", lProdStrucHeader."No.");
        lProdStrucLine.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::Item, lProdStrucLine.Type::"Production BOM");
        IF lProdStrucLine.FINDSET THEN BEGIN

            TransferProdStrucBOMHeader(lProdStrucHeader);
            //TransferProdStrucIncorpLine(lProdStrucHeader);

            REPEAT

                lNewLineNo := lNewLineNo + 10000;
                TransferProdStrucLineBOMLine(lProdStrucHeader, lProdStrucLine, lNewLineNo);

                lProdStrucLine."Production BOM Line No." := lNewLineNo;
                lProdStrucLine."BOM_Line No." := lNewLineNo;
                lProdStrucLine."BOM_Routing Link Code" := lProdStrucLine."Routing Link Code";
                lProdStrucLine.MODIFY;

            UNTIL lProdStrucLine.NEXT = 0;
        END;

        CheckProdStrucBOM(lProdStrucHeader);
    END;

    PROCEDURE CertifyRouting(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucLine: record "Production Structure Line M";
        lProdStrucLine2: record "Production Structure Line M";
        lRtngLine: record "Routing Line";
    begin
        IF lProdStrucHeader."Routing No." <> '' THEN BEGIN
            IF (lProdStrucHeader."Routing Version Code" = '') THEN BEGIN
                //RtngHeader.SetDisableVerification(TRUE);
                RtngHeader.VALIDATE(Status, RtngHeader.Status::Certified);
                //RtngHeader.SetDisableVerification(FALSE);
                RtngHeader.MODIFY;
            END ELSE BEGIN
                RtngHeader.GET(RtngVersion."Routing No.");
                IF RtngHeader.Status <> RtngHeader.Status::Certified THEN BEGIN
                    //RtngHeader.SetDisableVerification(TRUE);
                    RtngHeader.VALIDATE(Status, RtngHeader.Status::Certified);
                    //RtngHeader.SetDisableVerification(FALSE);
                END;
                //RtngVersion.SetDisableVerification(TRUE);
                RtngVersion.VALIDATE(Status, RtngVersion.Status::Certified);
                //RtngVersion.SetDisableVerification(FALSE);
                RtngVersion.MODIFY;
            END;
            lProdStrucLine.RESET;
            lProdStrucLine.SETRANGE("Document No.", lProdStrucHeader."No.");
            lProdStrucLine.SETRANGE(Type, lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");
            IF lProdStrucLine.FINDSET THEN BEGIN
                REPEAT
                    lRtngLine.GET(lProdStrucLine."Routing No.", lProdStrucLine."Routing Version Code", lProdStrucLine."Routing Operation No.");
                    TransferRtngLineProdStrucLine(lProdStrucLine, lRtngLine);
                    lProdStrucLine.MODIFY;
                UNTIL lProdStrucLine.NEXT = 0;
            END;
        END;
    end;

    procedure CertifyBOM(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucLine: record "Production Structure Line M";
        lProdStrucLine2: record "Production Structure Line M";
        lProdBOMLine: record "Production BOM Line";
        lProdBOMComLine: record "Production BOM Comment Line";

    begin
        IF lProdStrucHeader."Production BOM No." <> '' THEN BEGIN
            IF (lProdStrucHeader."Production BOM Version Code" = '') THEN BEGIN
                ProdBOMHeader.GET(lProdStrucHeader."Production BOM No.");
                //ProdBOMHeader.SetDisableVerification(TRUE);
                ProdBOMHeader.VALIDATE(Status, ProdBOMHeader.Status::Certified);
                //ProdBOMHeader.SetDisableVerification(FALSE);
                ProdBOMHeader.MODIFY;
            END ELSE BEGIN
                ProdBOMHeader.GET(ProdBOMVersion."Production BOM No.");
                IF ProdBOMHeader.Status <> ProdBOMHeader.Status::Certified THEN BEGIN
                    //ProdBOMHeader.SetDisableVerification(TRUE);
                    ProdBOMHeader.VALIDATE(Status, ProdBOMHeader.Status::Certified);
                    //ProdBOMHeader.SetDisableVerification(FALSE);
                END;
                //ProdBOMVersion.SetDisableVerification(TRUE);
                ProdBOMVersion.VALIDATE(Status, ProdBOMVersion.Status::Certified);
                //ProdBOMVersion.SetDisableVerification(FALSE);
                ProdBOMVersion.MODIFY;
            END;

            lProdStrucLine.RESET;
            lProdStrucLine.SETRANGE("Document No.", lProdStrucHeader."No.");
            lProdStrucLine.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::Item, lProdStrucLine.Type::"Production BOM");

            IF lProdStrucLine.FINDSET THEN BEGIN
                REPEAT

                    lProdBOMLine.GET(lProdStrucLine."Production BOM No.", lProdStrucLine."Production BOM Version Code",
                                    lProdStrucLine."Production BOM Line No.");
                    TransferBOMLineProdStrucLine(lProdStrucLine, lProdBOMLine);
                    lProdStrucLine.MODIFY;

                // lProdStrucLine2.RESET;
                // lProdStrucLine2.SETCURRENTKEY("Document No.", Type, "Attached to Line No.");
                // lProdStrucLine2.SETRANGE("Document No.", lProdStrucHeader."No.");
                // lProdStrucLine2.SETRANGE(Type, lProdStrucLine.Type::" ");
                // lProdStrucLine2.SETRANGE("Attached to Line No.", lProdStrucLine."Line No.");
                // IF lProdStrucLine2.FINDSET THEN BEGIN
                //     REPEAT
                //         lProdBOMComLine.GET(lProdStrucLine2."Production BOM No.", lProdStrucLine2."Production BOM Line No.",
                //                             lProdStrucLine2."Production BOM Version Code", lProdStrucLine2."Line No.Subtable");
                //         TransferBOMComProdStrucLine(lProdStrucLine2, lProdBOMComLine);
                //         lProdStrucLine2.MODIFY;
                //     UNTIL lProdStrucLine2.NEXT = 0;
                // END;

                UNTIL lProdStrucLine.NEXT = 0;
            END;
        END;
    end;

    procedure RewriteDataProdStruc(VAR ptProdStrucHeader: Record "Production Structure Header M")
    var
        ltProdStrucHeader: Record "Production Structure Header M";
    begin
        ltProdStrucHeader := ptProdStrucHeader;
        WITH ltProdStrucHeader DO BEGIN
            "New Production BOM" := FALSE;
            "New Routing" := FALSE;
            MODIFY;
        END;

        ptProdStrucHeader := ltProdStrucHeader;
    end;

    procedure ModifyItem(ProductionStructureHeader: Record "Production Structure Header M")
    var
        Item: record Item;
        ProductionStructureHeader2: record "Production Structure Header M";
    begin
        IF NOT ProductionStructureHeader."Production Variant" THEN BEGIN
            WITH Item DO BEGIN
                GET(ProductionStructureHeader."Item No.");
                "Production Structure No." := ProductionStructureHeader."No.";
                //"Production BOM Type" := ProductionStructureHeader."BOM Type";
                "Production BOM No." := ProductionStructureHeader."Production BOM No.";
                "Routing No." := ProductionStructureHeader."Routing No.";

                Item."Replenishment System" := Item."Replenishment System"::"Prod. Order";
                IF ProductionStructureHeader."Lot Size" <> 0 THEN BEGIN
                    Item."Lot Size" := ProductionStructureHeader."Lot Size"
                END;
                MODIFY;
            END;
        END ELSE BEGIN

            Item.GET(ProductionStructureHeader."Item No.");

            ProductionStructureHeader2.RESET;
            ProductionStructureHeader2.SETCURRENTKEY("Item No.", Status);
            ProductionStructureHeader2.SETRANGE("Item No.", Item."No.");
            ProductionStructureHeader2.SETRANGE(Status, ProductionStructureHeader2.Status::Certified);
            ProductionStructureHeader2.SETRANGE("Production Variant", FALSE);
            IF ProductionStructureHeader2.ISEMPTY THEN BEGIN
                IF Item."Production Structure No." <> '' THEN BEGIN
                    Item."Production BOM No." := '';
                    Item."Routing No." := '';
                    Item.MODIFY;
                    Item.VALIDATE("Production Structure No.", '');
                END;
            END;

            Item."Replenishment System" := Item."Replenishment System"::"Prod. Order";
            Item.MODIFY;

        END;
    end;

    procedure ParallelInsertBufferWorkCenter(VAR ptProdStrucHeader: Record "Production Structure Header M")
    var
        lProdStrucLine: record "Production Structure Line M";
        lProdStrucLine2: record "Production Structure Line M";

    begin
        //     lProdStrucLine.RESET;
        //     lProdStrucLine.SETRANGE("Document No.", ptProdStrucHeader."No.");
        //     lProdStrucLine.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");
        //     lProdStrucLine.SETFILTER("Parallel Operation Code", '<>%1', '');

        //     lProdStrucLine2.RESET;
        //     lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");
        //     lProdStrucLine2.SETFILTER(Type, '%1|%2', lProdStrucLine2.Type::"Work Center", lProdStrucLine2.Type::"Machine Center");

        //     IF lProdStrucLine.FINDFIRST THEN BEGIN

        //         ProcessManufacturingSetup.GET;
        //         ProcessManufacturingSetup.TESTFIELD("Work Center for Parall.Routing");

        //         lProdStrucLine2.SETFILTER("Line No.", '<%1', lProdStrucLine."Line No.");
        //         IF (lProdStrucLine2.COUNT < 1) THEN BEGIN
        //             IF lProdStrucLine2.FINDFIRST THEN BEGIN
        //                 lProdStrucLine := lProdStrucLine2;
        //             END;
        //             lProdStrucLine2.SETRANGE(Type);
        //             lProdStrucLine2 := lProdStrucLine;
        //             IF lProdStrucLine2.FIND('<') THEN BEGIN
        //                 lNewLineNo := ROUND((lProdStrucLine2."Line No." + lProdStrucLine."Line No.") / 2, 1, '>');
        //                 IF (lNewLineNo >= lProdStrucLine."Line No.") THEN
        //                     ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //             END ELSE BEGIN
        //                 lNewLineNo := ROUND(lProdStrucLine."Line No." / 2, 1, '>');
        //                 IF (lNewLineNo >= lProdStrucLine."Line No.") THEN
        //                     ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //             END;

        //             ltBufferProdStrucLine.INIT;
        //             ltBufferProdStrucLine."Document No." := ptProdStrucHeader."No.";
        //             ltBufferProdStrucLine."Line No." := lNewLineNo;
        //             ltBufferProdStrucLine.VALIDATE(Type, ltBufferProdStrucLine.Type::"Work Center");
        //             ltBufferProdStrucLine.VALIDATE("No.", ProcessManufacturingSetup."Work Center for Parall.Routing");
        //             ltBufferProdStrucLine.TransferData(ltBufferProdStrucLine);
        //             ltBufferProdStrucLine.INSERT;
        //         END;
        //     END;

        //     lProdStrucLine.RESET;
        //     lProdStrucLine.SETRANGE("Document No.", ptProdStrucHeader."No.");
        //     lProdStrucLine.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");
        //     lProdStrucLine.SETFILTER("Parallel Operation Code", '<>%1', '');

        //     lProdStrucLine2.RESET;
        //     lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");
        //     lProdStrucLine2.SETFILTER(Type, '%1|%2', lProdStrucLine2.Type::"Work Center", lProdStrucLine2.Type::"Machine Center");
        //     IF lProdStrucLine.FINDLAST THEN BEGIN
        //         lProdStrucLine2.SETFILTER("Line No.", '>%1', lProdStrucLine."Line No.");
        //         IF (lProdStrucLine2.COUNT < 1) THEN BEGIN
        //             lProdStrucLine.SETFILTER(Type, '%1|%2|%3|%4', lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center", lProdStrucLine2.Type::Tool, lProdStrucLine2.Type::Insert);
        //             lProdStrucLine.SETRANGE("Parallel Operation Code");
        //             lProdStrucLine.FINDLAST;
        //             lProdStrucLine2.SETRANGE(Type);
        //             lProdStrucLine2 := lProdStrucLine;
        //             IF lProdStrucLine2.FIND('>') THEN BEGIN
        //                 lNewLineNo := ROUND((lProdStrucLine2."Line No." + lProdStrucLine."Line No.") / 2, 1, '>');
        //                 IF (lNewLineNo >= lProdStrucLine2."Line No.") THEN
        //                     ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //             END ELSE BEGIN
        //                 lNewLineNo := lProdStrucLine."Line No." + 10000;
        //             END;

        //             ltBufferProdStrucLine.INIT;
        //             ltBufferProdStrucLine."Document No." := ptProdStrucHeader."No.";
        //             ltBufferProdStrucLine."Line No." := lNewLineNo;
        //             ltBufferProdStrucLine.VALIDATE(Type, ltBufferProdStrucLine.Type::"Work Center");
        //             ltBufferProdStrucLine.VALIDATE("No.", ProcessManufacturingSetup."Work Center for Parall.Routing");
        //             ltBufferProdStrucLine.TransferData(ltBufferProdStrucLine);
        //             ltBufferProdStrucLine.INSERT;
        //         END;
        //     END;
    end;

    procedure InsertBufferWorkCenter(VAR ptProdStrucHeader: Record "Production Structure Header M")
    begin

        // lProdStrucLine.RESET;
        // lProdStrucLine.SETRANGE("Document No.", ptProdStrucHeader."No.");
        // lProdStrucLine.SETRANGE(Type, lProdStrucLine.Type::Tool);

        // lProdStrucLine2.RESET;
        // lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");
        // lProdStrucLine2.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");

        // IF lProdStrucLine.FINDFIRST THEN BEGIN

        //     ProcessManufacturingSetup.GET();
        //     ProcessManufacturingSetup.TESTFIELD("Work Center for Tool Planning");

        //     lProdStrucLine2.SETFILTER("Line No.", '<%1', lProdStrucLine."Line No.");
        //     IF (lProdStrucLine2.COUNT < 2) THEN BEGIN
        //         IF lProdStrucLine2.FINDFIRST THEN BEGIN
        //             lProdStrucLine := lProdStrucLine2;
        //         END;
        //         lProdStrucLine2.SETRANGE(Type);
        //         lProdStrucLine2 := lProdStrucLine;
        //         IF lProdStrucLine2.FIND('<') THEN BEGIN
        //             lNewLineNo := ROUND((lProdStrucLine2."Line No." + lProdStrucLine."Line No.") / 2, 1, '>');
        //             IF (lNewLineNo >= lProdStrucLine."Line No.") THEN
        //                 ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //         END ELSE BEGIN
        //             lNewLineNo := ROUND(lProdStrucLine."Line No." / 2, 1, '>');
        //             IF (lNewLineNo >= lProdStrucLine."Line No.") THEN
        //                 ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //         END;

        //         ltBufferProdStrucLine.INIT;
        //         ltBufferProdStrucLine."Document No." := ptProdStrucHeader."No.";
        //         ltBufferProdStrucLine."Line No." := lNewLineNo;
        //         ltBufferProdStrucLine.VALIDATE(Type, ltBufferProdStrucLine.Type::"Work Center");
        //         ltBufferProdStrucLine.VALIDATE("No.", ProcessManufacturingSetup."Work Center for Tool Planning");
        //         ltBufferProdStrucLine.TransferData(ltBufferProdStrucLine);
        //         ltBufferProdStrucLine.INSERT;
        //     END;
        // END;

        // lProdStrucLine.RESET;
        // lProdStrucLine.SETRANGE("Document No.", ptProdStrucHeader."No.");
        // lProdStrucLine.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::Tool, lProdStrucLine.Type::Insert);

        // lProdStrucLine2.RESET;
        // lProdStrucLine2.SETRANGE("Document No.", ptProdStrucHeader."No.");
        // lProdStrucLine2.SETFILTER(Type, '%1|%2', lProdStrucLine.Type::"Work Center", lProdStrucLine.Type::"Machine Center");
        // IF lProdStrucLine.FINDLAST THEN BEGIN
        //     lProdStrucLine2.SETFILTER("Line No.", '>%1', lProdStrucLine."Line No.");
        //     IF (lProdStrucLine2.COUNT < 1) THEN BEGIN
        //         lProdStrucLine2.SETRANGE(Type);
        //         lProdStrucLine2 := lProdStrucLine;
        //         IF lProdStrucLine2.FIND('>') THEN BEGIN
        //             lNewLineNo := ROUND((lProdStrucLine2."Line No." + lProdStrucLine."Line No.") / 2, 1, '>');
        //             IF (lNewLineNo >= lProdStrucLine2."Line No.") THEN
        //                 ERROR(Text004, ptProdStrucHeader.TABLECAPTION, ptProdStrucHeader."No.");
        //         END ELSE BEGIN
        //             lNewLineNo := lProdStrucLine."Line No." + 10000;
        //         END;

        //         ltBufferProdStrucLine.INIT;
        //         ltBufferProdStrucLine."Document No." := ptProdStrucHeader."No.";
        //         ltBufferProdStrucLine."Line No." := lNewLineNo;
        //         ltBufferProdStrucLine.VALIDATE(Type, ltBufferProdStrucLine.Type::"Work Center");
        //         ltBufferProdStrucLine.VALIDATE("No.", ProcessManufacturingSetup."Work Center for Tool Planning");
        //         ltBufferProdStrucLine.TransferData(ltBufferProdStrucLine);
        //         ltBufferProdStrucLine.INSERT;
        //     END;
        // END;
    end;

    procedure GetNewBOMNo(VAR ptProdStrucHeader: Record "Production Structure Header M")
    var
        ltProdStrucHeader: Record "Production Structure Header M";
        lBOMVersCode: code[20];
    begin
        ltProdStrucHeader := ptProdStrucHeader;

        WITH ltProdStrucHeader DO BEGIN
            IF ("Production BOM No." = '') THEN BEGIN



                ManufacturingSetup.GET();
                ManufacturingSetup.TESTFIELD("Production BOM Nos.");
                NoSeriesMgt.InitSeries(ManufacturingSetup."Production BOM Nos.", "Production BOM Series No.",
                                        0D, "Production BOM No.", "Production BOM Series No.");



            END ELSE BEGIN
                lBOMVersCode := '';


                ManufacturingSetup.GET();
                ManufacturingSetup.TESTFIELD("Prod. BOM Vers. Nos.");
                NoSeriesMgt.InitSeries(ManufacturingSetup."Prod. BOM Vers. Nos.", "Production BOM Vers.Series No.",
                                       0D, lBOMVersCode, "Production BOM Vers.Series No.");



                "Production BOM Version Code" := lBOMVersCode
            END;
            MODIFY;
        END;
        ptProdStrucHeader := ltProdStrucHeader;
    end;

    procedure GetNewRtngNo(VAR ptProdStrucHeader: Record "Production Structure Header M")
    var
        ltProdStrucHeader: Record "Production Structure Header M";
        lRoutVersCode: code[20];
    begin
        ltProdStrucHeader := ptProdStrucHeader;
        WITH ltProdStrucHeader DO BEGIN
            IF (ltProdStrucHeader."Routing No." = '') THEN BEGIN
                ManufacturingSetup.GET();
                ManufacturingSetup.TESTFIELD("Routing Nos.");
                NoSeriesMgt.InitSeries(ManufacturingSetup."Routing Nos.", "Routing Series No.", 0D, "Routing No.", "Routing Series No.");
            END ELSE BEGIN
                ManufacturingSetup.GET();
                ManufacturingSetup.TESTFIELD("Routing Vers. Nos.");
                lRoutVersCode := '';
                NoSeriesMgt.InitSeries(ManufacturingSetup."Routing Vers. Nos.", "Routing Vers. Series No.",
                                        0D, lRoutVersCode, "Routing Vers. Series No.");
                "Routing Version Code" := lRoutVersCode;
            END;

            MODIFY;
        END;
        ptProdStrucHeader := ltProdStrucHeader;
    end;

    procedure GetOperationNoLength(VAR lProductionStructureNo: Code[20]): Integer
    var
        lProductionStructureLine: Record "Production Structure Line M";
    begin
        IF lProductionStructureLine.RECORDLEVELLOCKING THEN BEGIN
            lProductionStructureLine.RESET;
            lProductionStructureLine.SETRANGE("Document No.", lProductionStructureNo);
            lProductionStructureLine.SETFILTER(Type, '%1|%2',
                lProductionStructureLine.Type::"Work Center",
                lProductionStructureLine.Type::"Machine Center");

            EXIT(STRLEN(FORMAT(lProductionStructureLine.COUNT * 10)));

        END ELSE BEGIN
            EXIT(0);
        END;
    end;

    procedure SetLinkCode(VAR ptProdStrucLine: Record "Production Structure Line M")
    var
        lProdStrucLine: record "Production Structure Line M";
    begin

        // lNewLinkCode := ptProdStrucLine."Routing Link Code";
        // lBreak := FALSE;
        // lLinkCodeSet := FALSE;



        //     WITH lProdStrucLine DO BEGIN
        //         SETRANGE("Document No.", ptProdStrucLine."Document No.");
        //         SETFILTER("Line No.", '<%1', ptProdStrucLine."Line No.");
        //         IF FINDLAST THEN BEGIN
        //             REPEAT
        //                 CASE Type OF
        //                     Type::Item:
        //                         BEGIN
        //                             IF (lNewLinkCode = '') THEN
        //                                 GetLinkCode(lNewLinkCode);
        //                             "Routing Link Code" := lNewLinkCode;
        //                             MODIFY;
        //                             lLinkCodeSet := TRUE;
        //                         END;
        //                     Type::"Work Center", Type::"Machine Center":
        //                         BEGIN
        //                             lBreak := TRUE;

        //                             // << :PMW15.00:239:1
        //                         END;
        //                 END;
        //             UNTIL (NEXT(-1) = 0) OR (lBreak);
        //             IF (lLinkCodeSet) AND (ptProdStrucLine."Routing Link Code" = '') THEN BEGIN
        //                 ptProdStrucLine."Routing Link Code" := lNewLinkCode;
        //             END;
        //         END;
        //     END;



        // IF (NOT lLinkCodeSet) AND (ptProdStrucLine."Routing Link Code" <> '') THEN BEGIN
        //     ptProdStrucLine."Routing Link Code" := '';
        // END;
    end;

    procedure GetNextOperationNo(VAR lIntOperationNo: Integer; lOperationNoLength: Integer): Code[20]
    var
        lOperationNo: code[20];
        lFormatText: text;
    begin
        lIntOperationNo := lIntOperationNo + 10;

        IF lOperationNoLength = 0 THEN BEGIN
            lOperationNo := FORMAT(lIntOperationNo);
        END ELSE BEGIN
            lFormatText := '<Integer,' + FORMAT(lOperationNoLength) + '><Filler,0>';
            lOperationNo := FORMAT(lIntOperationNo, 0, lFormatText);
        END;

        EXIT(lOperationNo);
    end;




    procedure TransferProdStrucLineRtngLine(lProdStrucLine: Record "Production Structure Line M"; lProdStrucHeader: Record "Production Structure Header M")
    VAR
        lRtngLine: RECORD "Routing Line";
    begin
        WITH lRtngLine DO BEGIN
            INIT;
            "Routing No." := lProdStrucHeader."Routing No.";
            "Version Code" := lProdStrucHeader."Routing Version Code";
            "Operation No." := lProdStrucLine."Routing Operation No.";

            "Next Operation No." := lProdStrucLine."Rtng_Next Operation No.";
            "Previous Operation No." := lProdStrucLine."Rtng_Previous Operation No.";

            Type := lProdStrucLine.Rtng_Type;
            "No." := lProdStrucLine."Rtng_No.";
            "Work Center No." := lProdStrucLine."Rtng_Work Center No.";
            "Work Center Group Code" := lProdStrucLine."Rtng_Work Center Group Code";
            Description := lProdStrucLine.Rtng_Description;
            // "Setup Time" := lProdStrucLine."Rtng_Setup Time";
            // "Run Time" := lProdStrucLine."Rtng_Run Time";
            // "Wait Time" := lProdStrucLine."Rtng_Wait Time";
            // "Move Time" := lProdStrucLine."Rtng_Move Time";
            // "Fixed Scrap Quantity" := lProdStrucLine."Rtng_Fixed Scrap Quantity";
            // "Lot Size" := lProdStrucLine."Rtng_Lot Size";
            // "Scrap Factor %" := lProdStrucLine."Rtng_Scrap Factor %";
            // "Setup Time Unit of Meas. Code" := lProdStrucLine."Rtng_Setup Time U.o.Meas. Code";
            // "Run Time Unit of Meas. Code" := lProdStrucLine."Rtng_Run Time U.o.Meas. Code";
            // "Wait Time Unit of Meas. Code" := lProdStrucLine."Rtng_Wait Time U.o.Meas. Code";
            // "Move Time Unit of Meas. Code" := lProdStrucLine."Rtng_Move Time U.o.Meas. Code";
            // "Minimum Process Time" := lProdStrucLine."Rtng_Minimum Process Time";
            // "Maximum Process Time" := lProdStrucLine."Rtng_Maximum Process Time";
            // "Concurrent Capacities" := lProdStrucLine."Rtng_Concurrent Capacities";
            // "Send-Ahead Quantity" := lProdStrucLine."Rtng_Send-Ahead Quantity";
            // "Routing Link Code" := lProdStrucLine."Routing Link Code";
            // "Standard Task Code" := lProdStrucLine."Rtng_Standard Task Code";
            // "Unit Cost per" := lProdStrucLine."Rtng_Unit Cost per";
            Recalculate := TRUE;
            // "Fixed Scrap Qty. (Accum.)" := lProdStrucLine."Rtng_Fixed Scrap Qty. (Accum.)";
            // "Scrap Factor % (Accumulated)" := lProdStrucLine."Rtng_Scrap Factor % (Accum.)";
            // "Calculation Group Code" := lProdStrucLine."Rtng_Calculation Group Code";
            // "Test Plan No." := lProdStrucLine."Rtng_Test Plan No.";
            // "Test Order Relevance" := lProdStrucLine."Test Order Relevance";
            // "Text Set ID" := lProdStrucLine."Text Set ID";
            // "Sequence Planning" := lProdStrucLine."Rtng_Sequence Planning";
            INSERT;
        END;
    end;

    procedure CheckProdStrucRouting(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lRoutingHeader: record "Routing Header";
        lCheckRouting: codeunit "Check Routing Lines";
    BEGIN
        IF lProdStrucHeader.Status = lProdStrucHeader.Status::Certified THEN BEGIN

            IF lProdStrucHeader."Routing No." <> '' THEN BEGIN
                lRoutingHeader.GET(lProdStrucHeader."Routing No.");
                IF lProdStrucHeader."Routing Version Code" = '' THEN BEGIN
                    lCheckRouting.Calculate(lRoutingHeader, '');
                END ELSE BEGIN
                    lCheckRouting.Calculate(lRoutingHeader, lProdStrucHeader."Routing Version Code");
                END;
            END;

        END;
    END;

    procedure DeleteOldRoutLines(ProductionStructureHeader: Record "Production Structure Header M")
    var
        RoutingLine: record "Routing Line";
        RoutingCommentLine: record "Routing Comment Line";
        RoutingTool: record "Routing Tool";
        RoutingPersonnel: record "Routing Personnel";
        RoutingQualityMeasure: record "Routing Quality Measure";

    BEGIN
        RoutingLine.RESET;
        RoutingLine.SETRANGE("Routing No.", ProductionStructureHeader."Routing No.");
        RoutingLine.SETRANGE("Version Code", ProductionStructureHeader."Routing Version Code");
        IF RoutingLine.FINDSET(TRUE, FALSE) THEN BEGIN
            REPEAT
                RoutingLine.DELETE;

            UNTIL RoutingLine.NEXT = 0;
        END;

        RoutingCommentLine.RESET;
        RoutingCommentLine.SETRANGE("Routing No.", ProductionStructureHeader."Routing No.");
        RoutingCommentLine.SETRANGE("Version Code", ProductionStructureHeader."Routing Version Code");
        RoutingCommentLine.DELETEALL;

        RoutingTool.RESET;
        RoutingTool.SETRANGE("Routing No.", ProductionStructureHeader."Routing No.");
        RoutingTool.SETRANGE("Version Code", ProductionStructureHeader."Routing Version Code");
        RoutingTool.DELETEALL;

        RoutingPersonnel.RESET;
        RoutingPersonnel.SETRANGE("Routing No.", ProductionStructureHeader."Routing No.");
        RoutingPersonnel.SETRANGE("Version Code", ProductionStructureHeader."Routing Version Code");
        RoutingPersonnel.DELETEALL;

        RoutingQualityMeasure.RESET;
        RoutingQualityMeasure.SETRANGE("Routing No.", ProductionStructureHeader."Routing No.");
        RoutingQualityMeasure.SETRANGE("Version Code", ProductionStructureHeader."Routing Version Code");
        RoutingQualityMeasure.DELETEALL;
    END;

    procedure TransferProdStrucBOMHeader(lProdStrucHeader: Record "Production Structure Header M")
    begin
        IF (lProdStrucHeader."Production BOM Version Code" = '') THEN BEGIN
            WITH ProdBOMHeader DO BEGIN
                IF NOT GET(lProdStrucHeader."Production BOM No.") THEN BEGIN
                    INIT;
                    "No." := lProdStrucHeader."Production BOM No.";
                    VALIDATE(Description, lProdStrucHeader.Description);
                    "Description 2" := lProdStrucHeader."Description 2";
                    "Unit of Measure Code" := lProdStrucHeader."Unit of Measure Code";
                    "Creation Date" := lProdStrucHeader."Creation Date";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    "Version Nos." := lProdStrucHeader."Production BOM Vers.Series No.";
                    "No. Series" := lProdStrucHeader."Production BOM Series No.";
                    INSERT;
                END ELSE BEGIN
                    DeleteOldBOMLines(lProdStrucHeader);
                    VALIDATE(Description, lProdStrucHeader.Description);
                    "Description 2" := lProdStrucHeader."Description 2";
                    "Unit of Measure Code" := lProdStrucHeader."Unit of Measure Code";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    "Version Nos." := lProdStrucHeader."Production BOM Vers.Series No.";
                    "No. Series" := lProdStrucHeader."Production BOM Series No.";

                    MODIFY;
                END;
            END;
        END ELSE BEGIN
            WITH ProdBOMVersion DO BEGIN
                IF NOT GET(lProdStrucHeader."Production BOM No.", lProdStrucHeader."Production BOM Version Code") THEN BEGIN
                    INIT;
                    "Production BOM No." := lProdStrucHeader."Production BOM No.";
                    "Version Code" := lProdStrucHeader."Production BOM Version Code";
                    Description := lProdStrucHeader.Description;
                    "Starting Date" := WORKDATE;
                    "Unit of Measure Code" := lProdStrucHeader."Unit of Measure Code";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    "No. Series" := lProdStrucHeader."Production BOM Vers.Series No.";
                    INSERT;
                END ELSE BEGIN
                    DeleteOldBOMLines(lProdStrucHeader);
                    Description := lProdStrucHeader.Description;
                    "Unit of Measure Code" := lProdStrucHeader."Unit of Measure Code";
                    "Last Date Modified" := lProdStrucHeader."Last Date Modified";
                    Status := Status::New;
                    "No. Series" := lProdStrucHeader."Production BOM Vers.Series No.";
                    MODIFY;
                END;
            END;
        END;
        //ProdStructureIngredMgt.CopyPSHeaderIngrToBOMHeaderIngr(lProdStrucHeader);

    end;

    procedure TransferProdStrucLineBOMLine(lProdStrucHeader: Record "Production Structure Header M"; lProdStrucLine: Record "Production Structure Line M"; lNewLineNo: Integer)
    var
        lProdBOMLine: record "Production BOM Line";
    begin
        WITH lProdBOMLine DO BEGIN
            "Production BOM No." := lProdStrucHeader."Production BOM No.";
            "Version Code" := lProdStrucHeader."Production BOM Version Code";
            "Line No." := lNewLineNo;
            Type := lProdStrucLine.BOM_Type;
            "No." := lProdStrucLine."BOM_No.";
            Description := lProdStrucLine.BOM_Description;
            "Unit of Measure Code" := lProdStrucLine."BOM_Unit of Measure Code";
            Quantity := lProdStrucLine.BOM_Quantity;
            Position := lProdStrucLine.BOM_Position;
            "Position 2" := lProdStrucLine."BOM_Position 2";
            "Position 3" := lProdStrucLine."BOM_Position 3";
            "Routing Link Code" := lProdStrucLine."Routing Link Code";
            "Quantity per" := lProdStrucLine."BOM_Quantity per";
            "Variant Code" := lProdStrucLine."Variant Code";
            "Routing Link Code" := lProdStrucLine."Routing Link Code";
            INSERT;



        END;
    end;

    procedure CheckProdStrucBOM(VAR lProdStrucHeader: Record "Production Structure Header M")
    var
        lProductionBOMHeader: record "Production BOM Header";
        lProdBOMCheck: codeunit "Production BOM-Check";
        lPlanningAssignment: record "Planning Assignment";
    begin
        IF lProdStrucHeader.Status = lProdStrucHeader.Status::Certified THEN BEGIN
            IF lProdStrucHeader."Production BOM No." <> '' THEN BEGIN
                lProductionBOMHeader.GET(lProdStrucHeader."Production BOM No.");
                IF lProdStrucHeader."Production BOM Version Code" = '' THEN BEGIN
                    lProdBOMCheck.ProdBOMLineCheck(lProductionBOMHeader."No.", '');
                    lProductionBOMHeader."Low-Level Code" := 0;
                    lProdBOMCheck.RUN(lProductionBOMHeader);
                END ELSE BEGIN
                    lProdBOMCheck.ProdBOMLineCheck(lProductionBOMHeader."No.", lProdStrucHeader."Production BOM Version Code");
                    lProductionBOMHeader.TESTFIELD("Unit of Measure Code");
                    lProdBOMCheck.Code(lProductionBOMHeader, lProdStrucHeader."Production BOM Version Code");
                END;
                lPlanningAssignment.NewBOM(lProductionBOMHeader."No.");

            END;
        END;
    end;

    procedure TransferRtngLineProdStrucLine(VAR ptProdStrucLine: Record "Production Structure Line M"; ptRtngLine: Record "Routing Line")
    begin
        WITH ptProdStrucLine DO BEGIN
            "Rtng_Routing No." := ptRtngLine."Routing No.";
            "Rtng_Version Code" := ptRtngLine."Version Code";
            "Rtng_Operation No." := ptRtngLine."Operation No.";
            "Rtng_Next Operation No." := ptRtngLine."Next Operation No.";
            "Rtng_Previous Operation No." := ptRtngLine."Previous Operation No.";
            Rtng_Type := ptRtngLine.Type;
            "Rtng_No." := ptRtngLine."No.";
            "Rtng_Work Center No." := ptRtngLine."Work Center No.";
            "Rtng_Work Center Group Code" := ptRtngLine."Work Center Group Code";
            Rtng_Description := ptRtngLine.Description;
            "Rtng_Sequence No. (Forward)" := ptRtngLine."Sequence No. (Forward)";
            "Rtng_Sequence No. (Backward)" := ptRtngLine."Sequence No. (Backward)";
        END;
    end;

    procedure TransferBOMLineProdStrucLine(VAR ptProdStrucLine: Record "Production Structure Line M"; ptBOMLine: Record "Production BOM Line")
    begin
        WITH ptProdStrucLine DO BEGIN
            "BOM_Production BOM No." := ptBOMLine."Production BOM No.";
            "BOM_Line No." := ptBOMLine."Line No.";
            "BOM_Version Code" := ptBOMLine."Version Code";
            BOM_Type := ptBOMLine.Type;
            "BOM_No." := ptBOMLine."No.";
            BOM_Description := ptBOMLine.Description;
            "BOM_Unit of Measure Code" := ptBOMLine."Unit of Measure Code";
            BOM_Quantity := ptBOMLine.Quantity;
            BOM_Position := ptBOMLine.Position;
            "BOM_Position 2" := ptBOMLine."Position 2";
            "BOM_Position 3" := ptBOMLine."Position 3";
            "BOM_Routing Link Code" := ptBOMLine."Routing Link Code";
            "BOM_Quantity per" := ptBOMLine."Quantity per";
        END;
    end;

    procedure DeleteOldBOMLines(ProductionStructureHeader: Record "Production Structure Header M")
    var
        ProductionBOMLine: record "Production BOM Line";
    begin
        ProductionBOMLine.SETRANGE("Production BOM No.", ProductionStructureHeader."Production BOM No.");
        ProductionBOMLine.SETRANGE("Version Code", ProductionStructureHeader."Production BOM Version Code");
        IF ProductionBOMLine.FINDSET(TRUE, FALSE) THEN BEGIN
            REPEAT
                ProductionBOMLine.DELETE;

            UNTIL ProductionBOMLine.NEXT = 0;
        END;

    end;

    procedure InsertReservEntryForPurchLine(ItemLedgEntryBuf: Record "Item Ledger Entry"; PurchaseLine: Record "Purchase Line"; QtyBase: Decimal; AppliedToItemEntry: Boolean; VAR EntriesExist: Boolean)
    var
        tab337: record 337;
    begin
        IF QtyBase = 0 THEN
            EXIT;

        WITH tab337 DO BEGIN
            INIT;
            "Item No." := ItemLedgEntryBuf."Item No.";
            "Location Code" := ItemLedgEntryBuf."Location Code";
            "Serial No." := ItemLedgEntryBuf."Serial No.";
            "Qty. per Unit of Measure" := ItemLedgEntryBuf."Qty. per Unit of Measure";
            "Lot No." := ItemLedgEntryBuf."Lot No.";

            // >> TrdngUnit:PMW15.00:219:1
            // tab337."Lot No. Trading Unit" := ItemLedgEntryBuf."Lot No. Trading Unit";
            // tab337."Trading Unit No." := ItemLedgEntryBuf."Trading Unit No.";
            // << TrdngUnit:PMW15.00:219:1

            "Variant Code" := ItemLedgEntryBuf."Variant Code";
            "Source Type" := DATABASE::"Purchase Line";
            "Source Subtype" := PurchaseLine."Document Type";
            "Source ID" := PurchaseLine."Document No.";
            "Source Ref. No." := PurchaseLine."Line No.";
            IF PurchaseLine."Document Type" IN
                [PurchaseLine."Document Type"::Order, PurchaseLine."Document Type"::"Return Order"]
            THEN
                "Reservation Status" := "Reservation Status"::Surplus
            ELSE
                "Reservation Status" := "Reservation Status"::Prospect;
            "Quantity Invoiced (Base)" := 0;
            VALIDATE("Quantity (Base)", QtyBase);
            Positive := ("Quantity (Base)" > 0);
            "Entry No." := 0;
            IF Positive THEN BEGIN
                "Warranty Date" := ItemLedgEntryBuf."Warranty Date";
                "Expiration Date" := ItemLedgEntryBuf."Expiration Date";
                "Expected Receipt Date" := PurchaseLine."Expected Receipt Date"
            END ELSE
                "Shipment Date" := PurchaseLine."Expected Receipt Date";
            IF AppliedToItemEntry THEN
                "Appl.-to Item Entry" := ItemLedgEntryBuf."Entry No.";


            // >> #QMW18.00.00.03:T506
            "No. of Units" := ItemLedgEntryBuf."No. of Units";
            "External Lot No." := ItemLedgEntryBuf."External Lot No.";
            "Quarantine Date" := ItemLedgEntryBuf."Quarantine Date";
            "Retest Date" := ItemLedgEntryBuf."Retest Date";
            Status := ItemLedgEntryBuf.Status;
            "Entry Date" := ItemLedgEntryBuf."Entry Date";
            // << #QMW18.00.00.03:T506

            Description := PurchaseLine.Description;
            "Creation Date" := WORKDATE;
            "Created By" := USERID;
            //UpdateItemTracking;
            INSERT;
        END;
    end;

    procedure CopyItemLedgEntryTrkgToPurchLnMOEHS(VAR ItemLedgEntryBuf: Record "Item Ledger Entry"; ToPurchLine: Record "Purchase Line"; FillExactCostRevLink: Boolean; VAR MissingExCostRevLink: Boolean; FromPricesInclVAT: Boolean; ToPricesInclVAT: Boolean; FromShptOrRcpt: Boolean)
    var
        Cod6500: Codeunit 6500;
        SignFactor: Integer;
        ReservMgt: Codeunit "Reservation Management";
        LinkThisEntry: Boolean;
        TotalCostLCY: Decimal;
        ItemLedgEntryQty: Decimal;
        QtyBase: Decimal;
        Variante: Record "Item Variant";
        CopyDocMgt: Codeunit "Copy Document Mgt.";
        EntriesExist: Boolean;
    begin
        //-233
        IF (ToPurchLine.Type <> ToPurchLine.Type::Item) OR
        (ToPurchLine.Quantity = 0)
        THEN
            EXIT;

        IF FillExactCostRevLink THEN
            FillExactCostRevLink := ToPurchLine.Signed(ToPurchLine."Quantity (Base)") < 0;

        IF FillExactCostRevLink THEN
            IF (ToPurchLine."Document Type" IN [ToPurchLine."Document Type"::Invoice, ToPurchLine."Document Type"::"Credit Memo"]) AND
                (ToPurchLine."Job No." <> '')
            THEN
                FillExactCostRevLink := FALSE;

        WITH ItemLedgEntryBuf DO
            IF FINDSET THEN BEGIN
                IF Quantity / ToPurchLine.Quantity > 0 THEN
                    SignFactor := 1
                ELSE
                    SignFactor := -1;
                IF ToPurchLine."Document Type" IN
                [ToPurchLine."Document Type"::"Return Order", ToPurchLine."Document Type"::"Credit Memo"]
                THEN
                    SignFactor := -SignFactor;

                IF ToPurchLine."Expected Receipt Date" = 0D THEN
                    ToPurchLine."Expected Receipt Date" := WORKDATE;
                ToPurchLine."Outstanding Qty. (Base)" := ToPurchLine."Quantity (Base)";
                ReservMgt.SetReservSource(ToPurchLine);
                ReservMgt.DeleteReservEntries(TRUE, 0);

                REPEAT
                    LinkThisEntry := "Entry No." > 0;

                    IF FillExactCostRevLink THEN
                        IF NOT LinkThisEntry THEN
                            MissingExCostRevLink := TRUE
                        ELSE
                            IF NOT MissingExCostRevLink THEN BEGIN
                                CALCFIELDS("Cost Amount (Actual)", "Cost Amount (Expected)");
                                TotalCostLCY :=
                                TotalCostLCY + "Cost Amount (Expected)" + "Cost Amount (Actual)";
                                ItemLedgEntryQty := ItemLedgEntryQty - Quantity;
                            END;
                    //AQUÍ LO QUE CAMBIA RESPECTO A REAL

                    QtyBase := ToPurchLine."Quantity (Base)";
                    //-002 MOEHS/VCC
                    IF "Variant Code" <> '' THEN BEGIN
                        IF Variante.GET("Item No.", "Variant Code") THEN BEGIN
                            IF Variante."Cdad. por envase" <> 0 THEN
                                //-016
                                //"No. of Units" := ROUND("Qty. to Handle (Base)"/Variante."Cdad. por envase",1,'>');
                                "No. of Units" := ROUND(QtyBase / Variante."Cdad. por envase", 1, '>');
                            //+016
                            "LIMS Labels Number" := "No. of Units";

                        END;
                        IF "No. of Units" = 0 THEN
                            "No. of Units" := 1;
                    END;
                    //+002
                    //FIN MODIFICACIÓN
                    InsertReservEntryForPurchLine(
                        ItemLedgEntryBuf, ToPurchLine, QtyBase, FillExactCostRevLink AND LinkThisEntry, EntriesExist);
                UNTIL NEXT = 0;

                IF FillExactCostRevLink AND NOT MissingExCostRevLink THEN BEGIN
                    ToPurchLine.VALIDATE(
                        "Unit Cost (LCY)",
                        ABS(TotalCostLCY / ItemLedgEntryQty) * ToPurchLine."Qty. per Unit of Measure");
                    IF NOT FromShptOrRcpt THEN
                        CopyDocMgt.CalculateRevPurchLineAmount(
                        ToPurchLine, ItemLedgEntryQty, FromPricesInclVAT, ToPricesInclVAT);

                    ToPurchLine.MODIFY;
                END;
            END;
        //+233
    end;

    var
        WorkCenterWithTool: Boolean;
        ParallelRoutings: Boolean;
        RtngHeader: record "Routing Header";
        RtngVersion: record "Routing Version";
        ProdBOMHeader: record "Production BOM Header";
        ProdBOMVersion: record "Production BOM Version";
        ManufacturingSetup: record "Manufacturing Setup";
        NoSeriesMgt: codeunit "NoSeriesManagement";
        Text029: label '%1 must have value in %2: Document No.=%3, Line No.=%4. Cannot be non-empty zero.';
        Text005: label 'A certified Production Structure already exists for product %1.\tDo you want to modify the product?';
        Text006: Label 'A certified Production Structure already exists for product %1., variant %2, warehouse %3. Do you want to change the product variant?';


}
