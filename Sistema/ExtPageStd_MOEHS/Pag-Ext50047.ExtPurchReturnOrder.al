pageextension 50047 "ExtPurchReturnOrder" extends "Purchase Return Order"
{
    layout
    {
        addlast(General)
        {
            field("Purch. Order No."; "Purch. Order No.")
            {

                ApplicationArea = all;

            }
            field("Return Shipment No."; "Return Shipment No.")
            {
                ApplicationArea = All;
            }
        }
        modify("Buy-from Vendor No.")
        {
            trigger OnAfterValidate()
            begin
                "Return Shipment No." := Rec."No.";
            end;
        }

    }

    actions
    {
        addfirst(processing)
        {
            action(SendCustom)
            {
                ApplicationArea = All;
                Caption = 'Send';
                Ellipsis = true;
                Image = SendToMultiple;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Prepare to send the document according to the vendor''s sending profile, such as attached to an email. The Send document to window opens first so you can confirm or select a sending profile.';

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    PurchaseHeader := Rec;
                    CurrPage.SetSelectionFilter(PurchaseHeader);
                    PurchaseHeader.SendRecords2;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        "Return Shipment No." := "No.";
    end;

}
