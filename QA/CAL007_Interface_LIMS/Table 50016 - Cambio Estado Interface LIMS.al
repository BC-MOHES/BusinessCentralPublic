table 50016 "Cambio Estado Interface LIMS"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nueva tabla ARQ003

    DataPerCompany = false;

    fields
    {
        field(1; BATCHID; Integer)
        {
            Caption = 'BatchID';
            Description = 'Batch ID';
        }
        field(2; PLANT; Text[25])
        {
            Caption = 'Company';
            Description = 'Empresa';
        }
        field(3; BATCHNO; Code[20])
        {
            Caption = 'Lot No.';
            Description = 'Num. Lote';
        }
        field(4; MATCODE; Code[20])
        {
            Caption = 'Item Code';
            Description = 'Cod. Producto';
        }
        field(5; APPRVDATE; Date)
        {
            Caption = 'Release Date';
            Description = 'Fecha Liberacion';
        }
        field(6; STATUS; Code[15])
        {
            Caption = 'Release Status';
            Description = 'Estado Liberacion';
        }
        field(7; USER; Code[50])
        {
            Caption = 'Release User';
            Description = 'Usuario Liberacion';
        }
        field(8; OPENDATE; Date)
        {
            Caption = 'Application date';
            Description = 'Fecha Solicitud';
        }
        field(9; EXPDATE; Date)
        {
            Caption = 'Retest Date';
            Description = 'Fecha Retest';
        }
        field(10; "SAMPLE_PROGRAMS.PROGNAME"; Code[250])
        {
            Caption = 'Quality';
            Description = 'Calidad';
        }
        field(11; ESTIMATED_VOL; Decimal)
        {
            Caption = 'Quantity';
            Description = 'Cantidad';
            DecimalPlaces = 3 : 3;
        }
        field(12; STARLIMS_DATE; Date)
        {
            Caption = 'StarLims Date';
            Description = 'Fecha StarLims';
        }
        field(13; NAV_DATE; Date)
        {
            Caption = 'Navision Date';
            Description = ' Fecha Navision';
        }
        field(14; "Estado Registro"; Option)
        {
            OptionCaption = ' ,Procesado,Pendiente,Error';
            OptionMembers = " ",Procesado,Pendiente,Error;
            Caption = 'Registration Status';
            Description = 'Estado Registro';
        }
        field(15; COMMENTS; Text[250])
        {
            Caption = 'Internal Observations';
            Description = 'Observaciones Internas';
        }
        field(16; "Nº mov"; Integer)
        {
            Caption = 'Mov No.';
            Description = 'Num. Mov.';
        }
        field(17; STATUS_CALIDAD; Boolean)
        {
            Caption = 'Quality Status';
            Description = 'Estado Calidad';
        }
        field(18; VARIANT; Code[10])
        {
            Caption = 'Variant';
            Description = 'Variant';
        }
        field(19; COMMENTS_LIMS; Text[250])
        {
            Caption = 'LIMS Comments';
            Description = 'Comentarios LIMS';
        }
    }

    keys
    {
        key(Key1; PLANT, MATCODE, BATCHNO, "Nº mov")
        {
        }
    }

    fieldgroups
    {
    }
}

