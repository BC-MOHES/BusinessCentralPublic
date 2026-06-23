//Q17191 - PROD006
page 50020 "MOEHS_Output Jnl Buffers"
{
    Caption = 'Registrar Entrada Horas';
    //DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Entrada Horas";
    //SourceTableTemporary = true;
    ApplicationArea = All;
    UsageCategory = Lists;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            group(PostingInfo)
            {
                group(JournalInformation)
                {
                    Caption = 'Journal Information';
                    field(JnlTemplateName; JnlTemplateName)
                    {
                        Caption = 'Journal Template Name';
                        ApplicationArea = All;
                        ToolTip = 'Populate with the required Journal Template Name';

                        trigger OnValidate()
                        var
                            ItemJnlTemplate: Record "Item Journal Template";
                        begin
                            if JnlTemplateName = '' then
                                exit;
                            ItemJnlTemplate.Reset;
                            ItemJnlTemplate.SetRange("Source Code", SourceCodeSetup."Output Journal");
                            ItemJnlTemplate.Setrange(Name, JnlTemplateName);
                            ItemJnlTemplate.FindFirst();
                        end;

                        trigger OnLookup(var text: text): Boolean
                        var
                            ItemJnlTemplate: Record "Item Journal Template";
                            ItemJnlTemplates: Page "Item Journal Templates";
                        begin
                            ItemJnlTemplate.Reset;
                            ItemJnlTemplate.SetRange("Source Code", SourceCodeSetup."Output Journal");
                            If not ItemJnlTemplate.FindFirst() then;
                            Clear(ItemJnlTemplates);
                            ItemJnlTemplates.SetRecord(ItemJnlTemplate);
                            ItemJnlTemplates.SetTableView(ItemJnlTemplate);
                            ItemJnlTemplates.LookupMode(true);
                            if ItemJnlTemplates.RunModal() = Action::LookupOK then begin
                                ItemJnlTemplates.GetRecord(ItemJnlTemplate);
                                JnlTemplateName := ItemJnlTemplate.Name;
                            end;
                        end;

                    }
                    field(JnlBatchName; JnlBatchName)
                    {
                        Caption = 'Journal Batch Name';
                        ApplicationArea = All;
                        Tooltip = 'Populate with the required Journal Batch Name';

                        trigger OnValidate()
                        var
                            ItemJnlBatch: Record "Item Journal Batch";
                        begin
                            if JnlBatchName = '' then
                                exit;
                            ItemJnlBatch.Reset;
                            ItemJnlBatch.setrange("Journal Template Name", JnlTemplateName);
                            ItemJnlBatch.Setrange(Name, JnlBatchName);
                            ItemJnlBatch.FindFirst();
                        end;

                        trigger OnLookup(var text: text): Boolean
                        var
                            ItemJnlBatch: Record "Item Journal Batch";
                            ItemJnlBatches: Page "Item Journal Batches";
                        begin
                            ItemJnlBatch.Reset;
                            ItemJnlBatch.SetRange("Journal Template Name", JnlTemplateName);
                            If not ItemJnlBatch.FindFirst() then;
                            Clear(ItemJnlBatches);
                            ItemJnlBatches.SetRecord(ItemJnlBatch);
                            ItemJnlBatches.SetTableView(ItemJnlBatch);
                            ItemJnlBatches.LookupMode(true);
                            if ItemJnlBatches.RunModal() = Action::LookupOK then begin
                                ItemJnlBatches.GetRecord(ItemJnlBatch);
                                JnlBatchName := ItemJnlBatch.Name;
                            end;
                        end;
                    }
                }
                field(OperatorQty; OperatorQty)
                {
                    Caption = 'Employees Qty.';
                    ApplicationArea = All;
                    ToolTip = 'Input the quantity of employees to declare';
                    Editable = false;

                }
                field(PostingDate; PostingDate)
                {
                    Caption = 'Posting Date';
                    ApplicationArea = All;
                    ToolTip = 'Date to post the entries';
                    trigger OnValidate()
                    var
                        SumaHoras: Decimal;
                        SumaHoras2: Decimal;
                        RecList: List of [Code[50]];
                        NEmpleados: Integer;
                        Resource: Record Resource;
                        HorasJornada: Decimal;
                    begin
                        if PostingDate = 0D then
                            Error(PostingDateErr);
                        Rec.Reset;
                        if Rec.IsEmpty then
                            exit;

                        //CÁLCULO DE LAS LÍNEAS QUE DEBE TRAER
                        Rec.SetFilter(Turno, WorkGroupPage);
                        Rec.SetFilter(Date, '=%1', PostingDate);
                        Rec.SetFilter(Register, '=%1', false);
                        Rec.SetFilter(Verified, '=%1', true);
                        CurrPage.Update();

                        //CÁLCULO HORAS DECIMALES
                        if Rec.FindSet() then begin
                            if Resource.Get(Rec.Resource) then begin
                                HorasJornada := Resource."Hours day";
                            end;
                            repeat
                                if not Rec.Pending then begin
                                    SumaHoras := SumaHoras + Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                                    if not RecList.Contains(Rec.Resource) then
                                        RecList.Add(Rec.Resource);
                                end;
                            until Rec.Next() = 0;
                            OperatorQty := RecList.Count();
                            HoursTotal := OperatorQty * HorasJornada;
                            HoursToPost := SumaHoras;
                            HoursPending := round(HoursTotal - HoursToPost, 1, '<');
                        end
                        else begin
                            HoursTotal := 0;
                            HoursToPost := 0;
                            HoursPending := 0;
                            OperatorQty := 0;
                        end;

                    end;
                }
                field(WorkGroupPage; WorkGroupPage)
                {
                    ApplicationArea = All;
                    TableRelation = "Work Shift";

                    trigger OnValidate()
                    var
                        SumaHoras: Decimal;
                        SumaHoras2: Decimal;
                        RecList: List of [Code[50]];
                        NEmpleados: Integer;
                        Resource: Record Resource;
                        HorasJornada: Decimal;
                    begin
                        //CÁLCULO DE LAS LÍNEAS QUE DEBE TRAER
                        Rec.SetFilter(Turno, WorkGroupPage);
                        Rec.SetFilter(Date, '=%1', PostingDate);
                        Rec.SetFilter(Register, '=%1', false);
                        Rec.SetFilter(Verified, '=%1', true);
                        CurrPage.Update();

                        //CÁLCULO HORAS DECIMALES
                        if Rec.FindSet() then begin
                            if Resource.Get(Rec.Resource) then begin
                                HorasJornada := Resource."Hours day";
                            end;
                            repeat
                                if not Rec.Pending then begin
                                    SumaHoras := SumaHoras + Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                                    if not RecList.Contains(Rec.Resource) then
                                        RecList.Add(Rec.Resource);
                                end;
                            until Rec.Next() = 0;
                            OperatorQty := RecList.Count();
                            HoursTotal := OperatorQty * HorasJornada;
                            HoursToPost := SumaHoras;
                            HoursPending := round(HoursTotal - HoursToPost, 1, '<');
                        end
                        else begin
                            HoursTotal := 0;
                            HoursToPost := 0;
                            HoursPending := 0;
                            OperatorQty := 0;
                        end;


                    end;
                }
                field(HoursTotal; HoursTotal)
                {
                    Caption = 'Hours total';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Quantity of total hours to post';
                }
                field(HoursToPost; HoursToPost)
                {
                    Caption = 'Hours to post';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Quantity of hours already added';
                }
                field(HoursPending; HoursPending)
                {
                    Caption = 'Hours pending';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Quantity of hours pending to create';
                }
            }
            repeater(GroupName)
            {
                Editable = false;
                field(Resource; Resource)
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field("Resource Name"; "Resource Name")
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field(Turno; Turno)
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field("Stop Code"; "Stop Code")
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field("Production Order"; "Production Order")
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field("Work Center"; "Work Center")
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field(Horas; Horas)
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
                field(Minutos; Minutos)
                {
                    ApplicationArea = All;
                    StyleExpr = Style;
                }
            }

        }
    }

    actions
    {
        area(Processing)
        {
            action(PostingJnl)
            {
                Caption = 'Register Entries Hours';
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction();
                var
                    MoesOutput2: Record "MOES_Output Jnl. Buffer";
                begin
                    if Confirm(ProcessEntriesQst, false) then begin
                        CheckData();
                        CreateJournal(JnlTemplateName, JnlBatchName);
                        // PostingJournal(JnlTemplateName, JnlBatchName);
                    end;
                end;
            }
        }
    }

    var
        SourceCodeSetup: Record "Source Code Setup";
        ItemJnlLine: Record "Item Journal Line";
        ProcessEntriesQst: Label 'The hours of all operators will be post. Would you like to continue?';
        JnlTemplateError: Label 'The Journal Template is not populated. Please choose a Journal Template.';
        JnlBatchError: Label 'The Journal Batch is no populated. Please choose a Journal Batch.';
        HoursPendingErr: Label 'There are still hours pending to declare. Please review the lines.';
        HoursToPostErr: Label 'The Quantity of Hours to post is not equals to the expected Hours Total. Please review the lines.';
        OperatorQtyErr: Label 'The number of Operator to used was %1, but there are only %2. Please review the lines.';
        PostingDateErr: Label 'Posting Date required a valid date, it cannot be empty.';
        HoursByOperatorErr: Label 'The %1 %2 has a total of %3 hours instead of the expected 8 hours.';
        JnlTemplateName: Code[10];
        JnlBatchName: Code[10];
        OperatorQty: Integer;
        PostingDate: Date;
        HoursTotal: Decimal;
        HoursToPost: Decimal;
        HoursPending: Decimal;
        WorkGroupPage: Code[20];
        Style: Text;

    trigger OnOpenPage()
    var
        RecTurno: Record "Work Shift";
    begin
        PostingDate := TODAY;
        if RecTurno.FindFirst() then
            WorkGroupPage := RecTurno.Code;
        SourceCodeSetup.Get;
        HoursToPost := 0;
        HoursPending := 0;
        HoursTotal := 0;
        Clear(OperatorQty);
        Rec.SetFilter(Turno, WorkGroupPage);
        Rec.SetFilter(Date, '=%1', PostingDate);
        Rec.SetFilter(Register, '=%1', false);
        Rec.SetFilter(Verified, '=%1', true);
        //CalculateHoursPending();
    end;

    trigger OnInit()
    begin
        // Rec."Posting Date" := PostingDate;
    end;

    // trigger OnAfterGetCurrRecord()
    // var
    //     MoesOutput: Record "MOES_Output Jnl. Buffer";
    // begin
    //     HoursToPost := 0;
    //     MoesOutput.Reset();
    //     if MoesOutput.FindSet() then
    //         repeat
    //             HoursToPost += MoesOutput."Hours Qty.";
    //         until MoesOutput.Next() = 0;
    // end;

    trigger OnAfterGetRecord()
    begin
        UpdateLineColor();
    end;

    local procedure CheckData()
    var
        MOESOutputJnlBuffer: record "MOES_Output Jnl. Buffer" temporary;
        PreviousOperator: Code[20];
        OperatorCount: Integer;
        HoursByOperatorCount: Decimal;
        MachineCenter: Record "Machine Center";
    begin
        if JnlTemplateName = '' then
            Error(JnlTemplateError);
        if JnlBatchName = '' then
            Error(JnlBatchError);
        if HoursPending <> 0 then
            Error(HoursPendingErr);
        // if HoursToPost <> HoursTotal then
        //     Error(HoursToPostErr);

    end;

    local procedure CalculateHoursPending()
    begin
        HoursPending := HoursTotal - HoursToPost;
    end;

    // local procedure CalculateDatas()
    // var
    //     MachineCenter: Record "Machine Center";
    //     MOESOutputJnlBuffer: Record "MOES_Output Jnl. Buffer";
    // begin
    //     HoursTotal := 0;
    //     MachineCenter.Reset();
    //     MachineCenter.SetRange("Work Group", WorkGroupPage);
    //     if MachineCenter.FindSet() then
    //         OperatorQty := MachineCenter.Count;
    //     repeat
    //         HoursTotal += MachineCenter."No. Hours by turn";
    //         MOESOutputJnlBuffer.Init();
    //         MOESOutputJnlBuffer.Validate("Operator No.", MachineCenter."No.");
    //         MOESOutputJnlBuffer.Validate("Work Group", WorkGroupPage);
    //         MOESOutputJnlBuffer.Validate("Posting Date", PostingDate);
    //         MOESOutputJnlBuffer.Insert();
    //     until MachineCenter.Next() = 0;
    //     HoursPending := HoursTotal;
    // end;


    procedure CreateJournal(JnlTemplateName: Code[10]; JnlBatchName: Code[10])
    var
        LineNo: Integer;
        LineNo2: Integer;
        ProductionOrder: Record "Production Order";
        HorasDecimal: Decimal;
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        ConfFab: Record "Manufacturing Setup";
    begin
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", JnlBatchName);
        if not ItemJnlLine.IsEmpty then
            ItemJnlLine.DeleteAll();

        ConfFab.Get();
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", ConfFab."Libro diario Capacidad");
        ItemJnlLine.SetRange("Journal Batch Name", ConfFab."Sección diario Capacidad");
        if not ItemJnlLine.IsEmpty then
            ItemJnlLine.DeleteAll();

        if Rec.FindSet() then
            repeat
                if Resource <> '' then begin

                    if Rec."Production Order" = '' then begin
                        LineNo2 += 10000;
                        ConfFab.Get();
                        ItemJnlLine.Init;
                        ItemJnlLine."Journal Template Name" := ConfFab."Libro diario Capacidad";
                        ItemJnlLine."Journal Batch Name" := ConfFab."Sección diario Capacidad";
                        ItemJnlLine."Line No." := LineNo2;
                        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Output;
                        ItemJnlLine.VALIDATE("Posting Date", PostingDate);
                        ItemJnlLine.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
                        ItemJnlLine.VALIDATE(Type, ItemJnlLine.type::"Work Center");
                        Itemjnlline.VALIDATE("No.", Rec."Work Center");


                        ItemJnlLine.Validate("Document No.", 'PARO');
                        ItemJnlLine.Validate("Stop Code", Rec."Stop Code");
                        ItemJnlLine.Validate("Qty. per Cap. Unit of Measure", 1);
                        HorasDecimal := Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                        ItemJnlLine.Validate("Stop Time (Base)", HorasDecimal);

                    end
                    else begin
                        LineNo += 10000;
                        ItemJnlLine.Init;
                        ItemJnlLine."Journal Template Name" := JnlTemplateName;
                        ItemJnlLine."Journal Batch Name" := JnlBatchName;
                        ItemJnlLine."Line No." := LineNo;
                        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Output;
                        ItemJnlLine.VALIDATE("Posting Date", PostingDate);
                        itemjnlline.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
                        ItemJnlLine."Prod. Order No." := Rec."Production Order";
                        ItemJnlLine.VALIDATE("Order No.", Rec."Production Order");



                        ProductionOrder.Reset();
                        ProductionOrder.SetRange("No.", Rec."Production Order");
                        ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
                        if ProductionOrder.FindFirst() then begin
                            ItemJnlLine.Validate("Item No.", ProductionOrder."Source No.");
                            ProdOrderLine.SetFilterByReleasedOrderNo(Rec."Production Order");
                            ProdOrderLine.SetRange("Item No.", ProductionOrder."Source No.");
                            if ProdOrderLine.FindFirst then begin
                                ItemJnlLine.Validate("Routing No.", ProdOrderLine."Routing No.");
                                ItemJnlLine.Validate("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                                ProdOrderRoutingLine.Reset();
                                ProdOrderRoutingLine.SetRange(Status, ProdOrderRoutingLine.Status::Released);
                                ProdOrderRoutingLine.SetRange("Prod. Order No.", Rec."Production Order");
                                ProdOrderRoutingLine.SetRange("Routing No.", ProdOrderLine."Routing No.");
                                ProdOrderRoutingLine.SetRange("Routing Reference No.", ProdOrderLine."Routing Reference No.");
                                if ProdOrderRoutingLine.FindFirst() then
                                    ItemJnlLine.VALIDATE("Operation No.", ProdOrderRoutingLine."Operation No.");
                            end;
                        end;

                        //MIRAR DE DONDE COGEN LOS DATOS
                        // ItemJnlLine.VALIDATE("Operation No.", Rec."Work Center");


                        ItemJnlLine.VALIDATE(Type, ItemJnlLine.type::"Work Center");
                        Itemjnlline.VALIDATE("No.", Rec."Work Center");

                        HorasDecimal := Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                        ItemJnlLine.VALIDATE("Run Time (Base)", HorasDecimal);


                        ItemJnlLine.Validate(Turno, Rec.Turno);
                        ItemJnlLine.VALIDATE("Order Line No.", 10000);
                    end;

                    ItemJnlline.Insert();
                    //ItemJnlline.Insert;
                end;
                //MARCAR COMO REGISTRADAS LAS HORAS
                Rec.Register := true;
                Rec."Register Date" := Today;
                Rec."User Register" := UserId;
                Rec.Modify();
            until Rec.Next() = 0;

        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", JnlBatchName);
        IF ItemJnlLine.FINDSET THEN BEGIN
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", ItemJnlLine)
        end;

        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", ConfFab."Libro diario Capacidad");
        ItemJnlLine.SetRange("Journal Batch Name", ConfFab."Sección diario Capacidad");
        IF ItemJnlLine.FINDSET THEN BEGIN
            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", ItemJnlLine)
        end;
    end;


    procedure UpdateLineColor()
    var
        LotSerialNoStatus: Record "Lot-/ Serial No. Status";
        ColorCode: Record "Color Code";
    begin
        if Rec.Pending then
            Style := 'Ambiguous'
        else
            Style := 'None';
    end;
}