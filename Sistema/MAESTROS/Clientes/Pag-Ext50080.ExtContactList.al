/// <summary>
/// PageExtension "ExtContactList" (ID 50059) extends Record Contact List.
/// </summary>
pageextension 50080 ExtContactList extends "Contact List"
{
    layout
    {
        addlast(Control1)
        {
            field("CRM Contact Code"; "CRM Contact Code")
            {
                ApplicationArea = All;
            }
        }

    }

    actions
    {
        addfirst(processing)
        {
            action("Nuevo contacto persona")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = New;
                RunObject = Page "New Contact Person Card";
                RunPageView = where(Type = const(Person));
                RunPageMode = Create;
                Caption = 'New Person Contact';
            }
            action("Nuevo contacto compras")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = New;
                RunObject = Page "New Contact Purchase Card";
                RunPageView = where(Type = const(Company));
                RunPageMode = Create;
                Caption = 'New Purchase Contact';
            }
        }
    }
}
