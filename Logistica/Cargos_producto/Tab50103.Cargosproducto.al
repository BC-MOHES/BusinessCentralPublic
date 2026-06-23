table 50103 "Cargos producto"
{
    Caption = 'Cargos producto';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Nº pedido"; Code[20])
        {
            Caption = 'Nº order';
        }
        field(2; Aranzels; Decimal)
        {
            Caption = 'Value Tariffs';
        }
        field(3; Consignatari; Decimal)
        {
            Caption = 'Consignee Value';
        }
        field(4; Emmagatzematges; Decimal)
        {
            Caption = 'Value Storage';
        }
        field(5; Ocupacions; Decimal)
        {
            Caption = 'Value Occupations';
        }
        field(6; Demores; Decimal)
        {
            Caption = 'Value Delays';
        }
        field(7; "Consolidació"; Decimal)
        {
            Caption = 'Value Consolidation';
        }
        field(8; "Transport Local"; Decimal)
        {
            Caption = 'Local Transport Value';
        }
        field(9; "Posicionat Portic"; Decimal)
        {
            Caption = 'Portico Positioned Value';
        }
        field(10; "Varis 1"; Decimal)
        {
            Caption = 'Varis Value 1';
        }
        field(11; "Varis 2"; Decimal)
        {
            Caption = 'Varis Value 2';
        }
        field(12; "Varis 3"; Decimal)
        {
            Caption = 'Varis Value 3';
        }

        field(13; "No. Linea"; Integer)
        {

            Caption = 'Nº Line';
        }

        field(14; "Nº albarán"; Code[20])
        {
            Caption = 'Nº delivery note';
        }
        field(15; "Nº factura"; Code[20])
        {
            Caption = 'Nº invoice';
        }
        field(16; "Impost plàstic"; Decimal)
        {
            Caption = 'Value Plastic tax';
        }

        field(17; "Comentario Aranzels"; Text[500])
        {
            Caption = 'Comment Tariffs';
        }
        field(18; "Comentario Consignatari"; Text[500])
        {
            Caption = 'Comment Consignee';
        }
        field(19; "Comentario Emmagatzematges"; Text[500])
        {
            Caption = 'Comment Storage';
        }
        field(20; "Comentario Ocupacions"; Text[500])
        {
            Caption = 'Comment Occupations';
        }
        field(21; "Comentario Demores"; Text[500])
        {
            Caption = 'Comment Delays';
        }
        field(22; "Comentario Consolidació"; Text[500])
        {
            Caption = 'Comment Consolidation';
        }
        field(23; "Comentario Transport Local"; Text[500])
        {
            Caption = 'Comment Local Transport';
        }
        field(24; "Comentario Posicionat Portic"; Text[500])
        {
            Caption = 'Comment Positioned Portico';
        }
        field(25; "Comentario Varis 1"; Text[500])
        {
            Caption = 'Miscellaneous comment 1';
        }
        field(26; "Comentario Varis 2"; Text[500])
        {
            Caption = 'Miscellaneous comment 2';
        }
        field(27; "Comentario Varis 3"; Text[500])
        {
            Caption = 'Miscellaneous comment 3';
        }

        field(28; "Comentario Impost plàstic"; Text[500])
        {
            Caption = 'Comment Plastic tax';
        }

    }
    keys
    {
        key(PK; "Nº pedido", "No. Linea")
        {
            Clustered = true;
        }
    }
}
