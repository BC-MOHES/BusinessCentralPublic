table 50042 "Area Manager"
{
    Caption = 'Area Manager';
    DataClassification = ToBeClassified;
    DataCaptionFields = Code, Name;
    //DataPerCompany = false;
    LookupPageId = 50086;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }

}
