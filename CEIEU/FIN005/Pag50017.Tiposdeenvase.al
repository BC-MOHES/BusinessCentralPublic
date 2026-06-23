page 50017 "Tipos de envase"
{
    //Q17187 LOG007
    ApplicationArea = All;
    Caption = 'Tipos de envase';
    PageType = List;
    SourceTable = "Tipos de Envase";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Clase; Rec.Clase)
                {
                    ApplicationArea = All;
                }
                field("Código"; Rec."Código")
                {
                    ApplicationArea = All;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                }
                field("Tara (Kg)"; Rec."Tara (Kg)")
                {
                    ApplicationArea = All;
                }
                field("Superficie real (m2)"; Rec."Superficie real (m2)")
                {
                    ApplicationArea = All;
                }
                field("Superficie Aparente (m2)"; Rec."Superficie Aparente (m2)")
                {
                    ApplicationArea = All;
                }
                field("Altura (m)"; Rec."Altura (m)")
                {
                    ApplicationArea = All;
                }
                field("Volumen real (m3)"; Rec."Volumen real (m3)")
                {
                    ApplicationArea = All;
                }
                field("Volumen aparente (m3)"; Rec."Volumen aparente (m3)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
