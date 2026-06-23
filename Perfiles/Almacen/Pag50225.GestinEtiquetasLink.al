
/// <summary>
/// Page GestiónEtiquetasLink (ID 50225).
/// </summary>
page 50225 "GestiónEtiquetasLink"
{
    Caption = 'ManagementLabelsLink';
    PageType = Card;


    layout
    {
        area(content)
        {
            group(General)
            {
            }
        }
    }
    trigger OnOpenPage()
    begin
        Hyperlink('http://10.0.10.69:8080/GestionEtiquetas/');
    end;

}
