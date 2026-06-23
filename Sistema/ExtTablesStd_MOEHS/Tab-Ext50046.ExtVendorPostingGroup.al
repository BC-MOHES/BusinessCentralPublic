tableextension 50046 "ExtVendorPostingGroup" extends "Vendor Posting Group"
{
    fields
    {

        field(8000; "Commissions Acc."; Code[20])
        {
            Caption = 'Comissions Acc.';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }


    }
}