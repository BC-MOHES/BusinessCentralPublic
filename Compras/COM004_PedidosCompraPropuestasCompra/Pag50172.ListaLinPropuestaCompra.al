page 50172 "Lista líneas propuesta compra"
{

    Editable = false;
    PageType = List;
    SourceTable = 50054;
    UsageCategory = Lists;
    Caption = 'List of purchase proposal lines';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; No)
                {
                }
                field("Nº línea"; "Nº línea")
                {
                }
                field("Type Line"; "Type Line")
                {
                }
                field(Item; Item)
                {
                }
                field(Variant; Variant)
                {
                }
                field(Description; Description)
                {
                }
                field(UM; UM)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Delivery Date"; "Delivery Date")
                {
                }
                field(Converted; Converted)
                {
                }
                field("Purchase Order"; "Purchase Order")
                {
                }
                // field("Nº pedido abierto";"Nº pedido abierto")
                // {
                //     Editable = false;
                // }
                field(Observaciones; Observaciones)
                {
                }
                field(Confirmado; Confirmado)
                {
                }
                field("Approval Date"; CabPropuesta."Approval Date")
                {
                    Caption = 'Approval Date';
                }
                field("Autorized by"; CabPropuesta."Athorized by")
                {
                    Caption = 'Athorized by';
                }
                field("User ID"; CabPropuesta."User ID")
                {
                    Caption = 'User ID';
                }
                field(Status; Status)
                {
                    Caption = 'Estado';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Location")
            {
                Caption = '&Location';
                Image = Warehouse;
                action("Proposal Card")
                {
                    Caption = 'Proposal Card';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PurchaseProposalHeader: Record 50053;
                    begin
                        PurchaseProposalHeader.RESET;
                        PurchaseProposalHeader.SETRANGE(PurchaseProposalHeader.No, No);
                        IF PurchaseProposalHeader.FINDSET THEN BEGIN
                            IF PurchaseProposalHeader.Status = PurchaseProposalHeader.Status::Finalizado THEN
                                PAGE.RUNMODAL(50170, PurchaseProposalHeader)
                            ELSE
                                PAGE.RUNMODAL(50163, PurchaseProposalHeader);
                        END;
                    end;
                }
                action("Purchase Order")
                {
                    Caption = 'Purchase Order';
                    Image = Purchasing;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PurchaseProposalHeader: Record 50053;
                        PurchaseHeader: Record 38;
                    begin
                        //-146
                        PurchaseHeader.RESET;
                        PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Order);
                        PurchaseHeader.SETRANGE("No.", "Purchase Order");
                        IF PurchaseHeader.FINDSET THEN BEGIN
                            PAGE.RUNMODAL(50, PurchaseHeader);
                        END;
                        //+146
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CabPropuesta: Record "Purchase Proposal Header";
    begin
        IF NOT CabPropuesta.GET(No) THEN
            CabPropuesta.INIT;
        if VarHacer then begin
            SetFilter(Item, '=%1', VarItemNo);
            SetFilter(Variant, '=%1', VarItemVariant);
            SetFilter(Quantity, '=%1', VarQuantity);
            //SetFilter(Status, '=%1', 'Aprobado');
        end;
    end;

    var
        CabPropuesta: Record 50053;
        VarHacer: Boolean;
        VarItemNo: Code[20];
        VarItemVariant: Code[20];
        VarQuantity: Decimal;

    procedure SetFilterExtra(Hacer: Boolean; ItemNo: Code[20]; ItemVariant: Code[20]; Quantity: Decimal)
    begin
        VarHacer := Hacer;
        VarItemNo := ItemNo;
        VarItemVariant := ItemVariant;
        VarQuantity := Quantity;
    end;
}

