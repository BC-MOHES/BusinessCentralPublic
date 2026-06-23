pageextension 50126 ExtFixedAssetGLJournal extends "Fixed Asset G/L Journal"
{
    layout
    {
        modify("Gen. Bus. Posting Group")
        {
            ApplicationArea = All;
            Visible = true;
        }
        modify("Gen. Prod. Posting Group")
        {
            ApplicationArea = All;
            Visible = true;
        }
    }
}