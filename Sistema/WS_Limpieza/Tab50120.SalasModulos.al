table 50120 "SalasModulos"
{
    // 232 17.12.20 VCC: Creación tabla.

    // DataPerCompany = false;

    fields
    {
        field(1; "Modulo"; Integer)
        {
        }
        field(2; "Sala"; Code[20])
        {
            TableRelation = Salas.Sala;
        }
    }

    keys
    {
        key(Key1; "Modulo")
        {
        }
    }
}