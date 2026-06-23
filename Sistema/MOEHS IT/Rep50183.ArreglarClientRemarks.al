report 50183 "Arreglar Client Remarks"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Arreglar Client Remarks';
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

        SalesHeader: Record "Sales Header";
        ReqFactbox: Record "Editar factbox requerimientos";
    begin
        SalesHeader.Reset();
        SalesHeader.SetFilter("Client Remarks", '<>%1', '');
        if SalesHeader.FindSet() then begin
            repeat
                ReqFactbox.Reset();
                ReqFactbox.SetRange("No.", SalesHeader."No.");
                if ReqFactbox.FindFirst() then begin
                    ReqFactbox."Client Remarks" := SalesHeader."Client Remarks";
                    ReqFactbox.Modify();
                end;
            until SalesHeader.Next() = 0
        end;
    end;
}