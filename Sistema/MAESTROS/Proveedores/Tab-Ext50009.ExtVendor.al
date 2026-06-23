tableextension 50009 "ExtVendor" extends Vendor
{
    fields
    {
        field(50000; "Nº antiguo"; Code[20])
        {
            Caption = 'Old number';
            DataClassification = ToBeClassified;
        }
        field(50002; "No sube a SII"; Boolean)
        {
            Caption = 'Does not go up to SII';
            DataClassification = ToBeClassified;
        }
        field(50004; IBAN; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account".IBAN where("Vendor No." = field("No."), Code = field("Preferred Bank Account Code")));
            Editable = false;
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
        //+Q17181 FIN005
        field(50218; "Offset provision commission"; Code[20])
        {
            Caption = 'Offset provision commission';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(50219; "Commission expense account"; Code[20])
        {
            Caption = 'Commission provision expense account';
            TableRelation = "G/L Account";
        }
        //-Q17181 FIN005
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            TableRelation = "Area Manager".Code;
        }

        field(51587; "CRM Contact Code"; Code[20])
        {
            Caption = 'CRM Contact Code';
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
