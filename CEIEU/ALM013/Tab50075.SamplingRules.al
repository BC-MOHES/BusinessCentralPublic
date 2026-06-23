table 50075 "Sampling Rules"
{
    //Q17183 FR
    DataClassification = CustomerContent;
    Caption = 'Sampling Rules';
    LookupPageId = "Sampling Rules List";
    DrillDownPageId = "Sampling Rules List";

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        //ALM016 -
        field(3; SinglePackage; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Single Package';

            trigger OnValidate()
            var
                SamplingRules: Record "Sampling Rules";
                Err001: Label 'There cannot be more than one rule configured as single';
            begin
                if Rec.SinglePackage = true then begin
                    SamplingRules.Reset();
                    if SamplingRules.FindSet() then
                        repeat
                            if SamplingRules.SinglePackage = true then
                                Error(Err001);
                        until SamplingRules.Next() = 0;
                end;
            end;
        }
        field(4; Standard; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard';

            trigger OnValidate()
            var
                SamplingRules: Record "Sampling Rules";
                Err001: Label 'There cannot be more than one rule configured as standard';
            begin
                if Rec.Standard = true then begin
                    SamplingRules.Reset();
                    if SamplingRules.FindSet() then
                        repeat
                            if SamplingRules.Standard = true then
                                Error(Err001);
                        until SamplingRules.Next() = 0;
                end;
            end;
        }
        field(5; TotalPackage; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Package';
            trigger OnValidate()
            var
                SamplingRules: Record "Sampling Rules";
                Err001: Label 'There cannot be more than one rule configured as Total';
            begin
                if Rec.TotalPackage = true then begin
                    SamplingRules.Reset();
                    if SamplingRules.FindSet() then
                        repeat
                            if SamplingRules.TotalPackage = true then
                                Error(Err001);
                        until SamplingRules.Next() = 0;
                end;
            end;
        }
        //ALM016 +

        field(6; SamplingRule; Option)
        {
            Caption = 'Sampling Rule';
            DataClassification = ToBeClassified;
            OptionMembers = " ","n+1","n","x","1";
        }
        field(7; PackagesQC; Option)
        {
            Caption = 'Packages delivered to QC';
            DataClassification = ToBeClassified;
            OptionMembers = " ","n+1","n","1","x";
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
            Enabled = true;
        }
    }

}