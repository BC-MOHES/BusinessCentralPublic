table 50029 "Value added costs"
{
    //Q17729 --> Q15932 FIN006 
    Caption = 'Value added costs';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Period; Integer)
        {
            Caption = 'Period';
            DataClassification = ToBeClassified;
        }
        field(2; Year; Integer)
        {
            Caption = 'Year', Comment = 'Año';
            DataClassification = ToBeClassified;
        }
        field(3; "Amount MOI accounts"; Decimal)
        {
            Caption = 'Amount MOI accounts', Comment = 'Importe cuentas contables MOI';
            DataClassification = ToBeClassified;
        }
        field(4; "Amount MOD accounts"; Decimal)
        {
            Caption = 'Amount MOD accounts', Comment = 'Importe cuentas contables MOD';
            DataClassification = ToBeClassified;
        }
        field(5; "Amount CGF accounts"; Decimal)
        {
            Caption = 'Amount CGF accounts', Comment = 'Importe cuentas contables CFG';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Nombre incorrecto';
        }
        field(6; "Amount AMT accounts"; Decimal)
        {
            Caption = 'Amount AMT accounts', Comment = 'Importe cuentas contables AMT';
            DataClassification = ToBeClassified;
        }
        field(7; "Amount DQO accounts"; Decimal)
        {
            Caption = 'Amount DQO accounts', Comment = 'Importe cuentas contables DQO';
            DataClassification = ToBeClassified;
        }
        field(8; "Total qty Capacity Ledg. Entry"; Decimal)
        {
            Caption = 'Total qty. Capacity Ledger Entry', Comment = 'Suma Cantidad Movs Capacidad';
            DataClassification = ToBeClassified;
        }
        field(9; "Total qty DQO"; Decimal)
        {
            Caption = 'Total qty. DQO', Comment = 'Suma cantidad DQO';
            DataClassification = ToBeClassified;
        }
        field(10; "Hour Price"; Decimal)
        {
            Caption = 'Hour Price', Comment = 'Precio Hora';
            DataClassification = ToBeClassified;
        }
        field(11; "DQO Price"; Decimal)
        {
            Caption = 'DQO Price', Comment = 'Precio DQO';
            DataClassification = ToBeClassified;
        }
        field(12; "Amount RES accounts"; Decimal)
        {
            Caption = 'Amount RES accounts', Comment = 'Importe cuentas contables RES';
            DataClassification = ToBeClassified;
        }
        field(13; "Amount GGF accounts"; Decimal)
        {
            Caption = 'Amount GGF accounts', Comment = 'Importe cuentas contables GGF';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; Period, Year)
        {
            Clustered = true;
        }
    }
}
