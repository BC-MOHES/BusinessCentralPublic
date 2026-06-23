/// <summary>
/// Page "LotesDisponibles" (ID 50073).
/// DTM 20220511 Creacion de la pagina 
/// </summary>
page 50073 LotesDisponibles
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = 338; //Tabla Entry Sumary
    Editable = false;
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specify the Lot Number';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Reserved Quantity"; Rec."Total Reserved Quantity")
                {
                    ToolTip = 'Specifies the total amount reserved';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }
    /* 
     actions
     {
         area(Processing)
         {
             action(ActionName)
             {
                 ApplicationArea = All;

                 trigger OnAction()
                 begin

                 end;
             }
         }
     }

     var
         myInt: Integer;
     */
}