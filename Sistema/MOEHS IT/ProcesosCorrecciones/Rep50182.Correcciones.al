report 50182 "Correcciones"
{
    // 20.11.23 vcatalan: Proceso correcciones.

    Caption = 'Correcciones';
    ProcessingOnly = true;
    Permissions = tabledata "Warehouse Entry" = rm, tabledata "Item Ledger Entry" = rm;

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
        Correccion;
    end;


    local procedure Correccion()
    var
        Vendor: Record Vendor;
        Customer: Record Customer;
        NewStr: Text;
        SalesOrder: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        ShipToAddr: Record "Ship-to Address";
        GLSetup: Record 98;
        LinContrato: Record "Líneas contrato";
        VendorBank: Record "Vendor Bank Account";

        FA: Record "Fixed Asset";
        LibroAmort: Record "FA Depreciation Book";

        InvOverview: Record "Inventory Overview";
        InvOverview2: Record "Inventory Overview";
        movalmacen: record "Warehouse Entry";
        ProductionOrder: record "Production Order";
        movproducto: record "Item Ledger Entry";
        ItemTrackingCode: record "Item Tracking Code";
        selecInformes: record "Report Selections";
        Company: record Company;
        selecInformesCompany: record "Report Selections";
        usersetup: record "User Setup";
        usersetupcompany: record "User Setup";
        usergroup: record "User Group MOEHS";
        usergroupcompany: record "User Group MOEHS";
        ILE: record "Item Ledger Entry";

    begin

        // ILE.reset;
        // ile.setrange("Entry Type", ile."Entry Type"::Transfer);
        // ile.SetRange("Location Code", 'DEVFABR');
        // ILE.SetFilter(Quantity, '>%1', 0);
        // if ile.FindSet() then begin
        //     repeat
        //         ILE.Devolucion := TRUE;
        //         ILE.Modify()
        //     until ile.Next() = 0;
        // end;

        // if CompanyName <> 'BENECHIM, S.R.L.' then
        //     error('Datos iniciales configurados en BENECHIM, S.R.L.');

        // Company.reset;
        // if Company.FindSet() then begin
        //     repeat
        //         if Company.Name <> 'BENECHIM, S.R.L.' then begin
        //             selecInformesCompany.RESET;
        //             selecInformesCompany.CHANGECOMPANY(Company.Name);


        //             selecInformes.reset;
        //             if selecInformes.FindSet() then begin
        //                 repeat
        //                     selecInformesCompany.init;
        //                     selecInformesCompany.Copy(selecInformes);
        //                     if selecInformesCompany.insert then;
        //                 until selecInformes.next = 0;
        //             end;


        //             usergroupcompany.reset;
        //             usergroupcompany.ChangeCompany(Company.Name);
        //             usergroup.reset;
        //             if usergroup.FindSet() then begin
        //                 repeat
        //                     usergroupcompany.init;
        //                     usergroupcompany.Copy(usergroup);
        //                     if usergroupcompany.insert then;
        //                 until usergroup.next = 0;
        //             end;


        //             usersetupcompany.reset;
        //             usersetupCompany.ChangeCompany(Company.Name);

        //             usersetup.reset;
        //             if usersetup.FindSet() then begin
        //                 repeat

        //                     if usersetupcompany.GET(usersetup."User ID") then begin
        //                         usersetupcompany."User Group MOEHS" := usersetup."User Group MOEHS";
        //                         usersetupcompany.Modify();
        //                     end;

        //                 until usersetup.next = 0;
        //             end;


        //         end;
        //     until Company.next = 0;
        // end;

        // ItemTrackingCode.reset;
        // if ItemTrackingCode.FindFirst() then begin
        //     repeat
        //         ItemTrackingCode."Lot Warehouse Tracking" := true;
        //         ItemTrackingCode.modify;
        //     until ItemTrackingCode.next = 0;
        // end;


        // movalmacen.reset;
        // //movalmacen.SetRange("Source Document", movalmacen."Source Document"::"Output Jnl.");
        // IF movalmacen.FindSet() THEN BEGIN
        //     repeat
        //         // ProductionOrder.reset;
        //         // ProductionOrder.SetRange("No.", movalmacen."Source No.");
        //         // if ProductionOrder.FindSet() then begin
        //         //     movalmacen."Lot No." := ProductionOrder."Lot No.";
        //         //     movalmacen.modify;
        //         // end;
        //         movproducto.reset;
        //         movproducto.setrange("Posting Date", movalmacen."Registering Date");
        //         movproducto.setrange("Document No.", movalmacen."Reference No.");
        //         movproducto.setrange("Document Line No.", movalmacen."Source Line No.");
        //         movproducto.SetRange("Item No.", movalmacen."Item No.");
        //         movproducto.SetRange("Variant Code", movalmacen."Variant Code");
        //         if movproducto.FindFirst() then begin
        //             movalmacen."Lot No." := movproducto."Lot No.";
        //             movalmacen.Modify();
        //         end else begin
        //             movproducto.setrange("Document Line No.");
        //             if movproducto.FindFirst() then begin
        //                 movalmacen."Lot No." := movproducto."Lot No.";
        //                 movalmacen.Modify();
        //             end;
        //         end;


        //     until movalmacen.Next() = 0;

        // END;


        //001
        // Vendor.Reset();
        // if Vendor.FindSet() then begin
        //     repeat
        //         VendorBank.reset;
        //         VendorBank.SetRange("Vendor No.", Vendor."No.");
        //         if VendorBank.Count = 1 then begin
        //             VendorBank.FindFirst();
        //             Vendor."Preferred Bank Account Code" := VendorBank.Code;
        //             Vendor.Modify();
        //         end;
        //     until Vendor.Next() = 0
        // end;

        // VendorBank.reset;
        // if VendorBank.FindFirst() then begin
        //     repeat
        //         VendorBank."Use For Electronic Payments" := true;
        //         VendorBank.Modify();
        //     until VendorBank.next = 0;
        // end;

        //002
        // if not confirm('Vas a ejecutar proceso para eliminar bancos proveedor 01. Confirmas?', true) then
        //     error('proceso cancelado.');
        // VendorBank.reset;
        // VendorBank.setrange(Code, '01');
        // VendorBank.DeleteAll(true);

        //003 --> ACTUALIZAR CAMPO FA POSTING GROUP DE ACTIVO FIJO
        // FA.Reset();
        // if FA.FindFirst() then begin
        //     repeat
        //         if LibroAmort.Get(FA."No.", 'CONTABLE') then begin
        //             FA."FA Posting Group" := LibroAmort."FA Posting Group";
        //             FA.Modify();
        //         end;
        //     until FA.Next() = 0;
        // end

        //004 --> CORRECCIONES INVENTORY OVERVIEW (CATNIDAD A 0 Y UBICACIÓN VACÍA SEGÚN TOQUE)
        // InvOverview.Reset();
        // if InvOverview.FindSet() then begin
        //     repeat
        //         InvOverview.CalcFields(Quantity);
        //         if InvOverview.Quantity = 0 then
        //             InvOverview.Delete()
        //         else begin
        //             if InvOverview."Bin Code" = '' then begin
        //                 InvOverview2.Reset();
        //                 InvOverview2.SetRange("Item No.", InvOverview."Item No.");
        //                 InvOverview2.SetRange("Lot No.", InvOverview."Lot No.");
        //                 InvOverview2.SetRange("Variant Code", InvOverview."Variant Code");
        //                 InvOverview2.SetRange("Location Code", InvOverview."Location Code");
        //                 InvOverview2.SetFilter("Bin Code", '<>%1', '');
        //                 if InvOverview2.FindSet() then
        //                     InvOverview.Delete();
        //             end;


        //         end;
        //     until InvOverview.Next() = 0;
        // end;




    end;



}