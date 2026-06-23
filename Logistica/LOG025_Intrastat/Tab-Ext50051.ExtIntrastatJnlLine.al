tableextension 50051 "ExtIntrastatJnlLine" extends "Intrastat Report Line"
{
    fields
    {
        field(50000; "VAT Registration No."; Text[20])
        {
            Caption = 'VAT Registration No.';
            DataClassification = ToBeClassified;
        }
    }
}
