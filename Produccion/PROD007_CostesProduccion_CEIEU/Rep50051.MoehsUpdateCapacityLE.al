//Q15957 - PROD007 -+
/// <summary>
/// Report Moehs Update Capacity LE (ID 50051).
/// </summary>
report 50051 "Moehs Update Capacity LE"
{
    Caption = 'Update Capacity Ledger Entries';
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
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date Filter';
                        ToolTip = 'Specifies the Start Date to update the Moehs Capacity Ledger Entries';
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date Filter';
                        ToolTip = 'Specifies the End Date to update the Moehs Capacity Ledger Entries';
                    }
                    field(CentreType; CentreType)
                    {
                        ApplicationArea = All;
                        Caption = 'Type';
                        ToolTip = 'Specifies the Type to update the Moehs Capacity Ledger Entries';
                        trigger OnValidate()
                        begin
                            if (CentreType = CentreType::" ") or (CentreType = CentreType::Resource) then
                                Error(WrongTypeErr, MoehsCapacityLE.FieldCaption(Type), Format(CentreType))
                        end;
                    }
                    field(CentreNo; CentreNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Centre No.';
                        ToolTip = 'Specifies the Centre No. to update the Moehs Capacity Ledger Entries';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MachineCenter: Record "Machine Center";
                            WorkCenter: Record "Work Center";
                            MachineCenters: Page "Machine Center List";
                            WorkCenters: Page "Work Center List";
                        begin
                            case true of
                                CentreType = CentreType::"Machine Center":
                                    begin
                                        MachineCenter.reset;
                                        Clear(MachineCenters);
                                        MachineCenters.SetRecord(MachineCenter);
                                        MachineCenters.SetTableView(MachineCenter);
                                        MachineCenters.LookupMode(true);
                                        if WorkCenters.RunModal() = Action::LookupOK then begin
                                            MachineCenters.GetRecord(MachineCenter);
                                            CentreNo := MachineCenter."No.";
                                        end;
                                    end;
                                CentreType = CentreType::"Work Center":
                                    begin
                                        WorkCenter.reset;
                                        Clear(WorkCenters);
                                        WorkCenters.SetRecord(WorkCenter);
                                        WorkCenters.SetTableView(WorkCenter);
                                        WorkCenters.LookupMode(true);
                                        if WorkCenters.RunModal() = Action::LookupOK then begin
                                            WorkCenters.GetRecord(WorkCenter);
                                            CentreNo := WorkCenter."No.";
                                        end;
                                    end;
                            end;
                        end;
                    }
                    field(NewDirectCost; NewDirectCost)
                    {
                        ApplicationArea = All;
                        Caption = 'New Direct Cost';
                        ToolTip = 'Specifies the New Direct Cost to update the Moehs Capacity Ledger Entries';
                    }
                }
            }
        }

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        var
            UpdateDataErr: Label 'Not all required fields were populated, the process cannot continue';
        begin
            if CloseAction = CloseAction::OK then
                case true of
                    CentreType = CentreType::" ", CentreType = CentreType::Resource:
                        Error(WrongTypeErr, MoehsCapacityLE.FieldName(Type), Format(CentreType))
                    else begin
                            if (CentreNo = '') or (NewDirectCost = 0) then
                                Error(UpdateDataErr)
                            else begin
                                MoehsCapacityLE.Reset();
                                MoehsCapacityLE.SetRange("Posting Date", StartDate, EndDate);
                                MoehsCapacityLE.SetRange(Type, CentreType);
                                MoehsCapacityLE.SetRange("No.", CentreNo);
                                MoehsCapacityLE.FindSet();
                                repeat
                                    MoehsCapacityLE."Direct Cost" := NewDirectCost * MoehsCapacityLE.Quantity;
                                    if MoehsCapacityLE.Quantity <> 0 then
                                        MoehsCapacityLE."Direct Unit Cost" := MoehsCapacityLE."Direct Cost" / MoehsCapacityLE.Quantity;
                                    MoehsCapacityLE.Modify();
                                until MoehsCapacityLE.next() = 0;
                            end;
                        end;
                end;
        end;
    }

    var
        MoehsCapacityLE: record "Moehs Capacity Ledger Entry";
        StartDate: Date;
        EndDate: Date;
        CentreType: Enum "Capacity Type Journal";
        CentreNo: Code[20];
        NewDirectCost: Decimal;
        WrongTypeErr: Label 'The %1 %2 cannot be used for the current functionality';
}