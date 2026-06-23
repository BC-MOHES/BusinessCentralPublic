page 50163 "Cab. Propuesta Compra"
{
    Caption = 'Purchase Proposal Header';
    PageType = Card;
    SourceTable = "Purchase Proposal Header";
    //DeleteAllowed = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'Specifies the value of the Numero de Propuesta field';
                    ApplicationArea = All;
                    Editable = g_blnEditable;
                }
                field("Date"; Rec."Date")
                {
                    ToolTip = 'Specifies the value of the Fecha field';
                    ApplicationArea = All;
                    Editable = g_blnEditable;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ToolTip = 'Specifies the value of the Fecha aprobación field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Athorized by"; Rec."Athorized by")
                {
                    ToolTip = 'Specifies the value of the Autorizado por field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the Id. usuario field';
                    ApplicationArea = All;
                    Editable = g_blnEditable;
                }
                field(Observations; Rec.Observations)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                    Editable = true;

                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = 'Specifies the value of the Convertido field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Estado field';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Motivo rechazo"; Rec."Motivo rechazo")
                {
                    ToolTip = 'Specifies the value of the Motivo rechazo field';
                    ApplicationArea = All;
                    Editable = true;
                    trigger OnValidate();
                    var
                        UserSetup: record "User setup";
                    begin
                        //-106
                        UserSetup.GET("User ID");
                        IF (USERID <> UserSetup."Approver ID") AND (USERID <> UserSetup."Approver ID 2") AND (USERID <> UserSetup."Approver ID 3") THEN
                            ERROR(Text50003);
                        //+106
                    end;
                }
            }
            group(Líneas)
            {
                part("Lin. Propuestas Compra"; "Lin. Propuestas Compra")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = No = FIELD(No);
                    ApplicationArea = all;
                    // Editable = g_blnEditable;

                }
            }

        }
    }
    //ACCIONES(BOTONES)
    actions
    {
        area(Processing)
        {
            action("Lanzar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;
                Caption = 'Post';

                trigger OnAction();
                var
                    varLinea: Record "Purchase Proposal Lines";
                    VarVariante: Record "Item Variant";
                    varItem: Record Item;
                begin
                    //Checkear si el campo variante y almacén están informados y si la cantidad es mayor que 0.
                    varLinea.SetFilter(No, '=%1', No);
                    if varLinea.FindSet() then begin
                        if varLinea."Location Code" <> '' then begin
                            if varLinea.Quantity > 0 then begin
                                varVariante.SetRange("Item No.", varLinea.Item);
                                if VarVariante.FindSet() then begin
                                    varItem.SetRange("No.", varLinea.Item);
                                    if varItem.FindFirst() then begin
                                        if varItem."Variante Obligatoria" then begin
                                            if varLinea.Variant <> '' then begin
                                                LanzarPropuesta;
                                            end
                                            else
                                                Error(Text50004, varLinea.Description, varLinea."Nº línea");
                                        end
                                        else
                                            LanzarPropuesta();
                                    end;
                                end
                                else begin
                                    LanzarPropuesta();
                                end;
                            end
                            else
                                Error(Text50006, varLinea.Description, varLinea."Nº línea");
                        end
                        else
                            Error(Text50005, varLinea.Description, varLinea."Nº línea");
                    end;

                end;
            }
            action("Aprobar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Caption = 'Approve';

                trigger OnAction();
                var
                    UserSetup: record "User Setup";
                    UserSetupAprobador: record "User Setup";
                    UserSetupAprobador2: record "User Setup";
                    UserSetupAprobador3: record "User Setup";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Purchase Proposal Lines";
                    URLText: text;
                    RecordURL: record "Purchase Proposal Header";
                    Recipients: List of [Text];
                    ManufSetup: Record "Manufacturing Setup";
                    UserSetup2: Record "User Setup";
                    GroupMember: Record "User Setup";
                    Body: Text;
                    Text001: Label 'Purchase proposal %1 has been moved to accepted proposals';
                    Text002: Label 'Click to Open Proposal';
                    Text003: Label 'Your purchase proposal';
                    Text004: Label 'has been approved';
                    Text005: Label 'Proposed Purchase Request Approved';

                begin
                    TESTFIELD(Status, Status::Lanzado);
                    //comprobar que es el aprobador
                    UserSetup.GET("User ID");
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    IF (USERID <> UserSetup."Approver ID") AND (USERID <> UserSetup."Approver ID 2") AND (USERID <> UserSetup."Approver ID 3") THEN
                        ERROR(Text50002);
                    //+106

                    //enviar correo al usuario
                    RecordURL.GET(No);
                    //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50163, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';
                    URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50163, RecordURL) + '">' + Text002 + '</a>';
                    IF UserSetup."Approver ID" <> '' THEN BEGIN
                        UserSetupAprobador.GET(UserSetup."Approver ID");
                        UserSetupAprobador.TESTFIELD(UserSetupAprobador."E-Mail");
                    END;
                    IF UserSetup."Approver ID 2" <> '' THEN BEGIN
                        UserSetupAprobador2.GET(UserSetup."Approver ID 2");
                        UserSetupAprobador2.TESTFIELD(UserSetupAprobador2."E-Mail");
                    END;
                    IF UserSetup."Approver ID 3" <> '' THEN BEGIN
                        UserSetupAprobador3.GET(UserSetup."Approver ID 3");
                        UserSetupAprobador3.TESTFIELD(UserSetupAprobador3."E-Mail");
                    END;
                    Recipients.Add(UserSetup."E-Mail");
                    // Recipients.Add('gpo.planificacion.compras@moehs.es');
                    Recipients.Add(UserSetupAprobador."E-Mail");
                    Recipients.Add(UserSetupAprobador2."E-Mail");
                    Recipients.Add(UserSetupAprobador3."E-Mail");

                    //Enviar mensajes a grupo de compras
                    // ManufSetup.Get();
                    // UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Compras Group");
                    // if UserSetup2.FindSet() then begin
                    //     repeat
                    //         Recipients.Add(UserSetup2."E-Mail");
                    //     until UserSetup2.next = 0;
                    // end;


                    //Enviar mensajes a grupo de compras 2

                    ManufSetup.Get();
                    GroupMember.Reset();
                    GroupMember.SetRange(Departamento, ManufSetup."Compras Group");
                    if GroupMember.FindSet() then begin
                        repeat
                            Recipients.Add(GroupMember."E-Mail");
                        until GroupMember.Next() = 0;
                    end;

                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text003 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text004 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    EmailMessage.Create(Recipients, Text005, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);




                    Status := Status::Aprobado;
                    "Approval Date" := WORKDATE;
                    "Athorized by" := USERID;
                    MODIFY;
                    MESSAGE(Text001, No);
                    CurrPage.UPDATE;
                end;
            }
            action("Rechazar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Cancel;
                Caption = 'Reject';
                trigger OnAction();
                var
                    UserSetup: record "User Setup";
                    UserSetupAprobador: record "User Setup";
                    UserSetupAprobador2: record "User Setup";
                    UserSetupAprobador3: record "User Setup";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Purchase Proposal Lines";
                    URLText: text;
                    RecordURL: record "Purchase Proposal Header";
                    Recipients: List of [Text];
                    ManufSetup: Record "Manufacturing Setup";
                    UserSetup2: record "User Setup";
                    Body: Text;
                    Text001: Label 'Purchase proposal %1 has been moved to rejected proposals';
                    Text002: Label 'Your purchase proposal ';
                    Text003: Label ' has been rejected for the following reason: ';
                    Text004: Label 'Proposed Purchase Request Rejected';
                begin

                    TESTFIELD(Status, Status::Lanzado);
                    TESTFIELD("Motivo rechazo");
                    //comprobar que es el aprobador
                    UserSetup.GET("User ID");
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    IF (USERID <> UserSetup."Approver ID") AND (USERID <> UserSetup."Approver ID 2") AND (USERID <> UserSetup."Approver ID 3") THEN
                        ERROR(Text50003);
                    //+106

                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");

                    //Enviar mensajes a grupo de compras
                    ManufSetup.Get();
                    UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Compras Group");
                    if UserSetup2.FindSet() then begin
                        repeat
                            Recipients.Add(UserSetup2."E-Mail");
                        until UserSetup2.next = 0;
                    end;

                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text003 + ' <span style="color:#04D939">' + "Motivo rechazo" + '</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    EmailMessage.Create(Recipients, Text004, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);


                    Status := Status::Rechazado;
                    MODIFY;
                    MESSAGE(Text001, No);
                    CurrPage.UPDATE;

                end;
            }
            action("Volver a estado solicitado")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Return;
                Caption = 'Return to requested status';

                trigger OnAction();
                var
                    TXT50001: Label 'You are going to reopen the purchase proposal and leave it in the requested state. Are you sure?';
                begin

                    // TESTFIELD(Status, Status::Rechazado);
                    IF CONFIRM(TXT50001, TRUE) then begin
                        Status := Status::Solicitado;
                        "Motivo rechazo" := '';
                        MODIFY;
                        CurrPage.UPDATE;
                    end;
                end;
            }

            action("Forzar cierre")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Close;
                trigger OnAction()
                var
                    PropLines: Record "Purchase Proposal Lines";
                    Text001: Label 'Cannot close purchase proposal because line %1 is not converted or has no associated purchase order';
                    Text002: Label 'The purchase proposal does not have any lines created. Do you want to force close?';
                begin
                    PropLines.SetRange(No, Rec.No);
                    if PropLines.FindSet() then begin
                        repeat
                            if PropLines."Type Line" = PropLines."Type Line"::Item then begin
                                if (PropLines.Converted = false) or (PropLines."Purchase Order" = '') then
                                    Error(Text001, PropLines."Nº línea");
                            end;
                        until PropLines.Next() = 0;
                        Rec.Status := Rec.Status::Finalizado;
                        Rec.Modify();

                    end
                    Else begin
                        IF CONFIRM(Text002, TRUE) THEN BEGIN
                            Rec.Status := Rec.Status::Finalizado;
                            Rec.Modify();
                        end;
                    end;

                end;
            }

        }
    }
    //VARIABLES GLOBALES
    var
        g_blnEditable: Boolean;
        EdtiableMotivo: Boolean;

        Text50000: Label 'Do you confirm that you want to submit the proposal for approval? Once launched, no modifications can be made.';
        Text50001: Label 'Nº Producto: <span style="color:#04D939">%1</span>   Producto:<span style="color:#04D939"> %2</span>   Cantidad:<span style="color:#04D939"> %3</span>   Fecha entrega:<span style="color:#04D939"> %4</span>';
        Text50002: Label 'You are not authorized to approve this request.';
        Text50003: Label 'You are not authorized to reject this request.';
        Text50004: Label 'Variant of product %1 on purchase line %2 is not reported';
        Text50005: Label 'Warehouse of product %1 on purchase line %2 is not informed';
        Text50006: Label 'Quantity of product %1 in purchase line %2 must be greater than 0';
        Text50007: Label 'You cannot submit a proposal that has not been made by you.';
        Text50008: Label 'You cannot resubmit the proposal';

    //TRIGGERS DE LA PÁGINA
    trigger OnOpenPage();
    begin
        g_blnEditable := TRUE;
        IF (Rec.Status = Rec.status::Lanzado) then
            EdtiableMotivo := TRUE
        else
            EdtiableMotivo := FALSE;
    end;

    trigger OnAfterGetRecord();
    var
        CabPropuestaCompra: Record "Purchase Proposal Header";
        aux: Option;
    BEGIN
        IF (Rec.Status = CabPropuestaCompra.Status::Lanzado) or (Rec.Status = CabPropuestaCompra.Status::Aprobado) or (Rec.Status = CabPropuestaCompra.Status::Rechazado) THEN
            g_blnEditable := FALSE;


        IF (Rec.Status = CabPropuestaCompra.status::Lanzado) then
            EdtiableMotivo := TRUE
        else
            EdtiableMotivo := FALSE;

    END;
    //FUNCIONES DE LA PÁGINA
    LOCAL procedure LanzarPropuesta()
    var
        UserSetup: record "User Setup";
        UserSetupAprobador: record "User Setup";
        UserSetupAprobador2: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Purchase Proposal Lines";
        URLText: text;
        RecordURL: record "Purchase Proposal Header";
        Recipients1: List of [Text];
        Recipients2: List of [Text];
        ExistingBodyText: Text;
        Body: Text;
        Productos: Text;
        Contador: Integer;
        Footer: Text;

        Text001: Label 'Click to Open Proposal';
        Text002: Label 'The purchase request ';
        Text003: Label ' requires your approval';
        Text004: Label 'Purchase request pending approval';


    BEGIN
        UserSetup.Reset();
        if UserSetup.GET(UserId) then begin
            if not UserSetup."Usuario de Servicio" then begin
                if UserId <> "User ID" then
                    Error(Text50007);
            end;
        end;
        if (Rec.Status = Rec.Status::Lanzado) or (Rec.Status = Rec.Status::Aprobado) or (Rec.Status = Rec.Status::Rechazado) then
            Error(Text50008);
        RecordURL.GET(No);
        //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50163, RecordURL) + '">' + 'Pulsar para Abrir Propuesta</a>';
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50163, RecordURL) + '">' + Text001 + '</a>';

        //cambiar estado a Lanzada
        IF CONFIRM(Text50000, TRUE) THEN BEGIN
            //buscar aprobado
            UserSetup.GET("User ID");
            UserSetup.TESTFIELD("Approver ID");
            UserSetupAprobador.GET(UserSetup."Approver ID");
            UserSetupAprobador.TESTFIELD(UserSetupAprobador."E-Mail");
            //-106
            IF UserSetup."Approver ID 2" <> '' THEN BEGIN
                UserSetupAprobador2.GET(UserSetup."Approver ID 2");
                UserSetupAprobador2.TESTFIELD(UserSetupAprobador2."E-Mail");
            END;
            //+106
            //enviar correo al aprobador
            Recipients1.Add(UserSetupAprobador."E-Mail");
            Recipients1.Add(UserSetupAprobador2."E-Mail");
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text003 + '</h2></br></br><center>';
            //EmailMessage.Create(Recipients1, 'Solicitud de compra pendiente de aprobación', STRSUBSTNO('La solicitud de compra %1 requiere su aprobación', No), true);


            //-066
            Contador := 1;
            PurchaseProposalLines.RESET;
            PurchaseProposalLines.SETRANGE(No, No);
            PurchaseProposalLines.SETRANGE("Type Line", PurchaseProposalLines."Type Line"::Item);
            IF PurchaseProposalLines.FINDFIRST THEN BEGIN
                REPEAT
                    Productos := Productos + '<h3>' + format(Contador) + '. ' + STRSUBSTNO(Text50001, PurchaseProposalLines.Item, PurchaseProposalLines.Description, PurchaseProposalLines.Quantity, PurchaseProposalLines."Delivery Date") + '</h3></br>';
                    Contador += 1;
                //ExistingBodyText := EmailMessage.GetBody();
                //EmailMessage.Create(Recipients1, 'Solicitud de compra pendiente de aprobación', ExistingBodyText + '<br>' + STRSUBSTNO(Text50001, PurchaseProposalLines.Item, PurchaseProposalLines.Description, PurchaseProposalLines.Quantity, PurchaseProposalLines."Delivery Date"), true);

                UNTIL PurchaseProposalLines.NEXT = 0;
            END;
            Footer := URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients1, Text004, Body + Productos + Footer, true);
            //+066
            // ExistingBodyText := EmailMessage.GetBody();
            // EmailMessage.Create(Recipients1, 'Solicitud de compra pendiente de aprobación', ExistingBodyText + '<br>' + URLText, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Default);

            // //enviar correo al aprobador 2
            // Recipients2.Add(UserSetupAprobador2."E-Mail");
            // IF UserSetup."Approver ID 2" <> '' THEN BEGIN
            //     EmailMessage.Create(Recipients2, 'Solicitud de compra pendiente de aprobación', STRSUBSTNO('La solicitud de compra %1 requiere su aprobación', No), true);

            //     PurchaseProposalLines.RESET;
            //     PurchaseProposalLines.SETRANGE(No, No);
            //     PurchaseProposalLines.SETRANGE("Type Line", PurchaseProposalLines."Type Line"::Item);
            //     IF PurchaseProposalLines.FINDFIRST THEN BEGIN
            //         REPEAT
            //             ExistingBodyText := EmailMessage.GetBody();
            //             EmailMessage.Create(Recipients2, 'Solicitud de compra pendiente de aprobación', ExistingBodyText + '<br>' + STRSUBSTNO(Text50001, PurchaseProposalLines.Item, PurchaseProposalLines.Quantity, PurchaseProposalLines."Delivery Date"), true);
            //         UNTIL PurchaseProposalLines.NEXT = 0;
            //     END;
            //     ExistingBodyText := EmailMessage.GetBody();
            //     EmailMessage.Create(Recipients2, 'Solicitud de compra pendiente de aprobación', ExistingBodyText + '<br>' + URLText, true);
            //     Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
            // END;
            //+106




            TESTFIELD(Status, Status::Solicitado);
            Status := Status::Lanzado;
            MODIFY;
            CurrPage.UPDATE;
        END;
    END;
}
