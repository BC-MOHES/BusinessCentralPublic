/// <summary>
/// Table Registro limpieza (ID 50074).
/// </summary>
table 50074 "Registro limpieza"
{
    // 232 17.12.20 VCC: Creación tabla.

    // DataPerCompany = false;

    fields
    {
        field(1; NMov; Integer)
        {
            AutoIncrement = true;

            trigger OnValidate()
            begin
                Rec.Fecha := WorkDate();
                Rec.Hora := Time;
                Rec.Modify();
            end;
        }
        field(2; UserID; Code[50])
        {
            Caption = 'User ID';
        }
        field(3; Fecha; Date)
        {
            Caption = 'Date';
        }
        field(4; Hora; Time)
        {
            Caption = 'Hour';
        }
        field(5; Producto; Code[20])
        {
            TableRelation = Item;
            Caption = 'Item';
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                Item.Reset();
                if Producto <> '' then begin
                    Item.get(Producto);
                    "Descripción producto" := Item.Description;
                end
                else
                    "Descripción producto" := '';
            end;
        }
        field(6; Observaciones; Text[250])
        {
            Caption = 'Observations';
        }
        field(7; Sala; Code[20])
        {
            TableRelation = Salas where(Empresa = field(Empresa));
            Caption = 'Room';
            trigger OnValidate()
            var
                Salas: Record Salas;
                Text001: Label 'Cannot start cleanup of room %1 as it is in process';
                RegistroLimpieza: Record "Registro limpieza";
            begin
                Salas.SetRange(Sala, Sala);
                Salas.SetRange(Empresa, Empresa);
                if Salas.FindFirst() then begin
                    if Salas.Estado <> Salas.Estado::"Not Available" then begin
                        if Salas.Estado <> Salas.Estado::Available then
                            Error(Text001, Sala);
                    end;
                    Estado := Salas.Estado;
                    Producto := Salas."Último producto";
                    "Descripción producto" := Salas."Último producto descripción";


                    Salas.Estado := Salas.Estado::"In Process";
                    Salas.Modify();

                end;

            end;
        }
        field(8; Estado; Option)
        {
            OptionCaption = 'Not Available,In Process,Available';
            OptionMembers = "Not Available","In Process",Available;
            Caption = 'Status';
        }
        field(9; Empresa; Text[30])
        {
            Caption = 'Company';
        }
        field(10; FirmaLimpiador; BLOB)
        {
            SubType = Bitmap;
            Caption = 'Cleaner Signature';
        }
        field(11; FirmaValidador; BLOB)
        {
            SubType = Bitmap;
            Caption = 'Validator Signature';
        }
        field(12; Suelo; Boolean)
        {
            Caption = 'Floor';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(13; "Superficies Horizontales"; Boolean)
        {
            Caption = 'Horizontal Surfaces';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(14; "Tubo Extracción"; Boolean)
        {
            Caption = '1st elbow extraction tube';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(15; "Filtro Extracción"; Boolean)
        {
            Caption = 'Filter Extraction';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(16; "Paredes y Techos"; Boolean)
        {
            Caption = 'Walls and Ceilings';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(17; Cristales; Boolean)
        {
            Caption = 'Crystals';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(18; "Zona pesajes"; Boolean)
        {
            Caption = 'Weighing area';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(19; "Mesa de utensilios"; Boolean)
        {
            Caption = 'Utensils';
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de Boolean a Option';
        }
        field(20; "RFID User"; Code[20])
        {
            trigger OnValidate()
            var
                UserRFID: Record "Usuarios RFID";
                Text001: Label 'You are not registered as an RFID user';
                Text002: Label 'You are not suitable to clean rooms';
            begin
                UserRFID.Reset();
                if UserRFID.Get("RFID User") then begin
                    if not UserRFID."Apto/a Limpieza" then
                        Error(Text002);

                    UserID := UserRFID."User Name";
                end;
            end;
        }
        field(21; "Descripción producto"; Text[100])
        {
            Caption = 'Item Description';

        }
        field(22; "Lote Producto Limpieza"; Text[50])
        {
            Caption = 'Cleaning Product Lot';
        }

        //NUEVOS CAMPOS --> LOTES Y CAMBIO DE TIPO DE VARIABLE DE CHECKS DE BOOLEANO A OPTION N/A, SI, NO
        field(23; "Lotes"; Code[500])
        {
            Caption = 'Lots';
        }

        field(24; "Suelo New"; Option)
        {
            Caption = 'Suelo';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(25; "Superficies Horizontales New"; Option)
        {
            Caption = 'Superficies Horizontales';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(26; "Tubo Extracción New"; Option)
        {
            Caption = 'Tubo Extracción';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(27; "Filtro Extracción New"; Option)
        {
            Caption = 'Filter Extraction';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(28; "Paredes y Techos New"; Option)
        {
            Caption = 'Paredes y Techos';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(29; "Cristales New"; Option)
        {
            Caption = 'Cristales';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(30; "Zona pesajes New"; Option)
        {
            Caption = 'Zona pesajes';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
        field(31; "Mesa de utensilios New"; Option)
        {
            Caption = 'Utensilios';
            OptionMembers = "N/A","SI","NO";
            OptionCaption = 'N/A, YES, NO';
        }
    }

    keys
    {
        key(Key1; NMov)
        {
        }
        key(Key2; Sala, Empresa, "Fecha", "Hora")
        {
        }
    }

    fieldgroups
    {
    }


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
        RFID: Code[30];
        Text003: Label 'You must validate yourself as a user';
    BEGIN
        Empresa := CompanyName;
        //-->INC0000095
        if UserSetup.GET(UserId()) then begin
            if UserSetup."Usuario de Limpieza Salas" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin

                    if ScannerPage.RunModal() = Action::OK then begin
                        UsuarioServicio := ScannerPage.UsuarioServicio();
                        NombreUsuario := ScannerPage.GetUsuario();
                        RFID := ScannerPage.GetRFID();

                    end;
                    if UsuarioServicio = false then begin
                        Error(Text003);
                    end;
                    if not UsuarioRFID.Get(RFID) then
                        Error(Text003_RFID);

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
        InitRecord(UsuarioServicio, RFID, UsuarioRFID."Identification Code");
    end;

    trigger OnDelete()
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
        RFID: Code[30];
        Text003: Label 'You must validate yourself as a user';
        VarRFID: Record "Usuarios RFID";
        Text004: Label 'You do not have permission to delete';
        Text005: Label 'You cannot delete a record that has already been validated';
    begin
        if Rec.FirmaValidador.HasValue then
            Error(Text005);

        //REVISAR SI TIENE PERMISOS O NO PARA PODER ELIMINAR
        Empresa := CompanyName;
        //-->INC0000095
        if UserSetup.GET(UserId()) then begin
            if UserSetup."Usuario de Limpieza Salas" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin

                    if ScannerPage.RunModal() = Action::OK then begin
                        UsuarioServicio := ScannerPage.UsuarioServicio();
                        NombreUsuario := ScannerPage.GetUsuario();
                        RFID := ScannerPage.GetRFID();

                    end;
                    if UsuarioServicio = false then begin
                        Error(Text003);
                    end;
                    if not UsuarioRFID.Get(RFID) then
                        Error(Text003_RFID);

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

        //COMPROBAR SI ES APTO/A
        VarRFID.Reset();
        if VarRFID.get(UsuarioRFID."Identification Code") then begin
            if not VarRFID."Apto/a Validar Limpieza" then
                Error(Text004);
        end;
    end;

    local procedure InitRecord(UsuarioServicio: Boolean; Var_RFID: Code[30]; Var_RFID_2: Code[30])
    var
        InventoryOverviewRec2: Record "Inventory Overview";
        InventoryOverviewRec3: Record "Inventory Overview";
        Muestreo2: Page "Muestreo 2";
        intMuestras: Integer;
        rec6505: Record 6505;
        Item: Record Item;
        Salas: Record Salas;
        ManufacturingSetup: Record "Manufacturing Setup";
        TextOptions: Text;
        MyInteger: Integer;
        MyInteger2: Integer;
        SalasCount: Integer;
        Options: Text[500];
        Selected: Integer;
        Text002: Label 'Choose the Room to do the sampling:';
        Text003: Label 'Room not available for sampling';
        Text004: Label 'Room not selected';
        SalaEncontrada: Boolean;
        SalaSeleccionada: Record Salas;
    begin

        if UsuarioServicio then
            Validate("RFID User", Var_RFID)
        else begin
            Validate("RFID User", Var_RFID_2);
        end;

        //SELECCIONAR SALA
        MyInteger2 := 1;
        Salas.Reset();
        if Salas.FindSet() then begin
            SalasCount := Salas.Count;
            repeat
                if MyInteger2 = SalasCount then
                    TextOptions := TextOptions + Salas.Sala + ' - ' + Salas."Descripción"
                else
                    TextOptions := TextOptions + Salas.Sala + ' - ' + Salas."Descripción" + ', ';
                MyInteger2 += 1;
            until Salas.Next() = 0;
        end;

        MyInteger := 1;
        Options := TextOptions;
        Selected := Dialog.StrMenu(Options, MyInteger, Text002);

        if Selected <> 0 then begin
            //COMPROBAR SI ESTÁ DISPONIBLE
            Salas.Reset();
            MyInteger2 := 1;
            if Salas.FindSet() then begin
                repeat
                    if Selected = MyInteger2 then begin
                        SalaEncontrada := true;
                        SalaSeleccionada := Salas;
                        Validate(Sala, Salas.Sala);
                    end;
                    MyInteger2 += 1;
                until Salas.Next() = 0;
            end;
        end
        else begin
            Error(Text004);
        end;

    end;


}

