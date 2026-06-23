page 50079 "Waste Shipment Line"

{

    Caption = 'Waste Shipment Line';
    PageType = ListPart;
    SourceTable = "Waste Shipment Line New";
    AutoSplitKey = true;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(Item; Item)
                {
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }

                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field(Invoiced; Invoiced)
                {
                    ApplicationArea = All;
                    editable = false;
                }
                field("Invoice No."; "Invoice No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Vendor; Vendor)
                {
                    ApplicationArea = All;
                    Visible = false;
                }

            }
        }
    }

    trigger OnModifyRecord(): Boolean
    var
        Cabecera: Record "Waste Shipment Header";
        Text001: Label 'It cannot be modified since it has already been sent.';
    begin
        if Cabecera.Get(Rec."Document No.") then begin
            if Cabecera."Send it" then
                Error(Text001);
        end;
    end;




}