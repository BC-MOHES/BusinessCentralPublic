//Q15957 - PROD007 -+
/// <summary>
/// Page Moehs Capacity Ledger Entries (ID 50250).
/// </summary>
page 50250 "Moehs Capacity Ledger Entries"
{
    ApplicationArea = Assembly, Manufacturing;
    UsageCategory = Lists;
    Caption = 'Moehs Capacity Ledger Entries';
    DataCaptionExpression = GetCaption;
    PageType = List;
    SourceTable = "Moehs Capacity Ledger Entry";
    SourceTableView = SORTING("Entry No.")
                      ORDER(Descending);
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the posting date of the entry.';
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the number of the order that created the entry.';
                }
                field(Type; Type)
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the type of capacity entry.';
                }
                field("No."; "No.")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Operation No."; "Operation No.")
                {
                    ApplicationArea = Manufacturing;
                    ToolTip = 'Specifies the number of the operation associated with the entry.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the item number.';
                }
                field(Description; Description)
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies a description of the entry.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the quantity of this entry, in base units of measure.';
                }
                field("Output Quantity"; "Output Quantity")
                {
                    ApplicationArea = Manufacturing;
                    ToolTip = 'Specifies the output quantity, in base units of measure.';
                }
                field("Direct Cost"; "Direct Cost")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the direct cost in LCY of the quantity posting.';
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = Assembly, Manufacturing;
                    ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Shows the direct unit cost in LCY of the quantity posting.';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(FilterCopyCapacityLE)
            {
                ApplicationArea = All;
                Caption = 'Copy Capacity Ledger Entries';
                Image = CopyCostBudget;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Filter and Copy the Capacity Ledger Entries from the standard table.';

                trigger OnAction()
                var
                    MoehsGetCapacityLE: Report "Moehs Get Capacity LE";
                begin
                    MoehsGetCapacityLE.Run();
                    CurrPage.Update();
                end;
            }
            action(UpdateMoehsCapacityLE)
            {
                ApplicationArea = All;
                Caption = 'Update Direct Unit Cost';
                Image = UpdateUnitCost;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Update Direct Unit Cost from Moehs Capacity Ledger Entries';

                trigger OnAction()
                var
                    MoehsUpdateCapacityLE: Report "Moehs Update Capacity LE";
                begin
                    MOehsUpdateCapacityLE.Run();
                    CurrPage.Update();
                end;
            }
        }
    }

    var
        Text000: Label 'Machine Center';

    local procedure GetCaption(): Text[250]
    var
        ObjTransl: Record "Object Translation";
        WorkCenterX: Record "Work Center";
        MachineCenter: Record "Machine Center";
        ProdOrder: Record "Production Order";
        SourceTableName: Text[100];
        SourceFilter: Text;
        DescriptionX: Text[100];
    begin
        Description := '';

        case true of
            (GetFilter("No.") <> '') and (GetFilter(Type) = Text000):
                begin
                    SourceTableName := ObjTransl.TranslateObject(ObjTransl."Object Type"::Table, 99000758);
                    SourceFilter := GetFilter("No.");
                    if MaxStrLen(MachineCenter."No.") >= StrLen(SourceFilter) then
                        if MachineCenter.Get(SourceFilter) then
                            Description := MachineCenter.Name;
                end;
            (GetFilter("Order No.") <> '') and ("Order Type" = "Order Type"::Production):
                begin
                    SourceTableName := ObjTransl.TranslateObject(ObjTransl."Object Type"::Table, 5405);
                    SourceFilter := GetFilter("Order No.");
                    if MaxStrLen(ProdOrder."No.") >= StrLen(SourceFilter) then
                        if ProdOrder.Get(ProdOrder.Status::Released, SourceFilter) or
                           ProdOrder.Get(ProdOrder.Status::Finished, SourceFilter)
                        then begin
                            SourceTableName := StrSubstNo('%1 %2', ProdOrder.Status, SourceTableName);
                            Description := ProdOrder.Description;
                        end;
                end;
        end;
        exit(StrSubstNo('%1 %2 %3', SourceTableName, SourceFilter, Description));
    end;
}
