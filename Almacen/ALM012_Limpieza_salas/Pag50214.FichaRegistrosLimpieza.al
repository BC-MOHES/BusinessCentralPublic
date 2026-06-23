page 50214 "Ficha Registros Limpieza"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Ficha Registros Limpieza';
    PageType = Card;
    SourceTable = "Registro limpieza";

    layout
    {
        area(content)
        {
            group("Datos Registro Limpieza")
            {
                field(NMov; Rec.NMov)
                {
                    ToolTip = 'Número de movimiento de limpieza de la sala';
                    ApplicationArea = All;
                }
                field(UserID; Rec.UserID)
                {
                    ToolTip = 'Id de usuario que ha realizado la accion del registro de limpieza de la sala.';
                    ApplicationArea = All;
                }
                field(Fecha; Rec.Fecha)
                {
                    ToolTip = 'Fecha del registro de limpieza de la sala.';
                    ApplicationArea = All;
                }
                field(Hora; Rec.Hora)
                {
                    ToolTip = 'Hora del registro de limpieza de la sala.';
                    ApplicationArea = All;
                }
                field(Producto; Rec.Producto)
                {
                    ToolTip = 'Producto limpiado de la sala.';
                    ApplicationArea = All;
                }
                field(Observaciones; Rec.Observaciones)
                {
                    ToolTip = 'Observaciones del registro de limpieza de la sala.';
                    ApplicationArea = All;
                }
                field(Sala; Rec.Sala)
                {
                    ToolTip = 'Id de la sala en la que se ha realizado la operación de limpieza.';
                    ApplicationArea = All;
                }
                field(Estado; Rec.Estado)
                {
                    ToolTip = 'Estado de la sala.';
                    ApplicationArea = All;
                }
                field(Empresa; Rec.Empresa)
                {
                    ToolTip = 'Empresa a la que pertenece la sala.';
                    ApplicationArea = All;
                }
                field(FirmaLimpiador; Rec.FirmaLimpiador)
                {
                    ToolTip = 'Firma del limpiador de la sala, o persona que ha realizado las acciones de limpieza de la sala.';
                    ApplicationArea = All;
                }
                field(FirmaValidador; Rec.FirmaValidador)
                {
                    ToolTip = 'Firma del validador de la limpieza de la sala, o persona que ha validado que las acciones de limpieza en la sala se han realizado correctamente.';
                    ApplicationArea = All;
                }
            }
            group("Acciones de Limpieza Realizadas En La Sala")
            {
                field(Suelo; Rec."Suelo New")
                {
                    ToolTip = '¿se ha limpiado el suelo?';
                    ApplicationArea = All;
                }
                field("Superficies Horizontales"; Rec."Superficies Horizontales New")
                {
                    ToolTip = '¿se han limpiado superficies horizontales, tales como mesas, etc?';
                    ApplicationArea = All;
                }
                field("Filtro Extracción"; Rec."Filtro Extracción New")
                {
                    ToolTip = '¿se ha limpiado el filtro de extracción de la sala?';
                    ApplicationArea = All;
                }
                field("Tubo Extracción"; Rec."Tubo Extracción New")
                {
                    ToolTip = '¿Se ha limpiado el tubo de extracción de la sala?';
                    ApplicationArea = All;
                }
                field(Cristales; Rec."Cristales New")
                {
                    ToolTip = '¿se han limpiado los cristales de la sala?';
                    ApplicationArea = All;
                }
                field("Paredes y Techos"; Rec."Paredes y Techos New")
                {
                    ToolTip = '¿se han limpiado las paredes y techos de la sala?';
                    ApplicationArea = All;
                }
                field("Mesa de utensilios"; Rec."Mesa de utensilios New")
                {
                    ToolTip = '¿se ha limpiado la mesa de utensilios de la sala?';
                    ApplicationArea = All;
                }
                field("Zona pesajes"; Rec."Zona pesajes New")
                {
                    ToolTip = '¿se ha limpiado la zona de pesajes?';
                    ApplicationArea = All;
                }
            }
        }
    }
}
