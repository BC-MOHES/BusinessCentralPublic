pageextension 50124 "ExtBankAccountCard" extends "Bank Account Card"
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
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(270), "Source No. Filter" = field("No.");
            }
        }

        addlast(General)
        {


            field("Exportar a XRT"; Rec."Exportar a XRT")
            {
                ApplicationArea = All;
            }

            field("Código XRT"; Rec."Código XRT")
            {
                ApplicationArea = All;
            }

        }

    }
}