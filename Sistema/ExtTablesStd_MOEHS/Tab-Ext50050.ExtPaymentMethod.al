tableextension 50050 "ExtTPaymentMethod" extends "Payment Method"
{
    fields
    {
        field(50000; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            DataClassification = ToBeClassified;
            TableRelation = "Reason Code".Code;
        }
        field(50001; "Carta Crédito"; Boolean)
        {
            Caption = 'Letter of Credit';
            DataClassification = ToBeClassified;
            TableRelation = "Reason Code".Code;
        }




    }
}