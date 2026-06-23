page 50335 "Shareme Proveedores"

{
    PageType = List;
    SourceTable = Vendor;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field(Address; Address)
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }

            }
        }
    }

    actions
    {
    }
}
