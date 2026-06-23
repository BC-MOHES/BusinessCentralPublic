tableextension 50033 "ExtGen. Journal Line" extends "Gen. Journal Line"
{
    fields
    {
        field(50020; "Receivable Bank"; Code[20])
        {
            Caption = 'Receivable Bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }
    }
}
