table 50128 FrasesEcologia
{
    Caption = 'H and P Phrases';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(1; Code; Code[50])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Country; Code[10])
        {
            Caption = 'Country';
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region".Code;
        }
        field(3; Phrase; Text[2048])
        {
            Caption = 'Phrase';
            DataClassification = ToBeClassified;
        }
        field(4; Date; Date)
        {
            Caption = 'Date';
            DataClassification = ToBeClassified;
        }
        field(5; Head; Option)
        {
            Caption = 'Head';
            OptionMembers = "Warning","Danger"," ";
            OptionCaption = 'Warning,Danger, ';
        }
        field(6; "Head Phrase"; Text[2048])
        {
            Caption = 'Head Phrase';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; Code, Country)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        Date := Today;
    end;

    trigger OnModify()
    begin
        Date := Today;
    end;
}