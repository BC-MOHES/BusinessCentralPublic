page 50142 "Histórico registro preconsumos"
{
    // 03.03.21 VCC: Creación page.

    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = 50060;
    SourceTableView = WHERE(Preconsumo = CONST(true),
                            Verificado = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                }
                field(Position; Position)
                {
                    Editable = false;
                }
                field(Position2; Position2)
                {
                    Editable = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                }
                field(Fecha; Fecha)
                {
                    Editable = false;
                }
                field(Hora; Hora)
                {
                    Editable = false;
                }
                field(Usuario; Usuario)
                {
                    Editable = false;
                }
                field(Verificado; Verificado)
                {
                }
            }
        }
    }

    actions
    {
    }
}

