table 50100 "Etiquetas QR"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(20; Direccion_QR; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(30; Producto_QR; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(33; ChemicalName_QR; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "NCAS_QR"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(40; Batch_QR; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50; BatchSize_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(60; ManufDate_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(65; ExpDate_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(70; NDrums_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(80; TotalDrums_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(90; Pesos_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(100; DrumNumber_QR; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(110; GTIN_QR; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(120; SSCC_QR; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(130; "No. impresion"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(140; "No. etiqueta"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(150; "No. producto"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(160; Lote; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(170; Descripcion; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(180; Fecha; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(190; Empresa; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(200; "Dirección empresa"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(210; Destino; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(220; "Dirección envío"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(230; "Total etiquetas"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(240; Formato; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(250; Impresa; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(260; URL; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(270; QR; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(280; "Client Remarks"; Text[2048])
        {
            Caption = 'Client Remarks';
            DataClassification = ToBeClassified;
        }
        field(290; "Lab Comments"; Text[2048])
        {
            Caption = 'Lab Comments';
            DataClassification = ToBeClassified;
        }
        field(300; "NPedido"; Code[20])
        {
            Caption = 'No. pedido';
            DataClassification = ToBeClassified;
        }
        field(310; "Storage Conditions"; Text[50])
        {
            Caption = 'Storage Conditions';
            DataClassification = ToBeClassified;
        }
        field(320; "Registration Number"; Text[25])
        {
            Caption = 'Registration Number';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "No. impresion")
        {
            Clustered = true;
        }
    }
}