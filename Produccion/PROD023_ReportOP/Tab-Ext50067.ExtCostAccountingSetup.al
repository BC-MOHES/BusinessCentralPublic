tableextension 50067 ExtCostAccountingSetup extends "Cost Accounting Setup"
{
    fields
    {
        field(50000; "Fecha inicio cálculos"; Date)
        {
            Caption = 'Fecha inicio cálculos';
            DataClassification = ToBeClassified;
        }
        field(50001; "Horas acumuladas"; Decimal)
        {
            Caption = 'Horas acumuladas';
            DataClassification = ToBeClassified;
        }
        field(50002; "Horas acumuladas anteriores"; Decimal)
        {
            Caption = 'Horas acumuladas anteriores';
            DataClassification = ToBeClassified;
        }

    }
}
