page 50184 "Lista OP Seleccionadas"
{
    // 167 12.05.20 VCC: Creción página.
    // 251 10.02.21 VCC: Acción deshacer OP seleccionada.
    // 254 17.02.21 VCC: Modificación debido a cambio de clave por desarrollo de escoger variante en partidas.
    // 269 08.03.21 VCC: Mostrar Nº lote.

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = 50064;
    Caption = 'Production Order Selected List';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Description 2"; "Description 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot No."; ProductionOrder."Lot No.")
                {
                    Caption = 'Lot No.';
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        CabPropuestaCompra: Record 50053;
    begin
        //-269
        ProductionOrder.RESET;
        ProductionOrder.SETRANGE("No.", "Prod. Order No.");
        IF NOT ProductionOrder.FINDFIRST THEN
            ProductionOrder.INIT;
        //+269
    end;

    var
        ProductionOrder: Record 5405;


}

