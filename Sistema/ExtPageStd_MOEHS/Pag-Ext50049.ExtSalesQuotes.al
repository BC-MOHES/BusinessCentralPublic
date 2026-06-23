pageextension 50049 "ExtSalesQuotes" extends "Sales Quotes"
{
    layout
    {
        addlast(Control1)
        {
            field("Shipment Date"; "Shipment Date")
            {
                ApplicationArea = All;
            }

            field("Promised Delivery Date"; "Promised Delivery Date")
            {
                ApplicationArea = All;
            }
            field("CRM QuoteId"; "CRM QuoteId")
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
            field(DescProduct; DescProduct)
            {
                Caption = 'Item Description';
                ApplicationArea = All;
            }
            field(CantidadProduct; CantidadProduct)
            {
                Caption = 'Item Quantity';
                ApplicationArea = All;
            }
            field(PrecioProduct; PrecioProduct)
            {
                Caption = 'Unit Price';
                ApplicationArea = All;
            }
            field(UMProduct; UMProduct)
            {
                Caption = 'Unit of measure';
                ApplicationArea = All;
            }
            field(AmountProduct; AmountProduct)
            {
                Caption = 'Amount';
                ApplicationArea = All;
            }
            field("Status order"; "Status order")
            {
                ApplicationArea = All;
            }
            field("Order Company Target"; "Order Company Target")
            {
                ApplicationArea = All;
            }
            field(Muestra; Muestra)
            {
                ApplicationArea = All;
            }
            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
            }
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
    }

    var
        DescProduct: Text[100];
        CantidadProduct: Decimal;
        PrecioProduct: Decimal;
        UMProduct: Code[20];
        AmountProduct: Decimal;

    trigger OnAfterGetRecord()
    var
        Lineas: Record "Sales Line";
    begin
        Lineas.SetRange("Document Type", Rec."Document Type");
        Lineas.SetRange("Document No.", Rec."No.");
        if Lineas.FindFirst() then begin
            DescProduct := Lineas.Description;
            CantidadProduct := Lineas.Quantity;
            PrecioProduct := Lineas."Unit Price";
            UMProduct := Lineas."Unit of Measure Code";
            AmountProduct := Lineas.Amount;
        end;

    end;
}