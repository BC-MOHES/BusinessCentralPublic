tableextension 50062 "ExtPurchaseLineArchive" extends "Purchase Line Archive"
{
    fields
    {
        //-->INTERNA008
        field(50000; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = if (Type = filter(Item)) "Item Vendor"."Manufacturer Code" where("Item No." = field("No."), "Vendor No." = field("Buy-from Vendor No."), "Variant Code" = field("Variant Code"));

        }
        field(50001; "Manufacturer Name"; Text[100])
        {
            Caption = 'Manufacturer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.name where("No." = field("Manufacturer Code")));
        }
        //<--INTERNA008
    }
}