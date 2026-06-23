page 50038 "Calidades por lote LIMS"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nueva page NAV006

    // DeleteAllowed = false;
    // Editable = false;
    // InsertAllowed = false;
    // ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Calidades por lote LIMS";
    Caption = 'LIMS lots qualities';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = false;
                    Enabled = false;
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Enabled = false;
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                    Enabled = false;
                    Visible = false;
                    ApplicationArea = all;
                }
                field(Calidad; Calidad)
                {
                    ApplicationArea = all;
                }
                field("Descripción New"; "Descripción New")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Rechazar calidad")
            {
                Caption = 'Reject quality';
                Image = Reject;
                Promoted = false;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = false;

                trigger OnAction()
                begin
                    IF CONFIRM(STRSUBSTNO(Text50000, Calidad), FALSE) THEN BEGIN
                        IF CONFIRM(STRSUBSTNO(Text50001, Calidad, "Item No.", "Variant Code", "Lot No."), FALSE) THEN
                            DELETE;
                    END;
                    CurrPage.UPDATE;
                end;
            }
        }
    }

    var
        Text50000: Label 'Are you sure you want to delete quality line %1?';
        Text50001: Label 'Quality %1 is about to be deleted from product %2 variant %3 lot %4. Do you wish to continue?';
}

