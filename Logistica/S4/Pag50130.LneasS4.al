page 50130 "Líneas S4"
{

    Caption = 'Lines S4';
    PageType = ListPart;
    SourceTable = "MOEHS Lineas S4";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Referencia; Rec.Referencia)
                {
                    ToolTip = 'Specifies the value of the Referencia field.';
                    ApplicationArea = All;
                }
                field("Nº línea"; Rec."Nº línea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field.';
                    ApplicationArea = All;
                }
                field(Partida; Rec.Partida)
                {
                    ToolTip = 'Specifies the value of the Partida field.';
                    ApplicationArea = All;
                }
                field(Partida_Estadistica; Rec.Partida_Estadistica)
                {
                    ToolTip = 'Specifies the value of the Partida_Estadistica field.';
                    ApplicationArea = All;
                }
                field(Pais_Origen_Mercancia; Rec.Pais_Origen_Mercancia)
                {
                    ToolTip = 'Specifies the value of the Pais_Origen_Mercancia field.';
                    ApplicationArea = All;
                }
                field(Regimen_Arancelario; Rec.Regimen_Arancelario)
                {
                    ToolTip = 'Specifies the value of the Regimen_Arancelario field.';
                    ApplicationArea = All;
                }
                field(Regimen_Aduanero; Rec.Regimen_Aduanero)
                {
                    ToolTip = 'Specifies the value of the Regimen_Aduanero field.';
                    ApplicationArea = All;
                }
                field(Regimen_Nacional; Rec.Regimen_Nacional)
                {
                    ToolTip = 'Specifies the value of the Regimen_Nacional field.';
                    ApplicationArea = All;
                }
                field(Unidades; Rec.Unidades)
                {
                    ToolTip = 'Specifies the value of the Unidades field.';
                    ApplicationArea = All;
                }
                field(Importe; Rec.Importe)
                {
                    ToolTip = 'Specifies the value of the Importe field.';
                    ApplicationArea = All;
                }
                field(Bultos; Rec.Bultos)
                {
                    ToolTip = 'Specifies the value of the Bultos field.';
                    ApplicationArea = All;
                }
                field(Tipo_Bulto; Rec.Tipo_Bulto)
                {
                    ToolTip = 'Specifies the value of the Tipo_Bulto field.';
                    ApplicationArea = All;
                }
                field(Peso_Bruto; Rec.Peso_Bruto)
                {
                    ToolTip = 'Specifies the value of the Peso_Bruto field.';
                    ApplicationArea = All;
                }
                field(Peso_Neto; Rec.Peso_Neto)
                {
                    ToolTip = 'Specifies the value of the Peso_Neto field.';
                    ApplicationArea = All;
                }
                field(Flete_Exterior; Rec.Flete_Exterior)
                {
                    ToolTip = 'Specifies the value of the Flete_Exterior field.';
                    ApplicationArea = All;
                }
                field(Flete_Interior; Rec.Flete_Interior)
                {
                    ToolTip = 'Specifies the value of the Flete_Interior field.';
                    ApplicationArea = All;
                }
                field(Seguro_Exterior; Rec.Seguro_Exterior)
                {
                    ToolTip = 'Specifies the value of the Seguro_Exterior field.';
                    ApplicationArea = All;
                }
                field(Seguro_Interior; Rec.Seguro_Interior)
                {
                    ToolTip = 'Specifies the value of the Seguro_Interior field.';
                    ApplicationArea = All;
                }
                field(Otros_Gastos_Base_Arancel; Rec.Otros_Gastos_Base_Arancel)
                {
                    ToolTip = 'Specifies the value of the Otros_Gastos_Base_Arancel field.';
                    ApplicationArea = All;
                }
                field(Otros_Gastos_Base_IVA; Rec.Otros_Gastos_Base_IVA)
                {
                    ToolTip = 'Specifies the value of the Otros_Gastos_Base_IVA field.';
                    ApplicationArea = All;
                }
                field(Factura; Rec.Factura)
                {
                    ToolTip = 'Specifies the value of the Factura field.';
                    ApplicationArea = All;
                }
                field(Factura_Fecha; Rec.Factura_Fecha)
                {
                    ToolTip = 'Specifies the value of the Factura_Fecha field.';
                    ApplicationArea = All;
                }
                field(Conocimiento; Rec.Conocimiento)
                {
                    ToolTip = 'Specifies the value of the Conocimiento field.';
                    ApplicationArea = All;
                }
                field(Conocimiento_Fecha; Rec.Conocimiento_Fecha)
                {
                    ToolTip = 'Specifies the value of the Conocimiento_Fecha field.';
                    ApplicationArea = All;
                }
                field(Declaracion_Sumaria; Rec.Declaracion_Sumaria)
                {
                    ToolTip = 'Specifies the value of the Declaracion_Sumaria field.';
                    ApplicationArea = All;
                }
                field(Partida_Sumaria; Rec.Partida_Sumaria)
                {
                    ToolTip = 'Specifies the value of the Partida_Sumaria field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field(Fecha_Registro; Fecha_Registro)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

}
