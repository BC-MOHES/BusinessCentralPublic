page 50197 "Detalle Componentes"
{
    // 167 12.05.20 VCC: Creción page.

    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = ListPart;
    SourceTable = 50077;
    Caption = 'Componentes Details';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(OP; OP)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Posición; Posición)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Variante; Variante)
                {
                    Editable = true;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Cantidad OP"; "Cantidad OP")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Completado; Completado)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Cantidad preparada"; "Cantidad preparada")
                {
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
    end;

    trigger OnOpenPage()
    var
        Componentes: Page 50179;
    begin
    end;
}

