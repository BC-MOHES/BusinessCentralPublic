tableextension 50044 "ExtWarehouseSetup" extends "Warehouse Setup"
{
    fields
    {
        //+Q17183 FR
        field(50000; "Default Sampling Rules"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Sampling Rules';
            TableRelation = "Sampling Rules".Code;
        }
        //-Q17183 FR
    }
}