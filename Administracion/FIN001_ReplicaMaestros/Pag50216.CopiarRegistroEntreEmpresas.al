/// <summary>
/// Page Copiar registro entre empresas (ID 50216).
/// </summary>
page 50216 "Copiar registro entre empresas"
{

    ApplicationArea = All;
    Caption = 'Copy record between companies';
    PageType = List;
    SourceTable = company;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        g_codProducto: code[20];
        g_codProductoMOEHS: code[20];

        g_codVendor: Code[20];
        g_codVendorExtra: Code[20];
        g_codBankAccount: Code[20];
        g_CodCustomer: Code[20];
        g_blnBloqueado: Boolean;
        g_codGLAccount: Code[20];
        g_variantCode: Code[20];
        g_itemVariant: Code[20];
        TXT50000: Label '%1 already exists in company %2, rerun the process if you have selected multiple Companies';
        TXT50001: Label '%1 is going to be copied to %2 companies. Continue?';
        TXT50007: Label 'Blocked %1 is going to be copied to %2 companies. Continue?';
        TXT50005: Label 'Bank %1 from supplier %2 is being copied to %3 companies. Continue?';
        TXT50002: Label 'Process completed correctly.';
        TXT50003: Label 'Value %1 already exists in table %2';
        TXT50004: Label 'The selected records will be copied to %1 companies. Continue?';
        TXT50006: Label 'Los %1 productos seleccionados se van a copiar a %2 empresas. Continuar?';

        g_recItemVariant: record "Item Variant";
        g_intItemVariant: integer;
        g_shipAdress: Code[20];
        g_CustomerShip: Code[20];
        g_blnItemList: Boolean;

        g_recItemList: record item temporary;


    trigger OnClosePage()
    begin
        IF g_codProducto <> '' THEN
            TraspasoProducto;

        If g_codProductoMOEHS <> '' then
            TraspasoProductoCampos();

        IF g_codVendor <> '' THEN begin
            if g_blnBloqueado then
                TraspasoBloqueoProveedor()
            else
                TraspasoProveedor;
        end;

        if (g_codVendorExtra <> '') and (g_codBankAccount <> '') then
            TraspasoBancoProveedor;


        IF g_codCustomer <> '' THEN begin
            if g_blnBloqueado then
                TraspasoBloqueoCliente
            else
                TraspasoCliente();
        end;

        IF g_codGLAccount <> '' THEN
            TraspasoCuenta;

        //If g_variantCode <> '' then
        //    TraspasoVariante;
        If g_intItemVariant <> 0 then
            TraspasoAllVariante;
        If g_shipAdress <> '' then
            TraspasoDireccionTodasEmpresas;
        if g_blnItemList then
            TraspasoProductoCostes();
    end;

    /// <summary>
    /// SetItem.
    /// </summary>
    /// <param name="codPrmProducto">Code[20].</param>
    procedure SetItem(codPrmProducto: Code[20])
    begin
        g_codProducto := codPrmProducto;
    end;

    procedure SetItemMOEHS(codPrmProducto: Code[20])
    begin
        g_codProductoMOEHS := codPrmProducto;
    end;

    /// <summary>
    /// SetVendor.
    /// </summary>
    /// <param name="codPrmProveedor">Code[20].</param>
    procedure SetVendor(codPrmProveedor: Code[20])
    begin
        g_codVendor := codPrmProveedor;
    end;

    procedure SetVendorBankAccount(codPrmProveedor: Code[20]; codBank: Code[20])
    begin
        g_codVendorExtra := codPrmProveedor;
        g_codBankAccount := codBank;
    end;


    /// <summary>
    /// SetCustomer.
    /// </summary>
    /// <param name="codPrmCustomer">Code[20].</param>
    procedure SetCustomer(codPrmCustomer: Code[20])
    begin
        g_codCustomer := codPrmCustomer;
    end;

    procedure SetBloqueado()
    begin
        g_blnBloqueado := true;
    end;

    /// <summary>
    /// SetGLAccount.
    /// </summary>
    /// <param name="codPrmCuenta">Code[20].</param>
    procedure SetGLAccount(codPrmCuenta: Code[20])
    begin
        g_codGLAccount := codPrmCuenta;
    end;

    procedure setVariant(VariantCode: Code[20]; ItemVariant: Code[20])
    begin
        g_variantCode := VariantCode;
        g_itemVariant := ItemVariant;
    end;

    procedure setAllVariant(var recItemVariant: record "Item Variant")
    var
        int: integer;
    begin
        g_recItemVariant.copy(recItemVariant);
        g_intItemVariant := g_recItemVariant.count;
    end;

    procedure setShipAddress(var recShipAddress: Code[20]; recCustomerShip: Code[20])
    begin
        g_shipAdress := recShipAddress;
        g_CustomerShip := recCustomerShip;
    end;

    procedure setItemList(var recItem: record Item)
    begin
        //g_recItemList.CopyFilters(recItem);
        if recItem.FindSet() then begin
            repeat
                g_recItemList.Init();
                g_recItemList := recItem;
                g_recItemList.Insert();
            until recItem.Next() = 0;
        end;
        g_blnItemList := true;
    end;

    local procedure TraspasoProducto()
    var
        Company: Record 2000000006;
        Item: Record 27;
        ItemRec: Record 27;
        ItemVendorOr: Record 99;
        ItemVendorDest: Record 99;
        ItemVariantOr: Record 5401;
        ItemVariantDest: Record 5401;
        ItemUOMOr: Record 5404;
        ItemUOMDest: Record 5404;
        ItemCrossReferenceOr: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature. 5777' ObsoleteTag = '21.0'
        ItemCrossReferenceDest: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature.5777' ObsoleteTag = '21.0'
        ItemTranslationOr: Record 30;
        ItemTranslationDest: Record 30;

    begin

        ItemRec.GET(g_codProducto);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_codProducto, Company.COUNT) THEN BEGIN
                REPEAT
                    Item.RESET;
                    Item.CHANGECOMPANY(Company.Name);
                    Item.SETRANGE("No.", g_codProducto);
                    IF NOT Item.ISEMPTY THEN
                        ERROR(STRSUBSTNO(TXT50000, g_codProducto, Company.Name));

                    Item.INIT;
                    Item.COPY(ItemRec);
                    Item.INSERT;
                    // Variantes
                    ItemVariantOr.RESET;
                    ItemVariantOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemVariantOr.FINDFIRST THEN
                        REPEAT
                            ItemVariantDest.CHANGECOMPANY(Company.Name);
                            ItemVariantDest.INIT;
                            ItemVariantDest.COPY(ItemVariantOr);
                            IF ItemVariantDest.INSERT THEN;
                        UNTIL ItemVariantOr.NEXT = 0;

                    // Unidades de medida
                    ItemUOMOr.RESET;
                    ItemUOMOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemUOMOr.FINDFIRST THEN
                        REPEAT
                            ItemUOMDest.CHANGECOMPANY(Company.Name);
                            ItemUOMDest.INIT;
                            ItemUOMDest.COPY(ItemUOMOr);
                            IF ItemUOMDest.INSERT THEN;
                        UNTIL ItemUOMOr.NEXT = 0;


                    // Referencias cruzadas
                    ItemCrossReferenceOr.RESET;
                    ItemCrossReferenceOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemCrossReferenceOr.FINDFIRST THEN
                        REPEAT
                            ItemCrossReferenceDest.CHANGECOMPANY(Company.Name);
                            ItemCrossReferenceDest.INIT;
                            ItemCrossReferenceDest.COPY(ItemCrossReferenceOr);
                            IF ItemCrossReferenceDest.INSERT THEN;
                        UNTIL ItemCrossReferenceOr.NEXT = 0;


                    // Traducciones
                    ItemTranslationOr.RESET;
                    ItemTranslationOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemTranslationOr.FINDFIRST THEN
                        REPEAT
                            ItemTranslationDest.CHANGECOMPANY(Company.Name);
                            ItemTranslationDest.INIT;
                            ItemTranslationDest.COPY(ItemTranslationOr);
                            IF ItemTranslationDest.INSERT THEN;
                        UNTIL ItemTranslationOr.NEXT = 0;


                    IF Company.Name = 'Moehs BCN, S.L.' THEN BEGIN
                        ItemRec."Moehs BCN" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Catalana, S.L.' THEN BEGIN
                        ItemRec."Moehs Catalana" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Cántabra, S.L.' THEN BEGIN
                        ItemRec."Moehs Cantabra" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'COPRIMA, S.L.' THEN BEGIN
                        ItemRec.Coprima := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Benechim' THEN BEGIN
                        ItemRec.Benechim := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Iberica, SL-Branch Malta' THEN BEGIN
                        ItemRec."Moehs Malta" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Ibérica, S.L.' THEN BEGIN
                        ItemRec."Moehs Ibérica, S.L." := TRUE;
                        ItemRec.MODIFY;
                    END;

                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoProductoCampos()
    var
        Company: Record 2000000006;
        Item: Record 27;
        ItemRec: Record 27;
        ItemVendorOr: Record 99;
        ItemVendorDest: Record 99;
        ItemVariantOr: Record 5401;
        ItemVariantDest: Record 5401;
        ItemUOMOr: Record 5404;
        ItemUOMDest: Record 5404;
        ItemCrossReferenceOr: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature. 5777' ObsoleteTag = '21.0'
        ItemCrossReferenceDest: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature.5777' ObsoleteTag = '21.0'
        ItemTranslationOr: Record 30;
        ItemTranslationDest: Record 30;
        TextEmpresasCopy: Text;
        TextEmpresas: Text;
        Text001: Label 'Product %1 has been created in companies: %2 and has been modified in companies: %3';

    begin

        ItemRec.GET(g_codProductoMOEHS);
        CurrPage.SETSELECTIONFILTER(Company);
        TextEmpresasCopy := '';
        TextEmpresas := '';
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_codProductoMOEHS, Company.COUNT) THEN BEGIN
                REPEAT
                    Item.RESET;
                    Item.CHANGECOMPANY(Company.Name);
                    Item.SETRANGE("No.", g_codProductoMOEHS);
                    IF Item.FindFirst() THEN begin
                        //TRASPASO DE CAMPOS
                        Item.Description := ItemRec.Description;
                        Item."Description 2" := ItemRec."Description 2";
                        Item.Tradename := ItemRec.Tradename;
                        Item."Chemical Name" := ItemRec."Chemical Name";
                        Item."Gen. Prod. Posting Group" := ItemRec."Gen. Prod. Posting Group";
                        Item."Inventory Posting Group" := ItemRec."Inventory Posting Group";
                        Item."VAT Prod. Posting Group" := ItemRec."VAT Prod. Posting Group";
                        Item."Nº CAS" := ItemRec."Nº CAS";
                        Item."Tariff No." := ItemRec."Tariff No.";
                        Item."Item Tracking Code" := ItemRec."Item Tracking Code";
                        Item.Modify();
                        TextEmpresasCopy := TextEmpresasCopy + Company.Name + ' ';
                    end
                    else begin
                        Item.INIT;
                        Item.COPY(ItemRec);
                        Item.INSERT;
                        TextEmpresas := TextEmpresas + Company.Name + ' ';
                    end;

                    // Unidades de medida
                    ItemUOMOr.RESET;
                    ItemUOMOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemUOMOr.FINDFIRST THEN
                        REPEAT
                            ItemUOMDest.CHANGECOMPANY(Company.Name);
                            ItemUOMDest.INIT;
                            ItemUOMDest.COPY(ItemUOMOr);
                            IF ItemUOMDest.INSERT THEN;
                        UNTIL ItemUOMOr.NEXT = 0;


                    // Referencias cruzadas
                    ItemCrossReferenceOr.RESET;
                    ItemCrossReferenceOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemCrossReferenceOr.FINDFIRST THEN
                        REPEAT
                            ItemCrossReferenceDest.CHANGECOMPANY(Company.Name);
                            ItemCrossReferenceDest.INIT;
                            ItemCrossReferenceDest.COPY(ItemCrossReferenceOr);
                            IF ItemCrossReferenceDest.INSERT THEN;
                        UNTIL ItemCrossReferenceOr.NEXT = 0;


                    // Traducciones
                    ItemTranslationOr.RESET;
                    ItemTranslationOr.SETRANGE("Item No.", ItemRec."No.");
                    IF ItemTranslationOr.FINDFIRST THEN
                        REPEAT
                            ItemTranslationDest.CHANGECOMPANY(Company.Name);
                            ItemTranslationDest.INIT;
                            ItemTranslationDest.COPY(ItemTranslationOr);
                            IF ItemTranslationDest.INSERT THEN;
                        UNTIL ItemTranslationOr.NEXT = 0;

                    IF Company.Name = 'Moehs BCN, S.L.' THEN BEGIN
                        ItemRec."Moehs BCN" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Catalana, S.L.' THEN BEGIN
                        ItemRec."Moehs Catalana" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Cántabra, S.L.' THEN BEGIN
                        ItemRec."Moehs Cantabra" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'COPRIMA, S.L.' THEN BEGIN
                        ItemRec.Coprima := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Benechim' THEN BEGIN
                        ItemRec.Benechim := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Iberica, SL-Branch Malta' THEN BEGIN
                        ItemRec."Moehs Malta" := TRUE;
                        ItemRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Ibérica, S.L.' THEN BEGIN
                        ItemRec."Moehs Ibérica, S.L." := TRUE;
                        ItemRec.MODIFY;
                    END;

                UNTIL Company.NEXT = 0;
            END;
        END;
        Message(Text001, g_codProductoMOEHS, TextEmpresas, TextEmpresasCopy);
    end;

    local procedure TraspasoProveedor()
    var
        Company: Record 2000000006;
        Vendor: Record Vendor;
        VendorRec: Record Vendor;
    begin

        VendorRec.GET(g_codVendor);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_codVendor, Company.COUNT) THEN BEGIN
                REPEAT
                    Vendor.RESET;
                    Vendor.CHANGECOMPANY(Company.Name);
                    Vendor.SETRANGE("No.", g_codVendor);
                    IF NOT Vendor.ISEMPTY THEN begin
                        //ERROR(STRSUBSTNO(TXT50000, g_codVendor, Company.Name));
                        Vendor.TransferFields(VendorRec);
                        Vendor.Modify();
                    end
                    else begin

                        Vendor.INIT;
                        Vendor.COPY(VendorRec);
                        Vendor.INSERT;
                    end;

                    IF Company.Name = 'Moehs BCN, S.L.' THEN BEGIN
                        VendorRec."Moehs BCN" := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Catalana, S.L.' THEN BEGIN
                        VendorRec."Moehs Catalana" := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Cántabra, S.L.' THEN BEGIN
                        VendorRec."Moehs Cantabra" := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'COPRIMA, S.L.' THEN BEGIN
                        VendorRec.Coprima := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'Benechim' THEN BEGIN
                        VendorRec.Benechim := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Iberica, SL-Branch Malta' THEN BEGIN
                        VendorRec."Moehs Malta" := TRUE;
                        VendorRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Ibérica, S.L.' THEN BEGIN
                        VendorRec."Moehs Ibérica, S.L." := TRUE;
                        VendorRec.MODIFY;
                    END;
                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoBloqueoProveedor()
    var
        Company: Record 2000000006;
        Vendor: Record Vendor;
        VendorRec: Record Vendor;
    begin

        VendorRec.GET(g_codVendor);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50007, TRUE, g_codVendor, Company.COUNT) THEN BEGIN
                REPEAT
                    Vendor.RESET;
                    Vendor.CHANGECOMPANY(Company.Name);
                    if Vendor.get(g_codVendor) then begin
                        Vendor.validate(Blocked, VendorRec.Blocked);
                        Vendor.Modify();
                    end;

                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoBancoProveedor()
    var
        Company: Record 2000000006;
        Vendor: Record Vendor;
        VendorRec: Record Vendor;
        VendorBankAccount: Record "Vendor Bank Account";
        VendorBankAccountRec: Record "Vendor Bank Account";
    begin
        VendorBankAccountRec.Get(g_codVendorExtra, g_codBankAccount);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50005, TRUE, g_codBankAccount, g_codVendorExtra, Company.COUNT) THEN BEGIN
                REPEAT
                    VendorBankAccount.RESET;
                    VendorBankAccount.CHANGECOMPANY(Company.Name);
                    VendorBankAccount.SETRANGE("Vendor No.", g_codVendorExtra);
                    VendorBankAccount.SETRANGE(Code, g_codBankAccount);
                    IF NOT VendorBankAccount.ISEMPTY THEN begin

                        VendorBankAccount.TransferFields(VendorBankAccountRec);
                        VendorBankAccount.Modify();
                    end
                    else begin

                        VendorBankAccount.INIT;
                        VendorBankAccount.COPY(VendorBankAccountRec);
                        VendorBankAccount.INSERT;
                    end;


                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoCliente()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
    begin

        ClienteRec.GET(g_CodCustomer);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_codCustomer, Company.COUNT) THEN BEGIN
                REPEAT
                    Cliente.RESET;
                    Cliente.CHANGECOMPANY(Company.Name);
                    Cliente.SETRANGE("No.", g_codCustomer);
                    IF NOT Cliente.ISEMPTY THEN begin
                        //ERROR(STRSUBSTNO(TXT50000, g_codCustomer, Company.Name));
                        Cliente.TransferFields(ClienteRec, false);
                        //Cliente."No." := ClienteRec."No.";
                        Cliente.Validate("No.", ClienteRec."No.");
                        Cliente.Modify();
                    end
                    else begin
                        Cliente.INIT;
                        Cliente.COPY(ClienteRec);
                        Cliente.INSERT;
                    end;

                    IF Company.Name = 'Moehs BCN, S.L.' THEN BEGIN
                        ClienteRec."Moehs BCN" := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Catalana, S.L.' THEN BEGIN
                        ClienteRec."Moehs Catalana" := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Cántabra, S.L.' THEN BEGIN
                        ClienteRec."Moehs Cantabra" := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'COPRIMA, S.L.' THEN BEGIN
                        ClienteRec.Coprima := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'Benechim' THEN BEGIN
                        ClienteRec.Benechim := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Iberica, SL-Branch Malta' THEN BEGIN
                        ClienteRec."Moehs Malta" := TRUE;
                        ClienteRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Ibérica, S.L.' THEN BEGIN
                        ClienteRec."Moehs Ibérica, S.L." := TRUE;
                        ClienteRec.MODIFY;
                    END;
                UNTIL Company.NEXT = 0;
            END;
        END;
    end;


    local procedure TraspasoBloqueoCliente()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
    begin

        ClienteRec.GET(g_CodCustomer);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50007, TRUE, g_codCustomer, Company.COUNT) THEN BEGIN
                REPEAT
                    Cliente.RESET;
                    Cliente.CHANGECOMPANY(Company.Name);
                    if Cliente.get(g_codCustomer) then begin
                        Cliente.Validate(Blocked, ClienteRec.Blocked);
                        Cliente.Validate("Bloqueado Lanzar", ClienteRec."Bloqueado Lanzar");
                        Cliente.Modify();
                    end;
                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoDireccion()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;

    begin

        //ClienteRec.GET(g_CodCustomer);
        DireEnvioRec.get(g_CustomerShip, g_shipAdress);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_shipAdress, Company.COUNT) THEN BEGIN
                REPEAT

                    DirEnvio.Reset();
                    DirEnvio.ChangeCompany(Company.Name);
                    DirEnvio.SetRange("Customer No.", g_CustomerShip);
                    DirEnvio.SetRange(Code, g_shipAdress);
                    IF NOT DirEnvio.ISEMPTY THEN
                        ERROR(STRSUBSTNO(TXT50000, g_shipAdress, Company.Name));

                    DirEnvio.INIT;
                    DirEnvio.COPY(DireEnvioRec);
                    DirEnvio.INSERT;


                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoDireccionTodasEmpresas()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        DirEnvio: Record 222;
        DireEnvioRec: Record 222;
        TextEmpresas: Text;
        Text001: Label 'Shipping address %1 from customer %2 has been copied to companies %3';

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
                    IF DirEnvio.ISEMPTY THEN begin
                        DirEnvio.INIT;
                        DirEnvio.COPY(DireEnvioRec);
                        DirEnvio.INSERT;
                        TextEmpresas := TextEmpresas + Company.Name;
                    end;
                end;


            UNTIL Company.NEXT = 0;

        end;
        Message(Text001, g_shipAdress, g_CustomerShip, TextEmpresas);
    end;

    local procedure TraspasoVariante()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        Variante: Record "Item Variant";
        VarianteRec: Record "Item Variant";
    begin

        VarianteRec.GET(g_itemVariant, g_variantCode);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_variantCode, Company.COUNT) THEN BEGIN
                REPEAT
                    Variante.RESET;
                    Variante.CHANGECOMPANY(Company.Name);
                    Variante.SETRANGE(Code, g_variantCode);
                    Variante.SetRange("Item No.", g_itemVariant);
                    IF NOT Variante.ISEMPTY THEN begin
                        Variante.TransferFields(VarianteRec);
                        Variante.Modify();
                    end
                    else begin
                        Variante.INIT;
                        Variante.COPY(VarianteRec);
                        Variante.INSERT;
                    end;

                UNTIL Company.NEXT = 0;
            END;
        END;
    end;

    local procedure TraspasoAllVariante()
    var
        Company: Record 2000000006;
        Cliente: Record Customer;
        ClienteRec: Record Customer;
        Variante: Record "Item Variant";
        VarianteRec: Record "Item Variant";
        ItemTranslationOr: Record 30;
        ItemTranslationDest: Record 30;
    begin


        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50004, TRUE, Company.COUNT) THEN BEGIN
                REPEAT
                    if g_recItemVariant.FINDFIRST THEN BEGIN
                        repeat
                            VarianteRec.GET(g_recItemVariant."Item No.", g_recItemVariant.Code);
                            Variante.RESET;
                            Variante.CHANGECOMPANY(Company.Name);
                            Variante.SETRANGE(Code, g_recItemVariant.Code);
                            Variante.SetRange("Item No.", g_recItemVariant."Item No.");
                            IF NOT Variante.ISEMPTY THEN begin
                                if Variante.FindFirst() then begin
                                    Variante.TransferFields(VarianteRec, false);
                                    Variante.Modify();
                                end;
                            end
                            else begin
                                Variante.INIT;
                                Variante.COPY(VarianteRec);
                                Variante.INSERT;
                            end;

                            ItemTranslationOr.RESET;
                            ItemTranslationOr.SETRANGE("Item No.", g_recItemVariant."Item No.");
                            ItemTranslationOr.SetRange("Variant Code", g_recItemVariant.Code);
                            IF ItemTranslationOr.FINDFIRST THEN begin
                                REPEAT
                                    ItemTranslationDest.Reset();
                                    ItemTranslationDest.ChangeCompany(Company.Name);
                                    ItemTranslationDest.SETRANGE("Item No.", g_recItemVariant."Item No.");
                                    ItemTranslationDest.SetRange("Variant Code", g_recItemVariant.Code);
                                    if not ItemTranslationDest.IsEmpty then begin
                                        if ItemTranslationDest.FindFirst() then begin
                                            ItemTranslationDest.TransferFields(ItemTranslationOr, false);
                                            ItemTranslationDest.Modify();
                                        end;
                                    end
                                    else begin
                                        ItemTranslationDest.CHANGECOMPANY(Company.Name);
                                        ItemTranslationDest.INIT;
                                        ItemTranslationDest.COPY(ItemTranslationOr);
                                        ItemTranslationDest.INSERT;
                                    end;
                                UNTIL ItemTranslationOr.NEXT = 0;
                            end;


                        until g_recItemVariant.Next = 0;
                    end;
                UNTIL Company.NEXT = 0;
            END;

        end;

    end;

    local procedure TraspasoProductoCostes()
    var
        Company: Record 2000000006;
        Item: Record 27;
        ItemRec: Record 27;
        ItemVendorOr: Record 99;
        ItemVendorDest: Record 99;
        ItemVariantOr: Record 5401;
        ItemVariantDest: Record 5401;
        ItemUOMOr: Record 5404;
        ItemUOMDest: Record 5404;
        ItemCrossReferenceOr: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature. 5777' ObsoleteTag = '21.0'
        ItemCrossReferenceDest: Record 5777; //'Item Cross Reference 5717'-'Replaced by ItemReference table as part of Item Reference feature.5777' ObsoleteTag = '21.0'
        ItemTranslationOr: Record 30;
        ItemTranslationDest: Record 30;
        TextEmpresasCopy: Text;
        TextEmpresas: Text;
        Text001: Label 'Traspaso finalizado';

    begin

        //ItemRec.GET(g_codProductoMOEHS);
        CurrPage.SETSELECTIONFILTER(Company);
        TextEmpresasCopy := '';
        TextEmpresas := '';
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50006, TRUE, g_recItemList.count, Company.COUNT) THEN BEGIN
                REPEAT
                    if g_recItemList.FindSet() then begin
                        repeat
                            Item.RESET;
                            Item.CHANGECOMPANY(Company.Name);
                            Item.SETRANGE("No.", g_recItemList."No.");
                            IF Item.FindFirst() THEN begin
                                //TRASPASO DE CAMPOS
                                Item."Gestionar con LIMS" := g_recItemList."Gestionar con LIMS";
                                item."Nº CAS" := g_recItemList."Nº CAS";
                                item."Gestionar con LIMS" := g_recItemList."Gestionar con LIMS";
                                item."NO Muestreable" := g_recItemList."NO Muestreable";
                                item."Use Only Approved Manufact" := g_recItemList."Use Only Approved Manufact";
                                item.Criticidad := g_recItemList.Criticidad;
                                item."Clasificación" := g_recItemList."Clasificación";
                                item."Clasificacion regulatoria" := g_recItemList."Clasificacion regulatoria";
                                Item.Modify();

                            end;

                        until g_recItemList.next = 0;
                    end;


                UNTIL Company.NEXT = 0;
            END;
        END;
        Message(Text001);
    end;

    local procedure TraspasoCuenta()
    var
        Company: Record 2000000006;
        Cuenta: Record "G/L Account";
        CuentaRec: Record "G/L Account";
    begin

        CuentaRec.GET(g_CodGLAccount);
        CurrPage.SETSELECTIONFILTER(Company);
        IF Company.FINDSET THEN BEGIN
            IF CONFIRM(TXT50001, TRUE, g_codGLAccount, Company.COUNT) THEN BEGIN
                REPEAT
                    Cuenta.RESET;
                    Cuenta.LockTable();
                    Cuenta.CHANGECOMPANY(Company.Name);
                    Cuenta.SETRANGE("No.", g_codGLAccount);
                    IF NOT Cuenta.ISEMPTY THEN begin
                        // ERROR(STRSUBSTNO(TXT50000, g_codGLAccount, Company.Name));
                        Cuenta.TransferFields(CuentaRec, false);
                        //Cuenta."No." := CuentaRec."No.";
                        Cuenta.Validate("No.", CuentaRec."No.");
                        Cuenta.Modify();
                    end
                    else begin
                        Cuenta.INIT;
                        Cuenta.COPY(CuentaRec);
                        Cuenta.INSERT;
                    end;

                    IF Company.Name = 'Moehs BCN, S.L.' THEN BEGIN
                        CuentaRec."Moehs BCN" := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Catalana, S.L.' THEN BEGIN
                        CuentaRec."Moehs Catalana" := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Cántabra, S.L.' THEN BEGIN
                        CuentaRec."Moehs Cantabra" := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'COPRIMA, S.L.' THEN BEGIN
                        CuentaRec.Coprima := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'Benechim' THEN BEGIN
                        CuentaRec.Benechim := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Iberica, SL-Branch Malta' THEN BEGIN
                        CuentaRec."Moehs Malta" := TRUE;
                        CuentaRec.MODIFY;
                    END;
                    IF Company.Name = 'Moehs Ibérica, S.L.' THEN BEGIN
                        CuentaRec."Moehs Ibérica, S.L." := TRUE;
                        CuentaRec.MODIFY;
                    END;
                UNTIL Company.NEXT = 0;
            END;
        END;
    end;
}
