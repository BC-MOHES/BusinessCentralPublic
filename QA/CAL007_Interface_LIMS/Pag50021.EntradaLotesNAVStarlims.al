page 50021 "Entrada Lotes NAV-Starlims"
{
    ApplicationArea = All;
    Caption = 'Entrada Lotes NAV-Starlims';
    PageType = List;
    SourceTable = "Entrada Lote Interface LIMS";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Nº mov"; "Nº mov")
                {
                    ToolTip = 'No. Mov';
                    ApplicationArea = All;
                }
                field(PLANT; Rec.PLANT)
                {
                    ToolTip = 'Empresa';
                    ApplicationArea = All;
                }
                field("Estado Registro"; Rec."Estado Registro")
                {
                    ToolTip = 'Estado Registro';
                    ApplicationArea = All;
                }
                field("Tipo registro"; Rec."Tipo registro")
                {
                    ToolTip = 'Tipo Registro';
                    ApplicationArea = All;
                }
                field("TYPE"; Rec."TYPE")
                {
                    ToolTip = 'Grupo Contable Inventario';
                    ApplicationArea = All;
                }
                field(MATCODE; Rec.MATCODE)
                {
                    ToolTip = 'Código Producto';
                    ApplicationArea = All;
                }
                field("VARIANT"; Rec."VARIANT")
                {
                    ToolTip = 'Variante';
                    ApplicationArea = All;
                }
                field(SAMPLEGROUPNAME; Rec.SAMPLEGROUPNAME)
                {
                    ToolTip = 'Descripción';
                    ApplicationArea = All;
                }
                field(BATCHNO; Rec.BATCHNO)
                {
                    ToolTip = 'Número Lote';
                    ApplicationArea = All;
                }
                field(OPENDATE; Rec.OPENDATE)
                {
                    ToolTip = 'Fecha de Registro';
                    ApplicationArea = All;
                }
                field(ENDDATE; Rec.ENDDATE)
                {
                    ToolTip = 'Fecha de Fabricación';
                    ApplicationArea = All;
                }
                field(ESTIMATED_VOL; Rec.ESTIMATED_VOL)
                {
                    ToolTip = 'Cantidad';
                    ApplicationArea = All;
                }
                field(ESTIMATEDVOL_UNITS; Rec.ESTIMATEDVOL_UNITS)
                {
                    ToolTip = 'Número de Unidades';
                    ApplicationArea = All;
                }
                field(X_NET_WEIGHT; Rec.X_NET_WEIGHT)
                {
                    ToolTip = 'Peso Neto';
                    ApplicationArea = All;
                }
                field(X_GROSS_WEIGHT; X_GROSS_WEIGHT)
                {
                    ToolTip = 'Peso Bruto';
                    ApplicationArea = All;
                }
                field(X_REMAINDER_NET_WEIGHT; Rec.X_REMAINDER_NET_WEIGHT)
                {
                    ToolTip = 'Cantidad Resto';
                    ApplicationArea = All;
                }
                field(NUM_LABELS; Rec.NUM_LABELS)
                {
                    ToolTip = 'Etiquetas';
                    ApplicationArea = All;
                }
                field(SUPPBATCHNO; Rec.SUPPBATCHNO)
                {
                    ToolTip = 'Número Lote Proveedor';
                    ApplicationArea = All;
                }
                field(XMFBATCHNO; Rec.XMFBATCHNO)
                {
                    ToolTip = 'Número Lote Fabricante';
                    ApplicationArea = All;
                }
                field(SUPPCODE; Rec.SUPPCODE)
                {
                    ToolTip = 'Proveedor';
                    ApplicationArea = All;
                }
                field(XMANUFACTURAR_SUPP; Rec.XMANUFACTURAR_SUPP)
                {
                    ToolTip = 'Fabricante';
                    ApplicationArea = All;
                }
                field(X_FAB_HOMO; Rec.X_FAB_HOMO)
                {
                    ToolTip = 'Fabricante en Homologación';
                    ApplicationArea = All;
                }
                field(COMMENTS; Rec.COMMENTS)
                {
                    ToolTip = 'Observaciones Internas';
                    ApplicationArea = All;
                }
                field(X_ENVASEALMACEN; Rec.X_ENVASEALMACEN)
                {
                    ToolTip = 'Número Envases Almacen';
                    ApplicationArea = All;
                }
                field(NUM_CONTAINERS; Rec.NUM_CONTAINERS)
                {
                    ToolTip = 'Número Envase Muestras';
                    ApplicationArea = All;
                }
                field(NAV_DATE; Rec.NAV_DATE)
                {
                    ToolTip = 'Fecha Navision';
                    ApplicationArea = All;
                }
                field(STARLIMS_DATE; Rec.STARLIMS_DATE)
                {
                    ToolTip = 'Fecha StarLims';
                    ApplicationArea = All;
                }
                field(BATCHID; Rec.BATCHID)
                {
                    ToolTip = 'BatchID';
                    ApplicationArea = All;
                }
                field(EXPDATE; Rec.EXPDATE)
                {
                    ToolTip = 'Fecha de Retest';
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
