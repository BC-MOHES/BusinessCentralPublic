table 50019 "MOEHS Lineas S4"
{
    Caption = 'MOEHS Lineas S4';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(10; Referencia; Code[20])
        {
            Caption = 'Reference';
            DataClassification = ToBeClassified;
        }
        field(11; "Nº línea"; Integer)
        {
            Caption = 'Nº line';
            DataClassification = ToBeClassified;
        }
        field(12; Partida; Code[5])
        {
            Caption = 'Departure';
            DataClassification = ToBeClassified;
        }
        field(13; Partida_Estadistica; Code[20])
        {
            Caption = 'Estadistic play';
            DataClassification = ToBeClassified;
        }
        field(14; Pais_Origen_Mercancia; Code[10])
        {
            Caption = 'Country_Origin_Merchandise';
            DataClassification = ToBeClassified;
        }
        field(15; Regimen_Arancelario; Code[3])
        {
            Caption = 'Tariff_Regime';
            DataClassification = ToBeClassified;
        }
        field(16; Regimen_Aduanero; Code[4])
        {
            Caption = 'Customs regime';
            DataClassification = ToBeClassified;
        }
        field(17; Regimen_Nacional; Code[4])
        {
            Caption = 'National_Regime';
            DataClassification = ToBeClassified;
        }
        field(18; Unidades; Decimal)
        {
            Caption = 'Units';
            DataClassification = ToBeClassified;
        }
        field(19; Importe; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(20; Bultos; Decimal)
        {
            Caption = 'Lumps';
            DataClassification = ToBeClassified;
        }
        field(21; Tipo_Bulto; Code[2])
        {
            Caption = 'Package_Type';
            DataClassification = ToBeClassified;
        }
        field(22; Peso_Bruto; Decimal)
        {
            Caption = 'Gross weight';
            DataClassification = ToBeClassified;
        }
        field(23; Peso_Neto; Decimal)
        {
            Caption = 'Net weight';
            DataClassification = ToBeClassified;
        }
        field(24; Flete_Exterior; Decimal)
        {
            Caption = 'Foreign_Freight';
            DataClassification = ToBeClassified;
        }
        field(25; Flete_Interior; Decimal)
        {
            Caption = 'Domestic_Freight';
            DataClassification = ToBeClassified;
        }
        field(26; Seguro_Exterior; Decimal)
        {
            Caption = 'Foreign_Insurance';
            DataClassification = ToBeClassified;
        }
        field(27; Seguro_Interior; Decimal)
        {
            Caption = 'Interior_Insurance';
            DataClassification = ToBeClassified;
        }
        field(28; Otros_Gastos_Base_Arancel; Decimal)
        {
            Caption = 'Other_Expenses_Base_Tariff';
            DataClassification = ToBeClassified;
        }
        field(29; Otros_Gastos_Base_IVA; Decimal)
        {
            Caption = 'Other_Expenses_Base_VAT';
            DataClassification = ToBeClassified;
        }
        field(30; Factura; Text[50])
        {
            Caption = 'Bill';
            DataClassification = ToBeClassified;
        }
        field(31; Factura_Fecha; Date)
        {
            Caption = 'Invoice_Date';
            DataClassification = ToBeClassified;
        }
        field(32; Conocimiento; Text[25])
        {
            Caption = 'Knowledge';
            DataClassification = ToBeClassified;
        }
        field(33; Conocimiento_Fecha; Date)
        {
            Caption = 'Knowledge_Date';
            DataClassification = ToBeClassified;
        }
        field(34; Declaracion_Sumaria; Decimal)
        {
            Caption = 'Summary_Declaration';
            DataClassification = ToBeClassified;
        }
        field(35; Partida_Sumaria; Decimal)
        {
            Caption = 'Summary_Item';
            DataClassification = ToBeClassified;
        }
        field(36; Status; Code[1])
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
        }
        field(37; Import; Boolean)
        {
            Caption = 'Import';
            DataClassification = ToBeClassified;
        }
        field(38; Fecha_Registro; Date)
        {
            Caption = 'Registration date';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; Referencia, "Nº línea")
        {
            Clustered = true;
        }
    }

}
