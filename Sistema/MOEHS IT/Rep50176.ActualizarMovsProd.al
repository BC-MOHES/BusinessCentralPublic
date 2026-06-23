report 50176 "Actualizar Movs Prod"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Actualizar Movs Prod';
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
        ItemLedgEntry: Record "Item Ledger Entry";
    begin

        ItemLedgEntry.Reset();

        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Consumption);
        if ItemLedgEntry.FindSet() then begin
            repeat
                ItemLedgEntry.Status := '2';
                ItemLedgEntry.Modify();
            until ItemLedgEntry.Next() = 0;
        end;




    end;
}