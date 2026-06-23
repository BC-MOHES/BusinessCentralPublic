/// <summary>
/// PageExtension ExtVendorLedgerEntries (ID 50121) extends Record Vendor Ledger Entries.
/// </summary>
pageextension 50121 "ExtVendorLedgerEntries" extends "Vendor Ledger Entries"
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
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(25), "Source Subtype Filter" = field("Document Type"), "Source Ref. No. Filter" = field("Entry No.");
            }
        }
    }
}