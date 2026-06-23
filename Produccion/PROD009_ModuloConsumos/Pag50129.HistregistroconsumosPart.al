page 50129 "Hist. registro consumos Part"
{
    // 03.03.21 VCC Mpsyar columna Posición 2.

    Editable = false;
    PageType = ListPart;
    SourceTable = 50060;
    SourceTableView = WHERE(Verificado = const(true));
    Caption = 'Consumption Record Hist. Part';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {

                }
                field(Position; Position)
                {
                }
                field(Position2; Position2)
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field("Fecha/hora"; "Fecha/hora")
                {

                }
                field(Usuario; Usuario)
                {
                }
            }
        }
    }

    actions
    {
    }
}

