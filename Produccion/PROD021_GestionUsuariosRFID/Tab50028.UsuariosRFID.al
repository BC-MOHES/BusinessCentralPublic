/// <summary>
/// Table Usuarios RFID (ID 50028).
/// </summary>
table 50028 "Usuarios RFID"
{
    Caption = 'Usuarios RFID';
    DataClassification = ToBeClassified;
    DataPerCompany = False;

    fields
    {
        field(10; "Identification Code"; Code[30])
        {
            Caption = 'Identification Code';
            DataClassification = ToBeClassified;
        }
        field(20; "User"; Guid)
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
            TableRelation = User;
        }
        field(25; "Windows Name"; Code[50])
        {
            Caption = 'Windows ID';
            CalcFormula = Lookup(User."User Name" WHERE("User Security ID" = FIELD(User)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "User Name"; Text[50])
        {
            Caption = 'User Name';
            DataClassification = ToBeClassified;
        }
        field(40; "Full Name"; Text[80])
        {
            Caption = 'Full Name';
            DataClassification = ToBeClassified;
        }
        field(50; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(60; "Modification Date"; Date)
        {
            Caption = 'Modification Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70; Company; Text[30])
        {
            Caption = 'Company Name';
            DataClassification = ToBeClassified;
            TableRelation = Company;
        }
        field(80; "Other Company"; Text[30])
        {
            Caption = 'Other Company';
            DataClassification = ToBeClassified;
        }
        field(90; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Enabled,Disabled';
            OptionMembers = Enabled,Disabled;
            DataClassification = ToBeClassified;
        }
        field(100; "User Group"; Code[20])
        {
            Caption = 'User Group';
            NotBlank = true;
            TableRelation = "User Group MOEHS";
            DataClassification = ToBeClassified;
        }
        field(110; "User Group Name"; Text[50])
        {
            CalcFormula = Lookup("User Group MOEHS"."Departamento" WHERE(Code = FIELD("User Group")));
            Caption = 'User Group Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Production Validation"; Boolean)
        {
            Caption = 'Production Validation';
            DataClassification = ToBeClassified;
        }
        field(130; "User Level"; Option)
        {
            Caption = 'User Level';
            OptionCaption = '1,2,3';
            OptionMembers = "1","2","3";
            DataClassification = ToBeClassified;
        }
        field(140; "Apto/a Limpieza"; Boolean)
        {
            Caption = 'Suitable Cleaning';
            DataClassification = ToBeClassified;
        }
        field(150; "Apto/a Validar Limpieza"; Boolean)
        {
            Caption = 'Suitable Cleaning Validation';
            DataClassification = ToBeClassified;
        }
        //-->INTERNA007
        field(160; "Apto/a Estructuras Producción"; Boolean)
        {
            Caption = 'Suitable Production Structure';
            DataClassification = ToBeClassified;
        }
        field(170; "Apto/a Entrada Horas"; Boolean)
        {
            Caption = 'Suitable Time Entry';
            DataClassification = ToBeClassified;
        }
        field(180; "Apto/a Cambio Calendario"; Boolean)
        {
            Caption = 'Suitable Calendar Change';
            DataClassification = ToBeClassified;
        }
        //<--INTERNA007
        field(190; "Apto/a Reimprimir Etiquetas"; Boolean)
        {
            Caption = 'Suitable Reprint Labels';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Identification Code")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        "Creation Date" := Today;
    end;

    trigger OnModify()
    begin
        "Modification Date" := Today;
    end;
}
