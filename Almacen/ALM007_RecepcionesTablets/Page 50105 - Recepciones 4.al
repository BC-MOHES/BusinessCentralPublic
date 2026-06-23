page 50105 "Recepciones 4"
{
    // 221 13.11.20 VCC Añadir filtro Nº línea en función SetSubPage.

    PageType = Card;
    SourceTable = 7317;
    InsertAllowed = false;
    DeleteAllowed = false;


    layout
    {
        area(content)
        {
            field(PedidoNo; "Source No.")
            {
                Caption = 'Order No.';
                Style = Strong;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            part(ItemTrackingLines; 50106)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    procedure SetSubPage(NoPedido: Code[20]; NoLineaPedido: Integer; QttyToReceiveBase: Decimal)
    var
        PurchaseLine: Record 39;
        TrackingSpecification: Record 336;
        ArrayQuantity: array[3] of Decimal;
    begin
        PurchaseLine.SETRANGE("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SETRANGE("Document No.", NoPedido);
        //-221
        PurchaseLine.SETRANGE("Line No.", NoLineaPedido);
        //+221
        PurchaseLine.FINDFIRST;
        TrackingSpecification.InitFromPurchLine(PurchaseLine);
        CurrPage.ItemTrackingLines.PAGE.SetSourceSpec(TrackingSpecification, PurchaseLine."Expected Receipt Date");
        ArrayQuantity[1] := DATABASE::"Warehouse Receipt Line";
        ArrayQuantity[2] := QttyToReceiveBase;
        ArrayQuantity[3] := 0;
        CurrPage.ItemTrackingLines.PAGE.SetSecondSourceQuantity(ArrayQuantity);
    end;

    procedure SetSubPage2(NoPedido: Code[20]; NoLineaPedido: Integer; QttyToReceiveBase: Decimal)
    var
        PurchaseLine: Record 39;
        TrackingSpecification: Record 336;
        ArrayQuantity: array[3] of Decimal;
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SETRANGE("Document Type", SalesLine."Document Type"::"Return Order");
        SalesLine.SETRANGE("Document No.", NoPedido);
        //-221
        SalesLine.SETRANGE("Line No.", NoLineaPedido);
        //+221
        SalesLine.FINDFIRST;
        TrackingSpecification.InitFromSalesLine(SalesLine);
        CurrPage.ItemTrackingLines.PAGE.SetSourceSpec(TrackingSpecification, SalesLine."Promised Delivery Date");
        ArrayQuantity[1] := DATABASE::"Warehouse Receipt Line";
        ArrayQuantity[2] := QttyToReceiveBase;
        ArrayQuantity[3] := 0;
        CurrPage.ItemTrackingLines.PAGE.SetSecondSourceQuantity(ArrayQuantity);
    end;
}

