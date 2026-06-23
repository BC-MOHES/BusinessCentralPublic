page 50093 "Ficha Stock"
{

    Caption = 'Ficha Stock';
    PageType = Card;
    SourceTable = "Cabecera Ficha";
    //DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(User; User)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Time; Time)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            group(Líneas)
            {
                part("Lineas Ficha Stock"; "Lineas Ficha Stock")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "No." = FIELD("No.");
                    ApplicationArea = all;
                    Editable = false;

                }
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Generar Stock")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;

                trigger OnAction()
                var
                    InfoLoteAlmacen: Record InfoLoteAlmacen;
                    RecLineaStock: Record "Lineas Ficha Stock";
                    RecItem: Record Item;

                    RecLineasStock: Record "Lineas Ficha Stock";
                    TEXT_001: Label 'The lines have already been generated';
                begin
                    RecLineasStock.Reset();
                    RecLineasStock.SetRange("No.", Rec."No.");
                    if not RecLineasStock.FindFirst() then begin
                        Rec.Date := WorkDate();
                        Rec.Time := Time();
                        InfoLoteAlmacen.Reset();
                        if InfoLoteAlmacen.FindSet() then begin
                            repeat
                                if not RecLineaStock.Get(Rec."No.", InfoLoteAlmacen."Item No.", InfoLoteAlmacen.Location) then begin
                                    RecLineaStock.Init();
                                    RecLineaStock."No." := Rec."No.";
                                    RecLineaStock."Item No." := InfoLoteAlmacen."Item No.";
                                    RecLineaStock.Location := InfoLoteAlmacen.Location;
                                    RecLineaStock.Quantity := InfoLoteAlmacen.Quantity;
                                    if RecItem.Get(InfoLoteAlmacen."Item No.") then begin
                                        RecLineaStock.PMIS := RecItem.PMIS;
                                        RecLineaStock.PMP := RecItem.PMP;
                                    end;
                                    RecLineaStock.Insert();
                                end
                                else begin
                                    RecLineaStock.Quantity += InfoLoteAlmacen.Quantity;
                                    RecLineaStock.Modify();
                                end;
                            until InfoLoteAlmacen.Next() = 0;
                        end;
                    end
                    else
                        Error(TEXT_001);
                end;
            }
        }
    }



    trigger OnNewRecord(BelowxRec: Boolean)
    var
        ConfFabr: Record "Manufacturing Setup";
        NoSeries: Record "No. Series";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
    begin
        Type := Type::Stock;
    end;
}