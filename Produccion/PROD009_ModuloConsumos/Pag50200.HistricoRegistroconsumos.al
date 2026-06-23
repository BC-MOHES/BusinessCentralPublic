page 50200 "Histórico Registro consumos"
{
    ApplicationArea = All;
    Caption = 'Historical consumption record';
    PageType = List;
    SourceTable = "Historico registro consumos";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prod. Order No. field.';
                }
                field("Prod. Order Line No."; Rec."Prod. Order Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prod. Order Line No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Nº lote field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }

                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Position field.';
                }
                field(Position2; Rec.Position2)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Position field.';
                }
                field(NumPos; Rec.NumPos)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NumPos field.';
                }
                field(NumPos2; Rec.NumPos2)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NumPos2 field.';
                }
                field("Nº entrada"; Rec."Nº entrada")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Nº entrada field.';
                }
                field(Preconsumo; Rec.Preconsumo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Preconsumo field.';
                }
                field(Verificado; Verificado)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Verificado field.';
                }

                field("Fecha/hora"; "Fecha/hora")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Fecha/Hora';
                }
            }
        }
    }
}