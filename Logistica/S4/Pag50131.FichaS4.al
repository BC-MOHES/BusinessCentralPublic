page 50131 "Ficha S4"
{

    Caption = 'File S4';
    PageType = Card;
    SourceTable = "MOEHS Cabecera S4";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(S4)
            {
                repeater(General)
                {
                    field(Referencia; Rec.Referencia)
                    {
                        ToolTip = 'Specifies the value of the Referencia field.';
                        ApplicationArea = All;
                    }
                    field(Declaracion_Aduanera_1; Rec.Declaracion_Aduanera_1)
                    {
                        ToolTip = 'Specifies the value of the Declaracion_Aduanera_1 field.';
                        ApplicationArea = All;
                    }
                    field(Declaracion_Aduanera_2; Rec.Declaracion_Aduanera_2)
                    {
                        ToolTip = 'Specifies the value of the Declaracion_Aduanera_2 field.';
                        ApplicationArea = All;
                    }
                    field(Declaracion_Aduanera_3; Rec.Declaracion_Aduanera_3)
                    {
                        ToolTip = 'Specifies the value of the Declaracion_Aduanera_3 field.';
                        ApplicationArea = All;
                    }
                    field(NIF_Expedidor; Rec.NIF_Expedidor)
                    {
                        ToolTip = 'Specifies the value of the NIF_Expedidor field.';
                        ApplicationArea = All;
                    }
                    field(Nombre_Expedidor; Rec.Nombre_Expedidor)
                    {
                        ToolTip = 'Specifies the value of the Nombre_Expedidor field.';
                        ApplicationArea = All;
                    }
                    field(Ciudad_Expedidor; Rec.Ciudad_Expedidor)
                    {
                        ToolTip = 'Specifies the value of the Ciudad_Expedidor field.';
                        ApplicationArea = All;
                    }
                    field(Codigo_Postal_Expedidor; Rec.Codigo_Postal_Expedidor)
                    {
                        ToolTip = 'Specifies the value of the Codigo_Postal_Expedidor field.';
                        ApplicationArea = All;
                    }
                    field(Codigo_Pais_Expedidor; Rec.Codigo_Pais_Expedidor)
                    {
                        ToolTip = 'Specifies the value of the Codigo_Pais_Expedidor field.';
                        ApplicationArea = All;
                    }
                    field(NIF_Destinatario; Rec.NIF_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the NIF_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Nombre_Destinatario; Rec.Nombre_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the Nombre_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Calle_Destinatario; Rec.Calle_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the Calle_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Ciudad_Destinatario; Rec.Ciudad_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the Ciudad_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Codigo_Postal_Destinatario; Rec.Codigo_Postal_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the Codigo_Postal_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Codigo_Pais_Destinatario; Rec.Codigo_Pais_Destinatario)
                    {
                        ToolTip = 'Specifies the value of the Codigo_Pais_Destinatario field.';
                        ApplicationArea = All;
                    }
                    field(Medio_Transporte_Frontera; Rec.Medio_Transporte_Frontera)
                    {
                        ToolTip = 'Specifies the value of the Medio_Transporte_Frontera field.';
                        ApplicationArea = All;
                    }
                    field(Matricula; Rec.Matricula)
                    {
                        ToolTip = 'Specifies the value of the Matricula field.';
                        ApplicationArea = All;
                    }
                    field(Pais_Matricula; Rec.Pais_Matricula)
                    {
                        ToolTip = 'Specifies the value of the Pais_Matricula field.';
                        ApplicationArea = All;
                    }
                    field(Medio_Transporte_Interior; Rec.Medio_Transporte_Interior)
                    {
                        ToolTip = 'Specifies the value of the Medio_Transporte_Interior field.';
                        ApplicationArea = All;
                    }
                    field(Matricula_2; Rec.Matricula_2)
                    {
                        ToolTip = 'Specifies the value of the Matricula_2 field.';
                        ApplicationArea = All;
                    }
                    field(Pais_Matricula_2; Rec.Pais_Matricula_2)
                    {
                        ToolTip = 'Specifies the value of the Pais_Matricula_2 field.';
                        ApplicationArea = All;
                    }
                    field(Incoterm; Rec."Incoterm New")
                    {
                        ToolTip = 'Specifies the value of the Incoterm field.';
                        ApplicationArea = All;
                    }
                    field(Lugar_Incoterm; Rec."Lugar_Incoterm New")
                    {
                        ToolTip = 'Specifies the value of the Lugar_Incoterm field.';
                        ApplicationArea = All;
                    }
                    field(Pais_Origen_Exp; Rec."Pais_Origen_Exp New")
                    {
                        ToolTip = 'Specifies the value of the Pais_Origen_Exp field.';
                        ApplicationArea = All;
                    }
                    field(Pais_Expedicion; Rec."Pais_Expedicion New")
                    {
                        ToolTip = 'Specifies the value of the Pais_Expedicion field.';
                        ApplicationArea = All;
                    }
                    field(Divisa_Factura; Rec."Divisa_Factura New")
                    {
                        ToolTip = 'Specifies the value of the Divisa_Factura field.';
                        ApplicationArea = All;
                    }
                    field("Nº cargas"; Rec."Nº cargas")
                    {
                        ToolTip = 'Specifies the value of the Nº cargas field.';
                        ApplicationArea = All;
                    }
                    field(Enviado; Rec.Enviado)
                    {
                        ToolTip = 'Specifies the value of the Enviado field.';
                        ApplicationArea = All;
                    }
                    field(Empresa; Rec.Empresa)
                    {
                        ToolTip = 'Specifies the value of the Empresa field.';
                        ApplicationArea = All;
                    }
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the value of the Status field.';
                        ApplicationArea = All;
                    }
                    field(Fecha_Registro; Fecha_Registro)
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group(Líneas)
            {
                part("Líneas S4"; "Líneas S4")
                {
                    // Filter on the lines that relate to card page.
                    SubPageLink = Referencia = FIELD(Referencia);
                }
            }
        }
    }

}
