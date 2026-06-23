page 50327 "Frases Ecologia Card"
{
    Caption = 'Frases Ecologia Card';
    PageType = Card;
    SourceTable = FrasesEcologia;

    layout
    {
        area(content)
        {
            group(General)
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
                    MultiLine = true;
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