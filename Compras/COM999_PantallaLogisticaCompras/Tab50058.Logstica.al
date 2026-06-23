table 50058 "Logística"
{
    Caption = 'Logística';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            OptionMembers = Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order",,,,,,,,,,Reservation;
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(50700; "Emisión Packing"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = Exist("Lineas Packing List" WHERE("Documento origen" = CONST("Sales Order"), "Nº Pedido" = FIELD("No.")));
            Caption = 'Emisión Pre-Packing';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de tabla de packing';
        }
        field(50701; "Apertura de factura"; Boolean)
        {
            Caption = 'Invoice opening';
            DataClassification = ToBeClassified;
        }
        field(50702; "Solicitud fletes"; Boolean)
        {
            Caption = 'Freight request';
            DataClassification = ToBeClassified;
        }
        field(50703; "Instrucciones a transitarios"; Boolean)
        {
            Caption = 'Instructions to freight forwarders';
            DataClassification = ToBeClassified;
        }
        field(50704; "Documentación ADR"; Boolean)
        {
            Caption = 'ADR Documentation';
            DataClassification = ToBeClassified;
        }
        field(50705; "Albaran de salida"; Boolean)
        {
            Caption = 'Departure note';
            DataClassification = ToBeClassified;
        }
        field(50706; Etiquetas; Boolean)
        {
            Caption = 'Labels';
            DataClassification = ToBeClassified;
        }
        field(50707; "Emisión factura"; Boolean)
        {
            Caption = 'Invoice issuance';
            DataClassification = ToBeClassified;
        }
        field(50708; COA; Boolean)
        {
            Caption = 'COA';
            DataClassification = ToBeClassified;
        }
        field(50709; Nacionales; Boolean)
        {
            Caption = 'National';
            DataClassification = ToBeClassified;
        }
        field(50710; "Info shipping a clientes"; Boolean)
        {
            Caption = 'Info shipping a clientes';
            DataClassification = ToBeClassified;
        }
        field(50711; "Pre-Docs"; Boolean)
        {
            Caption = 'Pre-Docs';
            DataClassification = ToBeClassified;
        }
        field(50712; "Certificado de origen"; Boolean)
        {
            Caption = 'Certificate of origin';
            DataClassification = ToBeClassified;
        }
        field(50713; "Documento transporte"; Boolean)
        {
            Caption = 'Transport document';
            DataClassification = ToBeClassified;
        }
        field(50714; "Certificado de seguro"; Boolean)
        {
            Caption = 'Insurance certificate';
            DataClassification = ToBeClassified;
        }
        field(50715; "Otros docs aduaneros"; Text[250])
        {
            Caption = 'Other customs documents';
            DataClassification = ToBeClassified;
        }
        field(50800; "Descripción ADR Etiquetas ESP"; Text[250])
        {
            Caption = 'Description ADR ESP Labels';
            DataClassification = ToBeClassified;
        }
        field(50801; "Descripción ADR Etiquetas ENU"; Text[250])
        {
            Caption = 'Description ADR ENU Labels';
            DataClassification = ToBeClassified;
        }
        field(50802; "Descripción producto etiquetas"; Text[250])
        {
            Caption = 'Product description labels';
            DataClassification = ToBeClassified;
        }
        field(50803; "Nº apertura factura"; Code[20])
        {
            Caption = 'Invoice opening number';
            DataClassification = ToBeClassified;
        }
        field(50804; "Emisión Packing New"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = Exist("Lineas Pre-Packing List" WHERE("Documento origen" = CONST("Sales Order"), "Nº Pedido" = FIELD("No.")));
            Caption = 'Pre-Packing Issue';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Document Type", "No.")
        {
            Clustered = true;
        }
    }

}
