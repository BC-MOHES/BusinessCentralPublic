table 50124 "Historico producción acumulada"
{
    Caption = 'Historico producción acumulada';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Item; Code[20])
        {
            Caption = 'Item';
        }
        field(2; Año; Integer)
        {
            Caption = 'Año';
        }
        field(3; "kg Fabricados"; Decimal)
        {
            Caption = 'Kg Fabricados';
        }
        field(4; "%MBI"; Decimal)
        {
            Caption = 'Lot';
        }
        field(5; "Kg Vendidos"; Decimal)
        {
            Caption = 'Kg Vendidos';
        }
        field(6; "Prc. Med. Ventas"; Decimal)
        {
            Caption = 'Prc. Med. Ventas';
        }
        field(7; "Valor Ventas"; Decimal)
        {
            Caption = 'Valor Ventas';
        }
        field(8; "PMIS Real"; Decimal)
        {
            Caption = 'PMIS Real';
        }
        field(9; "PMIS Stand."; Decimal)
        {
            Caption = 'PMIS Stand.';
        }
        field(10; "Total Horas"; Decimal)
        {
            Caption = 'Total Horas';
        }
        field(11; "Tasa Hor. Real"; Decimal)
        {
            Caption = 'Tasa Hor. Real';
        }
        field(12; "Tasa Hor. Stand."; Decimal)
        {
            Caption = 'Tasa Hor. Stand.';
        }
        field(13; Description; Text[250])
        {
            Caption = 'Description';
        }

    }
    keys
    {
        key(PK; Item, "Año")
        {
            Clustered = true;
        }
    }
}
