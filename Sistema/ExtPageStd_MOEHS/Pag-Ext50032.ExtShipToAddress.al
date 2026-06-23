pageextension 50032 "ExtShipToAddress" extends "Ship-to Address"
{
    layout
    {
        addlast(General)
        {
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
            }
            field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }

            field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
            {
                ApplicationArea = All;
            }


        }

        modify(County)
        {
            ApplicationArea = All;
            Visible = true;
        }

        modify(Control13)
        {
            Visible = true;
        }



    }

    actions
    {
        addfirst(Processing)
        {
            action("Copiar dirección entre empresas")
            {
                Caption = 'Copy Address between Companies';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                Visible = true;
                trigger OnAction();
                begin
                    CopyAddressIntercompany;
                end;
            }
        }
    }


    local procedure CopyAddressIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        TraspasoDireccionTodasEmpresas("Customer No.", Code);
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;

    procedure EliminarDirecciones()
    begin

    end;

    local procedure TraspasoDireccionTodasEmpresas(g_CustomerShip: Code[20]; g_shipAdress: Code[10])
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: Label 'Shipping address %1 from customer %2 has been copied to companies: %3';

    begin

        //ClienteRec.GET(g_CodCustomer);
        DireEnvioRec.get(g_CustomerShip, g_shipAdress);
        //TRASPASAR DIRECCIÓN A TODAS LAS EMPRESAS QUE TENGAN ESE CLIENTE ACTIVO Y QUE NO TENGAN DICHA DIRECCIÓN CREADA
        TextEmpresas := '';
        IF Company.FINDSET then begin
            REPEAT
                Cliente.Reset();
                Cliente.ChangeCompany(Company.Name);
                Cliente.SetRange("No.", g_CustomerShip);
                if Cliente.FindFirst() then begin
                    DirEnvio.Reset();
                    DirEnvio.ChangeCompany(Company.Name);
                    DirEnvio.SetRange("Customer No.", g_CustomerShip);
                    DirEnvio.SetRange(Code, g_shipAdress);
                    if DirEnvio.FindFirst() then
                        DirEnvio.Delete();
                    IF DirEnvio.ISEMPTY THEN begin
                        DirEnvio.INIT;
                        DirEnvio.COPY(DireEnvioRec);
                        DirEnvio.INSERT;
                        TextEmpresas := TextEmpresas + Company.Name + ', ';
                    end;
                end;


            UNTIL Company.NEXT = 0;


        end;
        Message(Text001, g_shipAdress, g_CustomerShip, TextEmpresas);
    end;



}
