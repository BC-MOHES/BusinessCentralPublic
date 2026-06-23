page 50300 "Solicitar observaciones"
{
    // 248 01.09.20 VCC: Pantalla solicitar cantidad.

    PageType = StandardDialog;
    SourceTable = 2000000026;
    Caption = 'Request text';

    layout
    {
        area(content)
        {
            field("Observaciones internas:"; g_txtObservaciones)
            {
                ApplicationArea = All;
                Visible = BoolObservaciones;
                MultiLine = true;
                Caption = 'Internal Observations: ';
            }
            field("Motivo eliminación:"; g_txtMotivoEliminacionPesada)
            {
                ApplicationArea = All;
                Visible = BoolMotivoEliminacion;
                MultiLine = true;
                Caption = 'Delete Reason: ';
            }
            field("Motivo reimpresión: "; g_txtMotivoReimpresion)
            {
                ApplicationArea = All;
                Visible = BoolMotivoReimpresion;
                MultiLine = true;
                Caption = 'Reprint Request: ';
            }

        }
    }

    actions
    {
    }

    var
        g_txtObservaciones: Text;
        g_txtMotivoEliminacionPesada: Text;
        g_txtMotivoReimpresion: Text;
        BoolObservaciones: Boolean;
        BoolMotivoEliminacion: Boolean;
        BoolMotivoReimpresion: Boolean;


    procedure GetObservaciones(): Text
    begin
        EXIT(g_txtObservaciones);
    end;

    procedure GetMotivoEliminacion(): Text
    begin
        EXIT(g_txtMotivoEliminacionPesada);
    end;

    procedure GetMotivoReimpresion(): Text
    begin
        EXIT(g_txtMotivoReimpresion);
    end;

    procedure SetVisibilityObservaciones()
    begin
        BoolObservaciones := true;
        BoolMotivoEliminacion := false;
        BoolMotivoReimpresion := false;
    end;

    procedure SetVisibilityMotivoEliminacion()
    begin
        BoolObservaciones := false;
        BoolMotivoEliminacion := true;
        BoolMotivoReimpresion := false;
    end;

    procedure SetVisibilityMotivoReimpresion()
    begin
        BoolObservaciones := false;
        BoolMotivoEliminacion := false;
        BoolMotivoReimpresion := true;
    end;


}

