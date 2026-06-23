/// <summary>
/// Page Archived Cost Structure List (ID 50283).
/// </summary>
page 50283 "Archived Cost Structure List"
{

    ApplicationArea = All;
    Caption = 'Archived Cost Structure List';
    PageType = List;
    SourceTable = "Cost Structure Header";
    SourceTableView = sorting("No.") where(Archivada = filter(= true));
    Editable = false;
    CardPageId = "Cost Structure";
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
                field(Version; Version)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    procedure GetSelection(var PSH: record "Production Structure Header M")

    begin
        CurrPage.SETSELECTIONFILTER(PSH);
    end;

}
