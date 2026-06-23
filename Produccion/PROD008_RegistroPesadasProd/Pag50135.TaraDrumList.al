page 50135 "Tara Drum List"
{
    Caption = 'Tara Drum List';
    PageType = List;
    SourceTable = "Tara Drum";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Bag batch"; Rec."Bag batch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lote Bolsa field.';
                }
                field("Bag batch 2"; Rec."Bag batch 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lote Bolsa 2 field.';
                }
                field(Fecha; Rec.Fecha)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Fecha field.';
                }
                field(Modulo; Rec.Modulo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Modulo field.';
                }
                field(N_Tambor; Rec.N_Tambor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the N_Tambor field.';
                }
                field(Printed; Rec.Printed)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Printed field.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                }
                field(SystemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemId field.';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                }
                field(Tara; Rec.Tara)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tara field.';
                }
                field(Usuario; Rec.Usuario)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Usuario field.';
                }
                field(Printer; Printer)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Cambio estado impresa")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Visible = BoolVisibility;
                Caption = 'Change printed status';

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Tara Drum";
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            if ImprEtiquetas.Printed = true then
                                ImprEtiquetas.Printed := false
                            else
                                ImprEtiquetas.Printed := true;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
        }
    }


    var
        BoolVisibility: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            BoolVisibility := true
        else
            BoolVisibility := false;


    end;
}
