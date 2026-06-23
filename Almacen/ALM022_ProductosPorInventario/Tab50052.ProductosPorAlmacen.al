table 50052 "Temporal Productos por Almacen"
{
    Caption = 'Temporary Products per Warehouse';
    DataClassification = ToBeClassified;
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; Inventario; Decimal)
        {
            Caption = 'Inventory';
        }
        field(4; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Unit of measure';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Warehouse Code';
        }
        field(6; "Lead Time Calculation"; DateFormula)
        {
            Caption = 'Delivery time (days)';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}