pageextension 50060 ExtChartofAccounts extends "Chart of Accounts"
{
    layout
    {
        addafter(Totaling)
        {
            field("Added value"; "Added value")
            {
                ApplicationArea = All;
            }
        }
        //Q18014 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(15), "Source No. Filter" = field("No.");
            }
        }
        //Q18014 +
    }
}