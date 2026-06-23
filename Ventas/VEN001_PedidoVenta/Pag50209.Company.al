page 50209 "Company"
{
    // [01]:P0019:05/03/18:CES:MT:#Integración con CRM
    //   # New ActionGroup 'Dynamics CRM' and all the new Actions included on it
    //   # New Global Variables 'CRMIntegrationEnabled', 'CRMIsCoupledToRecord'
    //   # New C/AL

    Caption = 'Company';
    PageType = List;
    SourceTable = Company;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Id; Id)
                {
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                }
                field("Display Name"; "Display Name")
                {
                    ApplicationArea = All;
                }
                field("Evaluation Company"; "Evaluation Company")
                {
                    ApplicationArea = All;
                }
                field("Business Profile Id"; "Business Profile Id")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}