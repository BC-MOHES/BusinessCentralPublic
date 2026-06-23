page 50326 "Frases Ecologia"
{
    Caption = 'H and P Phrases';
    PageType = List;
    SourceTable = FrasesEcologia;
    UsageCategory = Lists;
    DataCaptionFields = Code;
    CardPageId = "Frases Ecologia Card";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Country; Country)
                {
                    ApplicationArea = All;
                }
                field(Phrase; Phrase)
                {
                    ApplicationArea = All;
                }
                field(Head; Head)
                {
                    ApplicationArea = All;
                }
                field("Head Phrase"; "Head Phrase")
                {
                    ApplicationArea = All;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}