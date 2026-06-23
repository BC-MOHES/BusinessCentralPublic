/// <summary>
/// Page Delivery Especifications Lines (ID 50204).
/// </summary>
page 50204 "Delivery Especifications Lines"
{

    Caption = 'Delivery Especifications Lines';
    PageType = ListPart;
    SourceTable = "Delivery Specifications Lines";
    AutoSplitKey = true;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Spec N."; Rec."Spec N.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Line N"; Rec."Line N")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Show in"; Rec."Show in")
                {
                    ApplicationArea = All;
                }
                field("Specification Text"; Rec."Specification Text")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
