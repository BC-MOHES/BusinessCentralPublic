table 50062 "Import Fichero XRT"
{
    Caption = 'Importación Fichero XRT';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Nº Mov.';
            AutoIncrement = true;
        }

        field(2; "File Name"; Text[250])
        {
            Caption = 'Nombre fichero';
        }

        field(3; "File Line No."; Integer)
        {
            Caption = 'Nº línea fichero';
        }

        field(10; "Company XRT Code"; Code[20])
        {
            Caption = 'Código empresa XRT';
        }

        field(11; "Source Bank XRT Code"; Code[30])
        {
            Caption = 'Código banco origen XRT';
        }

        field(12; "Target Bank XRT Code"; Code[30])
        {
            Caption = 'Código banco destino XRT';
        }

        field(13; "Flow Code"; Code[10])
        {
            Caption = 'Código flujo XRT';
        }

        field(20; "Posting Date"; Date)
        {
            Caption = 'Fecha operación';
        }

        field(21; Amount; Decimal)
        {
            Caption = 'Importe';
        }

        field(22; "Currency Code"; Code[10])
        {
            Caption = 'Divisa';
        }

        field(30; Description; Text[100])
        {
            Caption = 'Descripción';
        }

        field(40; Status; Option)
        {
            Caption = 'Estado';

            OptionMembers = Pending,Processed,Error;
            OptionCaption = 'Pendiente,Procesado,Error';
        }

        field(41; "Error Message"; Text[250])
        {
            Caption = 'Mensaje error';
        }

        field(42; "Imported At"; DateTime)
        {
            Caption = 'Fecha importación';
        }

        field(43; "Processed At"; DateTime)
        {
            Caption = 'Fecha procesamiento';
        }

        field(50; "Journal Template Name"; Code[10])
        {
            Caption = 'Libro diario';
        }

        field(51; "Journal Batch Name"; Code[10])
        {
            Caption = 'Sección diario';
        }

        field(52; "Journal Line No."; Integer)
        {
            Caption = 'Nº línea diario';
        }
        field(53; "Company Name"; Text[100])
        {
            Caption = 'Empresa destino';
        }

        field(54; Processed; Boolean)
        {
            Caption = 'Procesado';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Status; Status)
        {
        }
    }
}