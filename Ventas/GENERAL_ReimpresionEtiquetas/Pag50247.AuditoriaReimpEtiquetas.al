page 50247 "Auditoria Reimp Etiquetas"
{
    // 049 07.03.19 VCC: Propuesta de compra.

    Editable = false;
    PageType = List;
    SourceTable = 50093;
    SourceTableView = WHERE(Status = filter('Impreso'), "Athorized by" = filter(<> ''));
    UsageCategory = Lists;
    Caption = 'Audit Reprint Labels';


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; No)
                {
                }
                field(Date; Date)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Modelo etiqueta"; "Modelo etiqueta")
                {

                }
                field("Approval Date"; "Approval Date")
                {

                }
                field("Athorized by"; "Athorized by")
                {

                }
            }
        }
    }

    actions
    {
    }
}