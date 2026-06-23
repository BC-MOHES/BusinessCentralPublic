/// <summary>
/// Table Delivery Specifications Lines (ID 50080).
/// </summary>
table 50080 "Delivery Specifications Lines"
{
    Caption = 'Delivery Specifications Lines';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Spec N."; Code[10])
        {
            Caption = 'Spec N.';
            DataClassification = ToBeClassified;
        }
        field(20; "Line N"; Integer)
        {
            Caption = 'Line N';
            DataClassification = ToBeClassified;
        }
        field(30; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = ,"Label","Text","Alert","Message";
            DataClassification = ToBeClassified;
        }
        field(40; "Show in"; Option)
        {
            Caption = 'Show in';
            OptionMembers = ,Screeen,Printer,Both;
            DataClassification = ToBeClassified;
        }
        field(50; "Specification Text"; Text[250])
        {
            Caption = 'Specification Text';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Spec N.")
        {
            Clustered = true;
        }
    }

}
