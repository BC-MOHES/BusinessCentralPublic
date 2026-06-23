report 50172 "Arreglar Document Texts"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Arreglar Document Texts';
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
        DocumentTexts: Record "Document Texts";
    begin

        DocumentTexts.SetRange(Type, DocumentTexts.Type::Document);
        DocumentTexts.SetRange("Document Type", 'Factura venta');
        if DocumentTexts.FindSet() then begin
            repeat
                DocumentTexts."ZY Line Position" := DocumentTexts.Line / 10000;
                DocumentTexts.Modify();
            until DocumentTexts.Next() = 0;
        end;

    end;
}