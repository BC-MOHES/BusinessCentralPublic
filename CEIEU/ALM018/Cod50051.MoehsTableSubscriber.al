codeunit 50051 "Moehs Table Subscriber"
{
    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterInsertEvent', '', false, false)]
    local procedure Vendor_OnAfterInsertEvent(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        VendorDestination: Record Vendor;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Vendor);
            if MasterSinchronize.FindSet() then begin
                repeat
                    VendorDestination.Reset();
                    VendorDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if VendorDestination.Get(Rec."No.") then begin
                        VendorDestination.TransferFields(Rec, false);
                        VendorDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        VendorDestination.Copy(Rec);
                        VendorDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;

        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterModifyEvent', '', false, false)]
    local procedure Vendor_OnAfterModifyEvent(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        VendorDestination: Record Vendor;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Vendor);
            if MasterSinchronize.FindSet() then begin
                repeat
                    VendorDestination.Reset();
                    VendorDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if VendorDestination.Get(Rec."No.") then begin
                        VendorDestination.TransferFields(Rec, false);
                        VendorDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        VendorDestination.Copy(Rec);
                        VendorDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Vendor", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure Vendor_OnBeforeDeleteEvent(var Rec: Record "Vendor"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        VendorDestination: Record Vendor;
        Empresas: Text;
        Text001: Label 'The register has been removed from the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Vendor");
            if MasterSinchronize.FindSet() then begin
                repeat
                    VendorDestination.Reset();
                    VendorDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if VendorDestination.Get(Rec."No.") then begin
                        VendorDestination.Delete();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure Customer_OnAfterInsertEvent(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CustomerDestination: Record Customer;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Customer);
            if MasterSinchronize.FindSet() then begin
                repeat
                    CustomerDestination.Reset();
                    CustomerDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CustomerDestination.Get(Rec."No.") then begin
                        CustomerDestination.TransferFields(Rec, false);
                        CustomerDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CustomerDestination.Copy(Rec);
                        CustomerDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterModifyEvent', '', false, false)]
    local procedure Customer_OnAfterModifyEvent(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CustomerDestination: Record Customer;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Customer);
            if MasterSinchronize.FindSet() then begin
                repeat
                    CustomerDestination.Reset();
                    CustomerDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CustomerDestination.Get(Rec."No.") then begin
                        CustomerDestination.TransferFields(Rec, false);
                        CustomerDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CustomerDestination.Copy(Rec);
                        CustomerDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Customer", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure Customer_OnBeforeDeleteEvent(var Rec: Record "Customer"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CustomerDestination: Record Customer;
        Empresas: Text;
        Text001: Label 'The register has been removed from the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Customer");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CustomerDestination.Reset();
                    CustomerDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CustomerDestination.Get(Rec."No.") then begin
                        CustomerDestination.Delete();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", 'OnAfterInsertEvent', '', false, false)]
    local procedure CountryRegion_OnAfterInsertEvent(var Rec: Record "Country/Region"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CountryRegionDestination: Record "Country/Region";
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Country/Region");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CountryRegionDestination.Reset();
                    CountryRegionDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CountryRegionDestination.Get(Rec."Code") then begin
                        CountryRegionDestination.TransferFields(Rec, false);
                        CountryRegionDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CountryRegionDestination.Copy(Rec);
                        CountryRegionDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", 'OnAfterModifyEvent', '', false, false)]
    local procedure CountryRegion_OnAfterModifyEvent(var Rec: Record "Country/Region"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CountryRegionDestination: Record "Country/Region";
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Country/Region");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CountryRegionDestination.Reset();
                    CountryRegionDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CountryRegionDestination.Get(Rec."Code") then begin
                        CountryRegionDestination.TransferFields(Rec, false);
                        CountryRegionDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CountryRegionDestination.Copy(Rec);
                        CountryRegionDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CountryRegion_OnBeforeDeleteEvent(var Rec: Record "Country/Region"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CountryRegionDestination: Record "Country/Region";
        Empresas: Text;
        Text001: Label 'The register has been removed from the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Country/Region");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CountryRegionDestination.Reset();
                    CountryRegionDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CountryRegionDestination.Get(Rec."Code") then begin
                        CountryRegionDestination.Delete();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
            end;
            Message(Text001, Empresas);
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, 'OnAfterInsertEvent', '', false, false)]
    local procedure Currency_OnAfterInsertEvent(var Rec: Record Currency; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyDestination: Record Currency;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Currency);
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyDestination.Reset();
                    CurrencyDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyDestination.Get(Rec."Code") then begin
                        CurrencyDestination.TransferFields(Rec, false);
                        CurrencyDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CurrencyDestination.Copy(Rec);
                        CurrencyDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, 'OnAfterModifyEvent', '', false, false)]
    local procedure Currency_OnAfterModifyEvent(var Rec: Record Currency; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyDestination: Record Currency;
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::Currency);
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyDestination.Reset();
                    CurrencyDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyDestination.Get(Rec."Code") then begin
                        CurrencyDestination.TransferFields(Rec, false);
                        CurrencyDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CurrencyDestination.Copy(Rec);
                        CurrencyDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Currency", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure Currency_OnBeforeDeleteEvent(var Rec: Record "Currency"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyDestination: Record Currency;
        Empresas: Text;
        Text001: Label 'The register has been removed from the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Currency");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyDestination.Reset();
                    CurrencyDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyDestination.Get(Rec."Code") then begin
                        CurrencyDestination.Delete();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Currency Exchange Rate", 'OnAfterInsertEvent', '', false, false)]
    local procedure CurrencyExchangeRate_OnAfterInsertEvent(var Rec: Record "Currency Exchange Rate"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyExchangeRateDestination: Record "Currency Exchange Rate";
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Currency Exchange Rate");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyExchangeRateDestination.Reset();
                    CurrencyExchangeRateDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyExchangeRateDestination.Get(Rec."Currency Code", Rec."Starting Date") then begin
                        CurrencyExchangeRateDestination.TransferFields(Rec, false);
                        CurrencyExchangeRateDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CurrencyExchangeRateDestination.Copy(Rec);
                        CurrencyExchangeRateDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Currency Exchange Rate", 'OnAfterModifyEvent', '', false, false)]
    local procedure CurrencyExchangeRate_OnAfterModifyEvent(var Rec: Record "Currency Exchange Rate"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyExchangeRateDestination: Record "Currency Exchange Rate";
        Empresas: Text;
        Text001: Label 'The register has been copied in the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Currency Exchange Rate");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyExchangeRateDestination.Reset();
                    CurrencyExchangeRateDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyExchangeRateDestination.Get(Rec."Currency Code", Rec."Starting Date") then begin
                        CurrencyExchangeRateDestination.TransferFields(Rec, false);
                        CurrencyExchangeRateDestination.Modify();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end else begin
                        CurrencyExchangeRateDestination.Copy(Rec);
                        CurrencyExchangeRateDestination.Insert();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;

    [EventSubscriber(ObjectType::Table, Database::"Currency Exchange Rate", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CurrencyExchangeRate_OnBeforeDeleteEvent(var Rec: Record "Currency Exchange Rate"; RunTrigger: Boolean)
    var
        CompanyInformation: record "Company Information";
        MasterSinchronize: Record "Master Sinchronize";
        CurrencyExchangeRateDestination: Record "Currency Exchange Rate";
        Empresas: Text;
        Text001: Label 'The register has been removed from the companies: %1';
    begin
        //+Q15936 ALM018
        if not RunTrigger then
            exit;

        Clear(Empresas);
        CompanyInformation.Get();
        if CompanyInformation."Apply master synchronization" then begin

            MasterSinchronize.Reset();
            MasterSinchronize.SetRange(Table, MasterSinchronize.Table::"Currency Exchange Rate");
            if MasterSinchronize.FindSet() then begin
                repeat
                    CurrencyExchangeRateDestination.Reset();
                    CurrencyExchangeRateDestination.ChangeCompany(MasterSinchronize."Destination company");
                    if CurrencyExchangeRateDestination.Get(Rec."Currency Code", Rec."Starting Date") then begin
                        CurrencyExchangeRateDestination.Delete();
                        if Empresas = '' then
                            Empresas += MasterSinchronize."Destination company"
                        else
                            Empresas += ', ' + MasterSinchronize."Destination company";
                    end;
                until MasterSinchronize.Next() = 0;
                Message(Text001, Empresas);
            end;
        end;
        //-Q15936 ALM018
    end;


    //+Q15942 FR
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToCustomerNo(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        Customer: Record Customer;
    begin
        if Customer.Get(Rec."Sell-to Customer No.") then begin
            Rec.Validate("Shipping E-mail", Customer."Shipping E-mail");
            if Rec.Modify() then;
        end;
    end;
    //-Q15942 FR
}
