/// <summary>
/// PageExtension ExtPage8909WhareHouseRC (ID 50034) extends Record Warehouse Manager Role Center.
/// </summary>
pageextension 50034 "ExtPage8909WhareHouseRC" extends "Warehouse Manager Role Center"
{
    actions
    {
        // DTM 20220531. Se añade la entrada al tipos de ordenes de mantenimiento de tipo Clean Orders

        addlast(sections)
        {
            group("Ordenes de Mantenimiento")
            {
                action("Ordenes de limpieza")
                {
                    RunObject = page "Clean Orders";
                    ApplicationArea = All;
                    Caption = 'Cleaning Orders';
                }
            }
        }
    }
}