pageextension 50061 ExtCompanies extends Companies
{
    layout
    {
        //Q18014 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(2000000006), "Source No. Filter" = field(Name);
            }
        }
        //Q18014 +
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
        ShowSelected: Boolean;

    local procedure SetShowSelected(ParShowSelected: Boolean)
    begin
        ShowSelected := ParShowSelected;
    end;
}