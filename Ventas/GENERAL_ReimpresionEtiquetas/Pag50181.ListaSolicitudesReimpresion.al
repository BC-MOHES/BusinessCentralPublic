page 50181 "Lista solicitudes reimpresion"
{
    // 049 07.03.19 VCC: Propuesta de compra.

    CardPageID = "Ficha solicitud reimpresion";
    Editable = false;
    PageType = List;
    SourceTable = 50093;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; No)
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field("Modelo etiqueta"; "Modelo etiqueta")
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field("Athorized by"; "Athorized by")
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
                field("Approval Date"; "Approval Date")
                {
                    ApplicationArea = All;
                    StyleExpr = RecLineStyle;
                }
            }
        }
    }

    actions
    {
    }

    var
        RecLineStyle: Text;

    trigger OnAfterGetRecord()
    begin
        LineStyle();
    end;

    procedure LineStyle()
    begin
        case Rec.Status of
            Rec.Status::Nuevo:
                begin
                    RecLineStyle := 'None'; // amarillo
                end;

            Rec.Status::"Pendiente de aprobación":
                begin
                    RecLineStyle := 'Attention'; // amarillo
                end;

            Rec.Status::Impreso:
                begin
                    RecLineStyle := 'Favorable'; // verde
                end;

            Rec.Status::Rechazado:
                begin
                    RecLineStyle := 'Unfavorable'; // rojo
                end;
        end;
    end;
}

