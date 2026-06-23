/// <summary>
/// Page Purchase Orders Card (ID 50000).
/// </summary>
page 50000 "Purchase Orders Card"
{

    Caption = 'Purchase Orders Card';
    PageType = Document;
    SourceTable = "Purchase Orders MOEHS";
    DelayedInsert = true;
    layout
    {
        area(content)
        {
            group(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field';
                    ApplicationArea = All;
                }
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ToolTip = 'Specifies the value of the Manufacturer Code field';
                    ApplicationArea = All;
                }
                field("Nombre fabricante"; Rec."Nombre fabricante")
                {
                    ToolTip = 'Specifies the value of the Nombre fabricante field';
                    ApplicationArea = All;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field';
                    ApplicationArea = All;
                }
                field("Nombre proveedor"; Rec."Nombre proveedor")
                {
                    ToolTip = 'Specifies the value of the Nombre proveedor field';
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.CLOSE;
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        LOCKTABLE;
    end;

    trigger OnClosePage()
    begin
        IF FINDSET THEN
            DELETE;
    end;

}
