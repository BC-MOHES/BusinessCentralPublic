tableextension 50056 "ExtCapLedgerEntry" extends "Capacity Ledger Entry"
{
    fields
    {
        field(50000; "Work Group"; Enum NewWorkGroup)
        {
            DataClassification = CustomerContent;
            Caption = 'Work Group';
        }
    }
}