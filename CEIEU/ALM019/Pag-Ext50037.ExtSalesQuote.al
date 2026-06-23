pageextension 50037 "ExtSalesQuote" extends "Sales Quote"
{
    layout
    {
        addlast(General)
        {
            field("Receivable Bank"; "Receivable Bank")
            {
                ApplicationArea = All;
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
            }
        }
        addlast("Sell-to")
        {
            field("Extended Name"; "Extended Name")
            {
                Caption = 'Large Name';
                Editable = false;
                DrillDown = true;
                DrillDownPageId = "Customer Lookup";

            }


            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
                //Editable = false;
                Lookup = true;

            }
            field(Muestra; Muestra)
            {
                ApplicationArea = All;
            }

        }
        movelast("Sell-to"; "Location Code")

        addlast("Shipping and Billing")
        {
            field("Población Incoterm"; "Población Incoterm")
            {
                ApplicationArea = All;
            }

            group(ClientRemarks)
            {
                Caption = 'Client Remarks';
                field("Client Remarks"; "Client Remarks")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    MultiLine = true;
                    ShowCaption = false;
                    Editable = false;
                    Visible = false;

                }
            }
        }


        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        addlast(General)
        {
            //+Q17181 FIN005

            field("Gastos Aduana Destino (Euros)"; "Gastos Aduana Destino (Euros)")
            {
                ApplicationArea = All;
            }
            field("Importe Seguro (Divisa) New"; "Importe Seguro (Divisa) New")
            {
                ApplicationArea = All;
            }
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
            field("CRM QuoteId"; "CRM QuoteId")
            {
                ApplicationArea = All;
            }
            //ALM019 -
            field("Logistic Request"; "Logistic Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            field("Location Request"; "Location Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            field("Laboratoy Request"; "Laboratoy Request")
            {
                ApplicationArea = All;
                MultiLine = true;
                Visible = false;
            }
            //ALM019 +



            group("Comisiones")
            {
                field("Order Company Target"; "Order Company Target")
                {
                    ApplicationArea = All;
                }
                field("Tipo Oferta"; "Tipo Oferta")
                {
                    ApplicationArea = All;

                }
                field("Estado Oferta"; "Estado Oferta")
                {
                    ApplicationArea = All;
                }
                field("Status order"; "Status order")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter("Requested Delivery Date")
        {
            field("Promised Delivery Date"; "Promised Delivery Date")
            {
                ApplicationArea = All;
            }
        }
        modify("Sell-to Customer No.")
        {

            trigger OnBeforeValidate()
            var
                Customer: Record Customer;
            begin
                //+Q17181 FIN005
                if Customer.Get(Rec."Sell-to Customer No.") then begin
                    Rec.Validate("Salesperson Code", Customer."Salesperson Code");
                    Rec.Validate("2nd Salesperson Code", Customer."2nd Salesperson Code");
                    Rec.Validate("3rt Salesperson Code", Customer."3rt Salesperson Code");
                end;
                //-Q17181 FIN005
            end;
        }

        modify("Sell-to County")
        {
            ApplicationArea = All;
            Visible = true;
        }
        modify(Control105)
        {
            Visible = true;
        }
        modify("Bill-to County")
        {
            ApplicationArea = All;
            Visible = true;
        }
        modify(Control109)
        {
            Visible = true;
        }
        //Q18014 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(36), "Source Subtype Filter" = field("Document Type"), "Source No. Filter" = field("No.");
            }
            part("Requerimientos Factbox"; "Requerimientos Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No.");
                Visible = true;
            }
        }
        //Q18014 +          
    }

    actions
    {
        modify(MakeOrder)
        {
            ApplicationArea = Basic, Suite;
            Caption = 'Make &Order';

            Promoted = true;
            PromotedCategory = Process;
            PromotedIsBig = true;
            ToolTip = 'Convert the sales quote to a sales order.';

            AboutTitle = 'When a quote gets accepted';
            AboutText = 'When your customer is ready to buy, you can turn quotes into orders. Or, unless you need partial shipments, skip the order and create an invoice instead.';

            trigger OnBeforeAction()
            var
                Text001: Label 'The offer must be binding';
            begin
                if "Tipo Oferta" = "Tipo Oferta"::Informativa then
                    error(Text001);
                Rec.TestField("Requested Delivery Date");
                Rec.TestField("Promised Delivery Date");
            end;
        }
        addlast(Reporting)
        {
            action("Imprimir proforma")
            {
                Image = Print;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Proforma invoice", true, true, Rec);
                    Rec.Reset();
                end;

            }
        }
        //ALM019 -
        addlast(processing)
        {
            action("Get Shipment Specific. Text")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Get Shipment Specific. Text';
                Image = GetActionMessages;

                trigger OnAction()
                var
                    ShipmentsSpecifications: Record "Shipments Specifications";
                    SalesLine: Record "Sales Line";

                    RequerimientosFactbox: Record "Editar factbox requerimientos";

                    Text001: Label 'The requirements texts could be replaced. Do you want to continue?';
                    Text002: Label 'The order must have at least one line with a product';
                begin
                    if Confirm(Text001) then begin
                        SalesLine.Reset();
                        SalesLine.SetRange("Document Type", Rec."Document Type");
                        SalesLine.SetRange("Document No.", Rec."No.");
                        if SalesLine.FindFirst() then begin
                            SalesLine.TestField(SalesLine."No.");
                        end else
                            Error(Text002);

                        ShipmentsSpecifications.Reset();
                        ShipmentsSpecifications.SetRange("Item No.", SalesLine."No.");
                        ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        if ShipmentsSpecifications.FindFirst() then begin
                            Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                            Rec."Location Request" := ShipmentsSpecifications."Location Request";
                            Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                            Rec."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                            Rec.Modify();
                            IF RequerimientosFactbox.GET("Document Type", "No.") THEN BEGIN
                                RequerimientosFactbox."Warehouse Req New" := ShipmentsSpecifications."Location Request";
                                RequerimientosFactbox."Logistics Req New" := ShipmentsSpecifications."Logistic Request";
                                RequerimientosFactbox."QC Req New" := ShipmentsSpecifications."Laboratory Request";
                                RequerimientosFactbox."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                                RequerimientosFactbox.Modify();
                            end;
                            exit;
                        end;

                        // ShipmentsSpecifications.Reset();
                        // ShipmentsSpecifications.SetRange("Item No.", SalesLine."No.");
                        // ShipmentsSpecifications.SetFilter("Customer No.", '<>%1', Rec."Sell-to Customer No.");
                        // if ShipmentsSpecifications.FindFirst() then begin
                        //     Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                        //     Rec."Location Request" := ShipmentsSpecifications."Location Request";
                        //     Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                        //     Rec.Modify();
                        //     exit;
                        // end;

                        ShipmentsSpecifications.Reset();
                        ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        //ShipmentsSpecifications.SetFilter("Item No.", '<>%1', SalesLine."No.");
                        ShipmentsSpecifications.SetRange("Item No.", '');
                        if ShipmentsSpecifications.FindFirst() then begin
                            Rec."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                            Rec."Location Request" := ShipmentsSpecifications."Location Request";
                            Rec."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                            Rec."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                            Rec.Modify();
                            IF RequerimientosFactbox.GET("Document Type", "No.") THEN BEGIN
                                RequerimientosFactbox."Warehouse Req New" := ShipmentsSpecifications."Location Request";
                                RequerimientosFactbox."Logistics Req New" := ShipmentsSpecifications."Logistic Request";
                                RequerimientosFactbox."QC Req New" := ShipmentsSpecifications."Laboratory Request";
                                RequerimientosFactbox."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                                RequerimientosFactbox.Modify();
                            end;
                            exit;
                        end;
                    end;
                end;
            }

            action("Editar requerimientos factbox")
            {
                ApplicationArea = All;
                Caption = 'Edit factbox requirements';
                Image = Edit;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Editarfactboxrequerimientos: Record 50090;
                    SalesLine: Record 37;
                    DeliverySpecipications: Record 50023;
                begin
                    //-284
                    IF NOT Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
                        Editarfactboxrequerimientos.INIT;
                        Editarfactboxrequerimientos."Document Type" := "Document Type";
                        Editarfactboxrequerimientos."No." := "No.";
                        Editarfactboxrequerimientos.INSERT;

                        SalesLine.RESET;
                        SalesLine.SETRANGE("Document Type", "Document Type");
                        SalesLine.SETRANGE("Document No.", "No.");
                        SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                        IF SalesLine.FINDFIRST THEN BEGIN
                            DeliverySpecipications.RESET;
                            DeliverySpecipications.SETRANGE("Customer No.", "Sell-to Customer No.");
                            DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                            IF DeliverySpecipications.FINDLAST THEN BEGIN
                                // DeliverySpecipications.CALCFIELDS("Warehouse Req", "Logistics Req", "QC Req");
                                Editarfactboxrequerimientos."Warehouse Req New" := DeliverySpecipications."Location Request";
                                Editarfactboxrequerimientos."Logistics Req New" := DeliverySpecipications."Logistic Request";
                                Editarfactboxrequerimientos."QC Req New" := DeliverySpecipications."Laboratory Request";
                                Editarfactboxrequerimientos."Client Remarks" := DeliverySpecipications."Client Remarks";
                                Editarfactboxrequerimientos.MODIFY;
                            END;
                        END;
                    END;

                    COMMIT;

                    PAGE.RUNMODAL(PAGE::"Editar requerimientos factbox", Editarfactboxrequerimientos);
                    //+284
                end;
            }
            //-->INC0000202
            action("Act. DATOS CLIENTE GENERAL")
            {
                ApplicationArea = All;
                Caption = 'Update GENERAL CUSTOMER DATA';
                Image = Refresh;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Cliente: Record Customer;
                    SalesLine: Record "Sales Line";
                    CommissionsItemCustomer: Record "Commissions Item/Customer";
                    SalespersonPurchaser: Record "Salesperson/Purchaser";

                    Text001: Label 'Are you sure you want to update the general customer data?';
                begin
                    if Confirm(Text001, false) then begin
                        Cliente.Reset();
                        if Cliente.get(Rec."Sell-to Customer No.") then begin
                            Rec."Sell-to Customer Name" := Cliente.Name;
                            Rec."Extended Name" := Cliente."Extended Name";
                            Rec."Sell-to Address" := Cliente.Address;
                            Rec."Sell-to Address 2" := Cliente."Address 2";
                            Rec."Sell-to City" := Cliente.City;
                            Rec."Sell-to County" := Cliente.County;
                            Rec."Sell-to Post Code" := Cliente."Post Code";
                            Rec."Sell-to Country/Region Code" := Cliente."Country/Region Code";
                            Rec."Salesperson Code" := Cliente."Salesperson Code";
                            // Rec.Validate("Salesperson Code", Cliente."Salesperson Code");
                        end;
                        SalesLine.Reset();
                        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Quote);
                        SalesLine.SetRange("Document No.", Rec."No.");
                        if SalesLine.FindFirst() then begin
                            SalesLine."Salesperson Code" := Cliente."Salesperson Code";
                            if Rec."Salesperson Code" <> '' then begin
                                CommissionsItemCustomer.Reset();
                                CommissionsItemCustomer.SetRange("Salesperson Code", Rec."Salesperson Code");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                CommissionsItemCustomer.SetRange("Customer No.", Rec."Sell-to Customer No.");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                CommissionsItemCustomer.SetRange("Item No.", Rec."No.");
                                if CommissionsItemCustomer.FindFirst() then
                                    SalesLine."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                                if SalesLine."% Commission Salesperson" = 0 then begin
                                    if SalespersonPurchaser.Get(Rec."Salesperson Code") then
                                        SalesLine."% Commission Salesperson" := SalespersonPurchaser."Commission %";
                                end;
                                SalesLine.Modify();
                            end;
                        end;


                    end;
                end;
            }
            action("Act. DATOS CLIENTE FACTURACION")
            {
                ApplicationArea = All;
                Caption = 'Update CUSTOMER BILLING DATA';
                Image = Refresh;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Cliente: Record Customer;

                    Text001: Label 'Are you sure you want to update the billing customer details?';
                begin
                    if Confirm(Text001, false) then begin
                        Cliente.Reset();
                        if Cliente.get(Rec."Bill-to Customer No.") then begin
                            Rec."Bill-to Name" := Cliente.Name;
                            Rec."Bill-to Address" := Cliente.Address;
                            Rec."Bill-to Address 2" := Cliente."Address 2";
                            Rec."Bill-to City" := Cliente.City;
                            Rec."Bill-to County" := Cliente.County;
                            Rec."Bill-to Post Code" := Cliente."Post Code";
                            Rec."Bill-to Country/Region Code" := Cliente."Country/Region Code";
                        end;
                    end;
                end;
            }
            //<--INC0000202
        }
        //ALM019 +


    }

    var
        Customer: Record Customer;
        AreaManager: Record "Area Manager";
}
