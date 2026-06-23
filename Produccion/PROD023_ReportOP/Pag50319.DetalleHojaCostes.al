page 50319 DetalleHojaCostes
{
    Caption = 'DetalleHojaCostes';
    PageType = ListPart;
    SourceTable = "Detalle producción acumulada";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Item; Rec.OP)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the OP field.', Comment = '%';
                    Caption = 'Producto';
                }
                field(Description; rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ending Date field.', Comment = '%';
                    Caption = 'Descripción';
                }

                field(Dec1; Rec.Dec1)
                {
                    Caption = 'Cantidad Real';
                    ApplicationArea = All;
                }
                field(Dec2; Rec.Dec2)
                {
                    Caption = 'Prc. Unit. Real';
                    ApplicationArea = All;
                }
                field(Dec3; Rec.Dec3)
                {
                    Caption = 'Valor';
                    ApplicationArea = All;
                }
                field(Dec4; Rec.Dec4)
                {
                    Caption = 'Prc. Unit. Stand.';
                    ApplicationArea = All;
                }
                field(Dec5; Rec.Dec5)
                {
                    Caption = 'Cantidades/KG. Stand.';
                    ApplicationArea = All;
                }
                field(Dec6; Rec.Dec6)
                {
                    Caption = 'Cantidades/KG. Real';
                    ApplicationArea = All;
                }
                field(Dec7; Rec.Dec7)
                {
                    Caption = 'Valores/KG. Stand.';
                    ApplicationArea = All;
                }
                field(Dec8; Rec.Dec8)
                {
                    Caption = 'Valores/KG. Real';
                    ApplicationArea = All;
                }
            }
        }
    }
}
