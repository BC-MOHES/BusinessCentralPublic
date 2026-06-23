/// <summary>
/// Page DestroyPAPIAPROB Order Subform (ID 50274).
/// </summary>
page 50274 "DestroyPAPIAPROB Order Subform"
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
                    ApplicationArea = all;

                    trigger OnValidate()
                    var
                        CabeceraOrdenDestruccion: Record "Maintenance Order";
                    begin
                        CurrPage.SaveRecord();

                        //COMPROBAR QUE SI ES DE QC PONER ALMACÉN LABOR POR DEFECTO Y NO EDITABLE
                        CabeceraOrdenDestruccion.Reset();
                    end;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = all;
                }
                field(Description; Description)
                {
                    ApplicationArea = all;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = all;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CabeceraOM: Record "Maintenance Order";
                        Location: Record Location;
                    begin
                        CabeceraOM.Reset();
                        Location.Reset();
                        if CabeceraOM.Get(CabeceraOM."Document Type"::"Maint. Order", Rec."Document No.") then begin
                            if CabeceraOM."Order Description 2" = 'QC' then begin
                                Location.SetRange(Code, 'LABOR');
                            end;
                            if PAGE.RunModal(0, Location) = ACTION::LookupOK then begin
                                Rec.Validate("Location Code", Location.Code);
                                Rec.Modify();
                            end;
                        end;
                    end;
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

