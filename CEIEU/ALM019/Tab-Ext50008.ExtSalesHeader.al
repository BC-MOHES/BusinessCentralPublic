/// <summary>
/// TableExtension "ExtSalesHeader" (ID 50008) extends Record Sales Header.
/// </summary>
tableextension 50008 ExtSalesHeader extends "Sales Header"
{
    fields
    {
        field(50000; "Order Company Target"; Text[30])
        {
            Caption = 'Order Company Target';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Company."Display Name";
        }
        field(50002; "Flete - Precio/Kg (Euros)"; Decimal)
        {
            Caption = 'Freight - Price/Kg (Euros)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                CurrExchRate: Record "Currency Exchange Rate";
                SalesLine: Record "Sales Line";
                TotalBruto: decimal;
                Currency: record Currency;
                PackingList: Record 50036;
                Albaran: Record "Sales Shipment Header";
            begin
                //>> ASB190116
                IF ("Document Type" = "Document Type"::Quote) THEN
                    TESTFIELD(Status, Status::Open);
                //<< ASB190116

                //>> ASB120315
                "Flete - Precio/Kg (Divisa)" :=
                    ROUND(
                    CurrExchRate.ExchangeAmtLCYToFCY(
                        WORKDATE, "Currency Code",
                        "Flete - Precio/Kg (Euros)", "Currency Factor"),
                    Currency."Unit-Amount Rounding Precision");

                // IF PackingList.FINDFIRST THEN
                //     PackingList.DELETEALL;

                TotalBruto := 0;

                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", "Document Type");
                SalesLine.SETRANGE("Document No.", "No.");
                SalesLine.SETRANGE(SalesLine.Type, SalesLine.Type::Item);
                IF SalesLine.FINDFIRST THEN
                    REPEAT
                        Albaran.get(SalesLine."Shipment No.");
                        PackingList.SetRange("Tipo Registro", 0);
                        PackingList.SetRange("Nº Pedido", Albaran."Order No.");
                        PackingList.FindFirst();
                        PackingList.CALCFIELDS("Total Peso Bruto (Kg)");
                        TotalBruto += PackingList."Total Peso Bruto (Kg)";
                    UNTIL SalesLine.NEXT = 0;

                "Importe Flete (Divisa)" := ROUND(TotalBruto * "Flete - Precio/Kg (Divisa)", 0.01);
                //<< ASB120315
            end;
        }
        field(50003; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Importe Seguro (Divisa)';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Line"."Importe Seguro (Divisa)" WHERE("Document Type" = FIELD("Document Type")));
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio calcformula';

        }
        field(50103; "Importe Seguro (Divisa) New"; Decimal)
        {
            Caption = 'Insurance Amount (Currency)';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Line"."Importe Seguro (Divisa)" WHERE("Document Type" = FIELD("Document Type"), "Document No." = field("No.")));
            Editable = false;

        }
        //+Q17181 FIN005
        field(50004; "Gastos Aduana Destino (Euros)"; Decimal)
        {
            Caption = 'Destination Customs Expenses (Currency)';
            DataClassification = ToBeClassified;
        }
        field(50005; "Gastos Aduana Destino (Divisa)"; Decimal)
        {
            Caption = 'Destination Customs Expenses (Currency)';
            DataClassification = ToBeClassified;
        }
        //-Q17181 FIN005
        field(50006; "Flete - Precio/Kg (Divisa)"; Decimal)
        {
            Caption = 'Freight - Price/Kg (Currency)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                //>> ASB190116
                IF ("Document Type" = "Document Type"::Quote) THEN
                    TESTFIELD(Status, Status::Open);
                //<< ASB190116
            end;
        }
        field(50007; "Importe Flete (Divisa)"; Decimal)
        {
            Caption = 'Freight Amount (Currency)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                //>> ASB190116
                IF ("Document Type" = "Document Type"::Quote) THEN
                    TESTFIELD(Status, Status::Open);
                //<< ASB190116
            end;
        }
        field(500100; "Importe Flete"; Decimal)
        {
            Caption = 'Freight Amount';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Document Type" = "Document Type"::Order then begin
                    if "Currency Code" = '' then
                        "Importe Flete (Divisa)" := "Importe Flete"
                    else
                        "Importe Flete (Divisa)" := "Importe Flete" * "Currency Factor";
                end;
            end;
        }
        field(50021; "Población Incoterm"; Code[10])
        {
            Caption = 'Incoterm Population';
            DataClassification = ToBeClassified;
            TableRelation = "Población Incoterm";
        }
        field(50008; "CRM QuoteId"; Code[20])
        {
            Caption = 'CRM QuoteId';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Tipo Oferta" := "Tipo Oferta"::Vinculante;
            end;
        }
        field(50010; "Ok Logistica"; Boolean)
        {
            Caption = 'Ok Logistica';
            DataClassification = ToBeClassified;
        }
        field(50020; "Receivable Bank"; Code[20])
        {
            Caption = 'Receivable Bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }

        field(50022; "Rev. Logistica"; Boolean)
        {
            Caption = 'Logistic Revision';
            DataClassification = ToBeClassified;
        }
        field(50025; "Num. Oferta CRM"; Code[20])
        {
            Caption = 'CRM Quote No.';
            DataClassification = ToBeClassified;
        }
        field(50030; Muestra; Boolean)
        {
            Caption = 'Sample';
            DataClassification = ToBeClassified;
        }
        field(50031; "Nº pedido"; Code[20])
        {
            Caption = 'Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
        }
        field(50032; "Imagen"; Media)
        {
            Caption = 'Order image';
            DataClassification = ToBeClassified;
        }
        field(50040; "Final Customer"; Code[20])
        {
            Caption = 'Final Customer';
            DataClassification = ToBeClassified;
        }
        field(50051; "Descripción producto"; Text[50])
        {
            Caption = '';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'No se utiliza campo';
        }
        field(50060; "Nº devolución"; Code[20])
        {
            Caption = 'Return number';
            DataClassification = ToBeClassified;
        }
        field(50085; "Razon social tercero"; Text[10])
        {
            Caption = 'Third company name';
            DataClassification = ToBeClassified;
        }
        field(50086; "NIF/IVA tercero"; Text[10])
        {
            Caption = 'NIF/IVA third';
            DataClassification = ToBeClassified;
        }
        field(50087; "IdType tercero"; Option)
        {
            Caption = 'IdType third';
            DataClassification = ToBeClassified;
            OptionMembers = "01 - NACIONAL","02 - NIF/IVA INTRACOM";
        }
        field(50088; "Alm. gestion tercero"; Boolean)
        {
            Caption = 'Third party management warehouse';
            DataClassification = ToBeClassified;
        }
        field(50089; "Direccion almacen"; Text[12])
        {
            Caption = 'Warehouse Address';
            DataClassification = ToBeClassified;
        }
        field(50090; "V. Bienes Consigna"; Boolean)
        {
            Caption = 'V. Bienes Consigna';
            DataClassification = ToBeClassified;
        }
        field(50094; "No subir SII"; Boolean)
        {
            Caption = 'No subir SII';
            DataClassification = ToBeClassified;
        }
        field(50095; FacturacionDispAdicionalTer; Boolean)
        {
            Caption = 'FacturacionDispAdicionalTer';
            DataClassification = ToBeClassified;
        }
        field(50096; "Ref. Externa"; Text[60])
        {
            Caption = 'Ref. Externa';
            DataClassification = ToBeClassified;
        }
        field(50097; "Factura Simplificada Id. Dest."; Boolean)
        {
            Caption = 'Factura Simplificada Id. Dest.';
            DataClassification = ToBeClassified;
        }
        field(50098; "Situación del Inmueble"; Option)
        {
            Caption = 'Property Location';
            DataClassification = ToBeClassified;
            OptionMembers = ,"1 Inmueble con referencia catastral situado en cualquier punto del territorio español excepto País Vasco y Navarra","2 Inmueble situado en la Comunidad Autónoma del País Vasco o en la Comunidad Foral de Navarra","3 Inmueble en cualquiera de las situaciones anteriores pero sin referencia catastral","4 inmueble situado en el extrangero";
        }
        field(50099; "Ref. Catastral"; Code[30])
        {
            Caption = 'Cadastral reference';
            DataClassification = ToBeClassified;
        }
        field(50150; "Tiene Prepacking"; Boolean)
        {
            Caption = 'Has Prepacking';
            DataClassification = ToBeClassified;
        }
        field(50500; "Tipo Oferta"; Option)
        {
            Caption = 'Quote Type';
            DataClassification = ToBeClassified;
            OptionMembers = Informativa,Vinculante;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
                MOEHS001: Label 'Target company Quote must be informed';
            begin
                //>> ASB190116
                IF ("Document Type" = "Document Type"::Quote) THEN
                    TESTFIELD(Status, Status::Open);
                //<< ASB190116

                //>> ASB280515
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", "Document Type");
                SalesLine.SETRANGE("Document No.", "No.");
                IF SalesLine.FINDFIRST THEN
                    REPEAT
                        SalesLine."Tipo Oferta" := "Tipo Oferta";
                        SalesLine.MODIFY;
                    UNTIL SalesLine.NEXT = 0;
                //<< ASB280515

                //>> ASB240915
                IF ("Tipo Oferta" = "Tipo Oferta"::Vinculante) AND ("Order Company Target" = '') THEN
                    ERROR(MOEHS001);
                //<< ASB240915
            end;
        }
        field(50550; "Estado Oferta"; Option)
        {
            Caption = 'Quote Status';
            DataClassification = ToBeClassified;
            OptionMembers = "En progreso",Aceptada,Perdida;


        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
            TableRelation = "Area Manager".Code;
            //ValidateTableRelation = false;


            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                //>> ASB190116
                IF ("Document Type" = "Document Type"::Quote) THEN
                    TESTFIELD(Status, Status::Open);
                //<< ASB190116

                //>> ASB190116
                IF "Document Type" = "Document Type"::Quote THEN BEGIN
                    SalesLine.RESET;
                    SalesLine.SETRANGE("Document Type", "Document Type");
                    SalesLine.SETRANGE("Document No.", "No.");
                    IF SalesLine.FINDFIRST THEN
                        REPEAT
                            SalesLine."Area Manager" := "Area Manager";
                            SalesLine.MODIFY;
                        UNTIL SalesLine.NEXT = 0;
                END;
                //<< ASB190116
            end;

            // trigger OnLookup()
            // var
            //     Customer: Record Customer;
            //     IsHandled: Boolean;
            // begin
            //     IsHandled := false;

            //     if IsHandled then
            //         exit;

            //     if "Bill-to Customer No." <> '' then
            //         Customer.Get("Bill-to Customer No.");

            //     if Customer.LookupCustomer(Customer) then begin
            //         xRec := Rec;
            //         "Area Manager" := Customer."Area Manager";
            //         Validate("Bill-to Customer No.", Customer."No.");
            //     end;
            // end;

        }
        field(50800; "Status order"; Code[10])
        {
            Caption = 'Status order';
            DataClassification = ToBeClassified;
            TableRelation = "Order status Code";

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                SalesLine.Reset();
                SalesLine.SetRange("Document Type", Rec."Document Type");
                SalesLine.SetRange("Document No.", Rec."No.");
                if SalesLine.FindFirst() then begin
                    SalesLine."Status order" := Rec."Status order";
                    SalesLine.Modify();
                end;
            end;
        }
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        field(58006; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58007; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        field(58008; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58010; "Logistics Request Inside"; Text[2048])
        {
            Caption = 'Logistics Request Inside';
            DataClassification = ToBeClassified;
        }
        field(58011; "Previsión"; Boolean)
        {
            Caption = 'Previsión';
            DataClassification = ToBeClassified;
        }
        field(58015; "Nº envio S4"; Integer)
        {
            Caption = 'Shipment number S4';
            DataClassification = ToBeClassified;
        }
        field(58016; "Fecha salida almacén"; Date)
        {
            Caption = 'Warehouse exit date';
            DataClassification = ToBeClassified;
        }
        field(58090; "Pedido preparado"; Boolean)
        {
            Caption = 'Prepared order';
            DataClassification = ToBeClassified;
        }
        field(58091; "Pedido Recogido"; Boolean)
        {
            Caption = 'Order Picked Up';
            DataClassification = ToBeClassified;
        }
        //+Q15942 FR
        field(58092; "Shipping E-mail"; Text[100])
        {
            Caption = 'Shipping E-mail';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        //-Q15942 FR

        field(58093; "Extended Name"; Text[250])
        {
            Caption = 'Extended Name';
            Editable = false;
            DataClassification = ToBeClassified;
            TableRelation = Customer."Extended Name";

            //ValidateTableRelation = false;
            trigger OnLookup()
            var
                Customer: Record Customer;
                IsHandled: Boolean;
            begin
                IsHandled := false;

                if IsHandled then
                    exit;

                if "Bill-to Customer No." <> '' then
                    Customer.Get("Bill-to Customer No.");

                if Customer.LookupCustomer(Customer) then begin
                    xRec := Rec;
                    "Extended Name" := Customer."Extended Name";
                    Validate("Bill-to Customer No.", Customer."No.");
                end;
            end;
        }
        //ALM019 -
        field(58094; "Logistic Request"; Text[2048])
        {
            Caption = 'Logistic Request';
            DataClassification = CustomerContent;
        }
        field(58095; "Location Request"; Text[2048])
        {
            Caption = 'Location Request';
            DataClassification = CustomerContent;
        }
        field(58096; "Laboratoy Request"; Text[2048])
        {
            Caption = 'Laboratory Request';
            DataClassification = CustomerContent;
        }
        //ALM019 +

        field(58097; "Producto ADR"; Boolean)
        {
            Caption = 'ADR Item';
            DataClassification = ToBeClassified;
        }
        field(58098; "Tiene Packing"; Boolean)
        {
            Caption = 'Has Packing';
            FieldClass = FlowField;
            CalcFormula = exist("Cab. Pre-Packing List" where("Tipo Registro" = const("Cab. Packing List"), "Nº Pedido" = field("No.")));

        }
        field(58099; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = Min("Sales Line".Description WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), Type = CONST(Item)));

        }
        field(58100; "Client Remarks"; Text[2048])
        {
            Caption = 'Client Remarks';
            DataClassification = ToBeClassified;
        }
        field(58101; "Fecha/Hora Packing"; DateTime)
        {
            Caption = 'Packing DateTime';
            DataClassification = ToBeClassified;
        }
        field(58102; "PRE-COA"; Boolean)
        {
            Caption = 'PRE-COA';
            DataClassification = ToBeClassified;
        }
        field(58103; "PRE-DOCS"; Boolean)
        {
            Caption = 'PRE-DOCS';
            DataClassification = ToBeClassified;
        }
        field(58104; "Fecha PRE-COA"; Date)
        {
            Caption = 'PRE-COA Date';
            DataClassification = ToBeClassified;
        }
        field(58105; "Fecha PRE-DOCS"; Date)
        {
            Caption = 'PRE-DOCS Date';
            DataClassification = ToBeClassified;
        }

        // modify("Promised Delivery Date")
        // {
        //     trigger OnAfterValidate()
        //     begin
        //         "Shipment Date" := "Promised Delivery Date";
        //     end;
        // }

        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                Customer: Record Customer;
                Company: Record "Company Information";
            begin
                Customer.Reset();
                Customer.get("Sell-to Customer No.");
                Company.get();
                "Extended Name" := Customer."Extended Name";
                "Area Manager" := Customer."Area Manager";
                "Order Company Target" := company."Comunitation Name";
                "Logistics Request Inside" := Customer."Logistics Request Inside";
                //"Receivable Bank" := Customer."Receivable bank";
                if "Document Type" = "Document Type"::Order then begin
                    "Tipo Oferta" := "Tipo Oferta"::Vinculante;
                end
                else
                    "Tipo Oferta" := "Tipo Oferta"::Informativa;
            end;
        }

        modify("Transport Method")
        {
            trigger OnAfterValidate()
            var
                SalesLine: Record "Sales Line";
                ItemVariant: Record "Item Variant";
                PalletsPerShipment: Record "Pallets per shipment";
            begin
                SalesLine.Reset();
                SalesLine.SetRange("Document No.", Rec."No.");
                SalesLine.SetRange("Document Type", Rec."Document Type");
                if SalesLine.FindSet() then
                    repeat
                        PalletsPerShipment.Reset();
                        PalletsPerShipment.SetRange("Transport Method", Rec."Transport Method");
                        if PalletsPerShipment.FindFirst() then
                            SalesLine."Pallet Code" := PalletsPerShipment."Pallet Code";

                        if ItemVariant.Get(SalesLine."No.", SalesLine."Variant Code") then begin
                            if SalesLine.Quantity / ItemVariant."Cdad. por envase" <= 2 then begin
                                PalletsPerShipment.Reset();
                                PalletsPerShipment.SetRange("Small Pallet", true);
                                if PalletsPerShipment.FindFirst() then
                                    SalesLine."Pallet Code" := PalletsPerShipment."Pallet Code";
                            end;
                        end;
                        SalesLine.Modify();
                    until SalesLine.Next() = 0;
            end;
        }
        // modify("No.")
        // {
        //     trigger OnBeforeValidate()
        //     begin
        //         if "Document Type" = "Document Type"::Order then begin
        //             "Tipo Oferta" := "Tipo Oferta"::Vinculante;
        //             rec.Modify();
        //         end;
        //     end;
        // }

    }

    trigger OnBeforeModify()
    begin

    end;

    procedure SendRecords2()
    var
        DocumentSendingProfile: Record "Document Sending Profile";
        ReportSelections: Record "Report Selections";
        DocTxt: Text[150];
    begin
        CheckMixedDropShipment;
        //OnSendRecordsOnAfterCheckMixedDropShipment(Rec);

        GetReportSelectionsUsageFromDocumentType(ReportSelections.Usage, DocTxt, 36);

        DocumentSendingProfile.SendVendorRecords(
          ReportSelections.Usage.AsInteger(), Rec, DocTxt, "Sell-to Customer No.", "No.",
          FieldNo("Sell-to Customer No."), FieldNo("No."));
    end;

    local procedure CheckMixedDropShipment()
    var
        MixedDropshipmentErr: Label 'You cannot print the return purchase order because it contains one or more lines for drop shipment in addition to regular purchase lines.';
    begin
        if HasMixedDropShipment then
            Error(MixedDropshipmentErr);
    end;

    local procedure HasMixedDropShipment(): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        HasDropShipmentLines: Boolean;
    begin
        PurchaseLine.SetRange("Document Type", "Document Type");
        PurchaseLine.SetRange("Document No.", "No.");
        PurchaseLine.SetFilter("No.", '<>%1', '');
        PurchaseLine.SetFilter(Type, '%1|%2', PurchaseLine.Type::Item, PurchaseLine.Type::"Fixed Asset");
        PurchaseLine.SetRange("Drop Shipment", true);

        HasDropShipmentLines := not PurchaseLine.IsEmpty;

        PurchaseLine.SetRange("Drop Shipment", false);

        exit(HasDropShipmentLines and not PurchaseLine.IsEmpty);
    end;

    local procedure GetReportSelectionsUsageFromDocumentType(var ReportSelectionsUsage: Enum "Report Selection Usage"; var DocTxt: Text[150]; Aux: Integer)
    var
        ReportSelections: Record "Report Selections";
        ReportDistributionMgt: Codeunit "Report Distribution Management";
        ReportUsage: Option;
    begin
        DocTxt := ReportDistributionMgt.GetFullDocumentTypeText(Rec);


        ReportUsage := Aux;
        //OnAfterGetReportSelectionsUsageFromDocumentType(Rec, ReportUsage, DocTxt);
        ReportSelectionsUsage := "Report Selection Usage".FromInteger(ReportUsage);
    end;




}