table 50015 "Entrada Lote Interface LIMS"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nueva tabla ARQ001

    DataPerCompany = false;

    fields
    {
        field(1; "Nº mov"; Integer)
        {
            Caption = 'Mov No.';
            Description = 'Num. Mov';
        }
        field(2; PLANT; Text[25])
        {
            Caption = 'Company';
            Description = 'Empresa';
        }
        field(3; TYPE; Code[20])
        {
            Caption = 'Inventory Posting Group';
            Description = 'Grupo Contable Inventario';
        }
        field(4; MATCODE; Code[20])
        {
            Caption = 'Item Code';
            Description = 'Cod. Producto';
        }
        field(5; SAMPLEGROUPNAME; Text[50])
        {
            Caption = 'Description';
            Description = 'Descripcion';
        }
        field(6; BATCHNO; Code[20])
        {
            Caption = 'Lot No.';
            Description = 'Num. Lote';
        }
        field(7; OPENDATE; Date)
        {
            Caption = 'Post Date';
            Description = 'Fecha Registro';
        }
        field(8; ENDDATE; Date)
        {
            Caption = 'Manufacturing Date';
            Description = 'Fecha Fabricacion';
            NotBlank = false;
        }
        field(9; ESTIMATED_VOL; Decimal)
        {
            Caption = 'Quantity';
            Description = 'Cantidad';
            DecimalPlaces = 3 : 3;
        }
        field(10; ESTIMATEDVOL_UNITS; Text[10])
        {
            Caption = 'No of Units';
            Description = 'Num. Unidades';
        }
        field(11; X_NET_WEIGHT; Decimal)
        {
            Caption = 'Net Weight';
            Description = 'Peso Neto';
            DecimalPlaces = 2 : 2;
        }
        field(12; X_GROSS_WEIGHT; Decimal)
        {
            Caption = 'Gross Weight';
            Description = 'Peso Bruto';
            DecimalPlaces = 2 : 2;
        }
        field(13; X_REMAINDER_GROSS_WEIGHT; Decimal)
        {
            Caption = 'Remainder Gross Weight';
            Description = 'Peso Bruto Resto';
            DecimalPlaces = 2 : 2;
        }
        field(14; X_REMAINDER_NET_WEIGHT; Decimal)
        {
            Caption = 'Remainder Quantity';
            Description = 'Cantidad Resto';
            DecimalPlaces = 2 : 2;
        }
        field(15; NUM_LABELS; Text[5])
        {
            Caption = 'Labels';
            Description = 'Etiquetas';
        }
        field(16; XNUMCONTROL; Text[15])
        {
            Caption = 'Control No.';
            Description = 'Num. Control';
        }
        field(17; VESSEL; Text[50])
        {
            Caption = 'Type of packaging';
            Description = 'Tipo Envase';
        }
        field(18; X_ENVASEALMACEN; Text[4])
        {
            Caption = 'No. of warehouse containers';
            Description = 'Num. Envases Almacen';
        }
        field(19; NUM_CONTAINERS; Integer)
        {
            Caption = 'No. Packaging Samples';
            Description = 'Num. Envase Muestras';
        }
        field(20; SUPPBATCHNO; Text[30])
        {
            Caption = 'Supplier Lot No.';
            Description = 'Num. Lote Proveedor';
        }
        field(21; XMFBATCHNO; Text[30])
        {
            Caption = 'Manufacturer Lot No.';
            Description = 'Num. Lote Fabricante';
        }
        field(22; SUPPCODE; Code[20])
        {
            Caption = 'Vendor';
            Description = 'Proveedor. En dynamics es code de 20';
        }
        field(23; XMANUFACTURAR_SUPP; Code[20])
        {
            Caption = 'Manufacturer';
            Description = 'Fabricante. En dynamics es code de 20';
        }
        field(24; X_FAB_HOMO; Boolean)
        {
            Caption = 'Approved Manufacturer';
            Description = 'Fabricante Homologado';
        }
        field(25; "SAMPLE_PROGRAMS.PROGNAME"; Code[10])
        {
            Caption = 'Quality';
            Description = 'Calidad';
        }
        field(26; "SAMPLE_PROGRAMS.VERSION"; Code[10])
        {
            Caption = 'Version';
            Description = 'Version';
        }
        field(27; COMMENTS; Text[250])
        {
            Caption = 'Internal Observations';
            Description = 'Observaciones Internas';
        }
        field(28; NAV_DATE; Date)
        {
            Caption = 'Navision Date';
            Description = 'Fecha Navision';
        }
        field(29; STARLIMS_DATE; Date)
        {
            Caption = 'StarLims Date';
            Description = 'Fecha StarLims';
        }
        field(30; BATCHID; Integer)
        {
            Caption = 'BatchID';
            Description = 'Batch ID.';
        }
        field(31; "Estado Registro"; Option)
        {
            OptionCaption = ' ,Procesado,Pendiente,Error';
            OptionMembers = " ",Procesado,Pendiente,Error;
            Caption = 'Registration Status';
            Description = 'Estado Registro';
        }
        field(32; "Tipo registro"; Option)
        {
            OptionCaption = ' ,Recep. Compra,Salida Fabrica';
            OptionMembers = " ","Recep. Compra","Salida Fabrica";
            Caption = 'Record Type';
            Description = 'Tipo Registro';
        }
        field(33; EXPDATE; Date)
        {
            Caption = 'Retest Date';
            Description = 'Creado el 31 de agosto de 2018';
        }
        field(34; VARIANT; Code[10])
        {
            Caption = 'Variant';
            Description = 'Variant';
        }
    }

    keys
    {
        key(Key1; "Nº mov")
        {
        }
    }

    fieldgroups
    {
    }
}

