table 50096 "Incidencias"
{
    Caption = 'Incidencias';
    DataClassification = ToBeClassified;
    //LookupPageId = "Tipo Producto";
    DataPerCompany = false;

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(15; Planta; Code[20])
        {
            Caption = 'Planta';
            DataClassification = ToBeClassified;
        }
        field(20; "Departamento"; Code[20])
        {
            Caption = 'Departamento';
            //OptionMembers = Logística,Comercial,Compras,Almacén,Producción,QA,QC,Medioambiente,Administración;
        }
        field(30; "Usuario Alta"; Code[20])
        {
            Caption = 'Creado por';
            DataClassification = ToBeClassified;
        }
        field(40; "Fecha y hora entrada"; DateTime)
        {
            Caption = 'Fecha entrada';
            DataClassification = ToBeClassified;
        }
        field(50; "Titulo"; Text[250])
        {
            Caption = 'Título';
            DataClassification = ToBeClassified;
        }
        field(60; "Prioridad"; Option)
        {
            Caption = 'Prioridad';
            OptionMembers = BAJA,MEDIA,ALTA;
        }
        field(70; "Categoría"; Text[2048])
        {
            Caption = 'Categoría';
            DataClassification = ToBeClassified;
        }
        field(75; "Subcategoría"; Text[2048])
        {
            Caption = 'Subcategoría';
            DataClassification = ToBeClassified;
        }
        field(80; "Estado"; Option)
        {
            Caption = 'Estado';
            OptionMembers = Nuevo,"En curso","Pendiente usuario",Validado,Cerrado;
        }
        field(90; "Usuario asignado"; Code[50])
        {
            Caption = 'Asignado a';
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "No.")
        {
        }

    }

    var
        GLSetup: Record "General Ledger Setup";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
        NoSeries: record "No. Series";


    trigger OnInsert();
    var
        Incidencia: Record Incidencias;
    BEGIN
        IF "No." = '' THEN BEGIN
            if Incidencia.FindLast() then begin
                "No." := IncStr(Incidencia."No.");
            end;
        END;
        InitRecord;
    END;


    local procedure InitRecord()
    var
        GroupMember: Record "User Setup";
    begin
        "Usuario Alta" := UserId;
        "Fecha y hora entrada" := CurrentDateTime;
        Planta := CompanyName;
        GroupMember.Reset();
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            Departamento := GroupMember.Departamento;
    end;
}