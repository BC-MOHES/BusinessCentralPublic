page 50289 "Cargos producto"
{
    Caption = 'Cargos producto';
    PageType = ListPart;
    SourceTable = "Cargos producto";
    AutoSplitKey = true;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Nº pedido"; "Nº pedido")
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("No. Linea"; "No. Linea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field(Aranzels; Rec.Aranzels)
                {
                    ApplicationArea = All;
                }
                field("Comentario Aranzels"; "Comentario Aranzels")
                {
                    ApplicationArea = All;
                }
                field("Impost plàstic"; Rec."Impost plàstic")
                {
                    ApplicationArea = All;
                }
                field("Comentario Impost plàstic"; "Comentario Impost plàstic")
                {
                    ApplicationArea = All;
                }

                field(Consignatari; Rec.Consignatari)
                {
                    ApplicationArea = All;
                }
                field("Comentario Consignatari"; "Comentario Consignatari")
                {
                    ApplicationArea = All;
                }

                field(Emmagatzematges; Rec.Emmagatzematges)
                {
                    ApplicationArea = All;
                }
                field("Comentario Emmagatzematges"; "Comentario Emmagatzematges")
                {
                    ApplicationArea = All;
                }
                field(Ocupacions; Rec.Ocupacions)
                {
                    ApplicationArea = All;
                }
                field("Comentario Ocupacions"; "Comentario Ocupacions")
                {
                    ApplicationArea = All;
                }
                field(Demores; Rec.Demores)
                {
                    ApplicationArea = All;
                }
                field("Comentario Demores"; "Comentario Demores")
                {
                    ApplicationArea = All;
                }
                field("Consolidació"; Rec."Consolidació")
                {
                    ApplicationArea = All;
                }
                field("Comentario Consolidació"; "Comentario Consolidació")
                {
                    ApplicationArea = All;
                }
                field("Transport Local"; Rec."Transport Local")
                {
                    ApplicationArea = All;
                }
                field("Comentario Transport Local"; "Comentario Transport Local")
                {
                    ApplicationArea = All;
                }
                field("Posicionat Portic"; Rec."Posicionat Portic")
                {
                    ApplicationArea = All;
                }
                field("Comentario Posicionat Portic"; "Comentario Posicionat Portic")
                {
                    ApplicationArea = All;
                }
                field("Varis 1"; Rec."Varis 1")
                {
                    ApplicationArea = All;
                }
                field("Comentario Varis 1"; "Comentario Varis 1")
                {
                    ApplicationArea = All;
                }
                field("Varis 2"; Rec."Varis 2")
                {
                    ApplicationArea = All;
                }
                field("Comentario Varis 2"; "Comentario Varis 2")
                {
                    ApplicationArea = All;
                }
                field("Varis 3"; Rec."Varis 3")
                {
                    ApplicationArea = All;
                }
                field("Comentario Varis 3"; "Comentario Varis 3")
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
            action("Marcar/Desmarcar Completado")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ChangeStatus;

                trigger OnAction()
                var
                    NPedido: Record "Purchase Header";
                begin
                    if Rec."Nº pedido" <> '' then begin
                        NPedido.Reset();
                        if NPedido.get(NPedido."Document Type"::Order, Rec."Nº pedido") then begin
                            if NPedido.Completado = true then
                                NPedido.Completado := false
                            else
                                NPedido.Completado := true;

                            NPedido.Modify();
                        end;
                    end;
                end;
            }
        }
    }
}
