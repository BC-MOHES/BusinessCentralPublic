page 50208 "Solicitar verificación lote"
{
    // 291 14.05.21VCC: Pantalla para solicitar verificación de lote.

    PageType = StandardDialog;
    SourceTable = Integer;

    layout
    {
        area(content)
        {
            field(g_codUtimoUtilizado; g_codUtimoUtilizado)
            {
                Caption = 'Last lot used:';
                Editable = false;
            }
            field(g_codSiguiente; g_codSiguiente)
            {
                Caption = 'Lot number to be assigned:';
                Editable = false;
            }
            field("Cantidad etiquetas a imprimir:"; g_codVerificacion)
            {
                Caption = 'Check last lot used:';
            }
        }
    }

    actions
    {
    }

    var
        g_codUtimoUtilizado: Code[20];
        g_codSiguiente: Code[20];
        g_codVerificacion: Code[20];

    procedure GetVerificacion(): Code[20]
    begin
        EXIT(g_codVerificacion);
    end;

    procedure SetUltimo(codUltimo: Code[20])
    begin
        g_codUtimoUtilizado := codUltimo;
    end;

    procedure SetSiguiente(codSiguiente: Code[20])
    begin
        g_codSiguiente := codSiguiente;
    end;
}

