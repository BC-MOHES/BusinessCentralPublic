tableextension 50057 "ExtItemTracingBuffer" extends "Item Tracing Buffer"
{
    fields
    {
        field(50010; "External Lot No."; Code[50])
        {
            Caption = 'External Lot No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Lot No. Information"."External Lot No." where("Lot No." = field("Lot No.")));
        }
    }
}