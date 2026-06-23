tableextension 50020 "ExtShipment Method" extends "Shipment Method"
{
    fields
    {
        field(50000; "% Insurance"; Decimal)
        {
            Caption = '% Insurance';
            DataClassification = ToBeClassified;
        }
        field(50001; "CHUBB Mention"; Text[50])
        {
            Caption = 'CHUBB Mention';
            DataClassification = ToBeClassified;
        }
        field(50002; "Freight calculation"; Boolean)
        {
            Caption = 'Freight calculation';
            DataClassification = ToBeClassified;
        }
    }
}
