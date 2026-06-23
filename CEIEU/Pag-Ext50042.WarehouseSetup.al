pageextension 50042 "Warehouse Setup" extends "Warehouse Setup"
{
    layout
    {
        addlast(General)
        {
            //+Q17183 FR
            field("Default Sampling Rules"; Rec."Default Sampling Rules")
            {
                ApplicationArea = All;
            }
            //-Q17183 FR
        }
    }
}