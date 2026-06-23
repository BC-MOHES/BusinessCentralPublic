page 50068 "Lista Cambio Estado Incidencia"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cambio Estado Incidencia";
    //CardPageId = "Ficha incidencia";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Usuario; Usuario)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Estado anterior"; "Estado anterior")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Estado nuevo"; "Estado nuevo")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Fecha y hora"; "Fecha y hora")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if NoIncidencia <> '' then begin
            //SetFilter("No Producto", ProductCode);
            SetFilter("No. incidencia", NoIncidencia);
        end;
    end;

    var
        NoIncidencia: Code[20];

    procedure SetNoIncidencia(VarNoIncidencia: Code[20])
    begin
        NoIncidencia := VarNoIncidencia;
    end;
}