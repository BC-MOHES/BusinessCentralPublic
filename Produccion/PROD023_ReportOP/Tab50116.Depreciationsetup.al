table 50116 "Depreciation setup"
{
    Caption = 'Depreciation setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Months; Integer)
        {
            Caption = 'Months';
        }
        field(2; Depreciation; Decimal)
        {
            Caption = 'Depreciation';
        }

        field(3; Type; Option)
        {
            Caption = 'Depreciation';
            OptionMembers = "MP","PA";

        }
    }
    keys
    {
        key(PK; Months, Type)
        {
            Clustered = true;
        }
    }
}
