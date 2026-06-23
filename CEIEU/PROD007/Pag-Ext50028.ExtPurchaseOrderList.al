pageextension 50028 "ExtPurchaseOrderList" extends "Purchase Order List"
{
    layout
    {
        //Q15962 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles2; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(38), "Source Subtype Filter" = field("Document Type"), "Source No. Filter" = field("No.");
            }
        }
        //Q15962 +
        modify(CDCDocumentFiles)
        {
            Visible = false;
        }

        addlast(Control1)
        {
            field("Nº producto"; "Nº producto")
            {
                ApplicationArea = All;
            }

            field(DescProduct; DescProduct)
            {
                Caption = 'Item Description';
                ApplicationArea = All;

            }
            field(VariantProduct; VariantProduct)
            {
                Caption = 'Variant';
                ApplicationArea = All;
            }
            field(CantidadProduct; CantidadProduct)
            {
                Caption = 'Item Quantity';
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
            field(CasProduct; CasProduct)
            {
                Caption = 'Nº CAS';
                ApplicationArea = All;
            }

            field("Nº propuesta compra"; "Nº propuesta compra")
            {
                ApplicationArea = All;
            }
            field(Confirmado; Confirmado)
            {
                ApplicationArea = All;
            }
            field("Expected Receipt Date"; "Expected Receipt Date")
            {
                ApplicationArea = All;
            }

            field("Promised Receipt Date"; "Promised Receipt Date")
            {
                ApplicationArea = All;
            }
            field("Completely Received"; "Completely Received")
            {
                Caption = 'Reception';
                ApplicationArea = All;
            }
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
                ApplicationArea = All;
            }
            field("Pedido en homologación"; "Pedido en homologación")
            {
                ApplicationArea = All;
            }
            field(Completado; Completado)
            {
                ApplicationArea = All;
            }
            field("Nº Recepcion Almacen"; "Nº Recepcion Almacen")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addafter("F&unctions")
        {
            action("Importar pedido")
            {
                ApplicationArea = All;

                trigger OnAction()
                var
                    XMLpImportOrder: XmlPort 50003;
                begin
                    CLEAR(XMLpImportOrder);
                    XMLpImportOrder.RUN;
                    CurrPage.UPDATE;
                end;
            }
        }

        addfirst(Reporting)
        {
            action("Factura Interna Importacion Gastos")
            {
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                var
                    FacInterna: Report "Fact Interna Gastos Import";
                begin
                    FacInterna.Run();
                end;
            }
        }


    }



    var
        NoProduct: Code[20];
        DescProduct: Text[100];
        CantidadProduct: Decimal;
        UMProduct: Code[20];
        AmountProduct: Decimal;
        CasProduct: Code[20];
        VariantProduct: Code[20];
        StatusStyle: Text;

    trigger OnAfterGetRecord()
    var
        Lineas: Record "Purchase Line";
    begin
        Lineas.SetRange("Document Type", Rec."Document Type");
        Lineas.SetRange("Document No.", Rec."No.");
        if Lineas.FindFirst() then begin
            NoProduct := Lineas."No.";
            DescProduct := Lineas.Description;
            CantidadProduct := Lineas.Quantity;
            UMProduct := Lineas."Unit of Measure Code";
            AmountProduct := Lineas.Amount;
            VariantProduct := Lineas."Variant Code";
            CasProduct := Lineas."Nº CAS";
        end;


    end;
}