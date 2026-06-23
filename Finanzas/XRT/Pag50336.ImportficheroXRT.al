page 50336 "Import fichero XRT"
{
    PageType = List;
    SourceTable = "Import Fichero XRT";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'XRT Import Buffer';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("File Name"; Rec."File Name") { ApplicationArea = All; }
                field("File Line No."; Rec."File Line No.") { ApplicationArea = All; }
                field("Company XRT Code"; Rec."Company XRT Code") { ApplicationArea = All; }
                field("Source Bank XRT Code"; Rec."Source Bank XRT Code") { ApplicationArea = All; }
                field("Flow Code"; Rec."Flow Code") { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field("Currency Code"; Rec."Currency Code") { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("Target Bank XRT Code"; Rec."Target Bank XRT Code") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Error Message"; Rec."Error Message") { ApplicationArea = All; }
                field("Journal Template Name"; Rec."Journal Template Name") { ApplicationArea = All; }
                field("Journal Batch Name"; Rec."Journal Batch Name") { ApplicationArea = All; }
                field("Journal Line No."; Rec."Journal Line No.") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessPending)
            {
                Caption = 'Procesar pendientes';
                Image = Process;
                ApplicationArea = All;

                trigger OnAction()
                var
                    Processor: Codeunit "XRT Import Processor";
                begin
                    Processor.ProcessPending();
                end;
            }
        }
    }
}