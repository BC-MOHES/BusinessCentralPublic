page 50116 "Diferencia OP"
{
    Caption = 'Production Order Difference';
    PageType = List;
    SourceTable = "Production Order";
    SourceTableView = where("Order Structure Type" = filter('Manufacturing Structure'));
    CardPageId = "Released Production Order";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    // StyleExpr = LineStyle;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    // StyleExpr = LineStyle;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    // StyleExpr = LineStyle;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    // StyleExpr = LineStyle;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    StyleExpr = LineStyle;
                }
                field(QtyDiff; QtyDiff)
                {
                    ApplicationArea = All;
                    Caption = 'Production Order quantity difference';
                    StyleExpr = LineStyle;
                }
                field(QtyLine; QtyLine)
                {
                    ApplicationArea = All;
                    Caption = 'Line Quantity';
                    StyleExpr = LineStyle2;
                }
                field(QtyDiffLine; QtyDiffLine)
                {
                    ApplicationArea = All;
                    Caption = 'Difference in quantity line';
                    StyleExpr = LineStyle2;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Listado Consumos OP")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Print;
                Caption = 'Production Order Consumption List';

                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                    RpOP: Report 50020;
                begin
                    ProdOrder := Rec;
                    CurrPage.SetSelectionFilter(ProdOrder);
                    CLEAR(RpOP);
                    RpOP.SETTABLEVIEW(ProdOrder);
                    RpOP.RUNMODAL;
                end;
            }
        }
    }

    var
        QtyDiff: Decimal;
        QtyDiffLine: Decimal;
        QtyLine: Decimal;
        LineStyle: Text;
        LineStyle2: Text;


    trigger OnAfterGetRecord()
    var
        Env: Record "Production Order";
        QtyTotal: Decimal;
        QtyTotalLine: Decimal;
        Line: Record "Prod. Order Line";
        LineEnv: Record "Prod. Order Line";
        ItemLedgEntryEnv: Record "Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        Env.Reset();
        Env.SetRange("Origin Production Order", Rec."No.");
        if Env.FindSet() then begin
            repeat
                QtyTotal += Env.Quantity;
                //Cálculo líneas
                ItemLedgEntryEnv.Reset();
                ItemLedgEntryEnv.SetRange("Entry Type", ItemLedgEntryEnv."Entry Type"::Output);
                ItemLedgEntryEnv.SetRange("Document No.", Env."No.");
                ItemLedgEntryEnv.SetRange("Location Code", 'MOEHS');
                QtyTotalLine := 0;
                QtyDiff := 0;
                if ItemLedgEntryEnv.FindSet() then begin
                    repeat
                        QtyTotalLine += ItemLedgEntryEnv.Quantity;
                    until ItemLedgEntryEnv.Next() = 0;
                end;
            until Env.Next() = 0;
        end;

        QtyDiff := Rec.Quantity - QtyTotal;

        //Cálculo líneas
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
        ItemLedgEntry.SetRange("Document No.", Rec."No.");
        ItemLedgEntry.SetRange("Location Code", 'MOEHS');
        QtyLine := 0;
        QtyDiffLine := 0;
        if ItemLedgEntry.FindSet() then begin
            repeat
                QtyLine += ItemLedgEntry.Quantity;
            until ItemLedgEntry.Next() = 0;
            QtyDiffLine := QtyLine - QtyTotalLine;
        end;

        if QtyDiff < 0 then
            LineStyle := 'Attention';
        if QtyDiff > 0 then
            LineStyle := 'Favorable';
        if QtyDiff = 0 then
            LineStyle := 'None';

        if QtyDiffLine < 0 then
            LineStyle2 := 'Attention';
        if QtyDiffLine > 0 then
            LineStyle2 := 'Favorable';
        if QtyDiffLine = 0 then
            LineStyle2 := 'None';
    end;
}