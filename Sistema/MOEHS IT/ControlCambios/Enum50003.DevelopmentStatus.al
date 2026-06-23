enum 50003 DevelopmentStatus
{
    Extensible = true;

    value(0; Nuevo)
    {
        Caption = 'New';
    }
    value(1; Lanzado)
    {
        Caption = 'Released';
    }
    value(2; Viable)
    {
        Caption = 'Viable';
    }
    value(3; NoViable)
    {
        Caption = 'No Viable';
    }
    value(4; Aprobado)
    {
        Caption = 'Approved';
    }
    value(5; Rechazado)
    {
        Caption = 'Rejected';
    }
    value(6; Programando)
    {
        Caption = 'In programmation';
    }
    value(7; Testeando)
    {
        Caption = 'Testing';
    }
    value(8; ImplementadoTest)
    {
        Caption = 'Implemented in test';
    }
    value(9; Verificado)
    {
        Caption = 'Verified';
    }
    value(10; ImplementadoProduccion)
    {
        Caption = 'Implemented in production';
    }
    value(11; Cerrado)
    {
        Caption = 'Closed';
    }
}