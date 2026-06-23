page 50024 "Registro Movimientos Calidad"
{

    ApplicationArea = All;
    Caption = 'Registro Movimientos Calidad List';
    PageType = List;
    SourceTable = "Registro Movimientos Calidad";
    //SourceTableView = sorting("No Registro");
    Editable = false;
    //CardPageId = "Production Structure";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No Registro"; Rec."No Registro")
                {
                    ApplicationArea = All;
                }
                field("Código Prod"; Rec."Código Prod")
                {
                    ApplicationArea = All;
                }
                field("No. Lote"; Rec."No. Lote")
                {
                    ApplicationArea = All;
                }
                field("Descripción Lote"; Rec."Descripción Lote")
                {
                    ApplicationArea = All;
                }
                field("Tipo"; Rec."Tipo")
                {
                    ApplicationArea = All;
                }
                field("Valor Original"; Rec."Valor Original")
                {
                    ApplicationArea = All;
                }
                field("Valor Final"; Rec."Valor Final")
                {
                    ApplicationArea = All;
                }
                field("Fecha y Hora"; Rec."Fecha y Hora")
                {
                    ApplicationArea = All;
                }
                field("Motivo del cambio"; Rec."Motivo del cambio")
                {
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}