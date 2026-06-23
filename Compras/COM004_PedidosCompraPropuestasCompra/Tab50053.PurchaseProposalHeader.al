/// <summary>
/// Table Purchase Proposal Header (ID 50053).
/// </summary>
table 50053 "Purchase Proposal Header"
{
    fields
    {
        field(10; No; Code[20])
        {
            Caption = 'Proposal No.';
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
            Caption = 'Athorized by';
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
    var
        UsuarioRFID: Record "Usuarios RFID";
        IntroducirRFID: Page "Introducir RFID";
        UserSetup: Record "User Setup";
        Text003_RFID: Label 'You are not authorized to consume';
        Text004_RFID: Label 'Welcome %1';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        NombreUsuario: Text;

        Text003: Label 'You must validate yourself as a user';
    BEGIN
        //-->INC0000095
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin

                    if ScannerPage.RunModal() = Action::OK then begin
                        UsuarioServicio := ScannerPage.UsuarioServicio();
                        NombreUsuario := ScannerPage.GetUsuario();


                    end;
                    if UsuarioServicio = false then begin
                        Error(Text003);
                    end;

                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);


                        end
                        else
                            Error(Text003);
                    end
                    else begin

                        Error(Text003);
                    end;
                end;
            end;
        end;
        //<--INC0000095

        IF No = '' THEN BEGIN
            PurchasesPayablesSetup.GET;
            PurchasesPayablesSetup.TESTFIELD("Proposal Nos.");
            NoSeries.GET(PurchasesPayablesSetup."Proposal Nos.");
            No := NoSeriesManagement.GetNextNo(NoSeries.Code, WORKDATE, TRUE)
        END;
        InitRecord(UsuarioServicio, NombreUsuario, UsuarioRFID."User Name");
    END;

    local procedure InitRecord(UsuarioServicio: Boolean; UserName: Text; UserName2: Text)
    begin
        Date := WORKDATE;
        if UsuarioServicio then
            "User ID" := UserName
        else begin
            if UserName2 <> '' then
                "User ID" := UserName2
            else
                "User ID" := UserId;
        end;

    end;

}
