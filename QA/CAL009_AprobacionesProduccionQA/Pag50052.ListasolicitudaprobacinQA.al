page 50052 "Lista solicitud aprobación QA"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Cab. solicitud aprobación QA";
    SourceTableView = WHERE(Status = FILTER(Solicitado | Lanzado));
    CardPageId = "Cab. solicitud aprobación QA";
    Caption = 'QA approval request list';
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
                field(Estado; Status)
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