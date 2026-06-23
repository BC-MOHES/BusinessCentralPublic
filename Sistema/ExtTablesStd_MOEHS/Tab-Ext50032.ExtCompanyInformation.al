/// <summary>
/// TableExtension ExtCompany Information (ID 50032) extends Record Company Information.
/// </summary>
tableextension 50032 "ExtCompany Information" extends "Company Information"
{
    fields
    {
        field(50000; "Selected to copy Item"; Boolean)
        {
            Caption = 'Selected to copy Item';
            DataClassification = ToBeClassified;
        }
        field(50001; "Interface Company Code"; Code[2])
        {
            Caption = 'Interface Company Code';
            DataClassification = ToBeClassified;
        }
        field(50002; "Group Company"; Boolean)
        {
            Caption = 'Group Company';
            DataClassification = ToBeClassified;
        }
        field(50003; "Registro mercantil"; Text[250])
        {
            Caption = 'Commercial registry';
            DataClassification = ToBeClassified;
        }
        field(50004; "Cód. origen preferente"; Code[60])
        {
            Caption = 'Code preferred origin';
            DataClassification = ToBeClassified;
        }
        field(50012; "Comunitation Name"; Text[50])
        {
            Caption = 'Comunitation Name';
            DataClassification = ToBeClassified;
        }
        field(50013; "Com. Name 2"; Text[50])
        {
            Caption = 'Com. Name 2';
            DataClassification = ToBeClassified;
        }
        field(50014; "Com. Address"; Text[50])
        {
            Caption = 'Com. Address';
            DataClassification = ToBeClassified;
        }
        field(50015; "Com. Address 2"; Text[50])
        {
            Caption = 'Com. Address 2';
            DataClassification = ToBeClassified;
        }
        field(50016; "Com.City"; Text[30])
        {
            Caption = 'Com.City';
            DataClassification = ToBeClassified;
        }
        field(50017; "Com. Country/Region Code"; Code[10])
        {
            Caption = 'Com. Country/Region Code';
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region";
        }
        field(50018; "Com. Post Code"; Code[20])
        {
            Caption = 'Com. Post Code';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Com. Country/Region Code" = CONST()) "Post Code".Code ELSE
            IF ("Com. Country/Region Code" = FILTER(<> '')) "Post Code".Code WHERE("Country/Region Code" = FIELD("Com. Country/Region Code"));
        }
        field(50019; "Com. County"; Text[30])
        {
            Caption = 'Com. County';
            DataClassification = ToBeClassified;
        }
        field(50020; "Alias LIMS"; Code[25])
        {
            Caption = 'Alias LIMS';
            DataClassification = ToBeClassified;
        }
        field(50021; "Extended Address"; Text[250])
        {
            Caption = 'Extended Address';
            DataClassification = ToBeClassified;
        }
        field(50022; SelloEmpresa; BLOB)
        {
            Caption = 'Company Seal';
            SubType = Bitmap;
        }
        field(50023; SelloEmpresaSinApoderado; BLOB)
        {
            Caption = 'Company Seal Without Representative';
            SubType = Bitmap;
        }

        field(50099; "Intrastat Area"; Text[10])
        {
            Caption = 'Intrastat Area';
            DataClassification = ToBeClassified;
        }
        //+Q15936 ALM018
        field(50100; "Apply master synchronization"; Boolean)
        {
            Caption = 'Apply master synchronization';
            DataClassification = ToBeClassified;
        }
        //-Q15936 ALM018
        field(50101; "Impr. Obligatoria Recepciones"; Option)
        {
            Caption = 'Print Mandatory Receptions';
            DataClassification = ToBeClassified;
            OptionMembers = Yes,No;
        }
        field(50102; "Lotes Especiales"; Option)
        {
            Caption = 'Special Lots';
            DataClassification = ToBeClassified;
            OptionMembers = Yes,No;
        }
        field(50103; "Master"; Boolean)
        {
            Caption = 'Master';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Company: Record Company;
                InfoEmpresa: Record "Company Information";
                Text001: Label 'Company %1 is master';
            begin
                Company.Reset();
                Company.SetFilter(Name, '<>%1', CompanyName);
                if Company.FindSet() then begin
                    repeat
                        InfoEmpresa.Reset();
                        InfoEmpresa.ChangeCompany(Company.Name);
                        if InfoEmpresa.Master then
                            Error(Text001, Company.Name);
                    until Company.Next() = 0;
                end;
            end;
        }
        field(50104; "Muestreo Check Cantabria"; Boolean)
        {
            Caption = 'Check Cantabria Sampling';
            DataClassification = ToBeClassified;
        }
        field(50106; "Empresa I+D New"; Boolean)
        {
            Caption = 'I+D Company';
            DataClassification = ToBeClassified;
        }
        field(50107; "Saltar aprobacion estructuras"; Boolean)
        {
            Caption = 'Skip approval structures';
            DataClassification = ToBeClassified;
        }
        field(50108; "GTIN"; Code[25])
        {
            Caption = 'GTIN Code';
            DataClassification = ToBeClassified;
        }
        field(50109; "SSCC"; Code[25])
        {
            Caption = 'SSCC Code';
            DataClassification = ToBeClassified;
        }
        field(50110; "Gestión con código de barras"; Boolean)
        {
            Caption = 'Barcode management';
            DataClassification = ToBeClassified;
        }
        field(550111; "Control QR"; Boolean)
        {
            Caption = 'QR Control';
            DataClassification = ToBeClassified;
        }
        field(50112; "Consumos Automaticos Envasado"; Boolean)
        {
            Caption = 'Automatic Consumption Bottling';
            DataClassification = ToBeClassified;
        }
        field(50113; "Verificación Producto Partida"; Boolean)
        {
            Caption = 'Departure Product Verification';
            DataClassification = ToBeClassified;
        }
        field(50114; "Nuevo Formato Bartender"; Boolean)
        {
            Caption = 'Bartender New Format';
            DataClassification = ToBeClassified;
        }
        field(50115; "Registration Number"; Text[25])
        {
            Caption = 'Registration Number';
            DataClassification = ToBeClassified;
        }
        field(50116; "Salidas sin variantes"; Boolean)
        {
            Caption = 'Output without variant';
            DataClassification = ToBeClassified;
        }
        field(50117; NewLogo; Blob)
        {
            Caption = 'New Logo';
            SubType = Bitmap;
        }
        field(50118; ActivarNewLogo; Boolean)
        {
            Caption = 'Active New Logo';
            DataClassification = ToBeClassified;
        }
        field(50119; HorasPendientes; Boolean)
        {
            Caption = 'Active Pending Hours';
            DataClassification = ToBeClassified;
        }
        field(50120; EtiquetasMuestra; Boolean)
        {
            Caption = 'Active Sampling Labels Output';
            DataClassification = ToBeClassified;
        }

        field(50121; "Código XRT"; Code[3])
        {
            Caption = 'Código XRT';
            DataClassification = ToBeClassified;
        }
        field(50122; ReMuestreo; Boolean)
        {
            Caption = 'Active Resampling';
        }
    }
}
