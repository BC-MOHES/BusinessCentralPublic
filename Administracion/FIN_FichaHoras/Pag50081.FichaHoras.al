page 50081 "Ficha Horas"
{

    Caption = 'Ficha Horas';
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
                part("Lineas Ficha Horas"; "Lineas Ficha Horas")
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
            action("Generar Horas")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;

                trigger OnAction()
                var
                    RecItem: Record Item;

                    CapacityLedger: Record "Capacity Ledger Entry";
                    RecLineasHoras: Record "Lineas Ficha Horas";
                    ProductionOrder: Record "Production Order";

                    RecLineasFichaHoras: Record "Lineas Ficha Horas";
                begin
                    RecLineasFichaHoras.Reset();
                    RecLineasFichaHoras.SetRange("No.", Rec."No.");
                    if not RecLineasFichaHoras.FindFirst() then begin
                        Rec.Date := WorkDate();
                        Rec.Time := Time();
                        CapacityLedger.Reset();
                        CapacityLedger.SetFilter("Run Time", '>%1', 0);
                        if CapacityLedger.FindSet() then begin
                            repeat
                                if not RecLineasHoras.Get(Rec."No.", CapacityLedger."Document No.") then begin
                                    RecLineasHoras.Init();
                                    RecLineasHoras."No." := Rec."No.";
                                    RecLineasHoras."OP No." := CapacityLedger."Document No.";
                                    RecLineasHoras."Item No." := CapacityLedger."Item No.";
                                    if RecItem.Get(CapacityLedger."Item No.") then begin
                                        RecLineasHoras."Item Description" := RecItem.Description;
                                    end;
                                    ProductionOrder.Reset();
                                    ProductionOrder.SetRange("No.", CapacityLedger."Document No.");
                                    if ProductionOrder.FindFirst() then begin
                                        RecLineasHoras."Lot No." := ProductionOrder."Lot No.";
                                    end;
                                    RecLineasHoras.Hours := CapacityLedger."Run Time";
                                    RecLineasHoras.Insert();
                                end
                                else begin
                                    RecLineasHoras.Hours += CapacityLedger."Run Time";
                                    RecLineasHoras.Modify();
                                end;
                            until CapacityLedger.Next() = 0;
                        end;
                    end
                    else
                        Error('Ya se han generado las líneas de la ficha');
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
        Type := Type::Horas;
    end;
}