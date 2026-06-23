page 50325 "User Group MOEHS"
{
    AdditionalSearchTerms = 'users,permissions,access right';
    ApplicationArea = Basic, Suite;
    Caption = 'User Groups';
    DataCaptionFields = "Code", Departamento;
    PageType = List;
    SourceTable = "User Group MOEHS";
    UsageCategory = Lists;
    AboutTitle = 'About user groups';
    AboutText = 'User groups help you manage permissions. When you assign permissions to a group, every member of the group inherits these permissions.';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the code of the record.';
                }
                field(Departamento; Departamento)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the name of the record.';
                }
                field(PA; PA)
                {
                    ApplicationArea = All;
                }
                field(PI; PI)
                {
                    ApplicationArea = All;
                }
                field(MP; MP)
                {
                    ApplicationArea = All;
                }
                field(SVM; SVM)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}