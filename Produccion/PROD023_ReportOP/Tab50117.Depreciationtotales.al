table 50117 "Depreciation totales"
{
    Caption = 'Depreciation totales';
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
        field(4; Dec1; Decimal)
        {

        }
        field(5; Dec2; Decimal)
        {

        }
        field(6; Dec3; Decimal)
        {

        }
        field(7; TextoDepreciation; Text[2046])
        {

        }

    }
    keys
    {
        key(PK; Type, Months)
        {
            Clustered = true;
        }
    }
}
