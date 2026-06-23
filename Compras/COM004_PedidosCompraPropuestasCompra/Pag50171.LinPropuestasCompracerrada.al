Page 50171 "Lin. Propuestas Compra cerrada"

{

    Caption = 'Purchase Proposals Lines';
    PageType = ListPart;
    SourceTable = "Purchase Proposal Lines";
    AutoSplitKey = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Nº línea"; Rec."Nº línea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Type Line"; Rec."Type Line")
                {
                    ToolTip = 'Specifies the value of the Type Line field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Item; Rec.Item)
                {
                    ToolTip = 'Specifies the value of the Item field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Variant"; Rec."Variant")
                {
                    ToolTip = 'Specifies the value of the Variant field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(UM; Rec.UM)
                {
                    ToolTip = 'Specifies the value of the UM field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Delivery Date"; Rec."Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Delivery Date field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Observaciones; Rec.Observaciones)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                    editable = true;
                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = 'Specifies the value of the Converted field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ToolTip = 'Specifies the value of the Purchase Order field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Nº pedido abierto"; Rec."Nº contrato")
                {
                    ToolTip = 'Specifies the value of the Nº pedido abierto field';
                    ApplicationArea = All;
                    editable = false;
                }
                field(Confirmado; Rec.Confirmado)
                {
                    ToolTip = 'Specifies the value of the Confirmado field';
                    ApplicationArea = All;
                    editable = false;
                }
            }
        }
    }

}
