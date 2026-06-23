Page 50170 "Propuesta de compra cerrada"
{
    Caption = 'Closed purchase proposal';
    PageType = Card;
    SourceTable = "Purchase Proposal Header";
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'Specifies the value of the Numero de Propuesta field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date"; Rec."Date")
                {
                    ToolTip = 'Specifies the value of the Fecha field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ToolTip = 'Specifies the value of the Fecha aprobación field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Athorized by"; Rec."Athorized by")
                {
                    ToolTip = 'Specifies the value of the Autorizado por field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the Id. usuario field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Observations; Rec.Observations)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = 'Specifies the value of the Convertido field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Estado field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Motivo rechazo"; Rec."Motivo rechazo")
                {
                    ToolTip = 'Specifies the value of the Motivo rechazo field';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group(Líneas)
            {
                part("Lin. Propuestas Compra cerrada"; "Lin. Propuestas Compra cerrada")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = No = FIELD(No);
                    Editable = true;
                }
            }

        }
    }

}