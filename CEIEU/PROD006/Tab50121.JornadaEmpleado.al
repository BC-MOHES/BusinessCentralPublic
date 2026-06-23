table 50121 "Jornada Empleado"
{
    Caption = 'Jornada Empleado';
    DataClassification = ToBeClassified;


    fields
    {
        field(10; "Resource"; Code[20])
        {
            Caption = 'Resource';
        }
        field(20; "Resource Name"; Text[100])
        {
            Caption = 'Resource Name';
        }
        field(30; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(40; "Turno"; Code[20])
        {
            Caption = 'Work Shift';
        }
        field(50; "TiempoDecimal"; Decimal)
        {

        }
        field(60; "Hours"; Integer)
        {

        }
        field(70; "Minutes"; Integer)
        {

        }
    }
}