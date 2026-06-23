page 50331 "Reprint Request Lines Subpage"
{
    PageType = ListPart;
    SourceTable = "Reprint Request Line";
    Caption = 'Reprint Request Lines';
    ApplicationArea = All;
    AutoSplitKey = false;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Lines)
            {
                field("Line No."; "Line No.") { ApplicationArea = All; Editable = false; }
                field(Quantity; Quantity) { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(DeleteLine)
            {
                Caption = 'Delete line';
                Image = Delete;
                ApplicationArea = All;

                trigger OnAction()
                var
                    CabSolicitudReimpresion: Record "Solicitud Re-impresion";
                    Text001: Label 'You can only delete lines that have the status “New".';
                    Text002: Label 'Are you sure you want to delete this line?';
                begin
                    if CabSolicitudReimpresion.Get(Rec."No.") then begin
                        if CabSolicitudReimpresion.Status <> CabSolicitudReimpresion.Status::Nuevo then
                            Error(Text001);

                        if not Confirm(Text002, false) then
                            exit;

                        Rec.Delete();
                    end;
                end;
            }
        }
    }
}