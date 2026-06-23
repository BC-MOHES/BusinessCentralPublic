table 50115 "Mes en Curso OP"
{
    Caption = 'Mes en Curso OP';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Item; Code[20])
        {
            Caption = 'Item';
        }
        field(2; Estado; Code[20])
        {
            Caption = 'Estado';
        }
        field(3; "Kilos"; Decimal)
        {
            Caption = 'Kilos';
        }
        field(4; Horas; Decimal)
        {
            Caption = 'Horas';
        }
        field(5; DQO; Decimal)
        {
            Caption = 'DQO';
        }
        field(6; Residuos; Decimal)
        {
            Caption = 'Residuos';
        }
        field(7; Dec3; Decimal)
        {
            Caption = 'Dec3';
        }
        field(8; Dec4; Decimal)
        {
            Caption = 'Dec4';
        }
        field(9; Dec5; Decimal)
        {
            Caption = 'Dec5';
        }
        field(10; Dec6; Decimal)
        {
            Caption = 'Dec6';
        }
        field(11; Dec7; Decimal)
        {
            Caption = 'Dec7';
        }
        field(12; Dec8; Decimal)
        {
            Caption = 'Dec8';
        }
        field(13; Descripción; Text[250])
        {
            Caption = 'Descripción';
        }

        field(14; "Precio"; Decimal)
        {
            Caption = 'Price';
        }
        field(15; "Horas importe"; Decimal)
        {
            Caption = 'Hours';
        }
        field(16; "DQO importe"; Decimal)
        {
            Caption = 'DQO';
        }
        field(17; "Residuos importe"; Decimal)
        {
            Caption = 'Waste';
        }
        field(18; Lotes; Text[2048])
        {
            Caption = 'Lots';
        }

        field(19; "Kilos Consumo"; Decimal)
        {
            Caption = 'Lots';
        }
        field(20; "Valor Consumo"; Decimal)
        {
            Caption = 'Lots';
        }
        field(21; Real; Decimal)
        {
            Caption = 'Lots';
        }






    }
    keys
    {
        key(PK; Item, Estado)
        {
            Clustered = true;
        }
    }
}
