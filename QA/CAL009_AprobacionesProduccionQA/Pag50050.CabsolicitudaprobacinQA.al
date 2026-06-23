page 50050 "Cab. solicitud aprobación QA"
{
    Caption = 'Cab. solicitud aprobación QA';
    PageType = Card;
    SourceTable = "Cab. solicitud aprobación QA";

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
                    Editable = false;
                }
                field(Observations; Rec.Observations)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                    Editable = g_blnEditable;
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
                field(Type; Type)
                {
                    ApplicationArea = All;
                }
                field(Version; Version)
                {
                    ApplicationArea = All;
                    Visible = VersionBool;
                }

                field("Motivo rechazo"; Rec."Motivo rechazo")
                {
                    ToolTip = 'Specifies the value of the Motivo rechazo field';
                    ApplicationArea = All;
                    Editable = true;
                    trigger OnValidate();
                    var
                        UserSetup: record "User setup";
                        ManufSetup: Record "Manufacturing Setup";
                        Text001: Label 'You are not authorized to approve Product/Supplier relationships';
                    begin
                        UserSetup.get(UserId);
                        UserSetup.CalcFields(Departamento);
                        ManufSetup.Get();
                        if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                            Error(Text001);
                    end;
                }

                field("Clasificación"; "Clasificación")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            group(Líneas)
            {
                part("Lin. solicitud aprobación QA"; "Lin. solicitud aprobación QA")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = No = FIELD(No);
                    ApplicationArea = all;
                    Editable = g_blnEditable;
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
                Visible = ActionBool;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;
                Caption = 'Post';


                trigger OnAction();
                var
                    varLinea: Record "Lin. solicitud aprobación QA";
                    Cod50000: Codeunit 50000;
                    Text001: Label 'You cannot launch a request with status LAUNCHED';
                begin
                    //Checkear si el campo variante y almacén están informados y si la cantidad es mayor que 0.
                    if Rec.Status <> Rec.Status::Lanzado then begin
                        varLinea.SetFilter(No, '=%1', No);
                        if varLinea.FindSet() then begin

                            if varLinea.Quantity > 0 then begin
                                //AÑADIR PREGUNTA
                                Cod50000.LanzarPropuestaQA(Rec);
                                CurrPage.UPDATE;
                            end
                            else
                                Error(Text50006, varLinea.Description, varLinea."Nº línea");
                        end;
                    end
                    else
                        Error(Text001);

                end;

            }
            action("Aprobar")
            {
                ApplicationArea = All;
                Visible = ActionBool;
                Image = Approve;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Approve';

                trigger OnAction();
                var
                    UserSetup: record "User Setup";
                    UserSetup2: record "User Setup";
                    UserSetup3: record "User Setup";
                    UserSetupAprobador: record "User Setup";
                    UserSetupAprobador2: record "User Setup";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    ManufSetup: Record "Manufacturing Setup";
                    Body: Text;
                    Text001: Label 'Production request %1 has been moved to accepted requests';
                    Text002: Label 'Production structure request %1 has been moved to accepted requests';
                    Text003: Label 'Click to Open Request';
                    Text004: Label 'Your production request';
                    Text005: Label 'it has been approved';
                    Text006: Label 'Your request for production structure';
                    Text007: Label 'Application approved';
                begin


                    TESTFIELD(Status, Status::Lanzado);



                    //comprobar que es el aprobador
                    UserSetup.GET("User ID");
                    UserSetup3.GET(UserId);
                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup3.CalcFields(Departamento);
                    Rec.CalcFields("Clasificación");
                    if Rec."Clasificación" = Rec."Clasificación"::PA then begin
                        IF UserSetup3.Departamento <> ManufSetup."Approving QA Group" THEN
                            ERROR(Text50002);
                    end;
                    if Rec."Clasificación" = Rec."Clasificación"::PI then begin
                        IF UserSetup3.Departamento <> ManufSetup."Approving QC Group" THEN
                            ERROR(Text50002);
                    end;
                    //+106

                    Status := Status::Aprobado;
                    "Approval Date" := WORKDATE;
                    "Athorized by" := USERID;
                    MODIFY;
                    if Rec.Type = Rec.Type::OP then
                        MESSAGE(Text001, No)
                    else
                        MESSAGE(Text002, No);
                    CurrPage.UPDATE;

                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");
                    RecordURL.GET(No);
                    URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text003 + '</a>';
                    ManufSetup.Get();
                    UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Approving QA Group");
                    if UserSetup2.FindSet() then begin
                        repeat
                            Recipients.Add(UserSetup2."E-Mail");
                        until UserSetup2.next = 0;
                    end;
                    if Rec.Type = Rec.Type::OP then
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text004 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text005 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">'
                    //EmailMessage.Create(Recipients, 'Solicitud aprobada', STRSUBSTNO('Su solicitud de producción %1 ha sido aprobada', No) + '<br>' + URLText, true)
                    else
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text006 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text005 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

                    EmailMessage.Create(Recipients, Text007, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);


                end;
            }
            action("Rechazar")
            {
                ApplicationArea = All;
                Visible = ActionBool;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Cancel;
                Caption = 'Reject';


                trigger OnAction();
                var
                    UserSetup: record "User Setup";
                    UserSetup2: record "User Setup";
                    UserSetup3: record "User Setup";
                    UserSetupAprobador: record "User Setup";
                    UserSetupAprobador2: record "User Setup";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    ManufSetup: Record "Manufacturing Setup";
                    Body: Text;
                    Text001: Label 'Production request %1 has been moved to rejected requests';
                    Text002: Label 'Production structure request %1 has been moved to rejected requests';
                    Text003: Label 'Your production request';
                    Text004: Label 'has been rejected for the following reason:';
                    Text005: Label 'Your request for production structure';
                    Text006: Label 'Rejected request';
                begin

                    TESTFIELD(Status, Status::Lanzado);
                    TESTFIELD("Motivo rechazo");

                    //comprobar que es el aprobador
                    UserSetup.GET("User ID");
                    UserSetup3.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup3.CalcFields(Departamento);
                    Rec.CalcFields("Clasificación");
                    if Rec."Clasificación" = Rec."Clasificación"::PA then begin
                        IF UserSetup3.Departamento <> ManufSetup."Approving QA Group" THEN
                            ERROR(Text50002);
                    end;
                    if Rec."Clasificación" = Rec."Clasificación"::PI then begin
                        IF UserSetup3.Departamento <> ManufSetup."Approving QC Group" THEN
                            ERROR(Text50002);
                    end;

                    Status := Status::Rechazado;
                    MODIFY;
                    if Rec.Type = Rec.Type::OP then
                        MESSAGE(Text001, No)
                    else
                        MESSAGE(Text002, No);
                    CurrPage.UPDATE;



                    //enviar correo al usuario
                    Recipients.Add(UserSetup."E-Mail");

                    if Rec.Type = Rec.Type::OP then
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text003 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text004 + ' <span style="color:#04D939">' + "Motivo rechazo" + '</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">'
                    else
                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text005 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text004 + ' <span style="color:#04D939">' + "Motivo rechazo" + '</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

                    EmailMessage.Create(Recipients, Text006, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);




                end;
            }
            action("Aprobar Eliminación")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolEliminar;
                Caption = 'Approve Delete';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    Text001: Label 'Delete request %1 has been moved to accepted requests';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();

                    TESTFIELD(Status, Status::Lanzado);
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindFirst() then begin
                        ProdOrder.SetRange("No.", SolLine.OP);
                        if ProdOrder.FindFirst() then begin
                            ProdOrder."Aprobado para eliminar" := true;
                            ProdOrder.Modify();
                            ProdOrder.Delete(true);
                            Rec.Validate(Status, Rec.Status::Aprobado);
                            Rec."Approval Date" := WORKDATE;
                            Rec."Athorized by" := USERID;
                            Rec.MODIFY;

                            MESSAGE(Text001, No);
                        end;
                    end;


                end;
            }
            action("Rechazar Eliminación")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Reject;
                Visible = BoolEliminar;
                Caption = 'Reject Deletion';


                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text001: Label 'OP %1 deletion request has been moved to rejected requests';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();

                    TESTFIELD(Status, Status::Lanzado);
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD("Motivo rechazo");

                    Rec.Validate(Status, Rec.Status::Rechazado);
                    Rec.MODIFY;
                    MESSAGE(Text001, No);
                    CurrPage.UPDATE;

                end;
            }
            action("Ver OP")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolEliminar;
                Caption = 'Open OP';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";

                    FichaOP: Page "Released Production Order";
                    OP: Record "Production Order";
                begin
                    //TESTFIELD(Status, Status::Lanzado);
                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindFirst() then begin
                        OP.SetRange("No.", SolLine.OP);
                        if OP.FindFirst() then begin
                            FichaOP.SetTableView(OP);
                            FichaOP.SetRecord(OP);
                            FichaOP.RunModal();
                        end;
                    end;

                end;
            }
            action("Aprobar Reimpresión Etiquetas")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolLims;
                Caption = 'Approve Reprint Labels';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    RecReprintLims: Record BARTENDER_REQUESTS_ITEMS;
                    Text001: Label 'LIMS Label Reprint Request %1 has been moved to Accepted Requests';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindSet() then begin
                        repeat
                            RecReprintLims.Reset();
                            RecReprintLims.SetRange(ORIGREC, SolLine."Nº línea");
                            if RecReprintLims.FindFirst() then begin
                                RecReprintLims.PRINTED := 'PENDING';
                                RecReprintLims.Modify();
                            end;
                        until SolLine.Next() = 0;
                        Rec.Validate(Status, Rec.Status::Aprobado);
                        Rec."Approval Date" := WORKDATE;
                        Rec."Athorized by" := USERID;
                        Rec.MODIFY;

                        MESSAGE(Text001, No);
                    end;


                end;
            }
            action("Rechazar Reimpresión Etiquetas")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Reject;
                Visible = BoolLims;
                Caption = 'Refuse Reprint Labels';


                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text001: Label 'LIMS Label Reprint Request %1 has been moved to Rejected Requests';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    TESTFIELD("Motivo rechazo");

                    Rec.Validate(Status, Rec.Status::Rechazado);
                    Rec.MODIFY;
                    MESSAGE(Text001, No);
                    CurrPage.UPDATE;

                end;
            }
            action("Aprobar Cambio de Peso")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolPesadas;
                Caption = 'Approve Weight Change';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    UserSetup2: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    RecPesadas: Record "Registro pesadas producción";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    Body: Text;

                    Text001: Label 'The request for weight change in weighing %1 has been moved to accepted requests';
                    Text002: Label 'Your weight change request';
                    Text003: Label 'it has been approved';
                    Text004: Label 'Application approved';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindSet() then begin
                        //FUNCIONALIDAD CAMBIAR PESO, PRINTED DE LA PESADA Y LOTE FINALIZADO
                        repeat
                            RecPesadas.Reset();
                            RecPesadas.SetRange("Nº Pesada", SolLine.NPesada);
                            RecPesadas.SetRange("Nº OP", SolLine.OP);
                            if RecPesadas.FindFirst() then begin
                                ProdOrder.Reset();
                                ProdOrder.SetRange("No.", SolLine.OP);
                                if ProdOrder.FindFirst() then begin
                                    ProdOrder."Lote Finalizado" := 0;
                                    ProdOrder.Modify();
                                end;
                                RecPesadas."Peso Neto" := SolLine."Peso Neto";
                                RecPesadas.NCopias := RecPesadas.NCopias + 1;
                                RecPesadas.Printed := false;
                                RecPesadas."Estado Reimpresion" := RecPesadas."Estado Reimpresion"::Aprobado;
                                RecPesadas.Modify();
                            end;
                        until SolLine.Next() = 0;

                        Rec.Validate(Status, Rec.Status::Aprobado);
                        Rec."Approval Date" := WORKDATE;
                        Rec."Athorized by" := USERID;
                        Rec.MODIFY;

                        MESSAGE(Text001, No);

                        //enviar correo al usuario
                        UserSetup2.GET(Rec."User ID");
                        Recipients.Add(UserSetup2."E-Mail");

                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> ' + Text002 + '</strong><span style="color:#04D939">' + No + '</span> ' + Text003 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                        EmailMessage.Create(Recipients, Text004, Body, true);
                        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                    end;


                end;
            }
            action("Rechazar Cambio de Peso")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Reject;
                Visible = BoolPesadas;
                Caption = 'Reject Weight Change';


                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    Body: Text;
                    UserSetup2: Record "User Setup";

                    SolLine: Record "Lin. solicitud aprobación QA";
                    RecPesadas: Record "Registro pesadas producción";
                    ProdOrder: Record "Production Order";
                    Text001: Label 'Request for weight change in weighing %1 has been moved to rejected requests';
                    Text002: Label 'Your weight change request';
                    Text003: Label 'has been rejected for the following reason:';
                    Text004: Label 'Rejected request';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    TESTFIELD("Motivo rechazo");

                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindSet() then begin
                        //FUNCIONALIDAD CAMBIAR PESO, PRINTED DE LA PESADA Y LOTE FINALIZADO
                        repeat
                            RecPesadas.Reset();
                            RecPesadas.SetRange("Nº Pesada", SolLine.NPesada);
                            RecPesadas.SetRange("Nº OP", SolLine.OP);
                            if RecPesadas.FindFirst() then begin
                                RecPesadas."Estado Reimpresion" := RecPesadas."Estado Reimpresion"::" ";
                                RecPesadas.Modify();
                            end;
                        until SolLine.Next() = 0;


                        Rec.Validate(Status, Rec.Status::Rechazado);
                        Rec.MODIFY;
                        MESSAGE(Text001, No);
                        CurrPage.UPDATE;

                        //enviar correo al usuario
                        UserSetup2.GET(Rec."User ID");
                        Recipients.Add(UserSetup2."E-Mail");

                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text003 + ' <span style="color:#04D939">' + "Motivo rechazo" + '</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                        EmailMessage.Create(Recipients, Text004, Body, true);
                        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                    end;


                end;
            }
            action("Aprobar Cambio Calendario")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolLimpieza;
                Caption = 'Approve Calendar Change';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    RecReprintLims: Record BARTENDER_REQUESTS_ITEMS;
                    Text001: Label 'The request for calendar change %1 has been moved to accepted requests';
                    Miscelanea: Record "Miscelánea códigos";
                    Salas: Record Salas;
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    Body: Text;
                    UserSetup2: Record "User Setup";
                    Text004: Label 'Calendar change approved';
                    Text002: Label 'Your calendar change request ';
                    Text003: Label 'it has been approved';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindFirst() then begin
                        //LA ÚNICA MANERA DE HACERLO ES MANUAL
                        Salas.Reset();
                        Salas.SetRange(Sala, SolLine.Sala);
                        if Salas.FindFirst() then begin
                            //1--> SUELO
                            if SolLine."Cod Miscelanea Limpieza" = '1' then begin
                                Salas."Frec Suelo" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Suelo" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //2 --> SUPERFICIES HORIZONTALES
                            if SolLine."Cod Miscelanea Limpieza" = '2' then begin
                                Salas."Frec Superficies Horizontales" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Superficies Horiz" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //3 --> TUBO EXTRACCION
                            if SolLine."Cod Miscelanea Limpieza" = '3' then begin
                                Salas."Frec Tubo Extraccion" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Tubo Extraccion" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //4 --> PAREDES Y TECHOS
                            if SolLine."Cod Miscelanea Limpieza" = '4' then begin
                                Salas."Frec Parades y Techos" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Parades y Techos" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //5 --> CRISTALES
                            if SolLine."Cod Miscelanea Limpieza" = '5' then begin
                                Salas."Frec Cristales" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Cristales" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //6 --> ZONA PESAJES
                            if SolLine."Cod Miscelanea Limpieza" = '6' then begin
                                Salas."Frec Zona Pesajes" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Zona Pesajes" := SolLine."Fecha Ultima Limpieza";
                            end;
                            //7 --> MESA UTENSILIOS
                            if SolLine."Cod Miscelanea Limpieza" = '7' then begin
                                Salas."Frec Mesa de Utensilios" := SolLine."Frecuencia Limpieza";
                                Salas."Ult Fecha Mesa de Utensilios" := SolLine."Fecha Ultima Limpieza";
                            end;
                            Salas.Modify();
                        end;
                    end;

                    Rec.Validate(Status, Rec.Status::Aprobado);
                    Rec."Approval Date" := WORKDATE;
                    Rec."Athorized by" := USERID;
                    Rec.MODIFY;

                    MESSAGE(Text001, No);

                    //enviar correo al usuario
                    UserSetup2.GET(Rec."User ID");
                    Recipients.Add(UserSetup2."E-Mail");

                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> ' + Text002 + '</strong><span style="color:#04D939">' + No + '</span> ' + Text003 + '</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    EmailMessage.Create(Recipients, Text004, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);




                end;
            }

            action("Rechazar Cambio Calendario")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Visible = BoolLimpieza;
                Caption = 'Reject Calendar Change';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    ProdOrder: Record "Production Order";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    RecReprintLims: Record BARTENDER_REQUESTS_ITEMS;
                    Text001: Label 'Request for calendar change %1 has been moved to rejected requests';
                    Miscelanea: Record "Miscelánea códigos";
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    PurchaseProposalLines: record "Lin. solicitud aprobación QA";
                    URLText: text;
                    RecordURL: record "Cab. solicitud aprobación QA";
                    Recipients: List of [Text];
                    Body: Text;
                    UserSetup2: Record "User Setup";
                    Text002: Label 'Your calendar change request ';
                    Text003: Label 'has been rejected for the following reason:';
                    Text004: Label 'Rejected request';
                begin
                    UserSetup.GET(UserId);

                    ManufSetup.Get();
                    //-106
                    //UserSetup.TESTFIELD("Approver ID",USERID);
                    UserSetup.CalcFields(Departamento);
                    IF UserSetup.Departamento <> ManufSetup."Approving QA Group" THEN
                        ERROR(Text50002);

                    TESTFIELD(Status, Status::Lanzado);

                    TESTFIELD("Motivo rechazo");

                    Rec.Validate(Status, Rec.Status::Rechazado);
                    Rec.MODIFY;
                    MESSAGE(Text001, No);
                    CurrPage.UPDATE;

                    //enviar correo al usuario
                    UserSetup2.GET(Rec."User ID");
                    Recipients.Add(UserSetup2."E-Mail");

                    Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text003 + ' <span style="color:#04D939">' + "Motivo rechazo" + '</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                    EmailMessage.Create(Recipients, Text004, Body, true);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);




                end;
            }
            action("Volver a estado solicitado")
            {
                ApplicationArea = All;
                Visible = ActionBool;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Return;
                Caption = 'Return to requested status';

                trigger OnAction();
                begin

                    TESTFIELD(Status, Status::Rechazado);
                    Status := Status::Solicitado;
                    "Motivo rechazo" := '';
                    MODIFY;
                    CurrPage.UPDATE;
                end;
            }
            action("Abrir estrucura")
            {
                ApplicationArea = All;
                Visible = ActionBool2;
                Image = Open;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Open structure';

                trigger OnAction();
                var
                    StructureCard: Page "Production Structure";
                    StructureHeader: Record "Production Structure Header M";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    ArchiveHeader: Record "Archive Prod. Structure Header";
                    ArchiveHeaderPage: Page 50123;
                    StructureHeaderPage: Page 50120;
                begin

                    //TESTFIELD(Status, Status::Lanzado);
                    if Rec.Version = 0 then begin
                        SolLine.SetRange(No, Rec.No);
                        if SolLine.FindFirst() then begin
                            StructureHeader.Get(SolLine."Production Structure");
                        end;

                        StructureHeaderPage.SetTableView(StructureHeader);
                        StructureHeaderPage.SetRecord(StructureHeader);
                        StructureHeaderPage.SetNoPropuesta(Rec.No);
                        StructureHeaderPage.RunModal();
                    end
                    else begin
                        SolLine.SetRange(No, Rec.No);
                        if SolLine.FindFirst() then begin
                            ArchiveHeader.SetRange("No.", SolLine."Production Structure");
                            ArchiveHeader.SetRange("Version No.", SolLine.Version);
                        end;

                        ArchiveHeaderPage.SetTableView(ArchiveHeader);
                        ArchiveHeaderPage.SetRecord(ArchiveHeader);
                        ArchiveHeaderPage.SetVisibility(Rec.No);
                        //PAGE.RUNMODAL(50123, ArchiveHeader);
                        ArchiveHeaderPage.RunModal();
                    end;
                end;



            }
            action("Abrir Orden de Destrucción")
            {
                ApplicationArea = All;
                Visible = ActionBool3;
                Image = Open;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Open Destruction Order';

                trigger OnAction();
                var
                    StructureCard: Page "Production Structure";
                    StructureHeader: Record "Production Structure Header M";
                    SolLine: Record "Lin. solicitud aprobación QA";
                    ArchiveHeader: Record "Archive Prod. Structure Header";
                    ArchiveHeaderPage: Page 50123;
                    StructureHeaderPage: Page 50120;

                    OrdenDestruccionCard: Page "DestroyPAPIAPROB Order";
                    OrdenDestruccion: Record "Maintenance Order";

                begin

                    //TESTFIELD(Status, Status::Lanzado);
                    SolLine.SetRange(No, Rec.No);
                    if SolLine.FindFirst() then begin
                        OrdenDestruccion.SetRange("Document No.", SolLine."Destroy Order No.");
                        if OrdenDestruccion.FindFirst() then begin
                            OrdenDestruccionCard.SetTableView(OrdenDestruccion);
                            OrdenDestruccionCard.SetRecord(OrdenDestruccion);
                            OrdenDestruccionCard.SetNoPropuesta(Rec.No);
                            OrdenDestruccionCard.SetVisibilityActions();
                            OrdenDestruccionCard.RunModal();
                        end;
                    end;


                end;
            }
        }
    }
    //VARIABLES GLOBALES
    var
        g_blnEditable: Boolean;
        ActionBool: Boolean;
        ActionBool2: Boolean;
        ActionBool3: Boolean;
        VersionBool: Boolean;
        BoolEliminar: Boolean;
        BoolLims: Boolean;
        BoolPesadas: Boolean;
        BoolReimpresion: Boolean;
        BoolLimpieza: Boolean;

        Text50000: Label 'Do you confirm that you wish to submit the request for approval? Once submitted, no changes can be made.';
        Text50001: Label 'OP: %1   Quantity: %2 ';
        Text50002: Label 'You are not authorized to approve this request.';
        Text50003: Label 'You are not authorized to refuse this request.';
        Text50004: Label 'Product variant %1 in purchase line %2 is not reported';
        Text50005: Label 'Warehouse of product %1 in purchase line %2 is not informed';
        Text50006: Label 'Quantity of product %1 in purchase line %2 must be greater than 0';
        Text50007: Label 'You cannot launch a proposal that has not been made by you';
        Text50008: Label 'You cannot re-launch a proposal that has already been launched';

    //TRIGGERS DE LA PÁGINA
    trigger OnOpenPage();
    begin
        g_blnEditable := TRUE;
        ActionBool := true;
        ActionBool2 := true;
        ActionBool3 := true;
        VersionBool := false;
    end;

    trigger OnAfterGetRecord();
    var
        CabSolicitud: Record "Cab. solicitud aprobación QA";
    BEGIN
        IF (Rec.Status = CabSolicitud.Status::Aprobado) OR (Rec.Status = CabSolicitud.Status::Lanzado) THEN
            g_blnEditable := FALSE
        ELSE begin
            if UserId <> "User ID" then
                g_blnEditable := FALSE
            else
                g_blnEditable := TRUE;
        end;
        if (Rec.Type = Rec.type::"Production Structure") or (Rec.Type = Rec.type::"OP From Version") then begin
            ActionBool := false;
            ActionBool2 := true;
            ActionBool3 := false;
        end
        else begin
            if Rec.Type = Rec.type::"Destroy Order" then begin
                ActionBool := false;
                ActionBool2 := false;
                ActionBool3 := true;
                BoolLims := false;
                BoolPesadas := false;
                BoolLimpieza := false;
            end
            else begin
                if Rec.Type = Rec.Type::"Delete OP" then begin
                    BoolEliminar := true;
                    ActionBool := false;
                    ActionBool2 := false;
                    ActionBool3 := false;
                    BoolLims := false;
                    BoolPesadas := false;
                    BoolLimpieza := false;
                end
                else begin
                    if Rec.Type = Rec.Type::"Reprint LIMS" then begin
                        BoolEliminar := false;
                        ActionBool := false;
                        ActionBool2 := false;
                        ActionBool3 := false;
                        BoolLims := true;
                        BoolPesadas := false;
                        BoolReimpresion := true;
                        BoolLimpieza := false;
                    end
                    else begin
                        if Rec.Type = Rec.Type::"Change Pesada" then begin
                            BoolEliminar := false;
                            ActionBool := false;
                            ActionBool2 := false;
                            ActionBool3 := false;
                            BoolLims := false;
                            BoolPesadas := true;
                            BoolLimpieza := false;
                        end
                        else begin
                            if Rec.Type = Rec.Type::"Change Calendar" then begin
                                BoolEliminar := false;
                                ActionBool := false;
                                ActionBool2 := false;
                                ActionBool3 := false;
                                BoolLims := false;
                                BoolPesadas := false;
                                BoolLimpieza := true;
                            end
                            else begin
                                BoolEliminar := false;
                                ActionBool := true;
                                ActionBool2 := false;
                                ActionBool3 := false;
                                BoolLims := false;
                                BoolPesadas := false;
                                BoolLimpieza := false;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        if Rec.Type = Rec.Type::"OP From Version" then
            VersionBool := true
        else
            VersionBool := false;


    END;
    //FUNCIONES DE LA PÁGINA
    procedure LanzarPropuesta()
    var
        UserSetup: record "User Setup";
        UserSetupAprobador: record "User Setup";
        UserSetupAprobador2: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        QAProposalLines: record "Lin. solicitud aprobación QA";
        URLText: text;
        RecordURL: record "Cab. solicitud aprobación QA";
        Recipients1: List of [Text];
        Recipients2: List of [Text];
        ExistingBodyText: Text;
        Body: Text;
        QALines: Text;
        Footer: Text;
        Text001: Label 'Click to Open Proposal';
        Text002: Label 'Your production request';
        Text003: Label 'requires your approval';
        Text004: Label 'Production request pending approval';


    BEGIN
        if UserId <> "User ID" then
            Error(Text50007);
        if Rec.Status = Rec.Status::Lanzado then begin
            Rec.CalcFields(Type);
            if Rec.Type <> Rec.Type::"Destroy Order" then
                Error(Text50008);
        end;
        RecordURL.GET(No);
        URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50050, RecordURL) + '">' + Text001 + '</a>';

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
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>' + Text002 + ' </strong><span style="color:#04D939">' + No + '</span> ' + Text003 + '</h2></br></br><center>';
            Footer := URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

            //-066
            QAProposalLines.RESET;
            QAProposalLines.SETRANGE(No, No);
            QAProposalLines.SETRANGE("Type Line", QAProposalLines."Type Line"::OP);
            IF QAProposalLines.FINDFIRST THEN BEGIN
                REPEAT
                    QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, QAProposalLines.OP, QAProposalLines.Quantity) + '</h3></br>';
                UNTIL QAProposalLines.NEXT = 0;
            END;
            //+066

            EmailMessage.Create(Recipients1, Text004, Body + QALines + Footer, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Default);




            if Rec.Type <> Rec.Type::"Destroy Order" then
                TESTFIELD(Status, Status::Solicitado);
            Status := Status::Lanzado;
            MODIFY;
            CurrPage.UPDATE;
        END;
    END;
}
