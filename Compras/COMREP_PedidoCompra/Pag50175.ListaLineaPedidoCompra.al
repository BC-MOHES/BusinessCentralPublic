page 50175 "Lista líneas pedido compra"
{

    Editable = false;
    PageType = List;
    SourceTable = "Purchase Line";
    UsageCategory = Lists;
    Caption = 'Purchase order line list';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Manufacturer Code"; "Manufacturer Code")
                {
                    ApplicationArea = All;
                }
                field("Manufacturer Name"; "Manufacturer Name")
                {
                    ApplicationArea = All;
                }
                field("Nº contrato compra"; "Nº contrato compra")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ApplicationArea = All;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                }
                field("Nº propuesta compra"; "Nº propuesta compra")
                {
                    ApplicationArea = All;
                }
                field("Nº CAS"; "Nº CAS")
                {
                    ApplicationArea = All;
                }
                field(VarConfirmado; VarConfirmado)
                {
                    Caption = 'Confirmed';
                    ApplicationArea = All;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                }
                field("Promised Receipt Date"; "Promised Receipt Date")
                {
                    ApplicationArea = All;
                }
                field(VarRecepcion; VarRecepcion)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    var
        VarConfirmado: Boolean;
        VarRecepcion: Boolean;

    trigger OnAfterGetRecord()
    var
        Header: Record "Purchase Header";
    begin
        Header.SetRange("Document Type", Rec."Document Type");
        Header.SetRange("No.", Rec."Document No.");
        if Header.FindFirst() then begin
            VarConfirmado := Header.Confirmado;
            VarRecepcion := Header.Receive;
        end;


    end;
}