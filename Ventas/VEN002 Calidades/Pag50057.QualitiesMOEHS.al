page 50057 "Qualities MOEHS "
{
    Caption = 'MOEHS Qualities';
    Editable = false;
    PageType = List;
    SourceTable = "Tipo  Producto";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(group)
            {
                Editable = false;
                Enabled = true;
                field("Item No."; "Item No.")
                {
                }
                // field(DescProd; DescProd)
                // {
                // }
                field("Item Description New"; "Item Description New")
                {

                    ApplicationArea = All;
                }
                field("Código cliente"; "Código cliente")
                {
                }
                // field(DescCli; DescCli)
                // {
                // }
                field("Descripción Cliente New"; "Descripción Cliente New")
                {

                    ApplicationArea = All;
                }
                field("Item Type"; "Item Type")
                {
                }
                field(Comment; Comment)
                {
                }
                field(Planta; Planta)
                {
                }
                field(Quality; Quality)
                {
                    ApplicationArea = All;
                }

            }
        }
    }


    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        intaux: Integer;
    begin


        DescCli := '';
        DescProd := '';

        IF ItemRec.GET("Item No.") THEN
            "Item Description New" := ItemRec.Description;

        IF CustomerRec.GET("Código cliente") THEN
            "Descripción Cliente New" := CustomerRec.Name;

        intaux := Text.StrLen("Item Type");
        if intaux <> 0 then
            intaux := intaux - 2;
        Rec.Quality := Text.DelStr("Item Type", 1, intaux);
        Rec.Modify();

    end;

    trigger OnInit()
    begin
        Empresa := COMPANYNAME;
    end;

    var
        ItemRec: Record 27;
        CustomerRec: Record 18;
        DescProd: Text[50];
        DescCli: Text[50];
        Empresa: Text[50];
}