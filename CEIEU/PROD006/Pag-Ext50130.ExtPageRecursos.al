/// <summary>
/// PageExtension ExtPageRecursos (ID 50062) extends Record Resource Card.
/// XGG - 15/03/24
///
/// </summary>
pageextension 50130 ExtPageRecursos extends "Resource Card"
{
    layout
    {
        addlast(General)
        {
            field(SubType; SubType)
            {
                ApplicationArea = All;
            }
            field("Hours day"; "Hours day")
            {
                ApplicationArea = All;
            }
        }
    }
}
