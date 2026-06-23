page 50056 "Lista solicitudes QA"
{
    PageType = List;
    //UsageCategory = Lists;
    SourceTableView = WHERE(Status = FILTER(Solicitado | Lanzado));
    SourceTable = "Cab. solicitud aprobación QA";
    CardPageId = "Cab. solicitud aprobación QA";
    Caption = 'QA Request List';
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
                field("Status"; "Status")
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