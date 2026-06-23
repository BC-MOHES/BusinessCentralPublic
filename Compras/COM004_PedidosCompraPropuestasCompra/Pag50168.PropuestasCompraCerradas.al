page 50168 "Propuestas de compra cerradas"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Purchase Proposal Header";
    SourceTableView = WHERE(Status = CONST(Finalizado));
    CardPageId = "Cab. Propuesta Compra";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Caption = 'Closed purchase proposals';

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
                field("Fecha aprobación"; "Approval Date")
                {
                    ApplicationArea = All;

                }
                field("Autorizado por"; "Athorized by")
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

            }
        }
    }


}