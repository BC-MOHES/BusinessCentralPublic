tableextension 50055 "ExtMachineCenter" extends "Machine Center"
{
    fields
    {
        field(50000; "No. Hours by turn"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'No. Hours by turn';
            DecimalPlaces = 2;
        }
        field(50001; "Work Group"; Enum NewWorkGroup)
        {
            DataClassification = CustomerContent;
            Caption = 'Work Group';
        }
    }
}