table 50092 "Panorma pedidos compra"
{
    // 129 19.09.19 MOEHS VCC: creación.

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
        field(3; "Nº pedido compra"; Code[20])
        {
            Caption = 'Purchase Order No.';
        }
        field(4; Proveedor; Code[20])
        {
            Caption = 'Vendor';
        }
        field(5; "Nombre proveedor"; Text[100])
        {
            Caption = 'Vendor Name';
        }
        field(6; Cantidad; Decimal)
        {
            Caption = 'Quantity';
        }
        field(7; "Descripción"; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Coste unitario"; Decimal)
        {
            Caption = 'Unit Cost';
        }
        field(9; "Fecha recepción requerida"; Date)
        {
            Caption = 'Required receipt date';
        }
        field(10; "Cantidad recepcionada"; Decimal)
        {
            Caption = 'Quantity received';
        }
        field(11; Fabricante; Code[20])
        {
            Caption = 'Manufacturer';
        }
        field(12; "Nombre fabricante"; Text[50])
        {
            Caption = 'Manufacturer Name';
        }
        field(13; "Nº línea"; Integer)
        {
            Caption = 'Line No.';
        }
        field(14; "Nº pedido abierto"; Code[20])
        {
            Caption = 'Open Order No.';
        }
        field(15; Divisa; Code[10])
        {
        }
        field(16; Variante; Code[10])
        {

        }
        field(17; "Transaction Specification"; Code[10])
        {
            Caption = 'Transaction Specification';
        }
        field(18; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
        }
        field(19; "Entry Point"; Code[10])
        {
            Caption = 'Entry Point';
        }
        field(20; "Country Code Manufacturer"; Code[10])
        {
            Caption = 'Country Code Manufacturer';
        }
        field(21; "Country Name Manufacturer"; Text[100])
        {
            Caption = 'Country Name Manufacturer';
        }
        field(22; "Vendor Email"; Text[80])
        {
            Caption = 'Vendor Email';
        }
    }

    keys
    {
        key(Key1; "Cód. producto", Empresa, "Nº pedido compra", "Nº línea")
        {
        }
    }

    fieldgroups
    {
    }
}

