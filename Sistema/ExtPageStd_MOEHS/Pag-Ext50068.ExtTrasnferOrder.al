pageextension 50068 "ExtTrasnferOrder" extends "Sales Return Order"
{
    actions
    {
        addfirst(processing)
        {
            action("Enviar mail")
            {
                ApplicationArea = All;
                Caption = 'Send mail';
                Ellipsis = true;
                Image = Email;
                Promoted = true;
                PromotedCategory = Category11;
                PromotedIsBig = true;
                ToolTip = 'Send a sales order confirmation by email. The attachment is sent as a .pdf.';

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesHeader);
                    SalesHeader.SendRecords2;
                end;
            }
        }
    }

    var
        DocPrint: Codeunit "Document-Print";
}