//-->INC0000228
pageextension 50187 "ExtTariffNumbers" extends "Tariff Numbers"
{
    layout
    {

    }

    actions
    {
        addlast(processing)
        {
            action("Copiar Cod. arancelario entre empresas")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Copy tariff code between companies';
                Ellipsis = true;
                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction();
                begin
                    CopyCodArancelarioIntercompany;
                end;


            }
        }
    }

    local procedure CopyCodArancelarioIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        TraspasoCodArancelarioTodasEmpresas("No.");
        //MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;


    local procedure TraspasoCodArancelarioTodasEmpresas(g_NoCodArancelario: Code[20])
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: Label 'Tariff code %1 has been copied to companies: %2';
        CodArancelario: Record "Tariff Number";
        CodArancelarioRec: Record "Tariff Number";

    begin

        CurrPage.SetSelectionFilter(CodArancelarioRec);
        CodArancelarioRec.SetRange("No.", g_NoCodArancelario);
        if CodArancelarioRec.FindFirst() then begin
            if Company.FindSet() then begin
                repeat
                    CodArancelario.Reset();
                    CodArancelario.ChangeCompany(Company.Name);
                    CodArancelario.SetRange("No.", g_NoCodArancelario);
                    if CodArancelario.IsEmpty then begin
                        CodArancelario.Init();
                        CodArancelario.Copy(CodArancelarioRec);
                        CodArancelario.Insert();
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end;
                until Company.Next() = 0;
            end;
        end;
        Message(Text001, g_NoCodArancelario, TextEmpresas);

    end;
}
//<--INC0000228