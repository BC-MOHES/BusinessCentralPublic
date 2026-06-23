page 50169 "Propuestas de compra rechazada"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Purchase Proposal Header";
    SourceTableView = WHERE(Status = CONST(Rechazado));
    CardPageId = "Cab. Propuesta Compra";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Caption = 'Rejected purchase proposals';

    layout
    {
        area(Content)
        {
            repeater(Lista)
            {
                field("Numero de Propuesta"; No)
                {
                    ApplicationArea = All;

                }
                field(Fecha; Date)
                {
                    ApplicationArea = All;

                }

                field("Id. usuario"; "User ID")
                {
                    ApplicationArea = All;

                }
                field(Observaciones; Observations)
                {
                    ApplicationArea = All;

                }
                field("Motivo de rechazo"; "Motivo rechazo")
                {
                    ApplicationArea = All;

                }

            }
        }
    }


}