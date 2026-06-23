pageextension 50008 "ExtGLAccountCard" extends "G/L Account Card"
{
    layout
    {
        addafter("Cost Accounting")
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
        addlast(General)
        {
            //+Q17729 --> Q15932 FIN006 
            field("Added value"; Rec."Added value")
            {
                ApplicationArea = All;
            }
            //-Q17729 --> Q15932 FIN006 
        }
        //Q18014 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(15), "Source No. Filter" = field("No.");
            }
        }
        //Q18014 +        

    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast("A&ccount")
        {
            group(Intercompany)
            {
                action(CopiarCuentaIntercompany)
                {
                    Caption = 'Copy Account between Companies';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    trigger OnAction();
                    begin
                        CopyCuentaIntercompany;
                    end;
                }
            }
        }
    }

    local procedure CopyCuentaIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        GLAccount: Record 15;
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetGLAccount("No.");
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;

    END;
}
