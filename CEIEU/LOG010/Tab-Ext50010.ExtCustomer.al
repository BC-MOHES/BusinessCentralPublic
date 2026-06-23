tableextension 50010 "ExtCustomer" extends Customer
{
    fields
    {
        field(50000; "nº antiguo"; Code[20])
        {
            Caption = 'Extended Name';
            DataClassification = ToBeClassified;
        }
        field(50010; "Extended Name"; Text[250])
        {
            Caption = 'Extended Name';
            DataClassification = ToBeClassified;
        }
        field(50020; "Receivable bank"; Code[20])
        {
            Caption = 'Receivable bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }
        field(50050; LogMark; Text[120])
        {
            Caption = 'LogMark';
            DataClassification = ToBeClassified;
        }
        field(50051; "Logistics Request"; Text[2048])
        {
            Caption = 'Logistics Request';
            DataClassification = ToBeClassified;
        }
        field(50052; "Logistics Request Inside"; Text[2048])
        {
            Caption = 'Logistics Request Inside';
            DataClassification = ToBeClassified;

        }
        field(50090; "Cód. dirección envío predet."; Code[10])
        {
            Caption = 'Code default shipping address';
            DataClassification = ToBeClassified;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("No."));
        }
        field(50100; "Extensión 1"; Text[30])
        {
            Caption = 'Extension 1';
            DataClassification = ToBeClassified;
        }
        field(50101; "Extensión 2"; Text[30])
        {
            Caption = 'Extension 2';
            DataClassification = ToBeClassified;
        }
        field(50102; "Address 3"; Text[30])
        {
            Caption = 'Address 3';
            DataClassification = ToBeClassified;
        }
        field(50103; "cos_codigopostal"; Text[20])
        {
            Caption = 'cos_codigopostal';
            DataClassification = ToBeClassified;
        }
        field(50104; "cos_poblacion"; Text[80])
        {
            Caption = 'cos_poblacion';
            DataClassification = ToBeClassified;
        }
        field(50105; "cos_provincia"; Text[50])
        {
            Caption = 'cos_provincia';
            DataClassification = ToBeClassified;
        }
        field(50106; Identificador; Text[50])
        {
            Caption = 'Identifier';
            DataClassification = ToBeClassified;
        }
        field(50107; "Phone No. 2"; Text[30])
        {
            Caption = 'Phone No. 2';
            DataClassification = ToBeClassified;
        }
        field(50115; "Bloqueado Lanzar"; Boolean)
        {
            Caption = 'Locked Launch';
            DataClassification = ToBeClassified;
        }
        field(50210; "Moehs BCN"; Boolean)
        {
            Caption = 'Moehs BCN';
            DataClassification = ToBeClassified;
        }
        field(50211; "Moehs Catalana"; Boolean)
        {
            Caption = 'Moehs Catalana';
            DataClassification = ToBeClassified;
        }
        field(50212; "Moehs Cantabra"; Boolean)
        {
            Caption = 'Moehs Cantabra';
            DataClassification = ToBeClassified;
        }
        field(50213; "Coprima"; Boolean)
        {
            Caption = 'Coprima';
            DataClassification = ToBeClassified;
        }
        field(50214; "Benechim"; Boolean)
        {
            Caption = 'Benechim';
            DataClassification = ToBeClassified;
        }
        field(50215; "Moehs Malta"; Boolean)
        {
            Caption = 'Moehs Malta';
            DataClassification = ToBeClassified;
        }
        field(50216; "CHEMIRESEARCH"; Boolean)
        {
            Caption = 'CHEMIRESEARCH';
            DataClassification = ToBeClassified;
        }
        field(50217; "Moehs Ibérica, S.L."; Boolean)
        {
            Caption = 'Moehs Ibérica, S.L.';
            DataClassification = ToBeClassified;
        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
            TableRelation = "Area Manager";
        }

        field(51580; "Customer Group Code"; Code[20])
        {
            Caption = 'Customer Group Code';
            DataClassification = ToBeClassified;
            TableRelation = "Customer Group".Code;
        }
        field(51583; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            DataClassification = ToBeClassified;
        }
        //+Q15942 FR
        field(51584; "Shipping E-mail"; Text[100])
        {
            Caption = 'Shipping E-mail';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        //-Q15942 FR
        //+Q17181 FIN005
        field(51585; "2nd Salesperson Code"; Code[20])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        field(51586; "3rt Salesperson Code"; Code[20])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        //-Q17181 FIN005
        field(51587; "CRM Contact Code"; Code[20])
        {
            Caption = 'CRM Contact Code';
            DataClassification = ToBeClassified;
        }
        field(51588; "Intercompany"; Boolean)
        {
            Caption = 'Intercompany';
            DataClassification = ToBeClassified;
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
