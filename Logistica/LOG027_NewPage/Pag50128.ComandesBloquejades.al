page 50133 "Comandes Bloquejades"
{
    ApplicationArea = All;
    Caption = 'Comandes Bloquejades';
    CardPageID = "Sales Order";
    DataCaptionFields = "Sell-to Customer No.";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Request Approval,Order,Release,Posting,Print/Send,Navigate';
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type" = CONST(Order));
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(DescProduct; DescProduct)
                {
                    Caption = 'Descripción producto';
                    ApplicationArea = All;
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ApplicationArea = All;
                }
                field("Status order"; "Status order")
                {
                    ApplicationArea = All;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("Pedido Recogido"; "Pedido Recogido")
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    var
        DescProduct: Text[100];

    trigger OnAfterGetRecord()
    var
        Lineas: Record "Sales Line";
    begin
        Lineas.SetRange("Document Type", Rec."Document Type");
        Lineas.SetRange("Document No.", Rec."No.");
        if Lineas.FindFirst() then begin
            DescProduct := Lineas.Description;
        end;

    end;
}