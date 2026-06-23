table 50069 "Registro pesadas producción"
{
    // 186 25.06.20 VCC: Registro diario producción desde info básculas.

    Caption = 'Registro pesadas producción';
    DataClassification = ToBeClassified;
    fields
    {
        field(10; "Nº Pesada"; Code[20])
        {
            Caption = 'Heavy weight No.';
        }
        field(20; "Nº OP"; Code[20])
        {
            Caption = 'OP No.';
        }
        field(25; "Nº Tambor"; Integer)
        {
            Caption = 'Tambor No.';
        }
        field(30; "Descripción"; Text[50])
        {
            Caption = 'Description';
        }
        field(40; Lote; Code[20])
        {
            Caption = 'Lot';
        }
        field(50; Usuario; Code[50])
        {
            Caption = 'User';
        }
        field(60; Empresa; Text[30])
        {
            Caption = 'Company';
        }
        field(70; "Peso Tara"; Decimal)
        {
            Caption = 'Tare weight';
        }
        field(80; "Peso Neto"; Decimal)
        {
            Caption = 'Net weight';
        }
        field(90; "Fecha_Hora"; DateTime)
        {
            Caption = 'DateTime';
        }
        field(91; "Nº Báscula"; Code[20])
        {
            Caption = 'Weighing machine No.';
        }
        field(92; Variante; Code[10])
        {
            Caption = 'Variant';
        }
        field(100; Printed; Boolean)
        {
            Caption = 'Printed';
        }
        field(101; Item; Code[20])
        {
            Caption = 'Item';
        }
        field(102; "Nombre Quimico"; Text[250])
        {
            Caption = 'Chemical Name';
        }
        field(110; Modul; Integer)
        {
            Caption = 'Module';
        }
        field(120; ADR; Text[80])
        {
            NotBlank = false;
            Caption = 'ADR';
        }
        field(140; "Error Impresora"; Boolean)
        {
            Caption = 'Printer Error';
        }
        field(150; "Rotura Etiqueta"; Boolean)
        {
            Caption = 'Label Break';
        }
        field(160; "Impresion Defectuosa"; Boolean)
        {
            Caption = 'Defective Print';
        }
        field(170; "Fin Rollo Papel"; Boolean)
        {
            Caption = 'End of paper roll';
        }
        field(180; "Error Pesada"; Boolean)
        {
            Caption = 'Heavy weight error';
        }
        field(190; "NCopias"; Integer)
        {
            Caption = 'No. Copies';
            DataClassification = ToBeClassified;
        }
        field(200; "Estado Reimpresion"; Option)
        {
            Caption = 'Reprint Status';
            DataClassification = ToBeClassified;
            OptionMembers = " ",Solicitado,"Aprobado";
            InitValue = " ";

        }
        field(210; Printer; Code[200])
        {
            Caption = 'Printer';
        }
        field(220; Picto; Code[10])
        {
            Caption = 'Picto';
        }
    }

    keys
    {
        key(Key1; "Nº Pesada", "Nº OP")
        {
        }
        key(Key2; "Nº OP", "Nº Tambor")
        {
        }
    }

    fieldgroups
    {
    }
}

