/// <summary>
/// Page "BancoCobroCliente" (ID 50049).
/// </summary>
page 50049 BancoCobroCliente
{
    Caption = 'Banco de Cobro por Cliente';
    PageType = List;
    SourceTable = "Receivable Bank Account";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Option Type"; Rec."Option Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Option Type field.';
                }
                field("Country/Customer Code"; Rec."Country/Customer Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Country/Customer Code field.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cód. divisa field.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field("Receivable bank"; Rec."Receivable bank")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Receivable bank field.';
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bank Name field.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Copiar banco cobro cliente entre empresas")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Copy bank customer collection between companies';
                Ellipsis = true;
                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction();
                begin
                    CopyBancoIntercompany;
                end;
            }
        }
    }

    local procedure CopyBancoIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Proceso finalizado correctamente';

    begin
        TraspasoBancoTodasEmpresas("Option Type", "Country/Customer Code", "Currency Code");
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;


    local procedure TraspasoBancoTodasEmpresas(g_OptionType: Option; g_CountryCustomer: Code[10]; g_CurrencyCode: Code[10])
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: TextConst ENU = '', ESP = 'Se ha copiado el banco cobro cliente tipo %1, cód. país/región %2 y cód. divisa %3 a las empresas: %4';
        PostCode: Record "Post Code";
        PostCodeRec: Record "Post Code";
        ReceivableBankAccount: Record "Receivable Bank Account";
        ReceivableBankAccountRec: Record "Receivable Bank Account";

    begin


        CurrPage.SETSELECTIONFILTER(ReceivableBankAccountRec);
        ReceivableBankAccountRec.SetRange("Option Type", g_OptionType);
        ReceivableBankAccountRec.SetRange("Country/Customer Code", g_CountryCustomer);
        ReceivableBankAccountRec.SetRange("Currency Code", g_CurrencyCode);
        if ReceivableBankAccountRec.FindFirst() then begin
            IF Company.FINDSET then begin
                REPEAT
                    ReceivableBankAccount.Reset();
                    ReceivableBankAccount.ChangeCompany(Company.Name);
                    ReceivableBankAccount.SetRange("Option Type", g_OptionType);
                    ReceivableBankAccount.SetRange("Country/Customer Code", g_CountryCustomer);
                    ReceivableBankAccount.SetRange("Currency Code", g_CurrencyCode);
                    if ReceivableBankAccount.FindFirst() then begin
                        ReceivableBankAccount.TransferFields(ReceivableBankAccountRec, false);
                        ReceivableBankAccount.Modify();
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end
                    else begin
                        ReceivableBankAccount.Init();
                        ReceivableBankAccount.Copy(ReceivableBankAccountRec);
                        ReceivableBankAccount.Insert();
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end;
                until Company.NEXT = 0;
            end;
        end;
        Message(Text001, g_OptionType, g_CountryCustomer, g_CurrencyCode, TextEmpresas);
    end;



}
