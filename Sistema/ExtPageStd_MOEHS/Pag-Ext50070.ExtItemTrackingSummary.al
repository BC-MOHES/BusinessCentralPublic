pageextension 50070 "ExtItemTrackingSummary" extends "Item Tracking Summary"
{
    layout
    {
        addlast(Control1)
        {
            field(Status; Status)
            {
                ApplicationArea = All;
            }

        }
    }

    // var
    //     Status: Text[30];

    // trigger OnAfterGetRecord()
    // var
    //     LotInfo: Record "Lot No. Information";
    // begin
    //     LotInfo.SetRange("Lot No.", Rec."Lot No.");
    //     if LotInfo.FindFirst() then begin
    //         LotInfo.CalcFields("Status Description");
    //         Status := LotInfo."Status Description";
    //     end;
    // end;
}