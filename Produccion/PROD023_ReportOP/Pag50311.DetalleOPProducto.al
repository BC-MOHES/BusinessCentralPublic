page 50311 DetalleOPProducto
{
    Caption = 'DetalleOPProducto';
    PageType = ListPart;
    SourceTable = "Detalle productos costes";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(OP; Rec.OP)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the OP field.', Comment = '%';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ending Date field.', Comment = '%';
                }
                field(Lot; Rec.Lot)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lot field.', Comment = '%';
                }
                field(Dec1; Rec.Dec1)
                {
                    Caption = 'KG.Fabricad.';
                    ApplicationArea = All;
                }
                field(Dec2; Rec.Dec2)
                {
                    Caption = 'KG.OP Acab.';
                    ApplicationArea = All;
                }
                field(Dec3; Rec.Dec3)
                {
                    Caption = 'AuCons. Act.';
                    ApplicationArea = All;
                }
                field(Dec4; Rec.Dec4)
                {
                    Caption = 'AuCons. Ant.';
                    ApplicationArea = All;
                }
                field(Dec5; Rec.Dec5)
                {
                    Caption = 'Hor.A.Act.';
                    ApplicationArea = All;
                }
                field(Dec6; Rec.Dec6)
                {
                    Caption = 'Hor.A.Ant.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
