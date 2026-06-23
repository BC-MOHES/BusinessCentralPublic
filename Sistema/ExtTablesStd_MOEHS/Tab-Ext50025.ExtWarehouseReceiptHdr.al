tableextension 50025 "ExtWarehouseReceiptHdr" extends "Warehouse Receipt Header"
{
    fields
    {
        field(50000; "Usuario RFID"; Code[50])
        {
            Caption = 'RFID User';
            DataClassification = ToBeClassified;
        }

    }
}
