page 50060 "Ficha incidencia"
{

    Caption = 'Ficha incidencia';
    PageType = Card;
    SourceTable = "Incidencias";
    //DeleteAllowed = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec."No.")
                {

                    ApplicationArea = All;
                    Editable = true;
                }
                field("Fecha y hora entrada"; Rec."Fecha y hora entrada")
                {

                    ApplicationArea = All;
                    Editable = false;
                }
                field("Usuario Alta"; Rec."Usuario Alta")
                {

                    ApplicationArea = All;
                    Editable = true;
                }
                field(Planta; Planta)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Departamento; rec.Departamento)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Categoría"; "Categoría")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Subcategoría"; rec."Subcategoría")
                {

                    ApplicationArea = All;
                    Editable = true;

                }
                field(Prioridad; Rec.Prioridad)
                {

                    ApplicationArea = All;
                    Editable = true;
                }

                field(Estado; Rec.Estado)
                {

                    ApplicationArea = All;
                    Editable = false;
                }
                field("Usuario asignado"; Rec."Usuario asignado")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Titulo"; Rec."Titulo")
                {

                    ApplicationArea = All;
                    Editable = true;
                    MultiLine = true;

                }
            }
            group(Líneas)
            {
                part("Lin. incidencia"; "Lin. incidencia")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "No." = FIELD("No.");
                    ApplicationArea = all;

                }
            }


        }
        area(FactBoxes)
        {
            // part("Imagen Linea Incidencia"; "Imagen Linea Incidencia")
            // {
            //     ApplicationArea = All;
            //     Provider = "Lin. incidencia";
            //     SubPageLink = "No." = FIELD("No."), "No. línea" = field("No. línea");
            // }
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(50096), "Source No. Filter" = field("No.");
            }

        }
    }
    //ACCIONES(BOTONES)
    actions
    {
        area(Processing)
        {
            action("Asignar")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;
                Visible = VisibleActions;

                trigger OnAction();

                begin
                    AsignarIncidencia();
                end;
            }
            action("Cambiar estado")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Change;
                Visible = true;

                trigger OnAction();

                begin
                    CambiarEstado(Rec.Estado, Rec);
                end;
            }
            action("Rechazar Incidencia")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Delete;
                Visible = VisibleActions;

                trigger OnAction();
                begin
                    RechazarIncidencia(Rec);
                end;
            }

            action("Historial cambio estados")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Status;

                trigger OnAction()
                begin
                    CambioEstado(Rec."No.");
                end;
            }


        }
    }
    //VARIABLES GLOBALES
    var
        g_blnEditable: Boolean;
        EdtiableMotivo: Boolean;

        Text50000: Label 'Confirma que desea lanzar la propuesta para su aprobación? Una vez lanzada no se podrán realizar modificaciones.';
        Text50001: Label 'Nº Producto: %1   Producto: %2   Cantidad: %3   Fecha entrega: %4';
        Text50002: Label 'No está autorizado para aprobar esta solicitud.';
        Text50003: Label 'No está autorizado para rechazar esta solicitud.';
        Text50004: Label 'Variante del producto %1 en la línea de compra %2 no está informada';
        Text50005: Label 'Almacén del producto %1 en la línea de compra %2 no está informado';
        Text50006: Label 'Cantidad del producto %1 en la línea de compra %2 debe ser mayor a 0';
        Text50007: Label 'No puede lanzar una propuesta que no ha sido realizada por usted';
        Text50008: Label 'No puede volver a lanzar una propuesta que ya ha sido lanzada';
        VisibleActions: Boolean;

    //TRIGGERS DE LA PÁGINA
    trigger OnOpenPage();
    var
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
    begin

        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            VisibleActions := true
        else
            VisibleActions := false;

    end;

    trigger OnAfterGetRecord();
    var
        CabPropuestaCompra: Record "Purchase Proposal Header";
        aux: Option;
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
    BEGIN
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            VisibleActions := true
        else
            VisibleActions := false;

    END;

    //FUNCIONES DE LA PÁGINA
    procedure RechazarIncidencia(CabIncidencia: Record Incidencias)
    var
        Text001: TextConst ENU = 'Are you sure you want to reject the issue?', ESP = '¿Está seguro/a de que quiere rechazar la incidencia?';
        EstadoAnterior: Code[20];
        EstadoNuevo: Code[20];
        PutComment: Page 50072;
        Comentario: Text;
    begin
        if UpperCase(CompanyName) <> Rec.Planta then
            Error('No se puede realizar acción desde una planta distinta donde se ha creado la incidencia');
        if Confirm(Text001) then begin
            if PutComment.RunModal() = Action::OK then begin
                //AÑADIR LÍNEA A LA INCIDENCIA
                Comentario := PutComment.GetComment();
                AddLine(CabIncidencia, Comentario);
                //AÑADIR CUADRO PARA MOTIVO RECHAZO
                EstadoAnterior := format(Rec.Estado);
                EstadoNuevo := format(Rec.Estado::Cerrado);
                Rec.Estado := Rec.Estado::Cerrado;
                Rec.Modify();
                //Enviar mail a PROS y usuario alta
                EnviarMail(5, CabIncidencia);
                //Generar registro cambio estado
                HistorialCambioEstado(CabIncidencia, EstadoAnterior, EstadoNuevo);
            end;
        end;

    end;

    procedure AddLine(CabIncidencia: Record Incidencias; VarComentario: Text)
    var
        intLineNo: Integer;
        LineaIncidencia: Record "Líneas Incidencia";
        LineaIncidencia2: Record "Líneas Incidencia";
    begin
        LineaIncidencia.SetRange("No.", CabIncidencia."No.");
        if LineaIncidencia.FindLast() then
            intLineNo := LineaIncidencia."No. línea" + 10000
        else
            intLineNo := 10000;

        LineaIncidencia2.Reset();
        LineaIncidencia2.Init();
        LineaIncidencia2."No." := CabIncidencia."No.";
        LineaIncidencia2."No. línea" := intLineNo;
        LineaIncidencia2.Usuario := CabIncidencia."Usuario asignado";
        LineaIncidencia2.Fecha := Today;
        LineaIncidencia2.Comentario := VarComentario;
        LineaIncidencia2.Insert();
    end;

    procedure AsignarIncidencia()
    var
        Options: Text[80];
        Selected: Integer;
        Text002: Label 'Escoge uno/a de los usuarios/as:';
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
        TextOptions: Text;
        NumeroUsuarios: Integer;
        Contador: Integer;
        EstadoAnterior: Code[20];
        EstadoNuevo: Code[20];
    begin
        if UpperCase(CompanyName) <> Rec.Planta then
            Error('No se puede realizar acción desde una planta distinta donde se ha creado la incidencia');
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        NumeroUsuarios := GroupMember.Count;
        Contador := 1;
        if GroupMember.FindSet() then begin
            repeat
                //GroupMember.CalcFields("User Name");
                if Contador = NumeroUsuarios then
                    TextOptions := TextOptions + GroupMember."User ID"
                else
                    TextOptions := TextOptions + GroupMember."User ID" + ', ';
                Contador += 1;
            until GroupMember.Next() = 0;
        end;

        Options := TextOptions;
        Selected := Dialog.StrMenu(Options, 1, Text002);

        if Selected <> 0 then begin
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, ManufSetup."IT Group");
            NumeroUsuarios := GroupMember.Count;
            Contador := 1;
            if GroupMember.FindSet() then begin
                repeat
                    if Contador = Selected then begin
                        EnviarMailAsignado(GroupMember."E-Mail", Rec);
                        Rec."Usuario asignado" := GroupMember."User ID";
                        Rec.Modify();
                    end;
                    Contador += 1;
                until GroupMember.Next() = 0;
            end;

            EstadoAnterior := format(Rec.Estado);
            EstadoNuevo := format(Rec.Estado::"En curso");
            Rec.Estado := Rec.Estado::"En curso";
            Rec.Modify();

            HistorialCambioEstado(Rec, EstadoAnterior, EstadoNuevo);
        end;

    end;

    procedure EnviarMailAsignado(VarEmail: Text[100]; VarCabIncidencia: Record Incidencias)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Purchase Proposal Lines";
        URLText: text;
        RecordURL: record Incidencias;
        Recipients: List of [Text];
        Body: Text;
    begin
        RecordURL.GET(VarCabIncidencia."No.");
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';
        Recipients.Add(VarEmail);
        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Se le ha asignado una incidencia </strong></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        EmailMessage.Create(Recipients, STRSUBSTNO('Incidencia %1 asignada a usted: %2', VarCabIncidencia."No.", VarCabIncidencia.Titulo), Body, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    procedure CambiarEstado(VarEstado: Option; CabIncidencia: Record Incidencias)
    var
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Aprobar solución, Rechazar solución';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Escoge una de las opciones:';
        EstadoAnterior: Code[20];
        EstadoNuevo: Code[20];
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";

    begin
        if UpperCase(CompanyName) <> Rec.Planta then
            Error('No se puede realizar acción desde una planta distinta donde se ha creado la incidencia');
        if VarEstado = Rec.Estado::"En curso" then begin

            if UserId = Rec."Usuario asignado" then begin
                IF CONFIRM('Va a cambiar el estado a Pendiente usuario. ¿Confirma que desea continuar?', TRUE) THEN BEGIN
                    EstadoAnterior := format(Rec.Estado);
                    EstadoNuevo := format(Rec.Estado::"Pendiente usuario");
                    Rec.Estado := Rec.Estado::"Pendiente usuario";
                    Rec.Modify();
                    //Enviar mail a usuario alta
                    EnviarMail(1, CabIncidencia);
                    //Generar registro cambio estado
                    HistorialCambioEstado(CabIncidencia, EstadoAnterior, EstadoNuevo);
                end;
            end
            Else
                Error('No puede cambiar el estado si no es el/la usuario/a asignado');

        end;

        if VarEstado = Rec.Estado::"Pendiente usuario" then begin
            ManufSetup.Get();
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, ManufSetup."IT Group");
            GroupMember.SetRange("User ID", UserId);
            if (UserId = Rec."Usuario Alta") or (GroupMember.FindFirst()) then begin
                //DAR LA OPCIÓN DE VOLVER A ESTADO EN CURSO PORQUE SE HA DENEGADO O A VALIDADO
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    IF CONFIRM('Va a cambiar el estado a Validado. ¿Confirma que desea continuar?', TRUE) THEN BEGIN
                        EstadoAnterior := format(Rec.Estado);
                        EstadoNuevo := format(Rec.Estado::Validado);
                        Rec.Estado := Rec.Estado::Validado;
                        Rec.Modify();
                        //Enviar mail a usuario asignado
                        EnviarMail(2, CabIncidencia);
                        //Generar registro cambio estado
                        HistorialCambioEstado(CabIncidencia, EstadoAnterior, EstadoNuevo);
                    end;
                end;
                if Selected = 2 then begin
                    IF CONFIRM('Va a cambiar el estado a En curso. ¿Confirma que desea continuar?', TRUE) THEN BEGIN
                        EstadoAnterior := format(Rec.Estado);
                        EstadoNuevo := format(Rec.Estado::"En curso");
                        Rec.Estado := Rec.Estado::"En curso";
                        Rec.Modify();
                        //Enviar mail a usuario asignado
                        EnviarMail(3, CabIncidencia);
                        //Generar registro cambio estado
                        HistorialCambioEstado(CabIncidencia, EstadoAnterior, EstadoNuevo);
                    end;
                end;
            end
            else begin
                Error('No puede cambiar el estado si no es el/la usuario/a de alta');
            end;
        end;

        if VarEstado = Rec.Estado::Validado then begin
            if UserId = Rec."Usuario asignado" then begin
                IF CONFIRM('Va a cambiar el estado a Cerrado. ¿Confirma que desea continuar?', TRUE) THEN BEGIN
                    EstadoAnterior := format(Rec.Estado);
                    EstadoNuevo := format(Rec.Estado::Cerrado);
                    Rec.Estado := Rec.Estado::Cerrado;
                    Rec.Modify();
                    //Enviar mail a PROS y usuario alta
                    EnviarMail(4, CabIncidencia);
                    //Generar registro cambio estado
                    HistorialCambioEstado(CabIncidencia, EstadoAnterior, EstadoNuevo);
                end;
            end
            else
                Error('No puede cambiar el estado si no es el/la usuario/a asginado');
        end;

    end;

    procedure EnviarMail(TipoCambio: Integer; CabIncidencia: Record Incidencias)
    var

        UserSetup: record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Purchase Proposal Lines";
        URLText: text;
        RecordURL: record Incidencias;
        Recipients: List of [Text];
        ManufSetup: Record "Manufacturing Setup";
        UserSetup2: Record "User Setup";
        GroupMember: Record "User Setup";
        Body: Text;
    begin
        RecordURL.GET(CabIncidencia."No.");
        //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';

        if TipoCambio = 1 then begin
            UserSetup2.Reset();
            UserSetup2.SetRange("User ID", CabIncidencia."Usuario Alta");
            if UserSetup2.FindFirst() then
                Recipients.Add(UserSetup2."E-Mail");
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Grupo IT ha resuelto la incidencia a esperas de su </strong><span style="color:#04D939">VALIDACIÓN</span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients, STRSUBSTNO('Incidencia %1 pendiente de validación: %2', CabIncidencia."No.", CabIncidencia.Titulo), Body, true);
        end;
        if TipoCambio = 2 then begin
            UserSetup2.Reset();
            UserSetup2.SetRange("User ID", CabIncidencia."Usuario asignado");
            if UserSetup2.FindFirst() then
                Recipients.Add(UserSetup2."E-Mail");
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Usuario/a </strong><span style="color:#04D939">' + CabIncidencia."Usuario Alta" + '</span> ha <span style="color:#04D939">VALIDADO</span> la solución de la incidencia</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients, STRSUBSTNO('Incidencia %1 validada: %2', CabIncidencia."No.", CabIncidencia.Titulo), Body, true);
        end;
        if TipoCambio = 3 then begin
            UserSetup2.Reset();
            UserSetup2.SetRange("User ID", CabIncidencia."Usuario asignado");
            if UserSetup2.FindFirst() then
                Recipients.Add(UserSetup2."E-Mail");
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Usuario/a </strong><span style="color:#04D939">' + CabIncidencia."Usuario Alta" + '</span> no ha dado por buena la solución propuesta</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients, STRSUBSTNO('Validación de incidencia %1 denegada: %2', CabIncidencia."No.", CabIncidencia.Titulo), Body, true);
        end;
        if TipoCambio = 4 then begin
            UserSetup2.Reset();
            UserSetup2.SetRange("User ID", CabIncidencia."Usuario Alta");
            if UserSetup2.FindFirst() then
                Recipients.Add(UserSetup2."E-Mail");

            ManufSetup.Get();
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, ManufSetup."IT Group");
            if GroupMember.FindSet() then begin
                repeat
                    Recipients.Add(GroupMember."E-Mail");
                until GroupMember.Next() = 0;
            end;
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Tras la solución del grupo IT y la validación de el/la usuario/a </strong><span style="color:#04D939">' + CabIncidencia."Usuario Alta" + '</span> se procede a <span style="color:#04D939">CERRAR </span>la incidencia</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients, STRSUBSTNO('Incidencia %1 cerrada: %2', CabIncidencia."No.", CabIncidencia.Titulo), Body, true);
        end;

        if TipoCambio = 5 then begin
            UserSetup2.Reset();
            UserSetup2.SetRange("User ID", CabIncidencia."Usuario Alta");
            if UserSetup2.FindFirst() then
                Recipients.Add(UserSetup2."E-Mail");

            ManufSetup.Get();
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, ManufSetup."IT Group");
            if GroupMember.FindSet() then begin
                repeat
                    Recipients.Add(GroupMember."E-Mail");
                until GroupMember.Next() = 0;
            end;
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>Grupo IT ha rechazado la incidencia. Revisa la última línea entrada para ver el motivo de rechazo </strong></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
            EmailMessage.Create(Recipients, STRSUBSTNO('Incidencia %1 rechazada: %2', CabIncidencia."No.", CabIncidencia.Titulo), Body, true);
        end;

        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    procedure HistorialCambioEstado(VarIncidencia: Record Incidencias; VarEstadoAnterior: Code[20]; VarEstadoNuevo: Code[20])
    var
        HistCambios: Record "Cambio Estado Incidencia";
        intMov: Integer;
    begin
        HistCambios.Reset();
        IF HistCambios.FINDLAST THEN
            intMov := HistCambios."No. cambio" + 1
        ELSE
            intMov := 1;

        HistCambios.Init();
        HistCambios."No. incidencia" := VarIncidencia."No.";
        HistCambios.Usuario := UserId;
        HistCambios."Fecha y hora" := CurrentDateTime;
        HistCambios."Estado anterior" := VarEstadoAnterior;
        HistCambios."Estado nuevo" := VarEstadoNuevo;
        HistCambios."No. cambio" := intMov;
        HistCambios.Insert();

    end;

    procedure CambioEstado(NoIncidencia: Code[20])
    var
        HistorialCambios: Page "Lista Cambio Estado Incidencia";
    begin
        HistorialCambios.SetNoIncidencia(NoIncidencia);
        HistorialCambios.Run();
    end;

}

