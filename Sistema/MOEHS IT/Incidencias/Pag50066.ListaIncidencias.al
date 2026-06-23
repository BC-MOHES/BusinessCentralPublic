page 50066 "Lista Incidencias"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Incidencias;
    CardPageId = "Ficha incidencia";
    SourceTableView = where(Estado = filter(<> 'Cerrado'));

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(Titulo; Titulo)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Usuario Alta"; "Usuario Alta")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(Departamento; Departamento)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Fecha y hora entrada"; "Fecha y hora entrada")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(Estado; Estado)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Usuario asignado"; "Usuario asignado")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Categoría"; "Categoría")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Subcategoría"; "Subcategoría")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(Prioridad; Prioridad)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;

                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetColor();
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Planta, '=%1', UpperCase(CompanyName));
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        // if Rec.Status <> Rec.Status::Solicitado then
        //     Error('Solo se pueden eliminar propuestas de compra con estado solicitado');
    end;

    var
        StatusStyle: Text;

    procedure GetColor()
    begin
        // if Rec.Status = Rec.Status::Lanzado then
        //     StatusStyle := 'StrongAccent'
        // else
        //     StatusStyle := '';
        StatusStyle := '';
        if Rec.Estado = Rec.Estado::"En curso" then
            StatusStyle := 'StrongAccent';

        if Rec.Estado = Rec.Estado::"Pendiente usuario" then
            StatusStyle := 'Ambiguous';

        if Rec.Estado = Rec.Estado::Validado then
            StatusStyle := 'Favorable';
    end;

}