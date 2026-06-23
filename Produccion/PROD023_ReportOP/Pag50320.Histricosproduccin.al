page 50320 "Históricos producción"
{
    Caption = 'Históricos producción acumulada';
    PageType = ListPart;
    SourceTable = "Historico producción acumulada";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Año"; "Año")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the OP field.', Comment = '%';
                }
                field("kg Fabricados"; "kg Fabricados")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ending Date field.', Comment = '%';
                }
                field("%MBI"; "%MBI")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lot field.', Comment = '%';
                }
                field("Kg Vendidos"; "Kg Vendidos")
                {

                    ApplicationArea = All;
                }
                field("Prc. Med. Ventas"; "Prc. Med. Ventas")
                {

                    ApplicationArea = All;
                }
                field("Valor Ventas"; "Valor Ventas")
                {

                    ApplicationArea = All;
                }
                field("PMIS Real"; "PMIS Real")
                {

                    ApplicationArea = All;
                }
                field("PMIS Stand."; "PMIS Stand.")
                {

                    ApplicationArea = All;
                }
                field("Total Horas"; "Total Horas")
                {

                    ApplicationArea = All;
                }
                field("Tasa Hor. Real"; "Tasa Hor. Real")
                {

                    ApplicationArea = All;
                }

                field("Tasa Hor. Stand."; "Tasa Hor. Stand.")
                {

                    ApplicationArea = All;
                }
            }
        }
    }
}
