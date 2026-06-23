pageextension 50048 "ExtItemLedgerEntries" extends "Item Ledger Entries"
{
    layout
    {
        addbefore("Order Type")
        {
            field("Status Description"; "Status Description")
            {
                Caption = 'Estado';
                ApplicationArea = All;
            }
            field("Usuario RFID"; "Usuario RFID")
            {
                ApplicationArea = All;
            }
            field("Created By Name"; "Created By Name")
            {
                ApplicationArea = All;
            }
        }
    }

    // trigger OnAfterGetRecord()
    // var
    //     Lot: Record "Lot-/ Serial No. Status";
    // begin
    //     if Lot.get(Status) then
    //         "Status Description" := Lot.Description;
    // end;
}