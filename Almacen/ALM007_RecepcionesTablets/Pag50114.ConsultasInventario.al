page 50114 "Consultas Inventario"
{
    ApplicationArea = All;
    Caption = 'Consultas Inventario';
    PageType = List;
    SourceTable = "Inventory Overview";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;

                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Lot No. Trading Unit"; Rec."Lot No. Trading Unit")
                {
                    ApplicationArea = All;
                }
                // field(Quantity; Rec.Quantity)
                // {
                //     ApplicationArea = All;
                // }
                // field("Quantity (Base)"; Rec."Quantity (Base)")
                // {
                //     ApplicationArea = All;
                // }
                field(Quantity; Rec.ItemQuantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Status Description"; Rec."Status Description")
                {
                    ApplicationArea = All;
                }
                field("Entry Date"; Rec."Entry Date")
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field("External Lot No."; Rec."External Lot No. New")
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ApplicationArea = All;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                }
                field("Warranty Date"; Rec."Warranty Date")
                {
                    ApplicationArea = All;
                }
                field("Retest Date"; Rec."Fecha retest New")
                {
                    ApplicationArea = All;
                }
                field("Quarantine Date"; Rec."Quarantine Date")
                {
                    ApplicationArea = All;
                }
                field("Availability Date"; Rec."Availability Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
