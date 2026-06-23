page 50285 "Tipos de envase GR"
{
    //Q17187 LOG007
    ApplicationArea = All;
    Caption = 'Tipos de envase GR';
    PageType = List;
    SourceTable = "Tipos de Envase";
    SourceTableView = WHERE(Gramos = const(true));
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
                field("Tara (gr)"; Rec."Tara (Kg)")
                {
                    ApplicationArea = All;
                    Caption = 'Tare (gr)';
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Gramos := true;
    end;
}
