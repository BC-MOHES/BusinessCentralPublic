page 50146 "Introducir RFID"
{

    PageType = StandardDialog;
    Caption = 'Introducir RFID';
    layout
    {
        area(content)
        {
           field(RFID;RFID)
           {
            ApplicationArea = All;
           }
        }
    }

    var
        RFID : Code[30];

    procedure GetRFID(): Text
    begin
        exit(RFID);
    end;
}