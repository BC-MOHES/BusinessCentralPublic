codeunit 50007 "Maintenance Management MOEHS"
{


    trigger OnRun()
    begin
    end;

    var
        Text009: Label 'Status must be released.';
        Text010: Label 'For %1 %2 a prod. order already exist in manufacturing.';
        Text012: Label 'The work center %1 does not exist.';
        Text013: Label 'No prod. order exists in manufacturing for %1 %2.';
        Text014: Label '%1 must be entered.';
        Text015: Label 'The prod. order %1 must be scheduled in sequence planning.';
        Text016: Label 'The %1 %2 does not exist.';
        Text017: Label 'Do you want to use the start-/end date from Prod. Order %1 with Status %2 as start-/end date in Maintenance Order %3?';
        Text018: Label 'Do you want to post the maintenance order %1?';
        Text50000: Label 'Maintenance Order can not be posted without informing Production Order No.';
        Text50001: Label 'Production order %1 exceeds the time limit (%2) since its end date (%3).';
        Text50002: Label 'Only production orders in Released or Completed status can be assigned.';

        Text50003: Label 'The production order must be in Released or Completed status.';



    procedure PostMaintOrderWithConfirm(var lMaintenanceOrder: Record "Maintenance Order")
    begin
        IF CONFIRM(Text018, TRUE, lMaintenanceOrder."Document No.") THEN BEGIN
            PostMaintenanceOrder(lMaintenanceOrder);
        END;
    end;

    procedure PostMaintenanceOrder(var lMaintenanceOrder: Record "Maintenance Order")
    var
        lMaintenanceOrderLine: Record "Maintenance Order Line";
        lNewMaintenanceOrder: Record "Maintenance Order";
        lNewMaintenanceOrderLine: Record "Maintenance Order Line";
        lItemJnlLine: Record 83;
        lResJnlLine: Record 207;
        lGenJnlLine: Record 81;
        lResLedgEntry: Record 203;
        lGenLedgEntry: Record 17;
        lDimMgt: Codeunit 408;
        lItemJnlPostLine: Codeunit 22;
        lResJnlPostLine: Codeunit 212;
        lGenJnlPostLine: Codeunit 12;
        ProductionOrder: Record 5405;
        MaintenanceSetup: Record 99000765;
    begin
        lMaintenanceOrder.TESTFIELD("Posting Date");

        // if ((lMaintenanceOrder.Status <> lMaintenanceOrder.Status::Approved)) then begin
        //     ERROR(Text50003);
        // end

        IF (lMaintenanceOrder."Order Type" = lMaintenanceOrder."Order Type"::Ajustes) then begin
            IF lMaintenanceOrder."Prod. Order No." = '' THEN BEGIN
                ERROR(Text50000);
            END ELSE BEGIN
                ProductionOrder.reset;
                ProductionOrder.SETRANGE("No.", lMaintenanceOrder."Prod. Order No.");
                ProductionOrder.FINDFIRST;
                IF (ProductionOrder.Status <> ProductionOrder.Status::Finished) AND (ProductionOrder.Status <> ProductionOrder.Status::Released) THEN
                    ERROR(Text50002);
                IF ProductionOrder.Status = ProductionOrder.Status::Finished THEN BEGIN
                    MaintenanceSetup.GET;
                    //IF CALCDATE(MaintenanceSetup."Limit Maintenance Time", ProductionOrder."Last Date Modified") < TODAY THEN
                    //    ERROR(STRSUBSTNO(Text50001, ProductionOrder."No.", MaintenanceSetup."Limit Maintenance Time", ProductionOrder."Last Date Modified"));
                END;
            END;
        end;



        // Post item

        lMaintenanceOrderLine.RESET;
        lMaintenanceOrderLine.SETRANGE("Document Type", lMaintenanceOrder."Document Type");
        lMaintenanceOrderLine.SETRANGE("Document No.", lMaintenanceOrder."Document No.");
        lMaintenanceOrderLine.SetRange(Registrada, false);
        IF lMaintenanceOrderLine.FINDSET THEN BEGIN
            REPEAT

                lItemJnlLine.GET(
                  lMaintenanceOrderLine."Journal Template Name",
                  lMaintenanceOrderLine."Journal Batch Name",
                  lMaintenanceOrderLine."Journal Line No.");


                lItemJnlLine."Dimension Set ID" := lMaintenanceOrderLine."Dimension Set ID";
                lItemJnlLine."Posting Date" := lMaintenanceOrder."Posting Date";
                lItemJnlLine."Nº Orden" := lMaintenanceOrder."Document No.";
                lItemJnlLine.Modify();
                // lItemJnlPostLine.RunWithCheck(lItemJnlLine);
                lItemJnlLine.reset();
                lItemJnlLine.SetRange("Journal Template Name", lMaintenanceOrderLine."Journal Template Name");
                lItemJnlLine.SetRange("Journal Batch Name", lMaintenanceOrderLine."Journal Batch Name");
                lItemJnlLine.SetRange("Line No.", lMaintenanceOrderLine."Journal Line No.");
                CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", lItemJnlLine);

                lMaintenanceOrderLine.Registrada := true;
                lMaintenanceOrderLine.Modify();
                commit;

            //lMaintenanceOrderLine."Posted-by Entry No." := lItemJnlLine."Item Shpt. Entry No.";
            //lMaintenanceOrderLine.MODIFY;

            //lItemJnlLine.DELETE(TRUE);

            UNTIL lMaintenanceOrderLine.NEXT = 0;
        END;


        // Archiving
        lNewMaintenanceOrder.TRANSFERFIELDS(lMaintenanceOrder);
        lNewMaintenanceOrder."Document Type" := lNewMaintenanceOrder."Document Type"::"Maint. Order Archive";
        lNewMaintenanceOrder.INSERT;

        // Archiving lines
        lMaintenanceOrderLine.RESET;
        lMaintenanceOrderLine.SETRANGE("Document Type", lMaintenanceOrder."Document Type");
        lMaintenanceOrderLine.SETRANGE("Document No.", lMaintenanceOrder."Document No.");
        IF lMaintenanceOrderLine.FINDSET THEN BEGIN
            REPEAT
                lNewMaintenanceOrderLine.TRANSFERFIELDS(lMaintenanceOrderLine);
                lNewMaintenanceOrderLine."Document Type" := lNewMaintenanceOrderLine."Document Type"::"Maint. Order Archive";
                lNewMaintenanceOrderLine.INSERT;
            UNTIL lMaintenanceOrderLine.NEXT = 0;
        END;


        // Delete maintenance order
        lMaintenanceOrder.DELETE;
        lMaintenanceOrderLine.DELETEALL;

    end;





}

