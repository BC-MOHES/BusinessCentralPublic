pageextension 50050 "ExtProdOrderComponents" extends "Prod. Order Components"
{
    layout
    {
        addlast(Control1)
        {
            field("Omitir componente"; "Omitir componente")
            {
                ApplicationArea = All;
            }
            field(Usuario; Usuario)
            {
                ApplicationArea = All;
            }
        }
        modify(Position)
        {
            Visible = true;
        }
        modify("Location Code")
        {
            Visible = true;
        }

    }
}