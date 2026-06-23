pageextension 50041 "ExtSalesInvoiceSubform" extends "Sales Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            //+Q17181 FIN005
            field("Salesperson Code"; Rec."Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("% Commission Salesperson"; Rec."% Commission Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 2nd Salesperson"; Rec."% Commission 2nd Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 3rt Salesperson"; Rec."% Commission 3rt Salesperson")
            {
                ApplicationArea = All;
            }
            field("Nº Pedido Invoice"; "Nº Pedido Invoice")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Packing List No. Invoice"; "Packing List No. Invoice")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Importe Seguro (Divisa)"; "Importe Seguro (Divisa)")
            {
                ApplicationArea = All;
            }
            //-NORRIQ BENECHIM
            //-Q17181 FIN005

        }
        modify("Variant Code")
        {
            Visible = true;
        }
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
        moveafter("No."; "Variant Code")

    }

    actions
    {
        addfirst("&Line")
        {
            action("Enviar datos tablas S4")
            {
                ApplicationArea = All;
                Image = PostSendTo;

                trigger OnAction()
                var
                    Cod50003: Codeunit 50003;
                begin
                    Cod50003.ActualizarDesdeLineaFacturaVenta(Rec."Document No.", Rec."Line No.");
                end;
            }
            action("Packing List")
            {
                ApplicationArea = All;
                Image = PickLines;
                trigger OnAction()
                var
                    TCabPackList: Record "Cab. Pre-Packing List";
                    TCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    MOEHS006: Label 'PackingList doesn''t exist';

                begin
                    Rec.CalcFields("Nº Pedido Invoice");
                    Rec.CalcFields("Packing List No. Invoice");
                    IF NOT TCabPackList.GET(0, "Packing List No. Invoice", "Nº Pedido Invoice") THEN
                        ERROR(MOEHS006)
                    ELSE BEGIN
                        CLEAR(TCabPackListPAGE);
                        TCabPackListPAGE.SETTABLEVIEW(TCabPackList);
                        TCabPackListPAGE.SETRECORD(TCabPackList);
                        TCabPackListPAGE.RUN;
                    END;
                end;
            }
        }
    }

}





