page 50045 "SolicitudesReimpresionEtiqueta"
{

    ApplicationArea = All;
    Caption = 'Label Reprint Requests';
    PageType = List;
    SourceTable = BC_Solicitudes_Reimpresion;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(ID; ID)
                {
                    ApplicationArea = All;
                }
                field(IdSolicitudes; IdSolicitudes)
                {
                    ApplicationArea = All;
                }
                field(ORIGREC; ORIGREC)
                {
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }
                field(Estado; Estado)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}