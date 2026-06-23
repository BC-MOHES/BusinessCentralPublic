/// <summary>
/// TableExtension ExtItemVendor (ID 50007) extends Record item vendor.
/// </summary>
tableextension 50007 "ExtItemVendor" extends "item vendor"
{
    fields
    {
        field(50000; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = "Manufacturer Moehs";
        }
        field(50001; "Manufacturer Name"; Text[50])
        {
            Caption = 'Manufacturer Name';
            DataClassification = ToBeClassified;
            Editable = FALSE;
        }
        field(50002; "Vendor Name"; Text[50])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
        }
        field(50005; "Manufacturer Status"; Option)
        {
            Caption = 'Manufacturer Estado';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Approved Manufacturer","In Homologation",Locked,Rejected,"R&D Samples";
        }
        //+Q17183 FR
        field(50006; "Sampling Rules Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sampling Rules Code';
            TableRelation = "Sampling Rules".Code;
            Editable = true;
        }
        //-Q17183 FR
        field(50010; "Max. Quantity"; Decimal)
        {
            Caption = 'Max. Quantity';
            DataClassification = ToBeClassified;
        }
        field(50020; Approved; Boolean)
        {
            Caption = 'Approved';
            DataClassification = ToBeClassified;
        }

    }

}
