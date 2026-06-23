tableextension 50013 "ExtSalespersonPurchaser" extends "Salesperson/Purchaser"
{
    fields
    {
        //+Q17181 FIN005
        field(50000; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
        }
        field(50012; "Filter Salesperson Code"; Code[40])
        {
            Caption = '';
            DataClassification = ToBeClassified;
        }
        //-Q17181 FIN005
    }
}
