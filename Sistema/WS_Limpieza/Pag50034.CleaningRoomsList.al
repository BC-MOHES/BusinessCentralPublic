/// <summary>
/// Page "CleaningRooms_List" (ID 50034).
/// </summary>
page 50034 CleaningRooms_List
{
    Caption = 'CleaningRooms_List';
    PageType = List;
    SourceTable = "Registro limpieza";
    CardPageId = "Cleaning Rooms";
    UsageCategory = Lists;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(NMov; Rec.NMov)
                {
                    ApplicationArea = All;
                }
                field(Sala; Rec.Sala)
                {
                    ApplicationArea = All;
                }
                field(Estado; Rec.Estado)
                {
                    ApplicationArea = All;
                }
                field(Producto; Rec.Producto)
                {
                    ApplicationArea = All;
                }
                field("Descripción producto"; "Descripción producto")
                {
                    ApplicationArea = All;
                }
                field(Lotes; Lotes)
                {
                    ApplicationArea = All;
                }
                field("RFID User"; Rec."RFID User")
                {
                    ApplicationArea = All;
                }
                field(Fecha; Rec.Fecha)
                {
                    ApplicationArea = All;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Empresa; Rec.Empresa)
                {
                    ApplicationArea = All;
                }
                field(FirmaLimpiador; FirmaLimpiador)
                {
                    ApplicationArea = All;
                }
                field(FirmaValidador; FirmaValidador)
                {
                    ApplicationArea = All;
                }
                field(Cristales; Rec."Cristales New")
                {
                    ApplicationArea = All;
                }
                field("Mesa de utensilios"; Rec."Mesa de utensilios New")
                {
                    ApplicationArea = All;
                    //Caption = 'Utensils';
                }
                field("Paredes y Techos"; Rec."Paredes y Techos New")
                {
                    ApplicationArea = All;
                }
                field(Suelo; Rec."Suelo New")
                {
                    ApplicationArea = All;
                }
                field("Superficies Horizontales"; Rec."Superficies Horizontales New")
                {
                    ApplicationArea = All;
                }
                field("Tubo Extracción"; Rec."Tubo Extracción New")
                {
                    ApplicationArea = All;
                    //Caption = '1st elbow extraction tube';
                }
                field("Zona pesajes"; Rec."Zona pesajes New")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
