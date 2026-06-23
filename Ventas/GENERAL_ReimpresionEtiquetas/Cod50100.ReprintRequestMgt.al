codeunit 50100 "Reprint Request Mgt"
{
    // ------------------------------------------------------------
    // 1. Selección de etiquetas según formato
    // ------------------------------------------------------------

    procedure SelectLabelsForRequest(RequestNo: Code[20])
    var
        Header: Record "Solicitud Re-impresion";
        FormatRec: Record "Label Format";
        SelectedList: List of [Integer];
        SourceTableID: Integer;
    begin
        if not Header.Get(RequestNo) then
            Error('La solicitud %1 no existe.', RequestNo);

        if Header."Modelo etiqueta" = '' then
            Error('Debe seleccionar un formato de etiqueta antes de añadir líneas.');

        // Obtener tabla origen desde la tabla de formatos
        if not FormatRec.Get(Header."Modelo etiqueta") then
            Error('El formato %1 no existe.', Header."Modelo etiqueta");

        SourceTableID := FormatRec."Source Table ID";

        // Abrir página de selección
        SelectedList := OpenSelectionPage(SourceTableID, Header."Modelo etiqueta");

        // Crear líneas
        if SelectedList.Count > 0 then
            AddLinesFromSelection(RequestNo, SourceTableID, SelectedList);
    end;

    // ------------------------------------------------------------
    // 2. Abrir página de selección según tabla origen
    // ------------------------------------------------------------

    local procedure OpenSelectionPage(SourceTableID: Integer; LabelFormat: Code[20]): List of [Integer]
    var
        Result: List of [Integer];
        RecA: Record "Impresion etiquetas";
        RecB: Record "Etiquetas QR";
        PageID: Integer;
        PageA: Page "Impresión Etiquetas";
        PageB: Page "Etiquetas QR";
    begin
        case SourceTableID of

            DATABASE::"Impresion etiquetas":
                begin

                    RecA.SetRange(Formato, LabelFormat);

                    PageA.LookupMode(true);

                    PageA.SetTableView(RecA);

                    PageA.Editable(false);

                    if PageA.RunModal() = ACTION::LookupOK then
                        Result := PageA.GetSelectedIDs();
                end;

            DATABASE::"Etiquetas QR":
                begin
                    RecB.SetRange(Formato, LabelFormat);
                    PageB.LookupMode(true);

                    PageB.SetTableView(RecB);

                    PageB.Editable(false);

                    if PageB.RunModal() = ACTION::LookupOK then
                        Result := PageB.GetSelectedIDs();
                end;

            else
                Error('No hay página de selección definida para la tabla %1.', SourceTableID);
        end;

        exit(Result);
    end;

    // ------------------------------------------------------------
    // 3. Obtener registros seleccionados
    // ------------------------------------------------------------

    local procedure GetSelectedRecordsA(var RecA: Record "Impresion etiquetas"): List of [Integer]
    var
        Result: List of [Integer];
    begin
        RecA.MarkedOnly(true);

        if RecA.FindSet() then
            repeat
                Result.Add(RecA."No. impresion");
            until RecA.Next() = 0;

        RecA.MarkedOnly(false); // limpiar estado de marcado

        exit(Result);
    end;



    // ------------------------------------------------------------
    // 4. Crear líneas
    // ------------------------------------------------------------

    procedure AddLinesFromSelection(RequestNo: Code[20]; SourceTableID: Integer; SelectedRecords: List of [Integer])
    var
        Header: Record "Solicitud Re-impresion";
        Line: Record "Reprint Request Line";
        LineNo: Integer;
        RecID: Integer;
    begin
        if not Header.Get(RequestNo) then
            Error('La solicitud %1 no existe.', RequestNo);

        if Header."Source Table ID" = 0 then begin
            Header."Source Table ID" := SourceTableID;
            Header.Modify(true);
        end else
            if Header."Source Table ID" <> SourceTableID then
                Error('No se pueden mezclar etiquetas de diferentes tablas en la misma solicitud.');

        Line.SetRange("No.", RequestNo);
        if Line.FindLast() then
            LineNo := Line."Line No." + 10000
        else
            LineNo := 10000;

        foreach RecID in SelectedRecords do begin
            Line.Init();
            Line."No." := RequestNo;
            Line."Line No." := LineNo;
            Line."Source ID" := RecID;
            Line.Quantity := 1;
            Line."Line Status" := Line."Line Status"::Pendiente;
            Line.Insert(true);

            LineNo += 10000;
        end;
    end;

    // ------------------------------------------------------------
    // 5. Aprobación/Rechazo
    // ------------------------------------------------------------

    procedure SendForApproval(RequestNo: Code[20])
    var
        Header: Record "Solicitud Re-impresion";
        Text001: Label 'The request %1 does not exist.';
        Text002: Label 'The request is not in the "New" status.';
        Text003: Label 'Request sent for approval.';
    begin
        if not Header.Get(RequestNo) then
            Error(Text001, RequestNo);

        if Header.Status <> Header.Status::Nuevo then
            Error(Text002);

        // Enviar emails a aprobadores
        SendApprovalMail(RequestNo);

        Header.Status := Header.Status::"Pendiente de aprobación";
        Header.Modify(true);

        //Registrar auditoría
        AddLog(RequestNo, Enum::"Reprint Log Type"::SentForApproval, Text003);
    end;


    procedure ApproveRequest(RequestNo: Code[20])
    var
        Header: Record "Solicitud Re-impresion";
        Line: Record "Reprint Request Line";
        Text001: Label 'The request %1 does not exist.';
        Text002: Label 'The application is not pending approval.';
        Text003: Label 'Request approved.';
    begin
        if not Header.Get(RequestNo) then
            Error(Text001, RequestNo);

        if Header.Status <> Header.Status::"Pendiente de aprobación" then
            Error(Text002);

        Header.Status := Header.Status::Impreso;
        Header."Approval Date" := Today();
        Header."Athorized by" := UserId();
        Header.Modify(true);

        Line.SetRange("No.", RequestNo);
        if Line.FindSet() then
            repeat
                ProcessLine(Header, Line);
            until Line.Next() = 0;

        //Registrar auditoría
        AddLog(RequestNo, Enum::"Reprint Log Type"::Approved, Text003);
    end;

    procedure RejectRequest(RequestNo: Code[20])
    var
        Header: Record "Solicitud Re-impresion";
        Line: Record "Reprint Request Line";
        Text001: Label 'The request %1 does not exist.';
        Text002: Label 'Only requests pending approval can be rejected.';
        Text003: Label 'Rejection reason must be filled in.';
    begin
        if not Header.Get(RequestNo) then
            Error(Text001, RequestNo);

        if Header.Status <> Header.Status::"Pendiente de aprobación" then
            Error(Text002);

        if Header."Motivo rechazado" = '' then
            Error(Text003);

        // Cambiar estado cabecera
        Header.Status := Header.Status::Rechazado;
        Header."Rejection Date" := Today();
        Header."Rejected By" := UserId();
        Header.Modify(true);

        // Procesar líneas rechazadas
        Line.SetRange("No.", RequestNo);
        if Line.FindSet() then
            repeat
                RejectLine(Header, Line);
            until Line.Next() = 0;

        //Registrar auditoría
        AddLog(RequestNo, Enum::"Reprint Log Type"::Rejected, Header."Motivo rechazado");
    end;

    local procedure RejectLine(Header: Record "Solicitud Re-impresion"; Line: Record "Reprint Request Line")
    begin
        // Cambiar estado de línea
        Line."Line Status" := Line."Line Status"::Rechazada;
        Line.Modify(true);
    end;

    // ------------------------------------------------------------
    // 6. Procesar línea
    // ------------------------------------------------------------

    local procedure ProcessLine(Header: Record "Solicitud Re-impresion"; Line: Record "Reprint Request Line")
    begin
        // 1. Desmarcar "Impresa" en la tabla origen
        UnmarkPrinted(Header."Source Table ID", Line."Source ID");

        // 2. Actualizar estado de línea
        Line."Line Status" := Line."Line Status"::Impresa;
        Line.Modify(true);
    end;

    // ------------------------------------------------------------
    // 7. Desmarcar impresa
    // ------------------------------------------------------------

    local procedure UnmarkPrinted(SourceTableID: Integer; SourceRecordID: Integer)
    var
        EtiqA: Record "Impresion etiquetas";
        EtiqB: Record "Etiquetas QR";
    begin
        case SourceTableID of

            DATABASE::"Impresion etiquetas":
                begin
                    if EtiqA.Get(SourceRecordID) then begin
                        EtiqA."Impresa" := false;
                        EtiqA.Modify(true);
                    end;
                end;

            DATABASE::"Etiquetas QR":
                begin
                    if EtiqB.Get(SourceRecordID) then begin
                        EtiqB."Impresa" := false;
                        EtiqB.Modify(true);
                    end;
                end;

            else
                Error('No se reconoce la tabla origen %1.', SourceTableID);
        end;
    end;

    // ------------------------------------------------------------
    // 8. Enviar mail a QA para aprobar solicitud
    // ------------------------------------------------------------

    procedure SendApprovalMail(RequestNo: Code[20])
    var
        Header: Record "Solicitud Re-impresion";
        UserSetup: Record "User Setup";
        Recipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        RecordURL: Record 50093;
        URLText: Text;
        Body: Text;
        ManufSetup: Record "Manufacturing Setup";

        Text001: Label 'The request %1 does not exist.';
        Text002: Label 'Open Request';
        Text003: Label 'Label reprint request requires approval';
        Text004: Label 'The label reprint request %1 requires your approval.';
    begin
        // CABECERA
        if not Header.Get(RequestNo) then
            Error(Text001, RequestNo);

        // ENVIAR MAIL A QA
        ManufSetup.Get();
        UserSetup.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");

        if UserSetup.FindSet() then
            repeat
                if UserSetup."E-Mail" <> '' then
                    Recipients.Add(UserSetup."E-Mail");
            until UserSetup.Next() = 0;

        // BOTÓN DEL MAIL
        RecordURL.Get(RequestNo);
        URLText :=
            '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;' +
            'text-decoration: none;border-style: solid;border-color: green" href="' +
            GetUrl(ClientType::Web, CompanyName, ObjectType::Page, 50182, RecordURL) +
            '">' + Text002 + '</a>';

        // CUERPO DEL MAIL
        Body :=
            '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">' +
            '<h2 style="text-align:center"><strong>' +
            StrSubstNo(Text004, RequestNo) +
            '</strong></h2>' +
            '</br></br><center>' + URLText + '</center></br></br>' +
            '<center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

        // ENVIAR MAIL
        EmailMessage.Create(Recipients, Text003, Body, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    // ------------------------------------------------------------
    // 9. Generar registro de log
    // ------------------------------------------------------------

    local procedure AddLog(RequestNo: Code[20]; LogType: Enum "Reprint Log Type"; Comment: Text[250])
    var
        Log: Record "Reprint Request Log";
    begin
        Log.Init();
        Log."Request No." := RequestNo;
        Log."Entry Type" := LogType;
        Log."User ID" := UserId();
        Log."Entry DateTime" := CurrentDateTime();
        Log."Comment" := Comment;
        Log.Insert(true);
    end;
}