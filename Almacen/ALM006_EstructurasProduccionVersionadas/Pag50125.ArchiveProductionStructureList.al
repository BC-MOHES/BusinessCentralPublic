page 50125 "Archive Prod. Structure List"
{

    ApplicationArea = All;
    Caption = 'Archive Production Structure List';
    PageType = List;
    SourceTable = "Archive Prod. Structure Header";
    SourceTableView = sorting("No.", "Version No.");
    Editable = false;
    CardPageId = "Archive Production Structure";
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
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the value of the Version No. field.';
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
            }
        }
    }

}
