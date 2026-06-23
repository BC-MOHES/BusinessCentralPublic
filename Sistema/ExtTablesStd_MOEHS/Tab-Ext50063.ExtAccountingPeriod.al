//INC0000182: Extension de tabla y page Accounting Period para añadir el campo % Incremento AF.
tableextension 50063 ExtAccountingPeriod extends "Accounting Period"
{
    fields
    {
        field(50000; "% Incremento AF"; Decimal)
        {
            Caption = '% Incremento AF EDIFICIOS';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
            trigger OnValidate()
            begin
                rec.TestField("New Fiscal Year", true);
                rec.TestField("Date Locked", true);
            end;
        }
        field(50010; "% Incremento AF 2"; Decimal)
        {
            Caption = '% Incremento AF MAQUINARIA';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
            trigger OnValidate()
            begin
                rec.TestField("New Fiscal Year", true);
                rec.TestField("Date Locked", true);
            end;
        }
    }
}


