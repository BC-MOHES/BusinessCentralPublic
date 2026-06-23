pageextension 50058 "ExtInventorySetup" extends "Inventory Setup"
{
    layout
    {
        addlast(General)
        {
            group("Configuración Document Capture")
            {
                field("Categoría Manuales"; "Categoría Manuales")
                {
                    ApplicationArea = All;
                }
            }
        }
        addlast(Numbering)
        {
            field("Nº serie reimpresión etiquetas"; "Nº serie reimpresión etiquetas")
            {
                ApplicationArea = All;
            }
        }
    }
}