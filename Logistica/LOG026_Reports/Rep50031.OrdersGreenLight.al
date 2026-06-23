report 50031 "Orders green light"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/Log026_Reports/OrdersGreenLight.rdl';
    Caption = 'Luz verde planta';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Header"; 36)
        {
            DataItemTableView = SORTING("Document Type", "No.")
                                ORDER(Ascending)
                                WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "Promised Delivery Date", Status;
            column(CompanyName; COMPANYNAME)
            {
            }
            column(H_No; "Sales Header"."No.")
            {
                IncludeCaption = true;
            }
            column(H_Bname; "Sales Header"."Bill-to Name")
            {
                IncludeCaption = true;
            }
            column(H_ShName; "Sales Header"."Ship-to Name")
            {
                IncludeCaption = true;
            }
            column(H_SeName; "Sales Header"."Sell-to Customer Name")
            {
                IncludeCaption = true;
            }
            column(H_HDate; "Sales Header"."Shipment Date")
            {
                IncludeCaption = true;
            }
            column(H_Stat; "Sales Header".Status)
            {
                IncludeCaption = true;
            }
            column(H_StatOrd; "Sales Header"."Status order")
            {
                IncludeCaption = true;
            }
            column(H_Curr; "Sales Header"."Currency Code")
            {
                IncludeCaption = true;
            }
            column(H_NoCapt; FIELDCAPTION("Sales Header"."No."))
            {
            }
            column(H_BnameCapt; FIELDCAPTION("Sales Header"."Bill-to Name"))
            {
            }
            column(H_ShNameCapt; FIELDCAPTION("Sales Header"."Ship-to Name"))
            {
            }
            column(H_SeNameCapt; FIELDCAPTION("Sales Header"."Sell-to Customer Name"))
            {
            }
            column(H_HDateCapt; FIELDCAPTION("Sales Header"."Promised Delivery Date"))
            {
            }
            column(H_StatCapt; FIELDCAPTION("Sales Header".Status))
            {
            }
            column(H_StatOrdCapt; FIELDCAPTION("Sales Header"."Status order"))
            {
            }
            column(H_CurrCapt; FIELDCAPTION("Sales Header"."Currency Code"))
            {
            }
            dataitem("Sales Line"; 37)
            {
                DataItemLink = "Document No." = FIELD("No.");
                DataItemTableView = SORTING("Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Shipment Date")
                                    ORDER(Ascending)
                                    WHERE(Type = CONST(Item));
                RequestFilterFields = "No.";
                column(L_Prod; "Sales Line"."No.")
                {
                    IncludeCaption = true;
                }
                column(L_Desc; "Sales Line".Description)
                {
                    IncludeCaption = true;
                }
                column(L_Quant; "Sales Line".Quantity)
                {
                    IncludeCaption = true;
                }
                column(L_UM; "Sales Line"."Unit of Measure")
                {
                    IncludeCaption = true;
                }
                column(L_ProdCapt; FIELDCAPTION("Sales Line"."No."))
                {
                }
                column(L_DescCapt; FIELDCAPTION("Sales Line".Description))
                {
                }
                column(L_QuantCapt; FIELDCAPTION("Sales Line".Quantity))
                {
                }
                column(L_UMCapt; FIELDCAPTION("Sales Line"."Unit of Measure"))
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

