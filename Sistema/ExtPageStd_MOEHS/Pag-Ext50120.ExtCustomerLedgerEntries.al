/// <summary>
/// PageExtension ExtCustomerLedgerEntries (ID 50120) extends Record Customer Ledger Entries.
/// </summary>
pageextension 50120 "ExtCustomerLedgerEntries" extends "Customer Ledger Entries"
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
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(21), "Source Subtype Filter" = field("Document Type"), "Source Ref. No. Filter" = field("Entry No.");
            }
        }
    }
}