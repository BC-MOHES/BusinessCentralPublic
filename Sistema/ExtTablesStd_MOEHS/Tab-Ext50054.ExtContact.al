tableextension 50054 "ExtContact" extends Contact
{
    fields
    {
        field(50001; Detalles; Text[80])
        {
            Caption = 'Details';
            DataClassification = ToBeClassified;
        }
        field(50010; "Extended Name"; Text[250])
        {
            Caption = 'Extended Name';
            DataClassification = ToBeClassified;
        }
        field(50013; "cos_extensiontelefono1"; Text[30])
        {
            Caption = 'cos_extensiontelefono1';
            DataClassification = ToBeClassified;
        }
        field(50014; "cos_extensiontelefono2"; Text[30])
        {
            Caption = 'cos_extensiontelefono2';
            DataClassification = ToBeClassified;
        }
        field(50015; "Adress 3"; Text[30])
        {
            Caption = 'Address 3';
            DataClassification = ToBeClassified;
        }
        field(50016; "Phone No. 2"; Text[30])
        {
            Caption = 'Phone No. 2';
            DataClassification = ToBeClassified;
        }
        field(50017; "CRM Contact Code"; Code[20])
        {
            Caption = 'CRM Contact Code';
            DataClassification = ToBeClassified;
        }
        field(50080; "Customer Group Code"; Code[20])
        {
            Caption = 'Pharmaceutical group code';
            DataClassification = ToBeClassified;
            TableRelation = "Customer Group".Code;
        }
        field(50600; "Area Manager"; Code[20])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
            TableRelation = "Area Manager".Code;
        }




    }

    trigger OnBeforeInsert()
    var
        CompanyInfo: Record "Company Information";
    begin
        CompanyInfo.get();
        CompanyInfo.TestField(Master);
    end;

    trigger OnBeforeModify()
    var
        CompanyInfo: Record "Company Information";
        Text001: Label 'You cannot modify if the selected company is not the parent';
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        CompanyInfo.get();
        //COMPROBAR A QUE DEPARTAMENTO PERTENECE EL USUARIO --> ÚNICAMENTE PODRÁ MODIFICAR EN PLANTAS QUE NO SEA MATRIZ ADMINISTRACIÓN E IT
        UserSetup.GET(UserId);
        ManufSetup.Get();
        //-106
        //UserSetup.TESTFIELD("Approver ID",USERID);
        UserSetup.CalcFields(Departamento);

        IF UserSetup.Departamento <> ManufSetup."Admin Group" THEN begin
            IF UserSetup.Departamento <> ManufSetup."IT Group" THEN begin
                if not CompanyInfo.Master then begin
                    Error(Text001);
                end;
            end;
        end;
    end;
}