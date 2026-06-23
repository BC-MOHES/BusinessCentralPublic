page 50167 "Propuestas de compra aceptadas"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Purchase Proposal Header";
    SourceTableView = WHERE(Status = CONST(Aprobado));
    CardPageId = "Cab. Propuesta Compra";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Editable = false;
    Caption = 'Purchase proposals accepted';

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