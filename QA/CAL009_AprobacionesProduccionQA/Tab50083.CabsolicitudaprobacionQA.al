/// <summary>
/// 
/// </summary>
table 50083 "Cab. solicitud aprobación QA"
{
    fields
    {
        field(10; No; Code[20])
        {
            Caption = 'No';
            DataClassification = ToBeClassified;
        }
        field(20; Date; Date)
        {
            Caption = 'Date';
            DataClassification = ToBeClassified;
        }
        field(30; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = ToBeClassified;
        }
        field(40; "Athorized by"; Code[50])
        {
            Caption = 'Authorized by';
            DataClassification = ToBeClassified;
        }
        field(50; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
        }
        field(60; Observations; text[250])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(70; Converted; Boolean)
        {
            Caption = 'Converted';
            DataClassification = ToBeClassified;
        }
        field(80; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = Solicitado,Lanzado,Aprobado,Finalizado,Rechazado;
        }
        field(81; "Motivo rechazo"; text[100])
        {
            Caption = 'Reason for rejection';
            DataClassification = ToBeClassified;

        }
        field(82; "Type"; Option)
        {
            Caption = 'Type';
            FieldClass = FlowField;
            CalcFormula = lookup("Lin. solicitud aprobación QA"."Type Line" where(No = Field(No)));
            OptionMembers = " ",OP,"Production Structure","OP From Version","Destroy Order","Delete OP","Reprint LIMS","Change Pesada","Change Calendar";

        }

        field(83; "Version"; Integer)
        {
            Caption = 'Version';
            FieldClass = FlowField;
            CalcFormula = lookup("Lin. solicitud aprobación QA".Version where(No = Field(No)));
        }
        field(84; "Clasificación"; Option)
        {
            Caption = 'Classification';
            FieldClass = FlowField;
            CalcFormula = lookup("Lin. solicitud aprobación QA"."Clasificación" where(No = Field(No)));
            OptionMembers = " ","PA","PI","MP","SUM";

        }

    }
    keys
    {
        key(PK; No)
        {
        }
    }

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
        NoSeries: record "No. Series";


    trigger OnInsert();
    BEGIN
        IF No = '' THEN BEGIN
            PurchasesPayablesSetup.GET;
            PurchasesPayablesSetup.TESTFIELD("Proposal Nos.");
            NoSeries.GET(PurchasesPayablesSetup."Proposal Nos.");
            No := NoSeriesManagement.GetNextNo(NoSeries.Code, WORKDATE, TRUE)
        END;
        InitRecord;
    END;

    local procedure InitRecord()
    begin
        Date := WORKDATE;
        "User ID" := USERID;
    end;

}
