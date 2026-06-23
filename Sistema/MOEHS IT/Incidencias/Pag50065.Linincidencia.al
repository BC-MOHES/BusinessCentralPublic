/// <summary>
/// Page Lin. Propuestas Compra (ID 50164).
/// </summary>
page 50065 "Lin. incidencia"

{

    Caption = 'Lin. incidencia';
    PageType = ListPart;
    SourceTable = "Líneas incidencia";
    AutoSplitKey = true;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(No; rec."No.")
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Nº línea"; rec."No. línea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Fecha"; Rec.Fecha)
                {

                    ApplicationArea = All;
                    Editable = false;

                }
                field(Usuario; Rec.Usuario)
                {

                    ApplicationArea = All;
                    editable = false;

                }
                field("Comentario"; Rec.Comentario)
                {

                    ApplicationArea = All;
                    MultiLine = true;


                }
                field(Image; Rec.Image)
                {
                    ApplicationArea = All;
                }

            }


        }

    }
    //ACCIONES(BOTONES)

    // actions
    // {
    //     area(Processing)
    //     {
    //         action("Añadir imagen")
    //         {
    //             ApplicationArea = All;
    //             Promoted = true;
    //             PromotedOnly = true;
    //             PromotedCategory = Process;
    //             PromotedIsBig = true;
    //             Image = Add;

    //             trigger OnAction()
    //             begin
    //                 ImportFromDevice();
    //             end;

    //         }
    //         action("Eliminar imagen")
    //         {
    //             ApplicationArea = All;
    //             Promoted = true;
    //             PromotedOnly = true;
    //             PromotedCategory = Process;
    //             PromotedIsBig = true;
    //             Image = Delete;

    //             trigger OnAction()
    //             begin
    //                 DeleteItemPicture();
    //             end;

    //         }

    //         action("Historial cambio estados")
    //         {
    //             ApplicationArea = All;
    //             Promoted = true;
    //             PromotedOnly = true;
    //             PromotedCategory = Process;
    //             PromotedIsBig = true;
    //             Image = Status;

    //             trigger OnAction()
    //             begin
    //                 CambioEstado(Rec."No.");
    //             end;
    //         }

    //     }
    // }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        LinIncidencia: Record "Líneas Incidencia";
        CabIncidencia: Record Incidencias;
        UserSetup: Record "User Setup";
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        PurchaseProposalLines: record "Purchase Proposal Lines";
        URLText: text;
    begin
        LinIncidencia.SetRange("No.", Rec."No.");
        if LinIncidencia.Count = 0 then begin
            //ENVIAR MAIL A PROS
            EnviarMailPROS();
        end;

        CabIncidencia.SetRange("No.", Rec."No.");
        if CabIncidencia.FindFirst() then begin
            if CabIncidencia.Estado = CabIncidencia.Estado::"En curso" then begin
                //Enviar mail según usuario
                if UserId = CabIncidencia."Usuario Alta" then begin
                    EnviarMail(CabIncidencia."Usuario asignado", CabIncidencia);
                end
                else begin
                    EnviarMail(CabIncidencia."Usuario Alta", CabIncidencia);
                end;
            end;
        end;

    end;

    var
        OverrideImageQst: TextConst ENU = 'The existing picture will be replaced. Do you want to continue?', ESP = 'La imagen existente será reemplazada. ¿Quieres continuar?';
        DeleteImageQst: TextConst ENU = 'Are you sure you want to delete the picture?', ESP = '¿Estás seguro/a de que quieres eliminar la imagen?';
        SelectPictureTxt: TextConst ENU = 'Select a picture to upload', ESP = 'Seleccione una imagen para cargar';
        DeleteExportEnabled: Boolean;
        HideActions: Boolean;
        MustSpecifyDescriptionErr: TextConst ENU = 'You must add a comment to the line before you can import an image.', ESP = 'Debe agregar un comentario a la línea antes de poder importar una imagen.';

    procedure ImportFromDevice()
    var
        FileManagement: Codeunit "File Management";
        FileName: Text;
        ClientFileName: Text;
        InStr: InStream;
    begin
        Rec.Find();
        Rec.TestField("No.");
        Rec.TestField("No. línea");

        if Rec.Comentario = '' then
            Error(MustSpecifyDescriptionErr);

        if Rec.Image.Count > 0 then
            if not Confirm(OverrideImageQst) then
                Error('');

        ClientFileName := '';
        UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, InStr);
        if ClientFileName <> '' then
            FileName := FileManagement.GetFileName(ClientFileName);
        //FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
        if FileName = '' then
            Error('');

        Clear(Rec.Image);
        Rec.Image.ImportStream(InStr, FileName);
        //Picture.ImportFile(FileName, ClientFileName);
        Rec.Modify(true);
    end;

    procedure DeleteItemPicture()
    begin
        Rec.TestField("No.");
        Rec.TestField("No. línea");

        if not Confirm(DeleteImageQst) then
            exit;

        Clear(Rec.Image);
        Rec.Modify(true);
    end;

    procedure EnviarMail(VarUserName: Code[50]; CabIncidencia: Record Incidencias)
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
        Body: Text;
    begin
        RecordURL.GET(CabIncidencia."No.");
        //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';
        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';

        UserSetup2.Reset();
        UserSetup2.SetRange("User ID", VarUserName);
        if UserSetup2.FindFirst() then
            Recipients.Add(UserSetup2."E-Mail");

        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>El/La usuario/a </strong><span style="color:#04D939">' + VarUserName + '</span> ha generado una <span style="color:#04D939">NUEVA ACTUALIZACIÓN </span></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
        EmailMessage.Create(Recipients, STRSUBSTNO('Nueva actualización incidencia: %1', CabIncidencia.Titulo), Body, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    procedure EnviarMailPROS()
    var
        CabIncidencia: Record Incidencias;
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
        CabIncidencia.Reset();
        CabIncidencia.SetRange("No.", Rec."No.");
        if CabIncidencia.FindFirst() then begin

            //enviar correo al usuario
            RecordURL.GET(CabIncidencia."No.");
            //URLText := '<a href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';

            ManufSetup.Get();
            GroupMember.Reset();
            GroupMember.SetRange(Departamento, ManufSetup."IT Group");
            if GroupMember.FindSet() then begin
                repeat
                    Recipients.Add(GroupMember."E-Mail");
                until GroupMember.Next() = 0;
            end;

            URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 50060, RecordURL) + '">' + 'Pulsar para Abrir Incidencia</a>';
            Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>El usuario/a </strong><span style="color:#04D939">' + CabIncidencia."Usuario Alta" + '</span> ha generado una nueva incidencia</h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';

            EmailMessage.Create(Recipients, STRSUBSTNO('Nueva incidencia: %1', CabIncidencia.Titulo), Body, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
        end;
    end;

    procedure CambioEstado(NoIncidencia: Code[20])
    var
        HistorialCambios: Page "Lista Cambio Estado Incidencia";
    begin
        HistorialCambios.SetNoIncidencia(NoIncidencia);
        HistorialCambios.Run();
    end;

}
