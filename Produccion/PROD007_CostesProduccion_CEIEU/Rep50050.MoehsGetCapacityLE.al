//Q15957 - PROD007 -+
/// <summary>
/// Report Moehs Get Capacity LE (ID 50050).
/// </summary>
report 50050 "Moehs Get Capacity LE"
{
    Caption = 'Copy Capacity Ledger Entries';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General)
                {
                    Caption = 'General';
                    field(StartDateFilter; StartDateFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date Filter';
                        ToolTip = 'Specifies the Start Date to filter the Capacity Ledger Entries';
                    }
                    field(EndDateFilter; EndDateFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date Filter';
                        ToolTip = 'Specifies the End Date to filter the Capacity Ledger Entries';
                    }
                    field(ItemNoFilter; ItemNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Item No.';
                        ToolTip = 'Specifies the Item No. to filter the Capacity Ledger Entries';
                        TableRelation = Item;
                    }
                    field(CentreTypeFilter; CentreTypeFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Type';
                        ToolTip = 'Specifies the Type to filter the Capacity Ledger Entries';
                        trigger OnValidate()
                        begin
                            if (CentreTypeFilter = CentreTypeFilter::" ") or (CentreTypeFilter = CentreTypeFilter::Resource) then
                                Error(WrongTypeErr, CapacityLedgerEntry.FieldCaption(Type), Format(CentreTypeFilter))
                        end;
                    }
                }
            }
        }

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        begin
            if CloseAction = CloseAction::OK then
                case true of
                    CentreTypeFilter = CentreTypeFilter::" ", CentreTypeFilter = CentreTypeFilter::Resource:
                        Error(WrongTypeErr, CapacityLedgerEntry.FieldName(Type), Format(CentreTypeFilter))
                    else begin
                            CapacityLedgerEntry.Reset();
                            CapacityLedgerEntry.SetRange(Type, CentreTypeFilter);
                            if ItemNoFilter <> '' then
                                CapacityLedgerEntry.SetRange("Item No.", ItemNoFilter);
                            case true of
                                (startDatefilter <> 0D) and (Enddatefilter <> 0D):
                                    CapacityLedgerEntry.SetFilter("Posting Date", '%1..%2', StartDateFilter, EndDateFilter);
                                (startDatefilter <> 0D) and (Enddatefilter = 0D):
                                    CapacityLedgerEntry.SetFilter("Posting Date", '%1..', StartDateFilter);
                                (startDatefilter = 0D) and (Enddatefilter <> 0D):
                                    CapacityLedgerEntry.SetFilter("Posting Date", '..%1', EndDateFilter);
                            end;

                            if CapacityLedgerEntry.FindSet() then
                                repeat
                                    if not MoehsCapacityLE.Get(CapacityLedgerEntry."Entry No.") then begin
                                        CapacityLedgerEntry.Calcfields("Direct Cost");
                                        MoehsCapacityLE.Init();
                                        MoehsCapacityLE.TransferFields(CapacityLedgerEntry);
                                        MoehsCapacityLE."Direct Cost" := CapacityLedgerEntry."Direct Cost";
                                        if MoehsCapacityLE.Quantity <> 0 then
                                            MoehsCapacityLE."Direct Unit Cost" := MoehsCapacityLE."Direct Cost" / MoehsCapacityLE.Quantity;
                                        MoehsCapacityLE.Insert();
                                    end;
                                until Capacityledgerentry.Next = 0;
                        end;
                end;
        end;
    }

    var
        CapacityLedgerEntry: Record "Capacity Ledger Entry";
        MoehsCapacityLE: Record "Moehs Capacity Ledger Entry";
        Item: Record Item;
        StartDateFilter: Date;
        EndDateFilter: Date;
        ItemNoFilter: Code[20];
        CentreTypeFilter: Enum "Capacity Type Journal";
        WrongTypeErr: Label 'The %1 %2 cannot be used for the current functionality';
}