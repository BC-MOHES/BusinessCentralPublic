/// <summary>
/// Page Cleaning Rooms (ID 50023).
/// </summary>
page 50023 "Cleaning Rooms"
{
    Caption = 'Cleaning Rooms';
    PageType = ListPlus;
    SourceTable = "Registro limpieza";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(NMov; Rec.NMov)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Fecha := WorkDate();
                        Hora := Time;
                    end;
                }
                field(Fecha; Rec.Fecha)
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Sala; Rec.Sala)
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field(Producto; Rec.Producto)
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Descripción producto"; "Descripción producto")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("RFID User"; Rec."RFID User")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(UserID; Rec.UserID)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lote Producto Limpieza"; "Lote Producto Limpieza")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }

                field(Empresa; Rec.Empresa)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Estado; Rec.Estado)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Comments")
            {
                field(Lotes; Lotes)
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field(Observaciones; Rec.Observaciones)
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
            }
            group("Checks")
            {
                field(Suelo; Rec."Suelo New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field(Cristales; Rec."Cristales New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Zona pesajes"; Rec."Zona pesajes New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Superficies Horizontales"; Rec."Superficies Horizontales New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Paredes y Techos"; Rec."Paredes y Techos New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Filtro Extracción"; Rec."Filtro Extracción New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                    Visible = false;
                }
                field("Tubo Extracción"; Rec."Tubo Extracción New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }
                field("Mesa de utensilios"; Rec."Mesa de utensilios New")
                {
                    ApplicationArea = All;
                    Editable = CamposEditables;
                }


            }
            group("Firmas")
            {
                field(FirmaLimpiador; Rec.FirmaLimpiador)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(FirmaValidador; Rec.FirmaValidador)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Limpiar Producto")
            {
                ApplicationArea = All;
                Caption = 'Clean Item';
                Image = ClearLog;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Producto := '';
                    Rec."Descripción producto" := '';
                    Rec.Modify();
                end;
            }
            action("Take Singature Cleaner")
            {
                ApplicationArea = All;
                Caption = 'Take Singature Cleaner';
                Image = Comment;
                Visible = VisibleLimpiador;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Cleaner Pad";
                    ImagenesyTexto: Record "Registro limpieza";
                    Outstream: OutStream;
                    Instream: InStream;
                    RecSala: Record Salas;
                    AuxBool: Boolean;
                    Text001: Label 'You must identify yourself as a valid user to sign';
                    Text002: Label 'At least one of the cleaning checks must be checked';
                    Text003: Label 'The Cleaning Product Batch field must be filled in to continue.';
                    Text004: Label 'Room not selected';
                    Text005: Label 'At least one check must be marked ‘YES’.';
                    Text006: Label 'The Product Batch field must be filled in to continue.';
                    BoolNO: Boolean;
                begin
                    if Rec.UserID = '' then
                        Error(Text001);
                    // //VALIDAR QUE AL MENOS UN CHECK ESTÁ MARCADO
                    // if "Suelo New" or "Cristales New" or "Zona pesajes New" or "Superficies Horizontales New" or "Paredes y Techos New" or "Filtro Extracción New" or "Tubo Extracción New" or "Mesa de utensilios New" then
                    //     AuxBool := true
                    // else
                    //     Error(Text002);

                    if Sala = '' then
                        Error(Text004);

                    if "Lote Producto Limpieza" = '' then
                        Error(Text003);
                    if Lotes = '' then
                        Error(Text006);

                    //CONTROL SI TODOS LOS CHECKS ESTÁN A N/A O NO
                    if "Suelo New" = "Suelo New"::SI then
                        BoolNO := true;
                    if "Superficies Horizontales New" = "Superficies Horizontales New"::SI then
                        BoolNO := true;
                    if "Tubo Extracción New" = "Tubo Extracción New"::SI then
                        BoolNO := true;
                    if "Filtro Extracción New" = "Filtro Extracción New"::SI then
                        BoolNO := true;
                    if "Paredes y Techos New" = "Paredes y Techos New"::SI then
                        BoolNO := true;
                    if "Cristales New" = "Cristales New"::SI then
                        BoolNO := true;
                    if "Zona pesajes New" = "Zona pesajes New"::SI then
                        BoolNO := true;
                    if "Mesa de utensilios New" = "Mesa de utensilios New"::SI then
                        BoolNO := true;

                    if BoolNO = false then
                        Error(Text005);

                    Clear(SignaturePad);
                    SignaturePad.SetNMov(Rec.NMov, 'sign_limp');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec.NMov) then begin
                        ImagenesyTexto.CalcFields(FirmaLimpiador);
                        if ImagenesyTexto.FirmaLimpiador.HasValue() then begin
                            ImagenesyTexto.FirmaLimpiador.CreateInStream(Instream);
                            Rec.FirmaLimpiador.CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            //Rec.Modify();
                        end;
                    end;

                    //CAMBIAR ESTADO SALA
                    RecSala.SetRange(Sala, Sala);
                    RecSala.SetRange(Empresa, Empresa);
                    if RecSala.FindFirst() then begin
                        RecSala.Estado := RecSala.Estado::"In Process";
                        //FUNCIONALIDAD ACTUALIZAR ELEMENTOS EN LA TABLA SALAS (LIMPIEZAS PERIÓDICAS)
                        if Rec."Suelo New" = Rec."Suelo New"::SI then begin
                            RecSala."Ult Fecha Suelo" := Today;
                        end;

                        if Rec."Cristales New" = Rec."Cristales New"::SI then begin
                            RecSala."Ult Fecha Cristales" := Today;
                        end;

                        if Rec."Zona pesajes New" = Rec."Zona pesajes New"::SI then begin
                            RecSala."Ult Fecha Zona Pesajes" := Today;
                        end;

                        if Rec."Superficies Horizontales New" = Rec."Superficies Horizontales New"::SI then begin
                            RecSala."Ult Fecha Superficies Horiz" := Today;
                        end;

                        if Rec."Paredes y Techos New" = Rec."Paredes y Techos New"::SI then begin
                            RecSala."Ult Fecha Parades y Techos" := Today;
                        end;

                        if Rec."Tubo Extracción New" = Rec."Tubo Extracción New"::SI then begin
                            RecSala."Ult Fecha Tubo Extraccion" := Today;
                        end;

                        if Rec."Mesa de utensilios New" = Rec."Mesa de utensilios New"::SI then begin
                            RecSala."Ult Fecha Mesa de Utensilios" := Today;

                            //AÑADIR FUNCIONALIDAD DE ETIQUETA DE HERRAMIENTA DE LIMPIEZA
                            // PrintCleaningLabel();
                        end;

                        RecSala.Modify();
                        Estado := RecSala.Estado;
                    end;

                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take Signature Validator")
            {
                ApplicationArea = All;
                Caption = 'Take Signature Validator';
                Image = Comment;
                Visible = VisibleValidador;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Cleaner Pad";
                    ImagenesyTexto: Record "Registro limpieza";
                    Outstream: OutStream;
                    Instream: InStream;
                    UserRFID: Record "Usuarios RFID";
                    Text001: Label 'You are not a suitable user to validate the cleaning record';
                    Text002: Label 'You are not a RFID user';
                    Salas: Record Salas;
                    RegistroLimpieza: Record "Registro limpieza";

                    UsuarioRFID: Record "Usuarios RFID";
                    IntroducirRFID: Page "Introducir RFID";
                    UserSetup: Record "User Setup";
                    Text003_RFID: Label 'You are not authorized to cleaning rooms';
                    Text004_RFID: Label 'Welcome %1';
                    UsuarioServicio: Boolean;
                    ScannerPage: Page "RFID Scanner";
                    Selected: Integer;
                    Text000: Label 'Scan with camera, RFID scanner';
                    Text001_RFID: Label 'You selected option %1.';
                    Text002_RFID: Label 'Choose one of the options:';
                    NombreUsuario: Text;
                    RFID: Code[30];
                    Options: Text[80];
                    Text003: Label 'You must validate yourself as a user';
                    Text004: Label 'The validator signature has already been made';
                    Text005: Label 'The same user who performed the cleaning cannot validate the cleaning';
                begin

                    //-->INC0000123
                    if UserSetup.GET(UserId()) then begin
                        if UserSetup."Usuario de Limpieza Salas" then begin
                            //ENTRADA A TRAVÉS DE RFID
                            Options := Text000;
                            Selected := Dialog.StrMenu(Options, 1, Text002_RFID);
                            if Selected = 1 then begin

                                if ScannerPage.RunModal() = Action::OK then begin
                                    UsuarioServicio := ScannerPage.UsuarioServicio();
                                    NombreUsuario := ScannerPage.GetUsuario();
                                    RFID := ScannerPage.GetRFID();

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
                                        RFID := UsuarioRFID."Identification Code"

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
                    //<--INC0000123
                    if Rec.FirmaValidador.HasValue then
                        Error(Text004);

                    if RFID = Rec."RFID User" then
                        Error(Text005);

                    UserRFID.SetRange("Identification Code", RFID);
                    if UserRFID.FindFirst() then begin
                        if not UserRFID."Apto/a Validar Limpieza" then
                            Error(Text001);
                    end
                    Else
                        Error(Text002);

                    Clear(SignaturePad);
                    SignaturePad.SetNMov(Rec.NMov, 'sign_val');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec.NMov) then begin
                        ImagenesyTexto.CalcFields(FirmaValidador);
                        if ImagenesyTexto.FirmaValidador.HasValue() then begin
                            ImagenesyTexto.FirmaValidador.CreateInStream(Instream);
                            Rec.FirmaValidador.CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            //Rec.Modify();
                            Salas.SetRange(Sala, Rec.Sala);
                            Salas.SetRange(Empresa, Rec.Empresa);
                            if Salas.FindFirst() then begin
                                Salas.Estado := Salas.Estado::Available;
                                Salas.Modify();
                            end;

                            //CREAR NUEVO REGISTRO DE LIMPIEZA
                            RegistroLimpieza.Init();
                            RegistroLimpieza.Estado := RegistroLimpieza.Estado::Available;
                            RegistroLimpieza."Cristales New" := Rec."Cristales New";
                            RegistroLimpieza.Empresa := Rec.Empresa;
                            RegistroLimpieza.Fecha := Today;
                            RegistroLimpieza."Filtro Extracción New" := Rec."Filtro Extracción New";
                            RegistroLimpieza.FirmaLimpiador := Rec.FirmaLimpiador;
                            RegistroLimpieza.FirmaValidador := Rec.FirmaValidador;
                            RegistroLimpieza.Hora := Time;
                            RegistroLimpieza."Mesa de utensilios New" := Rec."Mesa de utensilios New";
                            RegistroLimpieza.Observaciones := Rec.Observaciones;
                            RegistroLimpieza."Paredes y Techos New" := Rec."Paredes y Techos New";
                            RegistroLimpieza.Validate(Producto, Rec.Producto);
                            RegistroLimpieza."RFID User" := Rec."RFID User";
                            RegistroLimpieza.Sala := Rec.Sala;
                            RegistroLimpieza."Lote Producto Limpieza" := Rec."Lote Producto Limpieza";
                            RegistroLimpieza."Suelo New" := Rec."Suelo New";
                            RegistroLimpieza."Superficies Horizontales New" := Rec."Superficies Horizontales New";
                            RegistroLimpieza."Tubo Extracción New" := Rec."Tubo Extracción New";
                            RegistroLimpieza.UserID := Rec.UserID;
                            RegistroLimpieza."Zona pesajes New" := Rec."Zona pesajes New";
                            RegistroLimpieza.Lotes := Rec.Lotes;
                            RegistroLimpieza.Insert();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA


                end;
            }
            action("Reprint Cleaning Label")
            {
                ApplicationArea = All;
                Caption = 'Reprint Cleaning Label';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                begin
                    //LLAMADA A LA FUNCIÓN QUE DETECTA SI HAY ETIQUETA GENERADA DE LIMPIEZA DE HERRAMIENTA
                    CheckCleaningLabel(Rec.NMov);
                end;
            }

        }
    }

    var
        VisibleValidador: Boolean;
        VisibleLimpiador: Boolean;
        CamposEditables: Boolean;

    trigger OnOpenPage()
    begin
        VisibleLimpiador := true;
        VisibleValidador := false;
        Fecha := WorkDate();
        Hora := Time;
        CamposEditables := true;
    end;

    trigger OnAfterGetRecord()
    begin
        VisibleLimpiador := true;
        VisibleValidador := false;
        CamposEditables := true;
        if Rec.FirmaLimpiador.HasValue() then begin
            VisibleValidador := true;
            VisibleLimpiador := false;
        end;
        if Rec.FirmaValidador.HasValue then begin
            CamposEditables := false;
        end;
    end;

    trigger OnInit()
    begin
        Fecha := WorkDate();
        Hora := Time;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        Company: Record "Company Information";
    begin
        Fecha := WorkDate();
        Hora := Time;
        // UserID := UserId;
    end;

    procedure PrintCleaningLabel()
    var
        recImpresionEtiquetas: Record "Impresion etiquetas";
        contador: Integer;
        LabelFormat: Record "Label Format";
        Text001: Label 'The printer to be used for printing the label has not been specified';
        Text002: Label 'The tool cleaning label has been generated';
    begin
        //GENERACIÓN DE LA ETIQUETA DE LIMPIEZA DE HERRAMIENTA
        recImpresionEtiquetas.RESET;
        IF recImpresionEtiquetas.FINDLAST THEN
            contador := recImpresionEtiquetas."No. impresion" + 1
        ELSE
            contador := 1;

        recImpresionEtiquetas.INIT;
        recImpresionEtiquetas."No. impresion" := contador;

        //ESTABLECEMOS LA IMPRESORA DEFINIDA EN LA TABLA LABEL FORMAT
        LabelFormat.Reset();
        if LabelFormat.Get('LIMPIEZA_HERRAMIENTA') then begin
            recImpresionEtiquetas.Formato := 'LIMPIEZA_HERRAMIENTA';
            recImpresionEtiquetas.Printer := LabelFormat.Printer;
        end
        else begin
            Error(Text001);
        end;
        recImpresionEtiquetas."User ID" := rec.UserID;
        recImpresionEtiquetas.Fecha := Today;
        recImpresionEtiquetas.TextEtiqueta := format(Rec.NMov);

        //LLAMADA A LA FUNCIÓN QUE HACE EL CÁLCULO DE LA FECHA DE RETEST
        recImpresionEtiquetas."Retest Date" := CalculationRetestDate(Today);
        recImpresionEtiquetas.INSERT;

        Message(Text002);
    end;

    procedure CalculationRetestDate(RecCleaningDate: Date): Date
    var
        RecSala: Record Salas;
        RecRetestDate: Date;
        RecRetestDateText: Text;
    begin
        //CÁLCULO DE LA FECHA DE RETEST SUMÁNDOLE A LA CANTIDAD PASADA COMO PARÁMETRO LOS DÍAS DEL CAMPO DE FRECUENCIA DE LIMPIEZA DE UTENSILIOS
        RecSala.SetRange(Sala, Sala);
        RecSala.SetRange(Empresa, Empresa);
        if RecSala.FindFirst() then begin
            RecRetestDateText := '<+' + format(RecSala."Frec Mesa de Utensilios") + 'D>';
            RecRetestDate := CalcDate(RecRetestDateText, RecCleaningDate);
            exit(RecRetestDate);
        end;
    end;

    procedure CheckCleaningLabel(RecNMov: Integer)
    var
        recImpresionEtiquetas: Record "Impresion etiquetas";
        Text001: Label 'Would you like to reprint the tool cleaning label?';
        Text002: Label 'The tool cleaning label has been reprinted';
    begin
        //COMPROBACIÓN DE LA ETIQUETA DE LIMPIEZA DE SALAS IGUALANDO EL CAMPO TEXTETIQUETA DE LA TABLA IMPRESION ETIQUETAS CON EL NÚMERO ÚNICA DEL REGISTRO DE LIMPIEZA DE SALA
        recImpresionEtiquetas.Reset();
        recImpresionEtiquetas.SetRange(Formato, 'LIMPIEZA_HERRAMIENTA');
        recImpresionEtiquetas.SetRange(TextEtiqueta, format(RecNMov));
        if recImpresionEtiquetas.FindFirst() then begin
            IF CONFIRM(Text001, TRUE) then begin
                recImpresionEtiquetas.Impresa := false;
                recImpresionEtiquetas.Modify();
                Message(Text002);
            end;
        end;
    end;
}
