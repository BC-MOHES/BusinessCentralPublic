page 50022 "Cambio Estado LIMS-NAV"
{
    ApplicationArea = All;
    Caption = 'Cambio Estado LIMS-NAV';
    PageType = List;
    SourceTable = "Cambio Estado Interface LIMS";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(BATCHID; Rec.BATCHID)
                {
                    ToolTip = 'BatchID';
                    ApplicationArea = All;
                }
                field(PLANT; Rec.PLANT)
                {
                    ToolTip = 'Empresa';
                    ApplicationArea = All;
                }
                field(BATCHNO; Rec.BATCHNO)
                {
                    ToolTip = 'Nº Lote';
                    ApplicationArea = All;
                }
                field(MATCODE; Rec.MATCODE)
                {
                    ToolTip = 'Cód. Producto';
                    ApplicationArea = All;
                }
                field(VARIANT; VARIANT)
                {
                    ApplicationArea = All;
                }
                field(APPRVDATE; Rec.APPRVDATE)
                {
                    ToolTip = 'Fecha Liberacion';
                    ApplicationArea = All;
                }
                field(STATUS; Rec.STATUS)
                {
                    ToolTip = 'Estado de Liberacion';
                    ApplicationArea = All;
                }
                field(USER; Rec.USER)
                {
                    ToolTip = 'Usuario Liberacion';
                    ApplicationArea = All;
                }
                field(OPENDATE; Rec.OPENDATE)
                {
                    ToolTip = 'Fecha Solicitud';
                    ApplicationArea = All;
                }
                field(EXPDATE; Rec.EXPDATE)
                {
                    ToolTip = 'Fecha Retest';
                    ApplicationArea = All;
                }
                field("SAMPLE_PROGRAMS.PROGNAME"; Rec."SAMPLE_PROGRAMS.PROGNAME")
                {
                    ToolTip = 'Calidad';
                    ApplicationArea = All;
                }
                field(ESTIMATED_VOL; Rec.ESTIMATED_VOL)
                {
                    ToolTip = 'Cantidad';
                    ApplicationArea = All;
                }
                field(STARLIMS_DATE; Rec.STARLIMS_DATE)
                {
                    ToolTip = 'Fecha StarLims';
                    ApplicationArea = All;
                }
                field(NAV_DATE; Rec.NAV_DATE)
                {
                    ToolTip = 'Fecha Navision';
                    ApplicationArea = All;
                }
                field("Estado Registro"; Rec."Estado Registro")
                {
                    ToolTip = 'Estado Registro';
                    ApplicationArea = All;
                }
                field(COMMENTS; Rec.COMMENTS)
                {
                    ToolTip = 'Observaciones Internas';
                    ApplicationArea = All;
                }
                field(STATUS_CALIDAD; Rec.STATUS_CALIDAD)
                {
                    ToolTip = 'Estado Calidad';
                    ApplicationArea = All;
                }
                field(COMMENTS_LIMS; Rec.COMMENTS_LIMS)
                {
                    ToolTip = 'Comentarios LIMS';
                    ApplicationArea = All;
                }

            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleExpr;
    end;

    var
        VarStyleExpre: Text;

    /// <summary>
    /// StyleExpr.
    /// </summary>
    local procedure StyleExpr()
    begin
        IF ("Estado Registro" = Rec."Estado Registro"::Procesado) THEN
            VarStyleExpre := 'Favorable'
        ELSE
            IF (("Estado Registro" = Rec."Estado Registro"::Pendiente) OR ("Estado Registro" = Rec."Estado Registro"::" ")) THEN
                VarStyleExpre := 'standard'
            ELSE
                IF ("Estado Registro" = Rec."Estado Registro"::Error) THEN
                    VarStyleExpre := 'unfavorable';
    end;
}
