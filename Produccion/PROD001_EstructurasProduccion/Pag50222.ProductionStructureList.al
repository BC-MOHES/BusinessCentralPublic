page 50222 "Production Structure List"
{

    ApplicationArea = All;
    Caption = 'Production Structure List';
    PageType = List;
    SourceTable = "Production Structure Header M";
    SourceTableView = sorting("No.");
    Editable = false;
    CardPageId = "Production Structure";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Production Structure Type"; Rec."Production Structure Type")
                {
                    ToolTip = 'Specifies the value of the Production Structure Type field.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                }
                field("Production Variant"; Rec."Production Variant")
                {
                    ToolTip = 'Specifies the value of the Production Variant field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }

            }
        }

        area(factboxes)
        {
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    procedure GetSelection(var PSH: record "Production Structure Header M")

    begin
        CurrPage.SETSELECTIONFILTER(PSH);
    end;

}
