page 50220 "Miscelánea Códigos"
{
    // 049 07.03.19 VCC: Propuesta de compra.

    PageType = List;
    SourceTable = 50094;
    Editable = true;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Tipo; Tipo)
                {
                    ApplicationArea = All;
                }
                field("Código"; "Código")
                {
                    ApplicationArea = All;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}