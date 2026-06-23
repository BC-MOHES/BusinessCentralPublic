tableextension 50000 ExtConfVentas extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "PrePacking Nos."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50005; FSCH; Decimal)
        {
            Caption = 'FSCH';
            DataClassification = ToBeClassified;
        }
        field(50006; ADR; Decimal)
        {
            Caption = 'ADR';
            DataClassification = ToBeClassified;
        }
        //+Q15942 FR
        field(50007; "Shipping Document Category"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Document Ranking';
            TableRelation = "CDC Document Category".Code;
        }
        //-Q15942 FR
        //ALM019 -
        field(50008; "Specification Nos."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        //ALM019 +
    }


}