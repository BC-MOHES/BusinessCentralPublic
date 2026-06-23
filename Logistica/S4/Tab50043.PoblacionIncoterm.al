table 50043 "Población Incoterm"
{
    Caption = 'Población Incoterm';
    DataClassification = ToBeClassified;
    LookupPageId = "Población Incoterm";

    fields
    {
        field(1; "City Code"; Code[10])
        {
            Caption = 'City Code';
            DataClassification = ToBeClassified;
            trigger OnLookup()
            var
                PostCodeRec: Record "Post Code";
                PostCodeRec2: Record "Post Code";
            begin
                PostCodeRec.SETFILTER(Code, "City Code");
                IF NOT PostCodeRec.FINDFIRST THEN
                    EXIT;
                PostCodeRec2.COPY(PostCodeRec);
                //IF (PostCodeRec2.NEXT = 1) THEN
                IF PAGE.RUNMODAL(PAGE::"Post Codes", PostCodeRec, PostCodeRec.Code) <> ACTION::LookupOK THEN
                    EXIT;
                "City Code" := PostCodeRec.Code;
                Description := PostCodeRec.City;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "City Code")
        {
            Clustered = true;
        }
    }

}
