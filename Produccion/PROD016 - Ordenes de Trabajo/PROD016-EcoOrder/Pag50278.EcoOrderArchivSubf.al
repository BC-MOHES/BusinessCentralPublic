/// <summary>
/// Page Eco Order Archiv Subf. (ID 50278).
/// </summary>
page 50278 "Eco Order Archiv Subf."
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Maintenance Order Line";

    layout
    {
        area(content)
        {
            repeater(GroupName)
            {
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        TypeOnAfterValidate;
                    end;
                }
                field("No."; "No.")
                {
                    ApplicationArea = all;
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                field(Description; Description)
                {
                    ApplicationArea = all;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = all;
                }
                field("Bin Code"; "Bin Code")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = all;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                }

            }
        }
    }

    actions
    {
    }


    var

    local procedure TypeOnAfterValidate()
    begin
        CurrPage.SAVERECORD;
    end;
}

