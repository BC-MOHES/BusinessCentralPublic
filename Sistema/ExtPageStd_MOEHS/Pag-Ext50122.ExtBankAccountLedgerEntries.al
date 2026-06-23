/// <summary>
/// PageExtension ExtBankAccountLedgerEntries (ID 50122) extends Record Bank Account Ledger Entries.
/// </summary>
pageextension 50122 "ExtBankAccountLedgerEntries" extends "Bank Account Ledger Entries"
{
    layout
    {
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(271), "Source Subtype Filter" = field("Document Type"), "Source Ref. No. Filter" = field("Entry No.");
            }
        }

        addlast(Control1)
        {
            field("Exportado a XRT"; Rec."Exportado a XRT")
            {
                ApplicationArea = All;
            }

            field("Fecha exportación XRT"; Rec."Fecha exportación XRT")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action("Exportar a XRT")
            {
                ApplicationArea = All;
                Caption = 'Exportar a XRT';
                Image = Export;

                trigger OnAction()
                begin
                    Report.Run(50018, true, true);
                end;
            }
        }
    }


}