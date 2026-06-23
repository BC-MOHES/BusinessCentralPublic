pageextension 50010 "ExtPurchaseOrderSubform" extends "Purchase Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Manufacturer Code"; "Manufacturer Code")
            {

                ApplicationArea = All;
            }
            field("Manufacturer Name"; "Manufacturer Name")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Nº contrato compra"; "Nº contrato compra")
            {
                ApplicationArea = All;
                Editable = false;
                trigger OnLookup(var Text: Text): Boolean
                var
                    Contrato: Record "Cabecera contrato";
                begin
                    Contrato.Reset();
                    Contrato.Get(Rec."Nº contrato compra");
                    PAGE.RunModal(Page::"Contrato compra", Contrato);
                end;
            }
            field("Nº lín. contrato compra"; "Nº lín. contrato compra")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Nº propuesta compra"; "Nº propuesta compra")
            {
                ApplicationArea = All;
            }
            field("Nº lín. propuesta compra"; "Nº lín. propuesta compra")
            {
                ApplicationArea = All;
            }
            field("Nº CAS"; "Nº CAS")
            {
                ApplicationArea = All;
            }


        }
        addafter("Expected Receipt Date")
        {
            field("Document Date"; "Document Date")
            {
                ApplicationArea = All;
            }
        }
        addafter("Direct Unit Cost")
        {
            field("Precio manual"; "Precio manual")
            {
                ApplicationArea = All;
                Editable = false;
                BlankZero = true;
            }

        }

        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                Text000: Label 'You will change the quantity to: %1 of the related contract: %2. \\ Are you sure about making the change?';
                Text001: Label 'Process canceled by user';
            begin
                if Rec."Nº contrato compra" <> '' then begin
                    if not Dialog.Confirm(Text000, true, Rec.Quantity, Rec."Nº contrato compra") then
                        Error(Text001);
                end;
            end;
        }


    }
    actions
    {
        addlast("&Line")
        {

            action(DescargarCubas)
            {
                Caption = 'Bulk Unload';
                Image = Lot;
                ApplicationArea = All;
                trigger OnAction()
                var
                    RecDescarga: page "Descarga de Cuba";
                    Reserva: Record 336;
                    LotNo: Code[20];
                begin
                    Reserva.Reset();
                    Reserva.SetRange("Source ID", Rec."Document No.");
                    if Reserva.FindFirst() then begin
                        LotNo := Reserva."Lot No.";
                    end;
                    RecDescarga.SetNoProductAndNoDocument(Rec."No.", Rec."Document No.", Rec."Pay-to Vendor No.", LotNo);
                    Commit();
                    RecDescarga.RunModal();
                end;
                //IMPLEMENTAR QUE CUANDO SE DE CLICK, QUE SE RELLENE SOLO EL CARD DE DESCARGA DE CUBA

            }
            action(AsignarContrato)
            {
                Caption = 'Assign Contract';
                Image = Add;
                ApplicationArea = All;
            }
            action(AbrirContrato)
            {
                Caption = 'Open Contract';
                Image = Open;
                ApplicationArea = All;

                trigger OnAction()
                var
                    Contrato: Record "Cabecera contrato";
                begin
                    Contrato.Reset();
                    Contrato.Get(Rec."Nº contrato compra");
                    PAGE.RunModal(Page::"Contrato compra", Contrato);
                end;
            }
            action(AsignarPropuesta)
            {
                Caption = 'Assign Proposal';
                Image = Add;
                ApplicationArea = All;

                trigger OnAction()
                var
                    VarLineaPropuesta: Record "Purchase Proposal Lines";
                    PurchaseProposalHeader: Record "Purchase Proposal Header";
                begin
                    Rec.TestField("Nº propuesta compra", '');
                    VarLineaPropuesta.Reset();
                    VarLineaPropuesta.SetRange(Item, "No.");
                    VarLineaPropuesta.SetRange(Variant, "Variant Code");
                    VarLineaPropuesta.SetRange(Quantity, Quantity);
                    VarLineaPropuesta.SetRange(Status, VarLineaPropuesta.Status::Aprobado);
                    if PAGE.RunModal(50172, VarLineaPropuesta) = ACTION::LookupOK then begin
                        Rec."Nº propuesta compra" := VarLineaPropuesta.No;
                        Rec."Nº lín. propuesta compra" := VarLineaPropuesta."Nº línea";
                        Rec.Modify();
                        VarLineaPropuesta."Purchase Order" := Rec."Document No.";
                        VarLineaPropuesta.Converted := TRUE;
                        VarLineaPropuesta.MODIFY;
                        IF TodoConvertido(VarLineaPropuesta.No) THEN BEGIN
                            PurchaseProposalHeader.GET(VarLineaPropuesta.No);
                            PurchaseProposalHeader.Converted := TRUE;
                            PurchaseProposalHeader.Status := PurchaseProposalHeader.Status::Finalizado;
                            PurchaseProposalHeader.MODIFY;
                        END;

                    end;

                end;


            }
            action("Enviar datos tablas S4")
            {
                ApplicationArea = All;
                Image = SendTo;
                Caption = 'Send S4 table data';

                trigger OnAction()
                var
                    Cod50003: Codeunit 50003;
                begin
                    Cod50003.ActualizarDesdeLineaPedidoCompra(Rec."Document No.", Rec."Line No.");

                end;
            }
        }
    }

    local procedure TodoConvertido(Num: Code[20]) Returnvalue: boolean
    var
        PurchaseProposalLines: record "Purchase Proposal Lines";
    begin
        COMMIT;
        PurchaseProposalLines.RESET;
        PurchaseProposalLines.SETRANGE(No, Num);
        PurchaseProposalLines.SETRANGE(Converted, FALSE);
        EXIT(PurchaseProposalLines.ISEMPTY);
    end;
}
