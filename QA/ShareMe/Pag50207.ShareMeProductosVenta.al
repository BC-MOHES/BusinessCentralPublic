/// <summary>
/// Page ShareMe Productos Venta (ID 50207).
/// </summary>
page 50207 "ShareMe Productos Venta"
{
    PageType = List;
    SourceTable = Item;
    SourceTableView = WHERE(Clasificación = FILTER(PA));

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

