page 50054 "Solicitudes QA cerradas"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cab. solicitud aprobación QA";
    SourceTableView = WHERE(Status = CONST(Finalizado));
    CardPageId = "Cab. solicitud aprobación QA";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Caption = 'QA requests closed';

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
                field(Type; Type)
                {
                    ApplicationArea = All;
                }

            }
        }
    }


}