/// <summary>
/// Page ShareMe Productos Compra (ID 50206).
/// </summary>
page 50206 "ShareMe Productos Compra"
{
    PageType = List;
    SourceTable = Item;
    SourceTableView = WHERE(Clasificación = FILTER(MP | PI | PA));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Clasificación; Clasificación)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
            }
        }
    }

    actions
    {
    }
}

