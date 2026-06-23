table 50059 "Master Sinchronize"
{
    //Q15936 ALM018
    DataClassification = CustomerContent;
    Caption = 'Master Sinchronize';
    LookupPageId = "Master Sinchronize List";
    DrillDownPageId = "Master Sinchronize List";

    fields
    {
        field(1; "Destination company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination company';
            TableRelation = Company.Name;
        }
        field(2; "Table"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Table';
            OptionMembers = "Vendor","Customer","Posting Group","Country/Region","Currency","Currency Exchange Rate";
            OptionCaption = 'Vendor,Customer,Posting Group,Country/Region,Currency,Currency Exchange Rate';
        }

    }

    keys
    {
        key(PK; "Destination company", "Table")
        {
            Clustered = true;
        }
    }
}