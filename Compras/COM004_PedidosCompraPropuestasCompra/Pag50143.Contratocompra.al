page 50143 "Contrato compra"
{
    Caption = 'Purchase contract';
    PageType = Document;
    SourceTable = "Cabecera contrato";
    //RefreshOnActivate = TRUE;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Buy-from Vendor Name field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Address"; Rec."Buy-from Address")
                {
                    ToolTip = 'Specifies the value of the Buy-from Address field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Address 2"; Rec."Buy-from Address 2")
                {
                    ToolTip = 'Specifies the value of the Buy-from Address 2 field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Post Code"; Rec."Buy-from Post Code")
                {
                    ToolTip = 'Specifies the value of the Buy-from Post Code field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from City"; Rec."Buy-from City")
                {
                    ToolTip = 'Specifies the value of the Buy-from City field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from County"; Rec."Buy-from County")
                {
                    ToolTip = 'Specifies the value of the Buy-from County field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Buy-from Country/Region Code"; Rec."Buy-from Country/Region Code")
                {
                    ToolTip = 'Specifies the value of the Buy-from Country/Region Code field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the value of the Order Date field.';
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ApplicationArea = All;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ToolTip = 'Specifies the value of the Assigned User ID field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                // field("Document Date"; Rec."Document Date")
                // {
                //     //ToolTip = 'Specifies the value of the Expected Receipt Date field.';
                //     ApplicationArea = All;
                //     Editable = EditableLines;
                // }
                field("Fecha de vencimiento"; "Fecha de vencimiento")
                {
                    ApplicationArea = All;
                    Editable = EditableLines;
                    trigger OnValidate()
                    begin
                        if "Fecha de vencimiento" > WORKDATE then
                            Cerrado := false;
                    end;
                }
                field(Estado; Estado)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Cerrado; Cerrado)
                {
                    ApplicationArea = All;
                    Editable = EditableLines;
                }
                field(Finalizado; Finalizado)
                {
                    ApplicationArea = All;
                    Editable = EditableLines;
                    Visible = false;
                }
            }
            group(Líneas)
            {
                Editable = EditableLines;
                part("Subform contrato compra"; "Subform contrato compra")
                {
                    SubPageLink = "Document No." = FIELD("No.");
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Lanzar)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    Estado := Estado::Cerrado;
                    EditableLines := false;
                end;
            }
            action("Volver a abrir")
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = Open;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    Estado := Estado::Abierto;
                    EditableLines := true;
                end;
            }
            action("Imprimir")
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    Contrato: Report 50198;
                    VarContrato: Record "Cabecera contrato";
                begin
                    VarContrato.SetRange("No.", Rec."No.");
                    Contrato.SETTABLEVIEW(VarContrato);
                    Contrato.RUN;
                end;
            }

        }
    }

    var
        EditableLines: Boolean;

    trigger OnOpenPage();
    begin
        EditableLines := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        if Estado = Estado::Cerrado then
            EditableLines := False;
    end;
}
