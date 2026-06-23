pageextension 50009 "Ext Manufacturer List" extends Manufacturers
{

    layout
    {
        addafter(Name)
        {
            field("Name 2"; Rec."Name 2")
            {
                ToolTip = 'Specifies the value of the Name 2 field.';
                ApplicationArea = All;
            }
            field(Blocked; Rec.Blocked)
            {
                ToolTip = 'Specifies the value of the Blocked field.';
                ApplicationArea = All;
            }
            field(Address; Rec.Address)
            {
                ToolTip = 'Specifies the value of the Address field.';
                ApplicationArea = All;
            }
            field("Address 2"; Rec."Address 2")
            {
                ToolTip = 'Specifies the value of the Address 2 field.';
                ApplicationArea = All;
            }
            field(City; Rec.City)
            {
                ToolTip = 'Specifies the value of the City field.';
                ApplicationArea = All;
            }
            field(Contact; Rec.Contact)
            {
                ToolTip = 'Specifies the value of the Contact field.';
                ApplicationArea = All;
            }
            field("Country/Region Code"; Rec."Country/Region Code")
            {
                ToolTip = 'Specifies the value of the Country/Region Code field.';
                ApplicationArea = All;
            }
            field("Phone No."; Rec."Phone No.")
            {
                ToolTip = 'Specifies the value of the Phone No. field.';
                ApplicationArea = All;
            }
            field("Post Code"; Rec."Post Code")
            {
                ToolTip = 'Specifies the value of the Post Code field.';
                ApplicationArea = All;
            }
            field("Territory Code"; Rec."Territory Code")
            {
                ToolTip = 'Specifies the value of the Territory Code field.';
                ApplicationArea = All;
            }
        }
    }
}
