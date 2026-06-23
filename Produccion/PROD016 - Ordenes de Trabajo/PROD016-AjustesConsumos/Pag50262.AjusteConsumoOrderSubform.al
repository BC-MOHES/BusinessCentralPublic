/// <summary>
/// Page Ajuste Consumo Order Subform (ID 50262).
/// </summary>
page 50262 "Ajuste Consumo Order Subform"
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
            repeater(GruopOne)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("Variant Code"; "Variant Code")
                {
                    // Visible = false;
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
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Item &Tracking Lines")
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    ShortCutKey = 'Shift+Ctrl+I';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ReserverItemJnlLine: Codeunit "Item Jnl. Line-Reserve";
                    begin
                        ItemJnlLine.GET("Journal Template Name", "Journal Batch Name", "Journal Line No.");
                        ReserverItemJnlLine.CallItemTracking(ItemJnlLine, false);
                    end;
                }
            }
        }
    }

    var
        ShortcutDimCode: array[8] of Code[20];
        ItemJnlLine: Record "Item Journal Line";




    local procedure TypeOnAfterValidate()
    begin
        CurrPage.SAVERECORD;
    end;
}

