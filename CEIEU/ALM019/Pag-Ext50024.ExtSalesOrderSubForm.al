pageextension 50024 "ExtSalesOrderSubForm" extends "Sales Order Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("Item type"; "Item Type")
            {
                ApplicationArea = All;
            }
            field("Order Company Target"; "Order Company Target")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("Calc. Description Item type"; "Calc. Description Item Type")
            {
                ApplicationArea = All;
            }

            field("Pallet Code"; "Pallet Code")
            {
                ApplicationArea = All;
            }

            field("Finish Type"; "Finish Type")
            {
                ApplicationArea = All;
            }
            //+Q17181 FIN005
            field("Salesperson Code"; Rec."Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("% Commission Salesperson"; Rec."% Commission Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 2nd Salesperson"; Rec."% Commission 2nd Salesperson")
            {
                ApplicationArea = All;
            }
            field("% Commission 3rt Salesperson"; Rec."% Commission 3rt Salesperson")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
            field("Packing List No."; "Packing List No.")
            {
                ApplicationArea = All;
            }
            field("Sell-to Customer No."; "Sell-to Customer No.")
            {
                ApplicationArea = All;
                Editable = true;
            }
            field("Bill-to Customer No."; "Bill-to Customer No.")
            {
                ApplicationArea = All;
                Editable = true;
            }
            field("SSCC Code"; "SSCC Code")
            {
                ApplicationArea = All;
            }
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                ShipmentsSpecifications: Record "Shipments Specifications";
                SalesHeader: Record "Sales Header";
                RequerimientosFactbox: Record "Editar factbox requerimientos";
            begin
                ShipmentsSpecifications.Reset();
                ShipmentsSpecifications.SetRange("Item No.", Rec."No.");
                ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                if ShipmentsSpecifications.FindFirst() then begin
                    SalesHeader.get(Rec."Document Type", Rec."Document No.");
                    SalesHeader."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                    SalesHeader."Location Request" := ShipmentsSpecifications."Location Request";
                    SalesHeader."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                    SalesHeader."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                    SalesHeader.Modify();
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
                // ShipmentsSpecifications.SetRange("Item No.", Rec."No.");
                // ShipmentsSpecifications.SetFilter("Customer No.", '<>%1', Rec."Sell-to Customer No.");
                // if ShipmentsSpecifications.FindFirst() then begin
                //     SalesHeader.get(Rec."Document Type", Rec."Document No.");
                //     SalesHeader."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                //     SalesHeader."Location Request" := ShipmentsSpecifications."Location Request";
                //     SalesHeader."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                //     SalesHeader.Modify();
                //     exit;
                // end;

                ShipmentsSpecifications.Reset();
                ShipmentsSpecifications.SetRange("Customer No.", Rec."Sell-to Customer No.");
                //ShipmentsSpecifications.SetFilter("Item No.", '<>%1', Rec."No.");
                ShipmentsSpecifications.SetRange("Item No.", '');
                if ShipmentsSpecifications.FindFirst() then begin
                    SalesHeader.get(Rec."Document Type", Rec."Document No.");
                    SalesHeader."Logistic Request" := ShipmentsSpecifications."Logistic Request";
                    SalesHeader."Location Request" := ShipmentsSpecifications."Location Request";
                    SalesHeader."Laboratoy Request" := ShipmentsSpecifications."Laboratory Request";
                    SalesHeader."Client Remarks" := ShipmentsSpecifications."Client Remarks";
                    SalesHeader.Modify();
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
        }
        modify("Variant Code")
        {
            Visible = true;
        }
        moveafter("No."; "Variant Code")

    }
}
