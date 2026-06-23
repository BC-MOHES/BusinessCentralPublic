pageextension 50064 "ExtProductionOrdes" extends "Released Production Orders"
{
    layout
    {
        addlast(Control1)
        {
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
            }
            field("Order Structure Type"; "Order Structure Type")
            {
                ApplicationArea = All;
            }
            field("Fin Horas"; "Fin Horas")
            {
                ApplicationArea = All;
            }
            field("Fin Orden"; "Fin Orden")
            {
                ApplicationArea = All;
            }
            field("Fin Mov"; "Fin Mov")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addlast(reporting)
        {
            action("Listado Consumos OP")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Print;
                Caption = 'OP Consumption List';

                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                    RpOP: Report 50020;
                begin
                    ProdOrder := Rec;
                    CurrPage.SetSelectionFilter(ProdOrder);
                    CLEAR(RpOP);
                    RpOP.SETTABLEVIEW(ProdOrder);
                    RpOP.RUNMODAL;
                end;
            }
        }
    }
}