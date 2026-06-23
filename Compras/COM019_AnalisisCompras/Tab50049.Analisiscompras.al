table 50049 "Analisis compras"
{
    // 001 29/10/18 MOEHS VCC: creación.

    DrillDownPageID = 50134;
    LookupPageID = 50134;

    fields
    {
        field(1; "Cód. producto"; Code[20])
        {
            Caption = 'Item Code';
        }
        field(2; Empresa; Text[30])
        {
            Caption = 'Company';
        }
        field(3; Stock; Decimal)
        {
            Caption = 'Stock';
        }
        field(4; "Pedidos compra"; Decimal)
        {
            Caption = 'Purchase Orders';
        }
        field(5; "Consumos OP"; Decimal)
        {
            Caption = 'OP Consumption';
        }
        field(6; "Proyección a fecha"; Decimal)
        {
            Caption = 'Projection to date';
        }
        field(7; "Descripción"; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Cód. producto", Empresa)
        {
        }
    }

    fieldgroups
    {
    }
}

