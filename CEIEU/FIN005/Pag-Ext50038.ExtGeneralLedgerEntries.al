pageextension 50038 "ExtGeneralLedgerEntries" extends "General Ledger Entries"
{
    //-INTERNA001: Añadir Factbox Document Capture en General Ledger Entries (20, List).

    //XGG 280525: Añadir campo Document Date a la page.
    layout
    {
        //+XGG 280525 >
        addafter("Posting Date")
        {

            field("Document Date"; "Document Date")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the entry''s document date.';
            }

        }
        //-XGG 280525

        addfirst(factboxes)
        {
            part(CDCDocumentFiles2; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(17), "Source Subtype Filter" = field("Document Type"), "Source Ref. No. Filter" = field("Entry No.");
            }
        }
        modify(CDCDocumentFiles)
        {
            Visible = false;
        }

    }
    //+INTERNA001
    actions
    {
        addlast(processing)
        {
            action("Informe Comisiones")
            {
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                var
                    GLEntry2: Record "G/L Entry";
                    DocumentNo: Code[20];
                    SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                    SalesInvoiceHeader: Record "Sales Invoice Header";
                begin
                    //+Q17181 FIN005
                    CurrPage.SetSelectionFilter(GLEntry2);
                    if GLEntry2.FindFirst() then begin
                        if strpos(GLEntry2."Document No.", '_') = 0 then
                            Error('El movimiento no pertenece a una comisión');

                        DocumentNo := ConvertStr(GLEntry2."Document No.", '_', ',');
                        DocumentNo := SelectStr(1, DocumentNo);

                        if SalesCrMemoHeader.Get(DocumentNo) then
                            Report.RunModal(REPORT::"Sales Commissions CrMemo", true, true, GLEntry2);
                        if SalesInvoiceHeader.Get(DocumentNo) then
                            Report.RunModal(REPORT::"Sales Commissions", true, true, GLEntry2);
                    end;
                    //-Q17181 FIN005
                end;
            }

        }
    }

}
