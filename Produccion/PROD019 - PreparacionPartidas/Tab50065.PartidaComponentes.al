table 50065 "Partida Componentes"
{
    // 245 05.02.21 VCC: Controles al eliminar.
    // 254 15.02.21 VCC:  Quitar Variante de la clave, se acumula por producto.
    // 274 22.03.21 VCC: Quitar DataPerCompany = No en tablas de partidas: 50063,50064,50065,50077
    Caption = 'Componentes Picking';


    fields
    {
        field(10; "Nº Partida"; Code[10])
        {
            Caption = 'Picking No.';
        }
        field(20; Producto; Code[20])
        {
            Caption = 'Item';
        }
        field(21; Variante; Code[20])
        {
            Caption = 'Variant';
        }
        field(22; "Descripción"; Text[50])
        {
            Caption = 'Description';
        }
        field(23; "Cantidad total"; Decimal)
        {
            Caption = 'Total Quantity';
        }
        field(24; Completado; Boolean)
        {
            Caption = 'Completed';
        }
        field(25; "Cantidad total preparada"; Decimal)
        {
            Caption = 'Total Quantity Prepared';
        }
    }

    keys
    {
        key(Key1; "Nº Partida", Producto)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        //-245
        TESTFIELD(Completado, FALSE);
        //+245
    end;

    trigger OnInsert()
    var

    begin
    end;
}

