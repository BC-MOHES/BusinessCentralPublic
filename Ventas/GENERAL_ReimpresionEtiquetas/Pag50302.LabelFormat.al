page 50302 "Label Format"
{

    PageType = List;
    SourceTable = "Label Format";
    Editable = true;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Printer; Printer)
                {
                    ApplicationArea = All;
                }
                field("Source Table ID"; "Source Table ID")
                {
                    ApplicationArea = All;
                }
            }



        }
        area(FactBoxes)
        {
            part("Label Format Picture"; "Imagen Linea Incidencia")
            {
                ApplicationArea = All;
                SubPageLink = Code = field(Code);
                Caption = 'Label Format Picture';
            }
        }

    }
}