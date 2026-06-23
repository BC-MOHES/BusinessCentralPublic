report 50171 "Arreglar contratos"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Arreglar contratos';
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
        SalesOrder: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        ShipToAddr: Record "Ship-to Address";
        GLSetup: Record 98;
        LinContrato: Record "Líneas contrato";
    begin
        LinContrato.Reset();
        if LinContrato.FindSet() then begin
            repeat
                if LinContrato."Location Code" = 'MOEHSOLD' then begin
                    LinContrato."Location Code" := 'MOEHS';
                    LinContrato.Modify();
                end;
            until LinContrato.Next() = 0
        end;
    end;
}