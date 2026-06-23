page 50329 "Etiquetas Frases Ecologia"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Etiquetas Frases Ecologia";
    Caption = 'H and P Phrases Labels';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No. impresion"; "No. impresion")
                {
                    ApplicationArea = All;
                }
                field(Direccion; Direccion)
                {
                    ApplicationArea = All;
                }
                field("NTelefono/NFax"; "NTelefono/NFax")
                {
                    ApplicationArea = All;
                }
                field("No. producto"; "No. producto")
                {
                    ApplicationArea = All;
                }
                field(Producto; Producto)
                {
                    ApplicationArea = All;
                }
                field(NCAS; NCAS)
                {
                    ApplicationArea = All;
                }
                field("Nº ONU"; "Nº ONU")
                {
                    ApplicationArea = All;
                }
                field(Picto; Picto)
                {
                    ApplicationArea = All;
                }
                field(Cabecera1; Cabecera1)
                {
                    ApplicationArea = All;
                }
                field(Texto1; Texto1)
                {
                    ApplicationArea = All;
                }
                field(Cabecera2; Cabecera2)
                {
                    ApplicationArea = All;
                }
                field(Texto2; Texto2)
                {
                    ApplicationArea = All;
                }
                field(Cabecera3; Cabecera3)
                {
                    ApplicationArea = All;
                }
                field(Texto3; Texto3)
                {
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }
                field("No. etiqueta"; "No. etiqueta")
                {
                    ApplicationArea = All;
                }

                field("Total etiquetas"; "Total etiquetas")
                {
                    ApplicationArea = All;
                }
                field(Formato; Formato)
                {
                    ApplicationArea = All;
                }
                field(Impresa; Impresa)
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
                Visible = VisibleIT;

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Impresion etiquetas";
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            if ImprEtiquetas.Impresa = true then
                                ImprEtiquetas.Impresa := false
                            else
                                ImprEtiquetas.Impresa := true;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        VisibleIT: Boolean;

    trigger OnOpenPage()
    var
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            VisibleIT := true;


    end;
}