report 50169 "Arreglar NIF"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Arreglar NIF';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {


    }

    labels
    {
    }

    trigger OnPostReport()
    begin

        MESSAGE('Proceso finalizado');
    end;

    trigger OnPreReport()
    begin
        ImportarDatos;
    end;


    local procedure ImportarDatos()
    var
        Vendor: Record Vendor;
        Customer: Record Customer;
        NewStr: Text;


    begin



        Customer.RESET;
        Customer.SetFilter("Country/Region Code", '<>%1', '');
        IF Customer.FindFirst() then begin
            repeat
                if Customer."Country/Region Code" <> 'ES' THEN begin
                    IF Customer."VAT Registration No." <> '' then begin
                        Customer."VAT Registration No." := COPYSTR(Customer."VAT Registration No.", 5);
                        Customer.Modify();
                    end;
                end;
            until Customer.next = 0;
        end;

        Vendor.RESET;
        Vendor.SetFilter("Country/Region Code", '<>%1', '');
        IF Vendor.FindFirst() then begin
            repeat
                if Vendor."Country/Region Code" <> 'ES' THEN begin
                    IF Vendor."VAT Registration No." <> '' then begin
                        if StrLen(Vendor."Country/Region Code" + Vendor."VAT Registration No.") < 21 then begin
                            Vendor."VAT Registration No." := COPYSTR(Vendor."VAT Registration No.", 5);
                            Vendor.modify;
                        end;
                    end;
                end;
            until vendor.next = 0;
        end;

    end;
}