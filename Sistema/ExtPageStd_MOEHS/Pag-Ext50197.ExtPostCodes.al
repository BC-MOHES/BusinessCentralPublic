pageextension 50197 "ExtPostCodes" extends "Post Codes"
{
    layout
    {

    }

    actions
    {
        addlast(processing)
        {
            action("Copiar CP entre empresas")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Copy CP between companies';
                Ellipsis = true;
                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction();
                begin
                    CopyCPIntercompany;
                end;


            }
        }
    }

    local procedure CopyCPIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        TraspasoCPTodasEmpresas(Code, "Search City");
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;


    local procedure TraspasoCPTodasEmpresas(g_CPCode: Code[20]; g_SearchCity: Code[30])
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: Label 'Zip code %1 from city %2 has been copied to companies: %3';
        PostCode: Record "Post Code";
        PostCodeRec: Record "Post Code";

    begin


        CurrPage.SETSELECTIONFILTER(PostCodeRec);
        PostCodeRec.SetRange(Code, g_CPCode);
        PostCodeRec.SetRange("Search City", g_SearchCity);
        if PostCodeRec.FindFirst() then begin
            IF Company.FINDSET then begin
                REPEAT
                    PostCode.Reset();
                    PostCode.ChangeCompany(Company.Name);
                    PostCode.SetRange(Code, g_CPCode);
                    PostCode.SetRange("Search City", g_SearchCity);
                    if PostCode.IsEmpty then begin
                        PostCode.Init();
                        PostCode.Copy(PostCodeRec);
                        PostCode.Insert();
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end;
                until Company.NEXT = 0;
            end;
        end;
        Message(Text001, g_CPCode, g_SearchCity, TextEmpresas);
    end;
}