/// <summary>
/// Page Tipo Producto (ID 50100).
/// </summary>
page 50100 "Tipo Producto"
{

    Caption = 'Tipo Producto';
    PageType = List;
    SourceTable = "Tipo  Producto";
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description New"; "Item Description New")
                {
                    ApplicationArea = All;
                }
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                }
                field("Código Cliente"; Rec."Código Cliente")
                {
                    ApplicationArea = All;
                }
                field("Descripción Cliente New"; "Descripción Cliente New")
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field(Planta; Rec.Planta)
                {
                    ApplicationArea = All;
                }
                field(Quality; Quality)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    trigger OnAfterGetRecord()
    var
        intaux: Integer;
    begin
        intaux := Text.StrLen("Item Type");
        if intaux <> 0 then
            intaux := intaux - 2;
        Rec.Quality := Text.DelStr("Item Type", 1, intaux);
        Rec.Modify();
    end;


}
