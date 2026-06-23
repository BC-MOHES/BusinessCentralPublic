report 50170 "Actualizar NIF Pedidos"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Actualizar NIF Pedidos';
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
    begin

        SalesOrder.Reset();

        SalesOrder.SetFilter("VAT Country/Region Code", '<>%1', '');
        SalesOrder.SetFilter("Document Type", 'Quote | Order');
        IF SalesOrder.FindFirst() then begin
            repeat
                if SalesOrder."VAT Country/Region Code" <> 'ES' THEN begin
                    IF SalesOrder."VAT Registration No." <> '' then begin

                        IF SalesOrder."Ship-to Code" <> '' THEN BEGIN
                            ShipToAddr.GET(SalesOrder."Sell-to Customer No.", SalesOrder."Ship-to Code");
                            IF ShipToAddr."VAT Registration No." <> '' THEN BEGIN
                                SalesOrder."VAT Registration No." := ShipToAddr."VAT Registration No.";
                            END
                            else begin
                                Customer.Reset();
                                GLSetup.GET;
                                IF GLSetup."Bill-to/Sell-to VAT Calc." = GLSetup."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No." THEN
                                    Customer.GET(SalesOrder."Bill-to Customer No.")
                                ELSE
                                    Customer.GET(SalesOrder."Sell-to Customer No.");
                                SalesOrder."VAT Registration No." := Customer."VAT Registration No.";
                            end;
                        end
                        else begin
                            Customer.Reset();
                            GLSetup.GET;
                            IF GLSetup."Bill-to/Sell-to VAT Calc." = GLSetup."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No." THEN
                                Customer.GET(SalesOrder."Bill-to Customer No.")
                            ELSE
                                Customer.GET(SalesOrder."Sell-to Customer No.");
                            SalesOrder."VAT Registration No." := Customer."VAT Registration No.";
                        end;
                        SalesOrder.Modify();
                    end;
                end;
            until SalesOrder.next = 0;
        end;


        // SalesShipmentHeader.Reset();
        // SalesShipmentHeader.SetFilter("VAT Country/Region Code", '<>%1', '');
        // IF SalesShipmentHeader.FindFirst() then begin
        //     repeat
        //         if SalesShipmentHeader."VAT Country/Region Code" <> 'ES' THEN begin
        //             IF SalesShipmentHeader."VAT Registration No." <> '' then begin

        //                 IF SalesShipmentHeader."Ship-to Code" <> '' THEN BEGIN
        //                     ShipToAddr.GET(SalesShipmentHeader."Sell-to Customer No.", SalesShipmentHeader."Ship-to Code");
        //                     IF ShipToAddr."VAT Registration No." <> '' THEN BEGIN
        //                         SalesShipmentHeader."VAT Registration No." := ShipToAddr."VAT Registration No.";
        //                     END;
        //                 end
        //                 else begin
        //                     Customer.Reset();
        //                     GLSetup.GET;
        //                     IF GLSetup."Bill-to/Sell-to VAT Calc." = GLSetup."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No." THEN
        //                         Customer.GET(SalesShipmentHeader."Bill-to Customer No.")
        //                     ELSE
        //                         Customer.GET(SalesShipmentHeader."Sell-to Customer No.");
        //                     SalesShipmentHeader."VAT Registration No." := Customer."VAT Registration No.";
        //                 end;
        //                 SalesShipmentHeader.Modify();
        //             end;
        //         end;
        //     until SalesShipmentHeader.next = 0;
        // end;

    end;
}