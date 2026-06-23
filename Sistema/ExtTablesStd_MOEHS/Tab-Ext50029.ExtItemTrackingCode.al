tableextension 50029 "ExtItemTrackingCode" extends "Item Tracking Code"
{
    fields
    {
        field(50000; "Estado inicial"; Code[20])
        {
            TableRelation = "Lot-/ Serial No. Status";
            Caption = 'Initial Status';
            DataClassification = ToBeClassified;

        }
    }
}