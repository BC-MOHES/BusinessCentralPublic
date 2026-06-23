page 50157 "CP Incorrectos"
{
    // [01]:P0019:05/03/18:CES:MT:#Integración con CRM
    //   # New ActionGroup 'Dynamics CRM' and all the new Actions included on it
    //   # New Global Variables 'CRMIntegrationEnabled', 'CRMIsCoupledToRecord'
    //   # New C/AL

    Caption = 'Incorrect CP';
    PageType = List;
    SourceTable = 222;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                }
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Post Code"; "Post Code")
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        Status: Text;

    trigger OnAfterGetRecord()
    var
        CP: Record 225;
        Text001: Label 'Correct';
        Text002: Label 'CP and Code. Country/Region do not match';
        Text003: Label 'Empty CP';
        Text004: Label 'CP does not exist';
    begin
        CP.Reset();
        CP.SetRange(Code, Rec."Post Code");
        if CP.FindFirst() then begin
            if CP."Country/Region Code" = Rec."Country/Region Code" then
                Status := Text001
            else
                Status := Text002;
        end
        else begin
            if Rec."Post Code" = '' then
                Status := Text003
            else
                Status := Text004;
        end;


    end;
}