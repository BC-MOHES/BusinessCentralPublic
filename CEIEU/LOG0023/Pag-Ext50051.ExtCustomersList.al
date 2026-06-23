pageextension 50051 "ExtCustomersList" extends "Customer List"
{
    layout
    {
        addlast(Control1)
        {
            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
            }
            field(City; City)
            {
                ApplicationArea = All;
            }
            field(Address; Address)
            {
                ApplicationArea = All;
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
            }
            field("Bloqueado Lanzar"; "Bloqueado Lanzar")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(navigation)
        {
            //Q18249 LOG0023
            action(DocumentText)
            {
                Caption = 'Documents texts';
                ApplicationArea = All;
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Document Texts";
                RunPageLink = Type = const(Customer), "Code" = field("No.");
            }
        }
    }
}