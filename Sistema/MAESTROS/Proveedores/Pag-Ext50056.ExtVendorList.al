/// <summary>
/// PageExtension "ExtVendorList" (ID 50056) extends Record Vendor List.
/// </summary>
pageextension 50056 ExtVendorList extends "Vendor List"
{
    layout
    {
        addlast(Control1)
        {
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
            }
        }

        addafter(CDCDocumentFiles)
        {
            part("Comment ListPart"; "Comment ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
        }

    }
}