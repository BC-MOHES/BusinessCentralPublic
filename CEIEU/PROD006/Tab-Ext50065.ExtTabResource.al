/// <summary>
/// TableExtension ExtTabResource (ID 50065) extends Record Resource.
/// XGG - 15/03/24
/// </summary>
tableextension 50065 ExtTabResource extends Resource
{
    fields
    {
        field(50000; "Hours day"; Decimal)
        {
            Caption = 'Hours day';
            DataClassification = ToBeClassified;
        }
        field(50010; SubType; Option)
        {
            Caption = 'SubType';
            OptionMembers = ,Warehouse,Manufacturing,Maintenance,Laboratory;
            DataClassification = ToBeClassified;
        }
    }
}
