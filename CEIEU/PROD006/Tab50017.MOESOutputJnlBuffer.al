//Q17191 - PROD006
table 50017 "MOES_Output Jnl. Buffer"
{
    DataClassification = ToBeClassified;
    Caption = 'Output Jnl. Buffer';
    Datapercompany = true;

    fields
    {
        field(1; "Operator No."; Code[20])
        {
            Caption = 'Operator No.';
            DataClassification = ToBeClassified;
            TableRelation = "Machine Center";
        }
        field(2; "Production Order No."; Code[20])
        {
            Caption = 'Procduction Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production Order"."No." WHERE(Status = CONST(Released));
            trigger OnValidate()
            var
                ProductionOrder: Record "Production Order";
                ProdOrderLine: Record "Prod. Order Line";
            begin
                if "Production Order No." = '' then begin
                    "Operation No." := '';
                    "Routing No." := '';
                    "Routing Reference No." := 0;
                end else begin
                    ProductionOrder.Reset;
                    ProductionOrder.SetRange(Status, ProductionOrder.Status::Released);
                    ProductionOrder.setrange("No.", "Production Order No.");
                    if ProductionOrder.FindFirst() then begin
                        ProductionOrder.TestField("Source Type", ProductionOrder."Source Type"::Item);
                        ProdOrderLine.SetFilterByReleasedOrderNo("Production Order No.");
                        ProdOrderLine.SetRange("Item No.", ProductionOrder."Source No.");
                        if ProdOrderLine.FindFirst then begin
                            "Routing No." := ProdOrderLine."Routing No.";
                            "Routing Reference No." := ProdOrderLine."Routing Reference No."
                        end;
                    end;

                end;

            end;
        }
        field(3; "Operation No."; Code[20])
        {
            Caption = 'Operation No.';
            DataClassification = ToBeClassified;
            TableRelation = "Prod. Order Routing Line"."Operation No." WHERE(Status = CONST(Released),
                                                                            "Prod. Order No." = FIELD("Production Order No."),
                                                                            "Routing No." = FIELD("Routing No."),
                                                                            "Routing Reference No." = FIELD("Routing Reference No."));
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(5; "Hours Qty."; Decimal)
        {
            Caption = 'Hours Qty.';
            DataClassification = ToBeClassified;
        }
        field(6; "Routing No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Routing Reference No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Stop No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Stop No.';
            TableRelation = Stop.Code;
        }
        field(9; "Work Group"; Enum NewWorkGroup)
        {
            DataClassification = CustomerContent;
            Caption = 'Work Group';
        }
    }

    keys
    {
        key(PK; "Operator No.", "Production Order No.", "Operation No.", "Posting Date")
        {
            Clustered = true;
        }
    }
    var
        ItemJnlLine: Record "Item Journal Line";

    procedure CreateJournal(MOESOutputJnlBuffer: Record "MOES_Output Jnl. Buffer"; JnlTemplateName: Code[10]; JnlBatchName: Code[10])
    var
        LineNo: Integer;
        ProductionOrder: Record "Production Order";
    begin
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", JnlBatchName);
        if not ItemJnlLine.IsEmpty then
            ItemJnlLine.DeleteAll();
        MOESOutputJnlBuffer.Reset();
        if MOESOutputJnlBuffer.FindSet() then
            repeat
                if "Operator No." <> '' then begin
                    LineNo += 10000;
                    ItemJnlLine.Init;
                    ItemJnlLine."Journal Template Name" := JnlTemplateName;
                    ItemJnlLine."Journal Batch Name" := JnlBatchName;
                    ItemJnlLine."Line No." := LineNo;
                    ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Output;
                    ItemJnlLine.VALIDATE("Posting Date", MOESOutputJnlBuffer."Posting Date");
                    itemjnlline.VALIDATE("Order Type", ItemJnlLine."Order Type"::Production);
                    ItemJnlLine."Prod. Order No." := MOESOutputJnlBuffer."Production Order No.";
                    ItemJnlLine.VALIDATE("Order No.", MOESOutputJnlBuffer."Production Order No.");
                    ItemJnlLine.Validate("Routing No.", MOESOutputJnlBuffer."Routing No.");
                    ItemJnlLine.Validate("Routing Reference No.", MOESOutputJnlBuffer."Routing Reference No.");

                    ProductionOrder.Reset();
                    ProductionOrder.SetRange("No.", MOESOutputJnlBuffer."Production Order No.");
                    if ProductionOrder.FindFirst() then
                        ItemJnlLine.Validate("Item No.", ProductionOrder."Source No.");

                    ItemJnlLine.VALIDATE("Operation No.", MOESOutputJnlBuffer."Operation No.");
                    ItemJnlLine.VALIDATE(Type, ItemJnlLine.type::"Machine Center");
                    Itemjnlline.VALIDATE("No.", MOESOutputJnlBuffer."Operator No.");
                    if MOESOutputJnlBuffer."Production Order No." = '' then begin
                        ItemJnlLine.Validate("Document No.", 'PARO');
                        ItemJnlLine.Validate("Stop Code", MOESOutputJnlBuffer."Stop No.");
                        ItemJnlLine.Validate("Stop Time", MOESOutputJnlBuffer."Hours Qty.");
                    end else
                        ItemJnlLine.VALIDATE("Run Time", MOESOutputJnlBuffer."Hours Qty.");
                    ItemJnlLine.Validate("Work Group", MOESOutputJnlBuffer."Work Group");
                    ItemJnlline.Insert(true);
                    //ItemJnlline.Insert;
                end;
            until MOESOutputJnlBuffer.Next() = 0;
    end;

    procedure PostingJournal(JnlTemplateName: Code[10]; JnlBatchName: Code[10])
    var
        ItemJnlPost: Codeunit "Item Jnl.-Post";
    begin
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", JnlBatchName);
        if ItemJnlLine.FindFirst() then
            ItemJnlPost.Run(ItemJnlLine);
    end;
}