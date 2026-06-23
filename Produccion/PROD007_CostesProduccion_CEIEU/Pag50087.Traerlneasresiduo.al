page 50087 "Traer líneas residuo"
{
    ApplicationArea = All;
    Caption = 'Bring waste lines';
    Editable = false;
    PageType = List;
    SourceTable = "Waste Shipment Line New";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field("Item No."; Rec.Item)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                // field(Cost; Rec.Cost)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Cost field.', Comment = '%';
                // }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                }
                field("Vendor No."; Rec.Vendor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor No. field.', Comment = '%';
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoice No. field.', Comment = '%';
                }
            }
        }
    }

    var
        codeunit50000: codeunit 50000;
        codFactura: code[20];

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction in [ACTION::OK, ACTION::LookupOK] then
            CreateLines;
    end;

    procedure SetFactura(codPrmFactura: code[20])
    begin
        codFactura := codPrmFactura;
    end;


    local procedure CreateLines()
    begin
        CurrPage.SetSelectionFilter(Rec);
        codeunit50000.CreateInvLines(Rec, codFactura);
    end;


}