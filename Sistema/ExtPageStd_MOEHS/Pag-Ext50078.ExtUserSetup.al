pageextension 50078 "ExtUserSetup" extends "User Setup"
{
    layout
    {
        addafter(PhoneNo)
        {
            field("User Group MOEHS"; "User Group MOEHS")
            {
                ApplicationArea = All;
            }
            field(Departamento; Departamento)
            {
                ApplicationArea = All;
            }
            field("Usuario de Servicio"; "Usuario de Servicio")
            {
                ApplicationArea = All;
            }
            field("Usuario de Limpieza Salas"; "Usuario de Limpieza Salas")
            {
                ApplicationArea = All;
            }
        }
        modify(PhoneNo)
        {
            Visible = false;
        }
    }

    actions
    {
        addfirst(Processing)
        {
            action("Cambiar intervalo fecha")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeDate;
                Caption = 'Change date interval';

                trigger OnAction()
                var
                    FiltroFecha: Page "Fecha Retest";
                    Text001: Label 'Wrong date range';
                    Text002: Label 'Canceled process';
                begin
                    FiltroFecha.SetVisibilityFechaConfUsuario();
                    if FiltroFecha.RunModal() = Action::OK then begin
                        if Rec.FindSet() then begin
                            repeat
                                if FiltroFecha.GetFechaInicioConfUsuario() < FiltroFecha.GetFechaFinalConfUsuario() then begin
                                    Rec."Allow Posting From" := FiltroFecha.GetFechaInicioConfUsuario();
                                    Rec."Allow Posting To" := FiltroFecha.GetFechaFinalConfUsuario();
                                    Rec."Allow VAT Date From" := FiltroFecha.GetFechaInicioConfUsuario();
                                    Rec."Allow VAT Date To" := FiltroFecha.GetFechaFinalConfUsuario();
                                    Rec.Modify();
                                end
                                else
                                    Error(Text001);
                            until Rec.Next() = 0;
                        end
                    end
                    else
                        Error(Text002);
                end;
            }
        }
    }
}