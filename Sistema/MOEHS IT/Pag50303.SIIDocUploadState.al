page 50303 "SII Doc. Upload State"
{
    ApplicationArea = All;
    Caption = 'SII Doc. Upload State';
    PageType = List;
    SourceTable = "SII Doc. Upload State";
    Editable = true;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Id; Rec.Id)
                {
                    ApplicationArea = All;
                }
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Document Source"; Rec."Document Source")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Is Credit Memo Removal"; Rec."Is Credit Memo Removal")
                {
                    ApplicationArea = All;
                }
                field("Is Manual"; Rec."Is Manual")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Corrected Doc. No."; Rec."Corrected Doc. No.")
                {
                    ApplicationArea = All;
                }
                field("Corr. Posting Date"; Rec."Corr. Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Sales Invoice Type"; Rec."Sales Invoice Type")
                {
                    ApplicationArea = All;
                }
                field("Sales Cr. Memo Type"; Rec."Sales Cr. Memo Type")
                {
                    ApplicationArea = All;
                }
                field("Sales Special Scheme Code"; Rec."Sales Special Scheme Code")
                {
                    ApplicationArea = All;
                }
                field("Purch. Invoice Type"; Rec."Purch. Invoice Type")
                {
                    ApplicationArea = All;
                }
                field("Purch. Cr. Memo Type"; Rec."Purch. Cr. Memo Type")
                {
                    ApplicationArea = All;
                }
                field("Purch. Special Scheme Code"; Rec."Purch. Special Scheme Code")
                {
                    ApplicationArea = All;
                }
                field("CV No."; Rec."CV No.")
                {
                    ApplicationArea = All;
                }
                field("Total Amount In Cash"; Rec."Total Amount In Cash")
                {
                    ApplicationArea = All;
                }
                field("Retry Accepted"; Rec."Retry Accepted")
                {
                    ApplicationArea = All;
                }
                field("VAT Registration No."; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field("CV Name"; Rec."CV Name")
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(IDType; Rec.IDType)
                {
                    ApplicationArea = All;
                }
                field("Inv. Entry No"; Rec."Inv. Entry No")
                {
                    ApplicationArea = All;
                }
                field("Succeeded Company Name"; Rec."Succeeded Company Name")
                {
                    ApplicationArea = All;
                }
                field("Succeeded VAT Registration No."; Rec."Succeeded VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Version No."; Rec."Version No.")
                {
                    ApplicationArea = All;
                }
                field("Accepted By User ID"; Rec."Accepted By User ID")
                {
                    ApplicationArea = All;
                }
                field("Accepted Date Time"; Rec."Accepted Date Time")
                {
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                }
                field(SystemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
