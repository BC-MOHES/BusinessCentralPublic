page 50287 "Lista Entradas Horas"
{
    Caption = 'Lista Entradas Horas';
    PageType = ListPart;
    SourceTable = "Entrada Horas";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    StyleExpr = Style;
                }
                field(Resource; Rec.Resource)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                    Visible = false;
                    StyleExpr = Style;
                }
                field("Resource Name"; Rec."Resource Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                    Visible = false;
                    StyleExpr = Style;
                }
                field("Date"; Rec."Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Work Center"; Rec."Work Center")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Center field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Turno; Turno)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Batch No"; Rec."Batch No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch No field.';
                    Editable = false;
                    StyleExpr = Style;

                }
                field("Stop Code"; "Stop Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Production Order"; Rec."Production Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Production Order field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Horas; Horas)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
                field(Minutos; Minutos)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = Style;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Eliminar entrada")
            {
                ApplicationArea = All;
                Image = Delete;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecEntradaHoras: Record "Entrada Horas";
                begin
                    CurrPage.SetSelectionFilter(RecEntradaHoras);
                    if RecEntradaHoras.FindSet() then
                        repeat
                            RecEntradaHoras.Delete();
                        until RecEntradaHoras.Next() = 0;
                end;
            }
        }
    }


    var
        Style: Text;


    trigger OnAfterGetRecord()
    begin
        UpdateLineColor();
    end;


    procedure UpdateLineColor()
    var
        LotSerialNoStatus: Record "Lot-/ Serial No. Status";
        ColorCode: Record "Color Code";
    begin
        if Rec.Pending then
            Style := 'Ambiguous'
        else
            Style := 'None';
    end;
}