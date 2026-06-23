table 50090 "Editar factbox requerimientos"
{
    // 284 30.04.21 VCC: creación


    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",,,,,,,,,,Reservation;
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(120; "Warehouse Req"; BLOB)
        {
            Caption = 'Requerimientos Almacén';
            SubType = Memo;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio por tipo texto';
        }
        field(130; "Logistics Req"; BLOB)
        {
            Caption = 'Requerimientos Logística';
            SubType = Memo;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio por tipo texto';
        }
        field(220; "QC Req"; BLOB)
        {
            Caption = 'Requerimientos QC';
            Description = '284';
            SubType = Memo;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio por tipo texto';
        }
        field(150; "Warehouse Req New"; Text[2048])
        {
            Caption = 'Warehouse Requirements';
        }
        field(160; "Logistics Req New"; Text[2048])
        {
            Caption = 'Logistic Requirements';
        }
        field(170; "QC Req New"; Text[2048])
        {
            Caption = 'QC Requirements';
        }
        field(180; "Client Remarks"; Text[2048])
        {
            Caption = 'Client Remarks';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Document Type", "No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SetWHReq(NewWHReq: Text)
    var
        OutStream: OutStream;
    begin

        "Warehouse Req New" := NewWHReq;
        Modify;

    end;

    procedure SetLogReq(NewLogReq: Text)
    var
        OutStream: OutStream;
    begin
        "Logistics Req New" := NewLogReq;
        Modify;
    end;

    procedure SetQCReq(NewQCReq: Text)
    var
        OutStream: OutStream;
    begin
        "QC Req New" := NewQCReq;
        Modify;
    end;

    procedure SetCR(NewCR: Text)
    var
        OutStream: OutStream;
    begin
        "Client Remarks" := NewCR;
        Modify;
    end;
}

