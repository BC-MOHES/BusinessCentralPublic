table 50018 "MOEHS Cabecera S4"
{
    Caption = 'MOEHS Headboard S4';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(10; Referencia; Code[20])
        {
            Caption = 'Reference';
            DataClassification = ToBeClassified;
        }
        field(11; Declaracion_Aduanera_1; Code[3])
        {
            Caption = 'Customs_Declaration_1';
            DataClassification = ToBeClassified;
        }
        field(12; Declaracion_Aduanera_2; Code[1])
        {
            Caption = 'Declaracion_Aduanera_2';
            DataClassification = ToBeClassified;
        }
        field(13; Declaracion_Aduanera_3; Code[5])
        {
            Caption = 'Customs_Declaration_3';
            DataClassification = ToBeClassified;
        }
        field(14; NIF_Expedidor; Text[15])
        {
            Caption = 'NIF_Expedidor';
            DataClassification = ToBeClassified;
        }
        field(15; Nombre_Expedidor; Text[35])
        {
            Caption = 'Name_Shipper';
            DataClassification = ToBeClassified;
        }
        field(16; Calle_Expedidor; Text[35])
        {
            Caption = 'Shipper_Street';
            DataClassification = ToBeClassified;
        }
        field(17; Ciudad_Expedidor; Text[35])
        {
            Caption = 'Shipper_City';
            DataClassification = ToBeClassified;
        }
        field(18; Codigo_Postal_Expedidor; Text[5])
        {
            Caption = 'Shipper_Postal_Code';
            DataClassification = ToBeClassified;
        }
        field(19; Codigo_Pais_Expedidor; Code[2])
        {
            Caption = 'Shipper_Country_Code';
            DataClassification = ToBeClassified;
        }
        field(20; NIF_Destinatario; Text[15])
        {
            Caption = 'NIF_Recipient';
            DataClassification = ToBeClassified;
        }
        field(21; Nombre_Destinatario; Text[100])
        {
            Caption = 'Recipient_Name';
            DataClassification = ToBeClassified;
        }
        field(22; Calle_Destinatario; Text[100])
        {
            Caption = 'Recipient_Street';
            DataClassification = ToBeClassified;
        }
        field(23; Ciudad_Destinatario; Text[35])
        {
            Caption = 'Recipient_City';
            DataClassification = ToBeClassified;
        }
        field(24; Codigo_Postal_Destinatario; Text[20])
        {
            Caption = 'Recipient_Postal_Code';
            DataClassification = ToBeClassified;
        }
        field(25; Codigo_Pais_Destinatario; Code[10])
        {
            Caption = 'Recipient_Country_Code';
            DataClassification = ToBeClassified;
        }
        field(26; Medio_Transporte_Frontera; Code[1])
        {
            Caption = 'Medium_Transportation_Border';
            DataClassification = ToBeClassified;
        }
        field(27; Matricula; Text[17])
        {
            Caption = 'Car registration';
            DataClassification = ToBeClassified;
        }
        field(28; Pais_Matricula; Code[2])
        {
            Caption = 'country_Car registration';
            DataClassification = ToBeClassified;
        }
        field(29; Medio_Transporte_Interior; Code[1])
        {
            Caption = 'Medium_Interior_Transport';
            DataClassification = ToBeClassified;
        }
        field(30; Matricula_2; Text[17])
        {
            Caption = 'Car registration_2';
            DataClassification = ToBeClassified;
        }
        field(31; Pais_Matricula_2; Code[2])
        {
            Caption = 'country_Car registration_2';
            DataClassification = ToBeClassified;
        }
        field(32; Incoterm; Code[2])
        {
            Caption = 'Incoterm';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Ampliación tamaño Code';
        }
        field(33; Lugar_Incoterm; Code[10])
        {
            Caption = 'place_Incoterm';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Ampliación tamaño Code';
        }
        field(34; Pais_Origen_Exp; Text[17])
        {
            Caption = 'Country of origin_Exp';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Ampliación tamaño Code';
        }
        field(35; Pais_Expedicion; Code[2])
        {
            Caption = 'Country_Expedition';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Ampliación tamaño Code';
        }
        field(36; Divisa_Factura; Code[3])
        {
            Caption = 'Invoice_Currency';
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Ampliación tamaño Code';
        }
        field(37; "Nº cargas"; Integer)
        {
            Caption = 'Nº loads';
            DataClassification = ToBeClassified;
        }
        field(38; Enviado; Boolean)
        {
            Caption = 'Sent';
            DataClassification = ToBeClassified;
        }
        field(39; Empresa; Text[30])
        {
            Caption = 'Company';
            DataClassification = ToBeClassified;
        }
        field(40; Status; Code[1])
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
        }
        field(41; Import; Boolean)
        {
            Caption = 'Import';
            DataClassification = ToBeClassified;
        }
        field(42; Fecha_Registro; Date)
        {
            Caption = 'Registration date';
            DataClassification = ToBeClassified;
        }
        field(43; "Incoterm New"; Code[10])
        {
            Caption = 'Incoterm';
            DataClassification = ToBeClassified;
        }
        field(44; "Lugar_Incoterm New"; Code[17])
        {
            Caption = 'place_Incoterm';
            DataClassification = ToBeClassified;
        }
        field(45; "Pais_Origen_Exp New"; Text[2])
        {
            Caption = 'Country of origin_Exp';
            DataClassification = ToBeClassified;
        }
        field(46; "Pais_Expedicion New"; Code[2])
        {
            Caption = 'Country_Expedition';
            DataClassification = ToBeClassified;
        }
        field(47; "Divisa_Factura New"; Code[10])
        {
            Caption = 'Invoice_Currency';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; Referencia)
        {
            Clustered = true;
        }
    }

}
