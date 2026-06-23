enum 50004 "Reprint Request Status"
{
    Extensible = true;

    value(0; Nuevo) { Caption = 'New'; }
    value(1; "Pendiente de aprobación") { Caption = 'Approval pending'; }
    value(2; Rechazado) { Caption = 'Rejected'; }
    value(3; Impreso) { Caption = 'Printed'; }
}