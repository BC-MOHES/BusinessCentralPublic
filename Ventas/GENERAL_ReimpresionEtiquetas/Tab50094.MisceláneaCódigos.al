table 50094 "Miscelánea códigos"
{
    // 159 06.03.20 VCC: Solicitudes de reimpresion de etiquetas.

    DataPerCompany = false;

    fields
    {
        field(1; Tipo; Option)
        {
            FieldClass = Normal;
            OptionCaption = 'Formato etiqueta, Limpieza salas';
            OptionMembers = "Formato etiqueta","Limpieza salas";
        }
        field(2; "Código"; Code[20])
        {
        }
        field(3; "Descripción"; Text[50])
        {
        }
    }

    keys
    {
        key(Key1; Tipo, "Código")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Código", "Descripción")
        {
        }
    }
}

