tableextension 50019 "Ext_Country/Region" extends "Country/Region"
{
    fields
    {
        field(50020; "Receivable bank"; Code[20])
        {
            Caption = 'Receivable bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }
        field(50030; "Invoice Mention"; Boolean)
        {
            Caption = 'Invoice Mention';
            DataClassification = ToBeClassified;
        }
    }
}
