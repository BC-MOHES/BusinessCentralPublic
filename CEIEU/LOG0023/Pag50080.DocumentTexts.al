page 50080 "Document Texts"
{
    //Q18249 LOG0023
    ApplicationArea = All;
    Caption = 'Document Texts';
    PageType = List;
    SourceTable = "Document Texts";
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("ZY Line Position"; "ZY Line Position")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    Visible = TypeVisible;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Visible = DocumentVisible;
                }
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    editable = CodeEditable;
                }
                field(Line; Rec.Line)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Text"; Rec."Text")
                {
                    ApplicationArea = All;
                }
                field("Fecha inicio"; "Fecha inicio")
                {
                    ApplicationArea = All;
                }
                field("Fecha fin"; "Fecha fin")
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
            action("Mover arriba")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = MoveUp;
                Caption = 'Move Up';

                trigger OnAction()
                begin
                    MoveSalesLine(-1);
                end;
            }
            action("Mover abajo")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = MoveDown;
                Caption = 'Move Down';

                trigger OnAction()
                begin
                    MoveSalesLine(1);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetCurrentKey("ZY Line Position");
        Rec.Ascending(true);

        TypeVisible := true;
        DocumentVisible := true;
        CodeEditable := true;

        if (Rec.GetFilter(Type) = 'Country') or (Rec.GetFilter(Type) = 'País') then begin
            TypeVisible := false;
            DocumentVisible := false;
            CodeEditable := false;
        end;

        if (Rec.GetFilter(Type) = 'Customer') or (Rec.GetFilter(Type) = 'Cliente') then begin
            TypeVisible := false;
            DocumentVisible := false;
            CodeEditable := false;
        end;

        if (Rec.GetFilter(Type) = 'Item') or (Rec.GetFilter(Type) = 'Producto') then begin
            TypeVisible := false;
            DocumentVisible := false;
            CodeEditable := false;
        end;

        if (Rec.GetFilter(Type) = 'Document') or (Rec.GetFilter(Type) = 'Documento') then begin
            TypeVisible := false;
            CodeEditable := false;
            DocumentVisible := false;
        end;


    end;

    local procedure MoveSalesLine(MoveBy: Integer)
    var
        DocumentText: Record "Document Texts";
    begin
        DocumentText.Reset();
        DocumentText.SetRange(Type, Type);
        DocumentText.SetRange("Document Type", "Document Type");
        DocumentText.SetRange(Code, Code);
        DocumentText.SetRange("ZY Line Position", "ZY Line Position" + MoveBy);
        if DocumentText.FindFirst() then begin
            DocumentText."ZY Line Position" -= MoveBy;
            DocumentText.Modify();
            Rec."ZY Line Position" += MoveBy;
            Rec.Modify();
        end;
    end;

    var
        TypeVisible: Boolean;
        DocumentVisible: Boolean;
        CodeEditable: Boolean;

}
