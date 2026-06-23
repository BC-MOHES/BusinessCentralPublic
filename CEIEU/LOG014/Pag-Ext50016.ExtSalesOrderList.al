pageextension 50016 "ExtSalesOrderList" extends "Sales Order List"
{
    layout
    {
        addfirst(factboxes)
        {
            part("Detalles logística Factbox"; "Detalles logística Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No.");
                Visible = true;
            }
            part(CDCDocumentFiles_; "CDC Document Files Factbox")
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
        addlast(Control1)
        {

            field("Promised Delivery Date"; "Promised Delivery Date")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Fecha envío almacén"; "Fecha salida almacén")
            {
                ApplicationArea = All;
            }
            field("Fecha/Hora Packing"; "Fecha/Hora Packing")
            {
                ApplicationArea = All;
            }
            field("CRM QuoteId"; "CRM QuoteId")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Tipo Oferta"; "Tipo Oferta")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Item Description"; "Item Description")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            // field(DescProduct; DescProduct)
            // {
            //     Caption = 'Item Description antiguo';
            //     ApplicationArea = All;
            //     StyleExpr = StatusStyle;
            // }
            field(CantidadProduct; CantidadProduct)
            {
                Caption = 'Item Quantity';
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field(PrecioProduct; PrecioProduct)
            {
                Caption = 'Unit Price';
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field(UMProduct; UMProduct)
            {
                Caption = 'Unit of measure';
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field(AmountProduct; AmountProduct)
            {
                Caption = 'Amount';
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Status order"; "Status order")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Order Company Target"; "Order Company Target")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field(Muestra; Muestra)
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
                Caption = 'CIF/NIF';
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Payment Method Code"; "Payment Method Code")
            {

                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Transport Method"; "Transport Method")
            {

                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Población Incoterm"; "Población Incoterm")
            {

                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Pedido preparado"; "Pedido preparado")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Pedido Recogido"; "Pedido Recogido")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Producto ADR"; "Producto ADR")
            {
                ApplicationArea = All;
                StyleExpr = StatusStyle;
            }
            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
            }
            field("Tiene Packing"; "Tiene Packing")
            {
                ApplicationArea = All;
            }
            field("Total Cdad. Pallets"; g_intNoPallets)
            {
                ApplicationArea = All;
            }

            field(FechaEnvioLinea; FechaEnvioLinea)
            {
                ApplicationArea = All;
                Caption = 'Shipping Date Line';
            }
            field("Location Request"; "Location Request")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Requirements';
            }
            field("Logistic Request"; "Logistic Request")
            {
                ApplicationArea = All;
                Caption = 'Logistics Requirements';
            }
            field("Laboratoy Request"; "Laboratoy Request")
            {
                ApplicationArea = All;
                Caption = 'QC Requirements';
            }
            field("Client Remarks"; "Client Remarks")
            {
                ApplicationArea = All;
                Caption = 'Client Remarks';
            }
        }
        modify("Shipment Date")
        {
            ApplicationArea = All;
            Visible = true;
        }
        modify("No.")
        {
            StyleExpr = StatusStyle;
        }
        modify("Sell-to Customer No.")
        {
            StyleExpr = StatusStyle;
        }
        modify("Sell-to Customer Name")
        {
            StyleExpr = StatusStyle;
        }
        modify("Location Code")
        {
            StyleExpr = StatusStyle;
        }
        modify("External Document No.")
        {
            StyleExpr = StatusStyle;
        }
        modify("Assigned User ID")
        {
            StyleExpr = StatusStyle;
        }
        modify("Document Date")
        {
            StyleExpr = StatusStyle;
        }
        modify(Status)
        {
            StyleExpr = StatusStyle;
        }
        modify("Completely Shipped")
        {
            StyleExpr = StatusStyle;
        }
        modify(Amount)
        {
            StyleExpr = StatusStyle;
        }
        modify("Amount Including VAT")
        {
            StyleExpr = StatusStyle;
        }
        modify("Amt. Ship. Not Inv. (LCY)")
        {
            StyleExpr = StatusStyle;
        }
        modify("Amt. Ship. Not Inv. (LCY) Base")
        {
            StyleExpr = StatusStyle;
        }

    }
    actions
    {
        modify(Reopen)
        {
            ShortCutKey = 'Ctrl+F8';
        }
        modify(Release)
        {
            trigger OnBeforeAction()
            var
                Item: Record Item;
                PurchLine: Record "Purchase Line";
                SalesLine: Record "Sales Line";
                Text001: Label 'Pallet Code must be informed if the line is of type Item';
            begin
                SalesLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", Rec."No.");
                if SalesLine.FindFirst() then begin
                    if SalesLine.Type = SalesLine.Type::Item then begin
                        if SalesLine."Pallet Code" = '' then
                            Error(Text001);
                    end;
                end;
            end;
        }

        addlast("&Print")
        {
            //Q15944 -
            action(PrintRelatedDoc)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Print Related Documents';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Print all related documents, such as; Sales Order, Packing list; Posted Sales Shipment, Posted Sales Invoice.';
                Promoted = true;
                PromotedCategory = Category8;

                trigger OnAction()
                var
                    MoehsMgt: Codeunit "Moehs Mgt.";

                begin
                    MoehsMgt.SalesPrintRelatedDocuments(Rec.RecordId);
                end;
            }
            //Q15944 +

            action("Luz verde planta")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Green light plant';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Category8;

                trigger OnAction()
                var
                    LuzVerde: Report "Orders green light";

                begin
                    LuzVerde.Run();
                end;
            }
        }
        addlast("O&rder")
        {
            action("Logística")
            {
                ApplicationArea = All;
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Logística";
                RunPageLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
            }
        }

        addlast(processing)
        {
            action(ShowPrePacking)
            {
                ApplicationArea = All;
                Caption = 'Show Pre-Packing List';
                Image = PickLines;
                trigger OnAction()
                var
                    TPreCabPackList: Record "Cab. Pre-Packing List";
                    TPreCabPackListPAGE: Page "Cab. Pre-Packing List Card";
                    TPreCabPackGRListPAGE: Page "Cab. Pre-Packing GR List Card";
                    MOEHS001: Label 'Packing List doesn´t exist';
                begin
                    TPreCabPackList.SETRANGE("Tipo Registro", 0);
                    TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                    IF NOT TPreCabPackList.FINDFIRST THEN
                        ERROR(MOEHS001)
                    ELSE BEGIN
                        CLEAR(TPreCabPackListPAGE);
                        TPreCabPackList.SETRANGE("Tipo Registro", 0);
                        TPreCabPackList.SETRANGE("Nº Pedido", "No.");
                        TPreCabPackList.FINDFIRST;

                        if TPreCabPackList."Packing en GR" then begin
                            TPreCabPackGRListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackGRListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackGRListPAGE.EditarPage(FALSE);
                            TPreCabPackGRListPAGE.RUN;
                        end
                        else begin
                            TPreCabPackListPAGE.SETTABLEVIEW(TPreCabPackList);
                            TPreCabPackListPAGE.SETRECORD(TPreCabPackList);
                            TPreCabPackListPAGE.EditarPage(FALSE);
                            TPreCabPackListPAGE.RUN;
                        end;
                    END;
                end;
            }

            action("Marcar/Desmarcar pedido preparado")
            {
                ApplicationArea = All;
                Image = CheckList;
                // Promoted = true;
                // PromotedCategory = Category8;

                trigger OnAction()
                begin
                    if Rec."Pedido preparado" = false then
                        Rec."Pedido preparado" := true
                    else
                        Rec."Pedido preparado" := false;
                    Rec.Modify();
                end;
            }
            action("Marcar/Desmarcar pedido recogido")
            {
                ApplicationArea = All;
                Image = CheckList;
                // Promoted = true;
                // PromotedCategory = Category8;

                trigger OnAction()
                begin
                    if Rec."Pedido Recogido" = false then
                        Rec."Pedido Recogido" := true
                    else
                        Rec."Pedido Recogido" := false;
                    Rec.Modify();
                end;
            }
            action("Expedir")
            {
                ApplicationArea = All;
                Image = SendTo;

                trigger OnAction()
                var
                    Expediciones: Page "Expediciones 1";
                begin
                    Expediciones.SetNoPedido(Rec."No.");
                    Expediciones.Run();
                end;
            }
        }

        addlast(Reporting)
        {
            action("Imprimir proforma")
            {
                Image = Print;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    Commit();
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Proforma Invoice Order", true, true, Rec);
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
        StatusStyle: Text;
        g_intNoPallets: Integer;
        FechaEnvioLinea: Date;

    trigger OnAfterGetRecord()
    var
        Lineas: Record "Sales Line";
        CabPrePackingList: Record "Cab. Pre-Packing List";

    begin
        Lineas.SetRange("Document Type", Rec."Document Type");
        Lineas.SetRange("Document No.", Rec."No.");
        if Lineas.FindFirst() then begin
            DescProduct := Lineas.Description;
            CantidadProduct := Lineas.Quantity;
            PrecioProduct := Lineas."Unit Price";
            UMProduct := Lineas."Unit of Measure Code";
            AmountProduct := Lineas.Amount;
            FechaEnvioLinea := Lineas."Shipment Date";
        end;
        GetColor();

        //No. Pallets
        g_intNoPallets := 0;
        CabPrePackingList.RESET;
        CabPrePackingList.SETRANGE("Tipo Registro", CabPrePackingList."Tipo Registro"::"Cab. Packing List");
        CabPrePackingList.SETRANGE("Nº Pedido", "No.");
        IF CabPrePackingList.FINDLAST THEN BEGIN
            CabPrePackingList.CALCFIELDS("Total Cdad. Pallets");
            g_intNoPallets := CabPrePackingList."Total Cdad. Pallets";
        END;

    end;

    procedure GetColor()
    var
        VarSalesOrder: Record "Sales Header";
    begin
        If Rec."Rev. Logistica" = true then
            StatusStyle := 'Favorable'
        else
            StatusStyle := '';

    end;
}