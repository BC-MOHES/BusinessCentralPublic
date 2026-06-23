pageextension 50027 "ExtProductionJournal" extends "Production Journal"
{

    layout
    {
        addlast(Control1)
        {
            field("Omitir consumo"; "Omitir consumo")
            {
                ApplicationArea = All;
                Visible = False;
                Editable = OmitirConsumoBoolean;
            }
            field("No. of Units"; "No. of Units")
            {
                ApplicationArea = All;
            }

        }

    }
    actions
    {
        modify("Post and &Print")
        {
            Visible = false;
        }
        addlast(processing)
        {

            action(SalidaProduccion)
            {
                Caption = 'Register Production Output';
                Image = AddAction;
                ApplicationArea = All;

                trigger OnAction();
                var
                    Options: Text[80];
                    Selected: Integer;
                    Text000: Label 'Enter quantity, Retrieve from weighing OP';
                    Text001: Label 'You selected option %1.';
                    Text002: Label 'Choose one of the options:';
                    PageMostrarSalidaProduccion: Page MostrarSalidaProduccion;
                    AuxPesoNeto: Decimal;
                begin
                    Options := Text000;
                    Selected := Dialog.StrMenu(Options, 1, Text002);
                    if Selected = 1 then begin
                        ProductionStructureMgt.AddPOOutput2(Rec."Document No.", Rec."Journal Template Name", Rec."Journal Batch Name", Rec."Line No.", false, 0);
                    end;
                    if Selected = 2 then begin
                        PageMostrarSalidaProduccion.SetFilters(Rec."Document No.", false);
                        Commit;
                        if PageMostrarSalidaProduccion.RunModal() = Action::OK then begin
                            AuxPesoNeto := PageMostrarSalidaProduccion.GetTotalNetWeight();
                            ProductionStructureMgt.AddPOOutput2(Rec."Document No.", Rec."Journal Template Name", Rec."Journal Batch Name", Rec."Line No.", true, AuxPesoNeto);
                        end;
                    end;
                end;

            }
        }

    }

    var
        OmitirConsumoBoolean: Boolean;

    trigger OnOpenPage()
    var
        recUserGroupMember: record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        SetFilterGroup;
        //DE ESTA MANERA SOLO SALE LA LÍNEA DE PRODUCCIÓN DE TIPO SALIDA
        Rec.SetRange("Entry Type", "Entry Type"::Output);

        //COMPROBACIÓN EN EL CASO DE QUE NO SEA DE IT
        ManufSetup.Get();
        OmitirConsumoBoolean := false;
        recUserGroupMember.reset;
        recUserGroupMember.setrange(Departamento, ManufSetup."IT Group");
        recUserGroupMember.SetRange("User ID", UserId);
        if not recUserGroupMember.IsEmpty then begin
            OmitirConsumoBoolean := true;
        end;
    end;

    var
        ProductionStructureMgt: codeunit "Production Structure Mgt.";
}