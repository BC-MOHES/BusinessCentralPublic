pageextension 50007 "ExtCustomerCard" extends "Customer Card"
{
    layout
    {
        //-NORRIQ BENECHIM
        modify("Search Name")
        {
            Visible = true;
        }
        //+NORRIQ BENECHIM

        addafter("Not in AEAT")
        {
            field("Area Manager"; "Area Manager")
            {

            }
        }

        addafter(Name)
        {
            field("Extended Name"; "Extended Name")
            {
                ApplicationArea = All;
            }
            field("CRM Contact Code"; "CRM Contact Code")
            {
                ApplicationArea = All;
            }
            field("Receivable bank"; "Receivable bank")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(Intercompany; Intercompany)
            {
                ApplicationArea = All;
            }
        }


        addafter(Shipping)
        {
            group("MOEHS Multiempresa")
            {
                field("Moehs BCN"; "Moehs BCN")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Cantabra"; "Moehs Cantabra")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Catalana"; "Moehs Catalana")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Coprima; Coprima)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Benechim; Benechim)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Malta"; "Moehs Malta")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Ibérica, S.L."; "Moehs Ibérica, S.L.")
                {
                    ApplicationArea = Basic, Suite;
                }




            }
        }
        addafter("Blocked")
        {
            field("Bloqueado Lanzar"; "Bloqueado Lanzar")
            {
                ApplicationArea = All;
            }
        }
        addlast("Address & Contact")
        {
            //+Q15942 FR
            field("Shipping E-mail"; "Shipping E-mail")
            {
                ApplicationArea = All;
            }
            //-Q15942 FR
        }
        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("Salesperson 2 Code"; "2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("Salesperson 3 Code"; "3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        addlast(Shipping)
        {
            field("Logistics Request Inside"; "Logistics Request Inside")
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            field("Logistics Request"; "Logistics Request")
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            //-->INTERNA010
            field(LogMark; LogMark)
            {
                ApplicationArea = All;
            }
            //<--INTERNA010
        }
    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast("&Customer")
        {

            group(IntercompanyActions)
            {
                action(CopiarClienteIntercompany)
                {
                    Caption = 'Copy Client between Companies';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    trigger OnAction();
                    begin
                        CopyClienteIntercompany;
                    end;

                }
                action(CopiarBloqueoIntercompany)
                {
                    Caption = 'Copy Blocked between Companies';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    trigger OnAction();
                    begin
                        CopyBloqueadoIntercompany;
                    end;

                }
                action("Comisiones Clientes")
                {
                    Caption = 'Client Commissions';
                    Image = CustomerSalutation;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    var
                        PageComisiones: Page "Commissions Customer/Item";
                    begin
                        PageComisiones.SetFilter(true, Rec."No.");
                        PageComisiones.RunModal();
                    end;
                }
            }

        }

    }

    var
        VisibleAdmin: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        ManufSetup.Get();
        if UserSetup.get(UserId) then begin
            UserSetup.CalcFields(Departamento);
            if UserSetup.Departamento = ManufSetup."Admin Group" then
                VisibleAdmin := true
            else
                VisibleAdmin := false;
        end;

    end;

    local procedure CopyClienteIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetCustomer("No.");
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;

    local procedure CopyBloqueadoIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetCustomer("No.");
        Companies.SetBloqueado();
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;
}
