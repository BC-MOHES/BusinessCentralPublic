table 50024 "Registro Movimientos Calidad"
{
    Caption = 'Registro Movimientos Calidad';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No Registro"; Integer)
        {
            Caption = 'Record No.';
            AutoIncrement = true;
        }
        field(2; "Código Prod"; Code[20])
        {
            Caption = 'Item Code';
            DataClassification = ToBeClassified;
            TableRelation = "Lot No. Information"."Item No.";
        }
        field(3; "Descripción Lote"; Text[100])
        {
            Caption = 'Lot Description';
            DataClassification = ToBeClassified;
            TableRelation = "Lot No. Information"."Item Description";
        }

        field(4; "Tipo"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = Homologación,Estado,"Fecha Retest","Fecha Creación/Fabricación";
        }

        field(5; "Valor Original"; Code[20])
        {
            Caption = 'Original Value';
            DataClassification = ToBeClassified;
        }
        field(6; "Valor Final"; Code[20])
        {
            Caption = 'Final Value';
            DataClassification = ToBeClassified;
        }
        field(7; "Usuario"; Text[80])
        {
            Caption = 'User who made the change';
            DataClassification = ToBeClassified;
            TableRelation = User."Full Name";
        }
        field(8; "Fecha y Hora"; DateTime)
        {
            Caption = 'Date and time of change';
            DataClassification = ToBeClassified;
        }
        field(9; "Variante"; Code[10])
        {
            Caption = 'Variant';
            DataClassification = ToBeClassified;
            TableRelation = "Lot No. Information"."Variant Code";
        }

        field(10; "Motivo del cambio"; Text[200])
        {
            Caption = 'Reason for change';
            DataClassification = ToBeClassified;
        }

        field(11; "No. Lote"; Code[20])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
    }
}
