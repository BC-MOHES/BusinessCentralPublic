pageextension 50045 "ExtUserGroup" extends "Security Groups"
{
    layout
    {
        addlast(Group)
        {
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