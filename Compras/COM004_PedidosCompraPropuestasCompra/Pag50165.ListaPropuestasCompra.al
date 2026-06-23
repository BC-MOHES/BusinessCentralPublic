page 50165 "Lista propuestas compra"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Proposal Header";
    SourceTableView = WHERE(Status = FILTER(Solicitado | Lanzado));
    CardPageId = "Cab. Propuesta Compra";
    Caption = 'Purchase proposal list';
    layout
    {
        area(Content)
        {
            repeater(Lista)
            {
                field("Numero de Propuesta"; No)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
                field(Fecha; Date)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
                field("Id. usuario"; "User ID")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
                field(Observaciones; Observations)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
                field(Estado; Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetColor();
    end;

    trigger OnDeleteRecord(): Boolean
    var
        Text001: Label 'Only purchase proposals with requested status can be deleted';
    begin
        if Rec.Status <> Rec.Status::Solicitado then
            Error(Text001);
    end;

    var
        StatusStyle: Text;

    procedure GetColor()
    begin
        if Rec.Status = Rec.Status::Lanzado then
            StatusStyle := 'StrongAccent'
        else
            StatusStyle := '';
    end;


}