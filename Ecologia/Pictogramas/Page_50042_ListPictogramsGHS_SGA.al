page 50042 "List Pictograms GHS/SGA"
{
    ApplicationArea = All;
    Caption = 'List Pictograms GHS/SGA';
    PageType = List;
    SourceTable = "Pictogramas GHS/SGA";
    UsageCategory = Documents;
    DataCaptionFields = Cod;
    CardPageId = "Card Pictograms GHS/SGA";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Cod; Cod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Code';
                }

                field(Description; Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Description';
                }

                field(Image; Image)
                {
                    ApplicationArea = All;
                    ToolTip = 'Secifies the Image';
                }

                field(Phrase; Phrase)
                {
                    ApplicationArea = All;
                    ToolTip = 'Secifies the Phrase';
                    MultiLine = true;
                }

                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Secifies the Creation Date';
                }

                field("Modification Date"; "Modification Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Secifies the Modification Date';
                }
                field("Last User"; "Last User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Secifies the Last User';
                }
            }
        }

        area(FactBoxes)
        {
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                Caption = 'ActionName';
            }
        }
    }

}