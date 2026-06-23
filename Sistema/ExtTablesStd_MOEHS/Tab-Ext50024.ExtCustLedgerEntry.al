tableextension 50024 "ExtCust. Ledger Entry" extends "Cust. Ledger Entry"
{
    fields
    {
        field(50001; "Payment Terms Code2"; Code[10])
        {
            Caption = 'Payment Terms Code 2';
            DataClassification = ToBeClassified;
        }
        field(50020; "Receivable Bank"; Code[20])
        {
            Caption = 'Receivable Bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }
    }
}
