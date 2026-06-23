/// <summary>
/// Page Card Pictograms GHS/SGA (ID 50043).
/// </summary>
page 50043 "Card Pictograms GHS/SGA"
{

    Caption = 'Card Pictograms GHS/SGA';
    PageType = Card;
    SourceTable = "Pictogramas GHS/SGA";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Cod; Rec.Cod)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Image; Rec.Image)
                {
                    ApplicationArea = All;
                }

                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Last User"; Rec."Last User")
                {
                    ApplicationArea = All;
                }
                field("Modification Date"; Rec."Modification Date")
                {
                    ApplicationArea = All;
                }
                group("Phrase Description")
                {
                    Caption = 'Phrase Description';
                    field(WPhrase; WPhrase)
                    {
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        MultiLine = true;
                        ShowCaption = false;
                        ToolTip = 'Specifies the text for this Pictogram.';

                        trigger OnValidate()
                        begin
                            SetWPhrase(WPhrase);
                        end;
                    }
                }


            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        WPhrase := GetWPhrase;
    end;

    var
        WPhrase: Text;

}