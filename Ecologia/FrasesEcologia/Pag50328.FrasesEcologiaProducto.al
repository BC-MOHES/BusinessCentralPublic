page 50328 "Frases Ecologia/Producto"
{
    Caption = 'Item H and P Phrases';
    PageType = List;
    SourceTable = FrasesEcologiaProducto;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(ItemNo; ItemNo)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}