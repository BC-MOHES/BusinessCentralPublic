pageextension 50131 ExtCostAccountingSetup extends "Cost Accounting Setup"

{
    layout
    {
        addlast(General)
        {

            field("Horas acumuladas"; "Horas acumuladas")
            {
                ApplicationArea = all;
                Caption = 'Horas acumuladas mes';
            }

        }
    }
}
