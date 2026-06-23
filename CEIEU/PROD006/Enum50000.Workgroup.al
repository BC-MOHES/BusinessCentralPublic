//Este enum no se usa, en su lugar usamos el enum NewWorkGroup

/// <summary>
/// Enum WorkGroup (ID 50000).
/// </summary>
enum 50000 "WorkGroup"
{
    Extensible = true;
    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; A)
    {
        Caption = 'Morning Shift';
    }
    value(2; B)
    {
        Caption = 'Night Shift';
    }
    value(3; C)
    {
        Caption = 'Afternoon Shift';
    }
    value(4; D)
    {
        Caption = 'All Shift';
    }
}