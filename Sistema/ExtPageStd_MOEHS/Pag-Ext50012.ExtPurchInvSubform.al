pageextension 50012 ExtPurchInvSubform extends "Purch. Invoice Subform"
{
    layout
    {
        //-NORRIQ BENECHIM
        modify("Gen. Prod. Posting Group")
        {
            Visible = true;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        //+NORRIQ BENECHIM

        addlast(PurchDetailLine)
        {

        }
    }

    actions
    {
        addafter(GetReceiptLines)
        {
            action("Traer líneas residuos")
            {
                ApplicationArea = All;
                Image = PostSendTo;
                Caption = 'Get Waste Lines';

                trigger OnAction()
                var
                    Cod50000: Codeunit 50000;
                begin
                    Cod50000.TraerLineasResiduos(rec."Document No.");
                end;
            }

        }
    }









}
