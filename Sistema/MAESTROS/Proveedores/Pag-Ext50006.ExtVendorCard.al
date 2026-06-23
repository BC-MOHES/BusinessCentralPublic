pageextension 50006 "ExtVendorCard" extends "Vendor Card"
{
    layout
    {
        addafter(Receiving)
        {
            group("MOEHS Multiempresa")
            {
                field("Moehs BCN"; "Moehs BCN")
                {

                }
                field("Moehs Cantabra"; "Moehs Cantabra")
                {

                }
                field("Moehs Catalana"; "Moehs Catalana")
                {

                }
                field(Coprima; Coprima)
                {

                }
                field(Benechim; Benechim)
                {

                }
                field("Moehs Malta"; "Moehs Malta")
                {

                }
                field("Moehs Ibérica, S.L."; "Moehs Ibérica, S.L.")
                {
                    ApplicationArea = Basic, Suite;
                }

            }

        }
        addlast(General)
        {
            //+Q17181 FIN005
            field("Setoff provision commission"; Rec."Offset provision commission")
            {
                ApplicationArea = All;
            }
            field("Commission expense account"; Rec."Commission expense account")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        addafter("Preferred Bank Account Code")
        {
            field(IBAN; IBAN)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }

    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast("Ven&dor")
        {
            group(Intercompany)
            {
                action(CopiarProveedorIntercompany)
                {
                    Caption = 'Copy Supplier between Companies';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    trigger OnAction();
                    begin
                        CopyVendorIntercompany;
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

    local procedure CopyVendorIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetVendor("No.");
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;

    local procedure CopyBloqueadoIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetVendor("No.");
        Companies.SetBloqueado();
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;
}
