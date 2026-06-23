page 50053 "Solicitudes QA aceptadas"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cab. solicitud aprobación QA";
    SourceTableView = WHERE(Status = CONST(Aprobado));
    CardPageId = "Cab. solicitud aprobación QA";
    Caption = 'QA Requests Accepted';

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